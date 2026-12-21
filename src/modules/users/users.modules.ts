import {Module} from '@nestjs/ommon';
import {PrismaModule} from '../'
import {UsersService} from './users.service';
@Module({
    imports: [PrismaModule],
    providers: [UsersService],
    exports: [UsersService],
});
export class UsersModule {}