import {Role} from '../generated/prisma/client';

export interface User{
    id: string;
        firstName: string;
        lastName: string;
        email: string;
        role: Role;
        createdAt: Date;
        updatedAt: Date
}