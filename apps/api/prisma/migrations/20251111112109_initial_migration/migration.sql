-- CreateEnum
CREATE TYPE "public"."TokenType" AS ENUM ('PASSWORD_RECOVER');

-- CreateEnum
CREATE TYPE "public"."AccountProvider" AS ENUM ('GITHUB');

-- CreateEnum
CREATE TYPE "public"."PersonType" AS ENUM ('FISICA', 'JURIDICA');

-- CreateEnum
CREATE TYPE "public"."Gender" AS ENUM ('MASCULINO', 'FEMININO');

-- CreateEnum
CREATE TYPE "public"."Plan" AS ENUM ('BASIC', 'PROFESSIONAL');

-- CreateEnum
CREATE TYPE "public"."Role" AS ENUM ('ADMIN', 'MEMBER', 'CHECKIN');

-- CreateTable
CREATE TABLE "public"."seed_organization" (
    "id" INTEGER NOT NULL,
    "nextValOrg" INTEGER NOT NULL,

    CONSTRAINT "seed_organization_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."seed_user_login" (
    "id" INTEGER NOT NULL,
    "nextValLogin" INTEGER NOT NULL,

    CONSTRAINT "seed_user_login_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."physical_person" (
    "id" SERIAL NOT NULL,
    "name" TEXT NOT NULL,
    "email" TEXT,
    "cpf" TEXT,
    "cni" TEXT,
    "birthDate" TIMESTAMP(3),
    "gender" "public"."Gender",
    "status" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "created_by" TEXT,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "updated_by" TEXT,
    "organization_id" TEXT NOT NULL,

    CONSTRAINT "physical_person_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."address_person" (
    "id" SERIAL NOT NULL,
    "logradouro" TEXT,
    "numero" TEXT,
    "bairro" TEXT,
    "cidade" TEXT,
    "complemento" TEXT,
    "uf" TEXT,
    "cep" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "created_by" TEXT,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "updated_by" TEXT,
    "physical_person_id" INTEGER NOT NULL,

    CONSTRAINT "address_person_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."phone_person" (
    "id" SERIAL NOT NULL,
    "number" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "created_by" TEXT,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "updated_by" TEXT,
    "physical_person_id" INTEGER NOT NULL,

    CONSTRAINT "phone_person_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."phone_juridic" (
    "id" SERIAL NOT NULL,
    "number" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "created_by" TEXT,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "updated_by" TEXT,
    "juridic_person_id" INTEGER NOT NULL,

    CONSTRAINT "phone_juridic_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."juridic_person" (
    "id" SERIAL NOT NULL,
    "cnpj" TEXT NOT NULL,
    "razao_social" TEXT NOT NULL,
    "nome_fantasia" TEXT,
    "insc_estadual" TEXT,
    "site" TEXT,
    "dominio" TEXT,
    "nome_contato" TEXT,
    "data_abertura" TIMESTAMP(3),
    "status" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "created_by" TEXT,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "updated_by" TEXT,
    "organization_id" TEXT NOT NULL,

    CONSTRAINT "juridic_person_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."address_juridic" (
    "id" SERIAL NOT NULL,
    "logradouro" TEXT,
    "numero" TEXT,
    "bairro" TEXT,
    "cidade" TEXT,
    "complemento" TEXT,
    "uf" TEXT,
    "cep" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "created_by" TEXT,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "updated_by" TEXT,
    "juridicPerson_id" INTEGER NOT NULL,

    CONSTRAINT "address_juridic_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."member" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "email" TEXT,
    "cpf" TEXT,
    "cni" TEXT,
    "birthDate" TIMESTAMP(3),
    "gender" "public"."Gender",
    "status" BOOLEAN NOT NULL DEFAULT true,
    "logradouro" TEXT,
    "numero" TEXT,
    "bairro" TEXT,
    "cidade" TEXT,
    "complemento" TEXT,
    "uf" TEXT,
    "cep" TEXT,
    "hired_date" TIMESTAMP(3),
    "fired_date" TIMESTAMP(3),
    "role" "public"."Role" NOT NULL DEFAULT 'MEMBER',
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "created_by" TEXT,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "updated_by" TEXT,
    "organization_id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,

    CONSTRAINT "member_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."user" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "login" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "password_hash" TEXT NOT NULL,
    "avatar_url" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "created_by" TEXT,
    "updated_at" TIMESTAMP(3),
    "updated_by" TEXT,

    CONSTRAINT "user_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."organization" (
    "id" TEXT NOT NULL,
    "cpf_cnpj" TEXT NOT NULL,
    "nome" TEXT NOT NULL,
    "nome_fantasia" TEXT,
    "insc_estadual" TEXT,
    "site" TEXT,
    "dominio" TEXT,
    "nome_contato" TEXT,
    "data_abertura" TIMESTAMP(3),
    "status" BOOLEAN NOT NULL DEFAULT true,
    "slug" TEXT NOT NULL,
    "stripe_customer_id" TEXT,
    "avatar_url" TEXT,
    "tipo_pessoa" "public"."PersonType" NOT NULL DEFAULT 'JURIDICA',
    "user_id" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "created_by" TEXT,
    "updated_at" TIMESTAMP(3),
    "updated_by" TEXT,

    CONSTRAINT "organization_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."subscription" (
    "id" SERIAL NOT NULL,
    "status" TEXT NOT NULL,
    "plan" "public"."Plan" NOT NULL,
    "price_id" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "created_by" TEXT,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "updated_by" TEXT,
    "organization_id" TEXT NOT NULL,

    CONSTRAINT "subscription_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."token" (
    "id" TEXT NOT NULL,
    "type" "public"."TokenType" NOT NULL,
    "user_id" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "token_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "physical_person_organization_id_idx" ON "public"."physical_person"("organization_id");

-- CreateIndex
CREATE INDEX "address_person_physical_person_id_idx" ON "public"."address_person"("physical_person_id");

-- CreateIndex
CREATE INDEX "phone_person_physical_person_id_idx" ON "public"."phone_person"("physical_person_id");

-- CreateIndex
CREATE INDEX "phone_juridic_juridic_person_id_idx" ON "public"."phone_juridic"("juridic_person_id");

-- CreateIndex
CREATE UNIQUE INDEX "juridic_person_cnpj_key" ON "public"."juridic_person"("cnpj");

-- CreateIndex
CREATE INDEX "address_juridic_juridicPerson_id_idx" ON "public"."address_juridic"("juridicPerson_id");

-- CreateIndex
CREATE UNIQUE INDEX "member_organization_id_key" ON "public"."member"("organization_id");

-- CreateIndex
CREATE UNIQUE INDEX "user_login_key" ON "public"."user"("login");

-- CreateIndex
CREATE UNIQUE INDEX "user_email_key" ON "public"."user"("email");

-- CreateIndex
CREATE UNIQUE INDEX "organization_cpf_cnpj_key" ON "public"."organization"("cpf_cnpj");

-- CreateIndex
CREATE UNIQUE INDEX "organization_slug_key" ON "public"."organization"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "subscription_organization_id_key" ON "public"."subscription"("organization_id");

-- AddForeignKey
ALTER TABLE "public"."physical_person" ADD CONSTRAINT "physical_person_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "public"."organization"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."address_person" ADD CONSTRAINT "address_person_physical_person_id_fkey" FOREIGN KEY ("physical_person_id") REFERENCES "public"."physical_person"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."phone_person" ADD CONSTRAINT "phone_person_physical_person_id_fkey" FOREIGN KEY ("physical_person_id") REFERENCES "public"."physical_person"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."phone_juridic" ADD CONSTRAINT "phone_juridic_juridic_person_id_fkey" FOREIGN KEY ("juridic_person_id") REFERENCES "public"."juridic_person"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."juridic_person" ADD CONSTRAINT "juridic_person_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "public"."organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."address_juridic" ADD CONSTRAINT "address_juridic_juridicPerson_id_fkey" FOREIGN KEY ("juridicPerson_id") REFERENCES "public"."juridic_person"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."member" ADD CONSTRAINT "member_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "public"."organization"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."member" ADD CONSTRAINT "member_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."user"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."organization" ADD CONSTRAINT "organization_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."user"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."subscription" ADD CONSTRAINT "subscription_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "public"."organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."token" ADD CONSTRAINT "token_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."user"("id") ON DELETE CASCADE ON UPDATE CASCADE;
