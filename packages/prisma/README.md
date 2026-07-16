# Prisma package for INDIXA

This package contains the canonical Prisma schema for the INDIXA platform.

Usage:

- Set DATABASE_URL in your environment (see .env.example at repo root)
- Run `pnpm --filter @indixa/prisma run generate` to generate the Prisma client
- Run `pnpm --filter @indixa/prisma run migrate:dev` to create a dev migration
