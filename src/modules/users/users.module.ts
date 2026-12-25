import {Module, Global} from '@nestjs/common';
import {UserController} from './users.controller.js';
import {UsersService} from './users.service.js';


@Module({
    controllers: [UserController],
    providers: [UsersService],
    exports: [UsersService],

})

export class UserModule {}


