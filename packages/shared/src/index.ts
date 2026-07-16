export type ID = string;

export interface UserSummary {
  id: ID;
  email: string;
  name?: string;
  isActive: boolean;
}

export enum RoleName {
  SUPER_ADMIN = 'SUPER_ADMIN',
  OWNER = 'OWNER',
  ADMIN = 'ADMIN',
  OPERATIONS = 'OPERATIONS',
  FINANCE = 'FINANCE',
  SUPPORT = 'SUPPORT',
  KYC_TEAM = 'KYC_TEAM',
  MARKETING = 'MARKETING',
  AI_MANAGER = 'AI_MANAGER',
  CUSTOM = 'CUSTOM',
}

export type PermissionKey =
  | 'users.read'
  | 'users.create'
  | 'users.update'
  | 'users.delete'
  | 'partners.read'
  | 'partners.update'
  | 'orders.read'
  | 'orders.update'
  | 'orders.assign'
  | 'payments.read'
  | 'payments.settle'
  | 'reports.view'
  | 'reports.export'
  | string;

export interface JwtToken {
  accessToken: string;
}
