import { Controller,Get, Post,Param, Body, Patch, Delete } from '@nestjs/common';
import {UsersService} from './users.service.js';
import {CreateUserDto} from './dto/create-user-dto.js';
import {UpdateUserDto} from './dto/update-user-dto.js';


@Controller('users')
export class UserController{
    
    constructor(private readonly service: UsersService){}

    @Get()
    findAll(){
        return this.service.findAll();
    }

    @Get(":id")
    findById(@Param('id') id: string){
        return this.service.findById(id);
    }
    @Post()
    create (@Body() user: CreateUserDto){
        return this.service.create(user);
    }
    @Patch(":id")
    update(@Param('id')id: string, @Body()user: UpdateUserDto){
        return this.service.update(id, user);
    }

    @Delete(":id")
    delete(@Param('id')id: string){
        return this.service.delete(id);
    }



}