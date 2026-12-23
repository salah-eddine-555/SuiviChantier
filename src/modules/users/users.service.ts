import type {User} from '../../types/user.type.js';
import {PrismaService} from '../prisma/prisma.service.js';
import {Injectable} from '@nestjs/common';
import {CreateUserDto} from './dto/create-user-dto.js';
import {UpdateUserDto} from './dto/update-user-dto.js';

@Injectable()
export class UsersService {

    constructor(private prisma: PrismaService){}
    async findAll(): Promise<User[]> {
        
        return this.prisma.user.findMany();
    }

    async findById(id: string): Promise<User> {
        const user = await this.prisma.user.findUnique({ where: {id}, })
        return user;
    }

    async create(user: CreateUserDto): Promise<User> {
        const newUser = await this.prisma.user.create({
            data: {
                firstName: user.firstName,
                lastName: user.lastName,
                email: user.email,
                password: user.password,
                role: user.role
            }});

        return newUser;
    }

    async update(id: string, user: UpdateUserDto): Promise<User> {
        return this.prisma.user.update({
            where: {id},
            data: user
        })
    }
}