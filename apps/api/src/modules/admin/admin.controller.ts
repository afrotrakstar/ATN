import { Controller, Get } from '@nestjs/common';

@Controller('admin')
export class AdminController {
  @Get('reports')
  listReports() {
    return [{ id: 'report_1', status: 'open' }];
  }
}
