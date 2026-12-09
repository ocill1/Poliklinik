# Sistem Antrian Poliklinik Udinus

Monorepo prototipe dengan API NestJS (`apps/api`), web React + Vite + Tailwind (`apps/web`), dan PostgreSQL.

## Menjalankan Tahap 0

Persyaratan: Node.js 20.19+ dan Docker dengan Docker Compose.

1. Salin `.env.example` menjadi `.env`. Ganti `JWT_SECRET` sebelum menambahkan autentikasi atau memakai lingkungan bersama.
2. Jalankan `npm install`.
3. Jalankan `npm run dev`. Perintah ini menyalakan PostgreSQL dan menunggu health check, lalu menjalankan API dan web.
4. Buka URL web yang ditampilkan Vite (default `http://localhost:5173`). API tersedia di `http://localhost:3000/api/health`.
5. Pastikan pemeriksaan health API menghasilkan `{"status":"ok","database":"connected"}`.

`npm run build` menjalankan build TypeScript API dan build produksi web. Perintah `npm run db:down` menghentikan PostgreSQL; data lokal disimpan dalam volume Docker `postgres_data`.
