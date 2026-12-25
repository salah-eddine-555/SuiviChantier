import {Controller, Post, Body,HttpCode, HttpStatus, UseGuards} from '@nestjs/common';
import { AuthService } from './auth.service.js';
import {LoginDto} from './dto/login.dto.js';
import { JwtAuthGuard } from './guards/jwt-auth.guard.js';



@Controller('/auth')
export class AuthController {

    constructor(private readonly service: AuthService){}


    @Post('login')
    @HttpCode(HttpStatus.OK)
    login(@Body() loginDto: LoginDto): Promise<{access_token: string }>{
        return this.service.login(loginDto);

    }

    @Post('logout')
    @UseGuards(JwtAuthGuard)
    @HttpCode(HttpStatus.NO_CONTENT)
    logout(): void {}

}