import { Injectable } from '@nestjs/common';

@Injectable()
export class ConfigService {
  get jwtSecret(): string {
    return process.env.JWT_SECRET || 'change-me-in-prod';
  }

  get databaseUrl(): string {
    return process.env.DATABASE_URL || 'postgresql://postgres:password@localhost:5432/indixa';
  }

  get port(): number {
    return Number(process.env.PORT || 3000);
  }
}
