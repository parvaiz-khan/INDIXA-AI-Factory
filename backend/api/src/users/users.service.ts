import { Injectable, NotFoundException } from '@nestjs/common';
import { PrismaService } from '../prisma/prisma.service';
import * as argon2 from 'argon2';

@Injectable()
export class UsersService {
  constructor(private readonly prisma: PrismaService) {}

  async findAll(opts: { page: number }) {
    const take = 25;
    const skip = (opts.page - 1) * take;
    const [items, count] = await Promise.all([
      this.prisma.user.findMany({ skip, take }),
      this.prisma.user.count(),
    ]);
    return { items, count };
  }

  async create(dto: any) {
    const passwordHash = await argon2.hash(dto.password);
    return this.prisma.user.create({ data: { email: dto.email, passwordHash } });
  }

  async findOne(id: string) {
    const user = await this.prisma.user.findUnique({ where: { id } });
    if (!user) throw new NotFoundException('User not found');
    return user;
  }

  async update(id: string, dto: any) {
    await this.findOne(id);
    const data: any = { ...dto };
    if (dto.password) data.passwordHash = await argon2.hash(dto.password);
    delete data.password;
    return this.prisma.user.update({ where: { id }, data });
  }
}
