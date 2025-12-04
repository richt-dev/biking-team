🚴 Kedunglo Biking Team App (MVP)

Aplikasi mobile pelacakan aktivitas bersepeda yang didedikasikan untuk komunitas Kedunglo Biking Team. Proyek ini bertujuan untuk membangun Minimum Viable Product (MVP) yang memungkinkan anggota komunitas merekam, membagikan, dan melihat aktivitas bersepeda sesama anggota dalam satu feed terintegrasi.

🎯 Tujuan & Lingkup MVP

Fokus utama MVP ini adalah kecepatan rilis dan validasi nilai inti aplikasi. Fitur dibatasi pada hal-hal esensial yang mendefinisikan "nilai" aplikasi bagi pengguna.

Fitur Utama (Wajib)

User Authentication & Profile

Login sederhana (Google / No. HP / Email).

Profil pengguna (Nama & Foto).

Activity Tracking (Inti Aplikasi)

Start / Pause / Stop aktivitas.

Pencatatan data GPS (polyline), Jarak (distance), Durasi, dan Kecepatan (avg/max speed).

Live Map View saat bersepeda.

Activity Upload

Sinkronisasi data aktivitas ke server setelah selesai.

Penyimpanan rute dan statistik.

Community Feed

Timeline tunggal untuk seluruh anggota komunitas.

Menampilkan ringkasan aktivitas (Peta statis, jarak, waktu).

Activity Detail

Tampilan detail saat item di feed diklik (Peta rute lengkap & statistik).

Single Community Context

Semua pengguna otomatis tergabung dalam "Kedunglo Biking Team".

Catatan: Fitur sosial (Like/Comment) dan data Elevasi akan masuk ke fase pengembangan berikutnya (Fase 2).

🔧 Arsitektur Teknis

Mobile App (Frontend)

Framework: Flutter 3.x (Stable)

State Management: Riverpod / Bloc

Maps SDK: Google Maps / Mapbox

Geolocation: geolocator package

Tracking Mode: Foreground tracking (fokus MVP).

Backend Service

Language: Go (Golang) atau Node.js

Database: PostgreSQL

API Architecture: RESTful API

🧱 Data Model (Skema Database Sederhana)

1. Users

Tabel untuk menyimpan identitas pengguna.

Field

Tipe Data

Deskripsi

id

UUID/Int

Primary Key

name

String

Nama lengkap

photo_url

String

URL foto profil

created_at

Timestamp

Waktu pendaftaran

2. Activities

Tabel untuk menyimpan log aktivitas bersepeda.

Field

Tipe Data

Deskripsi

id

UUID/Int

Primary Key

user_id

Foreign Key

Relasi ke tabel users

distance

Float

Jarak tempuh (km)

duration

Int

Durasi (detik/menit)

avg_speed

Float

Kecepatan rata-rata

max_speed

Float

Kecepatan maksimum

start_time

Timestamp

Waktu mulai

end_time

Timestamp

Waktu selesai

polyline

Text/String

Encoded polyline string untuk rute

created_at

Timestamp

Waktu upload

🔌 API Endpoints

Daftar endpoint dasar yang harus tersedia:

Auth:

POST /auth/login - Autentikasi user.

Profile:

GET /profile/get - Mengambil data user.

POST /profile/update - Update foto/nama.

Activities:

POST /activities/create - Upload aktivitas baru.

GET /activities/feed - Mengambil list aktivitas komunitas (pagination).

GET /activities/{id} - Mengambil detail satu aktivitas.

🏃 Rencana Pengembangan (Sprint Plan)

Pengembangan dibagi menjadi 3 Sprint untuk mencapai target demo ke klien.

⭐ Sprint 1: Backend & Pondasi App (Est: 2-4 Hari)

Backend: Setup project, Database PostgreSQL, Route Auth & Basic Activities.

Frontend: Init Flutter project, Setup State Management, Login Screen, Home Screen (Empty state).

Goal: User bisa login dan masuk ke halaman utama.

⭐ Sprint 2: Tracking Core (Est: 4-6 Hari)

Frontend: Logika Start/Pause/Stop, Kalkulasi Jarak & Durasi, Live Map Polyline, Summary Screen.

Backend: Endpoint create activity, Logika penyimpanan Polyline.

Goal: User bisa merekam aktivitas sepeda dan data tersimpan di server.

⭐ Sprint 3: Feed & Detail (Est: 3-5 Hari)

Frontend: UI Feed Komunitas, Integrasi API Feed, Halaman Detail Aktivitas (Peta rute statis).

Backend: Optimasi endpoint feed dan detail.

Goal: MVP Selesai. User bisa melihat aktivitas teman komunitas.

🚀 Persiapan Demo (Checklist)

Sebelum disajikan ke klien, pastikan hal berikut:

[ ] Stabilitas Tracking: Aplikasi tidak crash atau berhenti merekam saat layar mati/background (basic).

[ ] Performa Feed: Scroll feed lancar meskipun memuat gambar peta.

[ ] UI/UX: Tampilan bersih, sederhana, dan navigasi intuitif.

Dibuat untuk keperluan pengembangan internal Kedunglo Biking Team App.
