"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const client_1 = require("@prisma/client");
const bcryptjs_1 = require("bcryptjs");
const dotenv_1 = require("dotenv");
dotenv_1.default.config({ path: '../../.env' });
const prisma = new client_1.PrismaClient();
async function main() {
    const passwordHash = await (0, bcryptjs_1.hash)('demo1234', 10);
    const umum = await prisma.poli.upsert({
        where: { kode: client_1.KodePoli.UMUM },
        update: { nama: 'Poli Umum', prefix: 'U', durasiRataRataMenit: 10 },
        create: { kode: client_1.KodePoli.UMUM, nama: 'Poli Umum', prefix: 'U', durasiRataRataMenit: 10 },
    });
    const gigi = await prisma.poli.upsert({
        where: { kode: client_1.KodePoli.GIGI },
        update: { nama: 'Poli Gigi', prefix: 'G', durasiRataRataMenit: 20 },
        create: { kode: client_1.KodePoli.GIGI, nama: 'Poli Gigi', prefix: 'G', durasiRataRataMenit: 20 },
    });
    const demoUsers = [
        { nim: '230001', nama: 'Pasien Demo Satu', role: client_1.Role.PASIEN },
        { nim: '230002', nama: 'Pasien Demo Dua', role: client_1.Role.PASIEN },
        { nim: '230003', nama: 'Pasien Demo Tiga', role: client_1.Role.PASIEN },
        { nim: 'petugas', nama: 'Petugas Demo', role: client_1.Role.PETUGAS },
        { nim: 'perawat', nama: 'Perawat Demo', role: client_1.Role.PERAWAT },
        { nim: 'admin', nama: 'Admin Demo', role: client_1.Role.ADMIN },
    ];
    for (const user of demoUsers) {
        await prisma.user.upsert({
            where: { nim: user.nim },
            update: { nama: user.nama, role: user.role, passwordHash },
            create: { ...user, passwordHash },
        });
    }
    const doctors = [
        { nama: 'dr. Andi Saputra', poliId: umum.id },
        { nama: 'dr. Rina Maharani', poliId: umum.id },
        { nama: 'drg. Budi Santoso', poliId: gigi.id },
        { nama: 'drg. Citra Puspita', poliId: gigi.id },
    ];
    for (const doctor of doctors) {
        let saved = await prisma.dokter.findFirst({ where: doctor });
        if (!saved)
            saved = await prisma.dokter.create({ data: doctor });
        for (let hari = 1; hari <= 5; hari += 1) {
            await prisma.jadwalDokter.upsert({
                where: { dokterId_hari: { dokterId: saved.id, hari } },
                update: { jamMulai: '08:00', jamSelesai: '15:00', kuota: 30, aktif: true },
                create: { dokterId: saved.id, hari, jamMulai: '08:00', jamSelesai: '15:00', kuota: 30, aktif: true },
            });
        }
    }
    const articles = [
        { kategori: 'Jam layanan', judul: 'Jam layanan poliklinik', isi: 'Jam layanan pada hari kerja diperkirakan pukul 08.00–15.00 WIB, Senin sampai Jumat. Jadwal dapat berubah; silakan konfirmasi kepada petugas.' },
        { kategori: 'Pendaftaran', judul: 'Cara daftar online', isi: 'Masuk menggunakan NIM dan kata sandi, pilih poli yang tersedia, lalu tekan Ambil Nomor. Nomor antrean berlaku untuk tanggal berjalan.' },
        { kategori: 'Pendaftaran', judul: 'Cara daftar langsung', isi: 'Pendaftaran langsung dapat dilakukan kepada petugas poliklinik dengan menyampaikan NIM atau nama. Pendaftaran mengikuti kuota yang tersedia.' },
        { kategori: 'Persyaratan', judul: 'Syarat berobat', isi: 'Siapkan identitas mahasiswa atau NIM saat mendaftar. Untuk informasi persyaratan terbaru, silakan bertanya kepada petugas poliklinik.' },
        { kategori: 'Layanan', judul: 'Layanan Poli Umum', isi: 'Poli Umum melayani konsultasi dan pemeriksaan kesehatan umum oleh tenaga medis.' },
        { kategori: 'Layanan', judul: 'Layanan Poli Gigi', isi: 'Poli Gigi melayani pemeriksaan dan konsultasi kesehatan gigi dan mulut.' },
        { kategori: 'Antrean', judul: 'Arti pasien prioritas dan darurat', isi: 'Prioritas dan darurat ditetapkan oleh petugas atau tenaga medis. Chatbot tidak dapat menetapkan prioritas. Kasus di luar kapasitas klinik diarahkan ke rujukan darurat.' },
        { kategori: 'Kontak', judul: 'Kontak poliklinik', isi: 'Untuk pertanyaan layanan dan konfirmasi jadwal, silakan hubungi petugas Poliklinik Udinus secara langsung.' },
    ];
    await prisma.artikelPengetahuan.deleteMany();
    await prisma.artikelPengetahuan.createMany({ data: articles });
    console.log('Seed selesai: 2 poli, 4 dokter, 20 jadwal, 6 akun demo, 8 artikel.');
}
main()
    .catch((error) => {
    console.error(error);
    process.exitCode = 1;
})
    .finally(async () => prisma.$disconnect());
//# sourceMappingURL=seed.js.map