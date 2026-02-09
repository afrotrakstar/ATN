import { Body, Controller, Post } from '@nestjs/common';

@Controller('media')
export class MediaController {
  @Post('uploads')
  createUpload(@Body() body: { fileName: string; contentType: string }) {
    return { uploadUrl: 'https://storage.example/upload', ...body };
  }
}
