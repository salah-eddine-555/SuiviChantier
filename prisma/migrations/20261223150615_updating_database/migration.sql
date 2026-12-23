/*
  Warnings:

  - The values [CHEF_CHANITER] on the enum `Role` will be removed. If these variants are still used in the database, this will fail.

*/
-- CreateEnum
CREATE TYPE "StatutChantier" AS ENUM ('PLANIFIE', 'EN_COURS', 'SUSPENDU', 'TERMINE');

-- CreateEnum
CREATE TYPE "Gravite" AS ENUM ('FAIBLE', 'MOYENNE', 'CRITIQUE');

-- CreateEnum
CREATE TYPE "StatutNonConformite" AS ENUM ('OUVERTE', 'EN_CORRECTION', 'CLOTUREE');

-- AlterEnum
BEGIN;
CREATE TYPE "Role_new" AS ENUM ('ADMIN', 'CONDUCTEUR', 'CHEF_CHANTIER');
ALTER TABLE "public"."User" ALTER COLUMN "role" DROP DEFAULT;
ALTER TABLE "User" ALTER COLUMN "role" TYPE "Role_new" USING ("role"::text::"Role_new");
ALTER TYPE "Role" RENAME TO "Role_old";
ALTER TYPE "Role_new" RENAME TO "Role";
DROP TYPE "public"."Role_old";
ALTER TABLE "User" ALTER COLUMN "role" SET DEFAULT 'CHEF_CHANTIER';
COMMIT;

-- AlterTable
ALTER TABLE "User" ALTER COLUMN "role" SET DEFAULT 'CHEF_CHANTIER';

-- CreateTable
CREATE TABLE "Chantier" (
    "id" TEXT NOT NULL,
    "nom" TEXT NOT NULL,
    "description" TEXT,
    "ville" TEXT NOT NULL,
    "adresse" TEXT NOT NULL,
    "dateDebut" TIMESTAMP(3) NOT NULL,
    "dateFinPrevue" TIMESTAMP(3) NOT NULL,
    "dateFinReelle" TIMESTAMP(3),
    "statut" "StatutChantier" NOT NULL DEFAULT 'PLANIFIE',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT,

    CONSTRAINT "Chantier_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LotTechnique" (
    "id" TEXT NOT NULL,
    "nom" TEXT NOT NULL,
    "description" TEXT,
    "budgetPrevu" DECIMAL(12,2) NOT NULL,
    "avancement" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "chantierId" TEXT NOT NULL,

    CONSTRAINT "LotTechnique_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AffectationChantier" (
    "id" TEXT NOT NULL,
    "dateAffectation" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "dateFin" TIMESTAMP(3),
    "userId" TEXT NOT NULL,
    "chantierId" TEXT NOT NULL,

    CONSTRAINT "AffectationChantier_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RapportJournalier" (
    "id" TEXT NOT NULL,
    "date" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "meteo" TEXT NOT NULL,
    "effectifPresent" INTEGER NOT NULL,
    "avancementConstate" DOUBLE PRECISION NOT NULL,
    "commentaire" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "chantierId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,

    CONSTRAINT "RapportJournalier_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "NonConformite" (
    "id" TEXT NOT NULL,
    "titre" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "gravite" "Gravite" NOT NULL,
    "statut" "StatutNonConformite" NOT NULL DEFAULT 'OUVERTE',
    "commentaireCloture" TEXT,
    "dateDeclaration" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "dateCloture" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "chantierId" TEXT NOT NULL,
    "declareParId" TEXT NOT NULL,
    "clotureParId" TEXT,

    CONSTRAINT "NonConformite_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "LotTechnique_chantierId_idx" ON "LotTechnique"("chantierId");

-- CreateIndex
CREATE INDEX "AffectationChantier_userId_idx" ON "AffectationChantier"("userId");

-- CreateIndex
CREATE INDEX "AffectationChantier_chantierId_idx" ON "AffectationChantier"("chantierId");

-- CreateIndex
CREATE INDEX "RapportJournalier_chantierId_idx" ON "RapportJournalier"("chantierId");

-- CreateIndex
CREATE INDEX "RapportJournalier_userId_idx" ON "RapportJournalier"("userId");

-- CreateIndex
CREATE INDEX "RapportJournalier_date_idx" ON "RapportJournalier"("date");

-- CreateIndex
CREATE INDEX "NonConformite_chantierId_idx" ON "NonConformite"("chantierId");

-- CreateIndex
CREATE INDEX "NonConformite_declareParId_idx" ON "NonConformite"("declareParId");

-- CreateIndex
CREATE INDEX "NonConformite_clotureParId_idx" ON "NonConformite"("clotureParId");

-- CreateIndex
CREATE INDEX "NonConformite_statut_idx" ON "NonConformite"("statut");

-- AddForeignKey
ALTER TABLE "Chantier" ADD CONSTRAINT "Chantier_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "LotTechnique" ADD CONSTRAINT "LotTechnique_chantierId_fkey" FOREIGN KEY ("chantierId") REFERENCES "Chantier"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AffectationChantier" ADD CONSTRAINT "AffectationChantier_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AffectationChantier" ADD CONSTRAINT "AffectationChantier_chantierId_fkey" FOREIGN KEY ("chantierId") REFERENCES "Chantier"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RapportJournalier" ADD CONSTRAINT "RapportJournalier_chantierId_fkey" FOREIGN KEY ("chantierId") REFERENCES "Chantier"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RapportJournalier" ADD CONSTRAINT "RapportJournalier_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "NonConformite" ADD CONSTRAINT "NonConformite_chantierId_fkey" FOREIGN KEY ("chantierId") REFERENCES "Chantier"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "NonConformite" ADD CONSTRAINT "NonConformite_declareParId_fkey" FOREIGN KEY ("declareParId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "NonConformite" ADD CONSTRAINT "NonConformite_clotureParId_fkey" FOREIGN KEY ("clotureParId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;
