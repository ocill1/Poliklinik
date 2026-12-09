-- CreateSchema
CREATE SCHEMA IF NOT EXISTS "public";

-- CreateEnum
CREATE TYPE "Role" AS ENUM ('PASIEN', 'PETUGAS', 'PERAWAT', 'DOKTER', 'ADMIN');

-- CreateEnum
CREATE TYPE "KodePoli" AS ENUM ('UMUM', 'GIGI');

-- CreateEnum
CREATE TYPE "StatusPengecualian" AS ENUM ('LIBUR', 'UBAH');

-- CreateEnum
CREATE TYPE "SumberAntrian" AS ENUM ('ONLINE', 'LANGSUNG');

-- CreateEnum
CREATE TYPE "StatusAntrian" AS ENUM ('MENUNGGU', 'DIPANGGIL', 'DILAYANI', 'SELESAI', 'TERLEWAT', 'DIBATALKAN');

-- CreateEnum
CREATE TYPE "PrioritasAntrian" AS ENUM ('REGULER', 'PRIORITAS', 'DARURAT');

-- CreateEnum
CREATE TYPE "KategoriPrioritas" AS ENUM ('HAMIL', 'DISABILITAS', 'LANSIA', 'LAINNYA');

-- CreateTable
CREATE TABLE "User" (
    "id" SERIAL NOT NULL,
    "nim" VARCHAR(30),
    "nama" VARCHAR(120) NOT NULL,
    "role" "Role" NOT NULL,
    "passwordHash" VARCHAR(255) NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Poli" (
    "id" SERIAL NOT NULL,
    "kode" "KodePoli" NOT NULL,
    "nama" VARCHAR(100) NOT NULL,
    "prefix" CHAR(1) NOT NULL,
    "durasiRataRataMenit" INTEGER NOT NULL,

    CONSTRAINT "Poli_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Dokter" (
    "id" SERIAL NOT NULL,
    "nama" VARCHAR(120) NOT NULL,
    "poliId" INTEGER NOT NULL,

    CONSTRAINT "Dokter_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "JadwalDokter" (
    "id" SERIAL NOT NULL,
    "dokterId" INTEGER NOT NULL,
    "hari" INTEGER NOT NULL,
    "jamMulai" VARCHAR(5) NOT NULL,
    "jamSelesai" VARCHAR(5) NOT NULL,
    "kuota" INTEGER NOT NULL,
    "aktif" BOOLEAN NOT NULL DEFAULT true,

    CONSTRAINT "JadwalDokter_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "JadwalPengecualian" (
    "id" SERIAL NOT NULL,
    "dokterId" INTEGER NOT NULL,
    "tanggal" DATE NOT NULL,
    "status" "StatusPengecualian" NOT NULL,
    "jamMulai" VARCHAR(5),
    "jamSelesai" VARCHAR(5),
    "alasan" VARCHAR(255),

    CONSTRAINT "JadwalPengecualian_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PoliHarian" (
    "id" SERIAL NOT NULL,
    "poliId" INTEGER NOT NULL,
    "tanggal" DATE NOT NULL,
    "nomorTerakhir" INTEGER NOT NULL DEFAULT 0,
    "regulerSejakPrioritas" INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT "PoliHarian_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Antrian" (
    "id" SERIAL NOT NULL,
    "tanggal" DATE NOT NULL,
    "poliId" INTEGER NOT NULL,
    "nomor" INTEGER NOT NULL,
    "kodeNomor" VARCHAR(10) NOT NULL,
    "pasienId" INTEGER,
    "namaPasien" VARCHAR(120) NOT NULL,
    "sumber" "SumberAntrian" NOT NULL,
    "status" "StatusAntrian" NOT NULL DEFAULT 'MENUNGGU',
    "prioritas" "PrioritasAntrian" NOT NULL DEFAULT 'REGULER',
    "kategoriPrioritas" "KategoriPrioritas",
    "ditandaiOleh" INTEGER,
    "jumlahPanggilan" INTEGER NOT NULL DEFAULT 0,
    "dipanggilPada" TIMESTAMPTZ(3),
    "selesaiPada" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Antrian_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ArtikelPengetahuan" (
    "id" SERIAL NOT NULL,
    "kategori" VARCHAR(80) NOT NULL,
    "judul" VARCHAR(180) NOT NULL,
    "isi" TEXT NOT NULL,
    "aktif" BOOLEAN NOT NULL DEFAULT true,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL,

    CONSTRAINT "ArtikelPengetahuan_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LogChatbot" (
    "id" SERIAL NOT NULL,
    "pasienId" INTEGER,
    "pertanyaan" VARCHAR(500) NOT NULL,
    "jawaban" TEXT NOT NULL,
    "terjawab" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "LogChatbot_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_nim_key" ON "User"("nim");

-- CreateIndex
CREATE INDEX "User_role_idx" ON "User"("role");

-- CreateIndex
CREATE UNIQUE INDEX "Poli_kode_key" ON "Poli"("kode");

-- CreateIndex
CREATE UNIQUE INDEX "Poli_prefix_key" ON "Poli"("prefix");

-- CreateIndex
CREATE INDEX "Dokter_poliId_nama_idx" ON "Dokter"("poliId", "nama");

-- CreateIndex
CREATE INDEX "JadwalDokter_hari_aktif_idx" ON "JadwalDokter"("hari", "aktif");

-- CreateIndex
CREATE UNIQUE INDEX "JadwalDokter_dokterId_hari_key" ON "JadwalDokter"("dokterId", "hari");

-- CreateIndex
CREATE INDEX "JadwalPengecualian_tanggal_idx" ON "JadwalPengecualian"("tanggal");

-- CreateIndex
CREATE UNIQUE INDEX "JadwalPengecualian_dokterId_tanggal_key" ON "JadwalPengecualian"("dokterId", "tanggal");

-- CreateIndex
CREATE UNIQUE INDEX "PoliHarian_poliId_tanggal_key" ON "PoliHarian"("poliId", "tanggal");

-- CreateIndex
CREATE INDEX "Antrian_poliId_tanggal_status_nomor_idx" ON "Antrian"("poliId", "tanggal", "status", "nomor");

-- CreateIndex
CREATE INDEX "Antrian_pasienId_tanggal_status_idx" ON "Antrian"("pasienId", "tanggal", "status");

-- CreateIndex
CREATE UNIQUE INDEX "Antrian_poliId_tanggal_nomor_key" ON "Antrian"("poliId", "tanggal", "nomor");

-- CreateIndex
CREATE UNIQUE INDEX "Antrian_poliId_tanggal_kodeNomor_key" ON "Antrian"("poliId", "tanggal", "kodeNomor");

-- CreateIndex
CREATE INDEX "ArtikelPengetahuan_aktif_kategori_idx" ON "ArtikelPengetahuan"("aktif", "kategori");

-- CreateIndex
CREATE INDEX "LogChatbot_terjawab_createdAt_idx" ON "LogChatbot"("terjawab", "createdAt");

-- AddForeignKey
ALTER TABLE "Dokter" ADD CONSTRAINT "Dokter_poliId_fkey" FOREIGN KEY ("poliId") REFERENCES "Poli"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "JadwalDokter" ADD CONSTRAINT "JadwalDokter_dokterId_fkey" FOREIGN KEY ("dokterId") REFERENCES "Dokter"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "JadwalPengecualian" ADD CONSTRAINT "JadwalPengecualian_dokterId_fkey" FOREIGN KEY ("dokterId") REFERENCES "Dokter"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PoliHarian" ADD CONSTRAINT "PoliHarian_poliId_fkey" FOREIGN KEY ("poliId") REFERENCES "Poli"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Antrian" ADD CONSTRAINT "Antrian_poliId_fkey" FOREIGN KEY ("poliId") REFERENCES "Poli"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Antrian" ADD CONSTRAINT "Antrian_pasienId_fkey" FOREIGN KEY ("pasienId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Antrian" ADD CONSTRAINT "Antrian_ditandaiOleh_fkey" FOREIGN KEY ("ditandaiOleh") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "LogChatbot" ADD CONSTRAINT "LogChatbot_pasienId_fkey" FOREIGN KEY ("pasienId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- Enforce one active queue per patient, clinic, and date at the database level.
CREATE UNIQUE INDEX "Antrian_satu_aktif_per_pasien_poli_tanggal_key"
ON "Antrian"("pasienId", "poliId", "tanggal")
WHERE "pasienId" IS NOT NULL AND "status" IN ('MENUNGGU', 'DIPANGGIL', 'DILAYANI');
