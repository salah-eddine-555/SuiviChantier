import { IsEmail, IsNotEmpty, IsString, MinLength } from 'class-validator';

export class LoginDto {
    @IsEmail({}, {message: 'email invalide'})
    @IsNotEmpty({message: 'Email est oblegatoire '})
    email: string

    @IsString({message: 'le mote de passe doit etre string '})
    @IsNotEmpty({message: 'le mote de passe oblegatoire'})
    @MinLength(8, {message: 'le mote de passe doit etre contenir au moin 8 caracteres'})
    password: string
}