import { Injectable, CanActivate, ExecutionContext, ForbiddenException, Reflector } from '@nestjs/common';
import { PERMISSIONS_KEY } from '../decorators/permissions.decorator';

@Injectable()
export class PermissionsGuard implements CanActivate {
  constructor(private reflector: Reflector) {}

  canActivate(context: ExecutionContext): boolean {
    const required = this.reflector.get<string[]>(PERMISSIONS_KEY, context.getHandler()) || [];
    if (required.length === 0) return true;
    const req = context.switchToHttp().getRequest();
    const user = req.user;
    if (!user) return false;
    const has = required.every((p) => user.permissions?.includes(p));
    if (!has) throw new ForbiddenException('Insufficient permissions');
    return true;
  }
}
