import type {User} from '../../types/user.type.js';
import {PrismaService} from '../prisma/prisma.service.js';
import {Injectable, NotFoundException } from '@nestjs/common';
import {CreateUserDto} from './dto/create-user-dto.js';
import {UpdateUserDto} from './dto/update-user-dto.js';
import {UserWithPassword} from '../../types/userWithPassword.type.js';
import * as bcrypt from 'bcrypt';

@Injectable()
export class UsersService {

    constructor(private prisma: PrismaService){}
    async findAll(): Promise<User[]> {
        
        return this.prisma.user.findMany();
    }

    async findById(id: string): Promise<User> {
        const user = await this.prisma.user.findUnique({ where: {id}, })

        if(!user){
            throw new NotFoundException('Utilisateur introuvable');
        }
        return user;
    }

    async findByEmail(email: string): Promise<UserWithPassword | null>{
        return this.prisma.user.findUnique({where: {email},})
    }

    async create(user: CreateUserDto): Promise<User> {

        const hashedPassword =  await bcrypt.hash(user.password, 10);

        const newUser = await this.prisma.user.create({
            data: {
                firstName: user.firstName,
                lastName: user.lastName,
                email: user.email,
                password: hashedPassword,
                role: user.role
            }});

        return newUser;
    }

    async update(id: string, user: UpdateUserDto): Promise<User> {

        await this.checkUserExists(id);

        return this.prisma.user.update({
            where: {id},
            data: user
        })
    }

    async delete(id: string): Promise<User> {
       
        await this.checkUserExists(id);
        return  this.prisma.user.delete({ where: {id} })
    }

    private async checkUserExists(id: string): Promise<void> {

    const user = await this.prisma.user.findUnique({
        where: { id }
    });

    if (!user) {
        throw new NotFoundException('User not found');
    }
}
}