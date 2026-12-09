import {
  Controller,
  Get,
  ServiceUnavailableException,
} from '@nestjs/common';
import { DatabaseService } from './database.service';

@Controller('health')
export class AppController {
  constructor(private readonly database: DatabaseService) {}

  @Get()
  async check(): Promise<{ status: 'ok'; database: 'connected' }> {
    try {
      await this.database.checkConnection();
    } catch (error) {
      throw new ServiceUnavailableException('Koneksi basis data gagal.', {
        cause: error,
      });
    }

    return { status: 'ok', database: 'connected' };
  }
}
