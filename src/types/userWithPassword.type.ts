import type {User} from './user.type.js';



export interface UserWithPassword extends User {
    password: string;
}