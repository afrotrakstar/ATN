import { Controller, Get } from '@nestjs/common';

@Controller('chat')
export class ChatController {
  @Get('rooms')
  listRooms() {
    return [{ id: 'general', name: 'General' }];
  }
}
