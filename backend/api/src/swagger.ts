import { INestApplication } from '@nestjs/common';
import { SwaggerModule, DocumentBuilder } from '@nestjs/swagger';

export function createSwagger(app: INestApplication) {
  const config = new DocumentBuilder()
    .setTitle('INDIXA API')
    .setDescription('Shared backend API for INDIXA platform')
    .setVersion('1.0')
    .addBearerAuth()
    .build();

  const document = SwaggerModule.createDocument(app, config);
  SwaggerModule.setup('api/docs', app, document);
}
