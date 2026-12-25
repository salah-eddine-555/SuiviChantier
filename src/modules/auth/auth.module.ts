import {Module} from '@nestjs/common';
import { AuthService } from './auth.service.js';
import {UserModule} from '../users/users.module.js';
import {JwtModule} from '@nestjs/jwt';

@Module({
    imports: [
        UserModule,
        JwtModule.register({
            secret: process.env.JWT_SECRET,
        })
    ],
    providers: [AuthService],
    exports: [AuthService]
})
export class AuthModule {} ;
