import { Body, Controller, Post } from '@nestjs/common';

@Controller('memberships')
export class MembershipController {
  @Post('plans')
  createPlan(@Body() body: { name: string; priceCents: number }) {
    return { ...body, status: 'created' };
  }

  @Post('subscribe')
  subscribe(@Body() body: { planId: string }) {
    return { ...body, status: 'pending' };
  }
}
