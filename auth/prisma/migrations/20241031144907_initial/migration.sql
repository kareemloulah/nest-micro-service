-- CreateEnum
CREATE TYPE "Role" AS ENUM ('ADMIN', 'USER');

-- CreateTable
CREATE TABLE "users" (
    "id" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "password" TEXT,
    "first_name" TEXT,
    "last_name" TEXT,
    "avatar" TEXT,
    "is_verified" BOOLEAN NOT NULL DEFAULT false,
    "phone_number" TEXT,
    "role" "Role" NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "deleted_at" TIMESTAMP(3),

    CONSTRAINT "users_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "users_email_key" ON "users"("email");

INSERT INTO "users" (
    id, email, password, first_name, last_name, avatar, is_verified, phone_number, role, created_at, updated_at, deleted_at
)
VALUES
(
    '11111111-1111-1111-1111-111111111111',
    'admin@example.com',
    '$2b$12$pZehYkLoQdp3iyd4.DHwi.u0D09zgAkEf0KLzg35v/by/4ewsWoVq',  -- "Admin123!"
    'Admin',
    'User',
    'admin_avatar.png',
    true,
    '+10000000001',
    'ADMIN',
    NOW(),
    NOW(),
    NULL
);
