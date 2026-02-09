import { Module } from '@nestjs/common';
import { AuthModule } from './modules/auth/auth.module';
import { MembershipModule } from './modules/membership/membership.module';
import { CommunityModule } from './modules/community/community.module';
import { CommerceModule } from './modules/commerce/commerce.module';
import { AdminModule } from './modules/admin/admin.module';
import { MediaModule } from './modules/media/media.module';
import { ChatModule } from './modules/chat/chat.module';
import { PaymentsModule } from './modules/payments/payments.module';

@Module({
  imports: [
    AuthModule,
    MembershipModule,
    CommunityModule,
    CommerceModule,
    AdminModule,
    MediaModule,
    ChatModule,
    PaymentsModule,
  ],
})
export class AppModule {}
