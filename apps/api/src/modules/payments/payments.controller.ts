import { Body, Controller, Param, Post } from '@nestjs/common';

@Controller('payments')
export class PaymentsController {
  @Post('webhooks/:provider')
  handleWebhook(@Param('provider') provider: string, @Body() body: unknown) {
    return { provider, received: true };
  }
}
