import { Body, Controller, Get, Post } from '@nestjs/common';

@Controller('community')
export class CommunityController {
  @Get('posts')
  listPosts() {
    return [{ id: 'post_1', body: 'Welcome to ATN' }];
  }

  @Post('posts')
  createPost(@Body() body: { body: string }) {
    return { id: 'post_new', ...body };
  }

  @Post('posts/:postId/comments')
  addComment(@Body() body: { body: string }) {
    return { id: 'comment_new', ...body };
  }
}
