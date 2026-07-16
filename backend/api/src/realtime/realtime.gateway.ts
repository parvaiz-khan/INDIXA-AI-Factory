import { WebSocketGateway, WebSocketServer, SubscribeMessage, MessageBody, ConnectedSocket, OnGatewayInit, OnGatewayConnection, OnGatewayDisconnect } from '@nestjs/websockets';
import { Server, Socket } from 'socket.io';
import pino from 'pino';

@WebSocketGateway({ namespace: '/realtime', cors: { origin: '*' } })
export class RealtimeGateway implements OnGatewayInit, OnGatewayConnection, OnGatewayDisconnect {
  @WebSocketServer()
  server: Server;

  private readonly logger = pino({ level: process.env.LOG_LEVEL || 'info' });

  afterInit() {
    this.logger.info('Realtime gateway initialized');
  }

  handleConnection(client: Socket) {
    this.logger.info({ client: client.id, msg: 'Client connected' });
  }

  handleDisconnect(client: Socket) {
    this.logger.info({ client: client.id, msg: 'Client disconnected' });
  }

  @SubscribeMessage('ping')
  handlePing(@MessageBody() data: any, @ConnectedSocket() client: Socket) {
    client.emit('pong', { ts: Date.now(), data });
  }
}
