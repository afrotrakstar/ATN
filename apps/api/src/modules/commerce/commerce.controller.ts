import { Body, Controller, Post } from '@nestjs/common';

@Controller('commerce')
export class CommerceController {
  @Post('products')
  createProduct(@Body() body: { name: string; priceCents: number }) {
    return { ...body, status: 'created' };
  }

  @Post('checkout')
  checkout(@Body() body: { productId: string }) {
    return { ...body, status: 'pending_payment' };
  }
}
