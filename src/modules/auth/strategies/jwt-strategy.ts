import { Injectable } from '@nestjs/common';
import { PassportStrategy } from '@nestjs/passport';
import { ExtractJwt, Strategy } from 'passport-jwt';
import { ConfigService } from '@nestjs/config';

@Injectable()
export class JwtStrategy  extends PassportStrategy(Strategy) {

    constructor(private configService: ConfigService){
        super({
            jwtFormRequest: ExtractJwt.fromAuthHeaderAsBearerToken(),
            ignoreExpiration: false,
            secretOrKey: this.configService.getOrThrow<string>('JWT_SECRET'),

        });
    }

}