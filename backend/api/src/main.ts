import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';
import { ValidationPipe } from '@nestjs/common';
import helmet from 'helmet';
import cookieParser from 'cookie-parser';
import { createSwagger } from './swagger';
import { Logger } from 'pino';
import pino from 'pino';

async function bootstrap() {
  const logger: Logger = pino({ level: process.env.LOG_LEVEL || 'info' });
  const app = await NestFactory.create(AppModule, { bufferLogs: true });

  app.useLogger(logger as any);
  app.use(helmet());
  app.use(cookieParser());
  app.useGlobalPipes(new ValidationPipe({ whitelist: true, transform: true }));

  app.setGlobalPrefix('api');

  createSwagger(app);

  const port = Number(process.env.PORT || 3000);
  await app.listen(port);
  logger.info({ msg: 'API started', port });
}
bootstrap().catch((err) => {
  // eslint-disable-next-line no-console
  console.error('Failed to bootstrap', err);
  process.exit(1);
});
