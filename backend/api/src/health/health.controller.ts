import { Controller, Get } from '@nestjs/common';

@Controller('health')
export class HealthController {
  @Get('live')
  live() {
    return { status: 'ok', uptime: process.uptime() };
  }

  @Get('ready')
  ready() {
    // readiness checks can be expanded to DB/Redis checks
    return { status: 'ready' };
  }
}
