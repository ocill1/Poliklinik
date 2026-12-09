# Instruksi Proyek

Proyek: prototipe Sistem Antrian Poliklinik Udinus (Poli Umum dan Poli Gigi) dengan chatbot informasi layanan.

Stack: TypeScript, React + Vite + Tailwind (apps/web), NestJS + Prisma + PostgreSQL (apps/api), Socket.IO, JWT.

Sumber kebenaran untuk model data, status antrian, API, layar, dan chatbot adalah docs/SPEC.md. Baca file itu sebelum mengerjakan apa pun.

Aturan kerja:
- Kerjakan hanya tahap yang disebutkan. Jangan menambah fitur di luar spesifikasi.
- Semua teks antarmuka berbahasa Indonesia. Zona waktu Asia/Jakarta.
- Aturan bisnis (tenggang, prioritas, satu antrian aktif per poli) ditegakkan di backend, bukan hanya di UI.
- Pasien tidak boleh bisa mengubah prioritas, status, atau data pasien lain lewat API.
- Tulis tes untuk state machine dan urutan panggilan.
- Pelajari struktur dan konvensi kode yang sudah ada di repo, lalu ikuti. Jangan menulis ulang hasil tahap sebelumnya kecuali diperlukan.
- Jangan pernah menulis nilai rahasia (JWT_SECRET, LLM_API_KEY) ke kode atau ke git; hanya baca dari .env.
- Setelah selesai, jalankan tes dan jelaskan cara memeriksa kriteria "selesai bila" pada tahap tersebut.