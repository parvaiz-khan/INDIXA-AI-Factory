import { Injectable } from '@nestjs/common';
import { PassportStrategy } from '@nestjs/passport';
import { Strategy, ExtractJwt } from 'passport-jwt';
import { ConfigService } from '../config/config.service';
import { PrismaService } from '../prisma/prisma.service';

@Injectable()
export class JwtStrategy extends PassportStrategy(Strategy) {
  constructor(private readonly config: ConfigService, private readonly prisma: PrismaService) {
    super({
      jwtFromRequest: ExtractJwt.fromAuthHeaderAsBearerToken(),
      ignoreExpiration: false,
      secretOrKey: config.jwtSecret,
    });
  }

  async validate(payload: any) {
    const user = await this.prisma.user.findUnique({ where: { id: payload.sub }, include: { roles: { include: { role: { include: { rolePermissions: { include: { permission: true } } } } } } } });
    if (!user) return null;
    // flatten permissions
    const permissions = new Set<string>();
    user.roles?.forEach((ur: any) => {
      ur.role?.rolePermissions?.forEach((rp: any) => {
        if (rp.permission?.key) permissions.add(rp.permission.key);
      });
    });
    return { id: user.id, email: user.email, permissions: Array.from(permissions) };
  }
}
