import {Injectable, UnauthorizedException } from '@nestjs/common';
import {UsersService} from '../users/users.service.js';
import {JwtService} from '@nestjs/jwt';
import {LoginDto} from './dto/login.dto.js';
import * as bcrypt from 'bcrypt';


@Injectable()
export class AuthService {

    constructor(private readonly userService: UsersService,
                private readonly jwtService: JwtService,
    ){}

    async login(dto: LoginDto): Promise<{access_token: string}> {

        const user = await this.userService.findByEmail(dto.email);

        if(!user){
            throw new UnauthorizedException('email ou mote de passe incorrect ');
        }

        const isValidPassword = await bcrypt.compare(dto.password, user.password);
        if(!isValidPassword){ throw new UnauthorizedException('email ou mote de passe incorrect '); }

        const payload = {
            sub:  user.id,
            email: user.email,
            role: user.role
        }

        const accessToken = await this.jwtService.signAsync(payload);

        return {
            access_token : accessToken
        };
    }


}