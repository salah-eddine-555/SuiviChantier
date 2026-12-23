import {Module, Global} from '@nestjs/common';
import {UserController} from './users.controller.js';
import {UsersService} from './users.service.js';
import {PrismaModule} from '../prisma/prisma.module.js';

@Global()
@Module({
    imports: [PrismaModule],
    controllers: [UserController],
    providers: [UsersService],
    exports: [UsersService],

})

export class UserModule {}


