<div align="center">
  <img src="docs/logo.png" alt="Logo SIPHP-PENI Kabupaten Subang" width="88" height="88" />

  <h1>SIPHP-PENI Kabupaten Subang</h1>

  <p><strong>Sistem Informasi dan Pemantauan Harga Pokok — Bidang Perdagangan DKUPP Subang</strong></p>

  <p>
    Portal informasi dan pemantauan harga kebutuhan pokok masyarakat berbasis web
    (<strong>Python 3.12 + Django + PostgreSQL / SQLite</strong>) dengan peta sebaran pasar
    interaktif, grafik tren komoditas, layanan SOP perizinan perdagangan, API JSON publik,
    serta dashboard admin multi-level untuk <strong>Admin Utama DKUPP</strong> dan
    <strong>Petugas Admin Pasar</strong>.
  </p>

  <p>
    <img src="https://img.shields.io/badge/Python-3.12-3776AB?style=flat-square&logo=python&logoColor=white" alt="Python 3.12" />
    <img src="https://img.shields.io/badge/Framework-Django-092E20?style=flat-square&logo=django&logoColor=white" alt="Django" />
    <img src="https://img.shields.io/badge/Database-PostgreSQL%20%2F%20SQLite-336791?style=flat-square&logo=postgresql&logoColor=white" alt="Database PostgreSQL / SQLite" />
    <img src="https://img.shields.io/badge/Arsitektur-RBAC%203%20Level-10B981?style=flat-square" alt="RBAC 3 Level" />
    <a href="https://www.siphp-peni.com"><img src="https://img.shields.io/badge/Live%20Portal-siphp--peni.com-046A53?style=flat-square&logo=vercel&logoColor=white" alt="siphp-peni.com" /></a>
  </p>

  <p>
    <a href="#ringkasan-sistem">Ringkasan</a> &bull;
    <a href="#tampilan-aplikasi">Tampilan Aplikasi</a> &bull;
    <a href="#peran--fitur-utama">Fitur Utama</a> &bull;
    <a href="#matriks-hak-akses-rbac">Matriks Hak Akses</a> &bull;
    <a href="#endpoint-api--layanan-data">API &amp; CSV</a> &bull;
    <a href="#struktur-proyek">Struktur Proyek</a> &bull;
    <a href="#instalasi--menjalankan-aplikasi">Instalasi</a>
  </p>
</div>

<p align="center">
  <img src="docs/screenshots/01-beranda-desktop.webp" alt="Tampilan Utama Portal SIPHP-PENI Kabupaten Subang" width="100%" />
  <br />
  <sub><em>Tampilan Portal Publik SIPHP-PENI (<a href="https://www.siphp-peni.com">siphp-peni.com</a>) — Ringkasan harga harian, peta sebaran pasar Kabupaten Subang, dan tabel komoditas terkini</em></sub>
</p>

---

## Ringkasan Sistem

**SIPHP-PENI** (*Sistem Informasi dan Pemantauan Harga Pokok*) merupakan portal resmi **Bidang Perdagangan — Dinas Koperasi, UKM, Perindustrian, dan Perdagangan (DKUPP) Kabupaten Subang** (dikembangkan bersama mitra akademik **Universitas Mandiri** dan **Universitas Subang**) untuk menghadirkan keterbukaan informasi harga pangan pokok secara real-time, akurat, dan mudah diakses oleh masyarakat.

### Nilai Tambah Utama

- **Pemantauan Lintas Pasar Kabupaten Subang**: Membandingkan harga harian komoditas pokok per pasar maupun rata-rata seluruh pasar terhadap harga hari sebelumnya (`Naik`, `Turun`, `Stabil`).
- **Visualisasi Geospasial & Tren Historis**: Memadukan peta interaktif **Leaflet.js** per titik pasar dengan grafik multi-komoditas **Chart.js** sejak awal bulan.
- **Layanan Publik & Informasi Perdagangan Terpadu**: Menyediakan kanal data komoditas ekspor & eksportir, berita ketahanan pangan, unduhan berkas SOP/formulir layanan teknis, dokumen Tupoksi Perbup, serta kotak aspirasi warga.
- **Isolasi Tugas Admin Pasar vs Admin Utama**: Petugas pasar hanya dapat menginput harga di pasar tempatnya bertugas, sementara Admin Utama DKUPP mengelola seluruh pasar, master komoditas, eksportir, berita, pesan warga, dan manajemen akun pengelola.
- **Siap Produksi di Vercel**: Terkonfigurasi dengan `WhiteNoise` (`CompressedStaticFilesStorage`), `dj-database-url` untuk PostgreSQL/Supabase, serta `vercel.json` berbasis `@vercel/python`.

---

## Tampilan Aplikasi

### Portal Publik — Desktop & Mobile

Portal publik responsif di desktop maupun perangkat seluler tanpa memerlukan autentikasi untuk membaca informasi harga pangan dan layanan dinas.

<table>
  <tr>
    <th width="66%">Tampilan Desktop (1440px)</th>
    <th width="34%">Tampilan Mobile (390px)</th>
  </tr>
  <tr>
    <td valign="top">
      <img src="docs/screenshots/01-beranda-desktop.webp" alt="Portal Beranda Desktop SIPHP-PENI" width="100%" />
    </td>
    <td valign="top">
      <img src="docs/screenshots/02-beranda-mobile.webp" alt="Portal Beranda Mobile SIPHP-PENI" width="100%" />
    </td>
  </tr>
</table>

---

### Peta Sebaran Pasar, Tabel Harga & Grafik Tren

Peta Leaflet menampilkan lokasi pasar utama di wilayah Kabupaten Subang beserta popup komparasi harga komoditas acuan, berdampingan dengan tabel perbandingan harga kemarin vs hari ini, grafik tren bulanan, dan berita terkini.

<p align="center">
  <img src="docs/screenshots/03-peta-pasar-tabel-harga.webp" alt="Peta Sebaran Pasar Subang dan Tabel Harga Harian" width="100%" />
  <br />
  <sub><em>Peta sebaran pasar Subang lengkap dengan popup status perubahan harga serta tabel harga harian dengan filter per pasar</em></sub>
</p>

<p align="center">
  <img src="docs/screenshots/04-grafik-tren-dan-berita.webp" alt="Grafik Tren Harga Chart.js dan Berita Terkini" width="100%" />
  <br />
  <sub><em>Grafik perkembangan harga komoditas sejak awal bulan, ringkasan berita pangan terkini, dan indikator komitmen layanan</em></sub>
</p>

---

### Analisis Komoditas & Komoditi Ekspor

Halaman khusus `/komoditas/` menyajikan filter multi-pasar dan multi-komoditas untuk menelusuri tren harga, sedangkan `/komoditas/ekspor/` menampilkan data perusahaan eksportir beserta volume pengiriman dan tujuan ekspor.

<table>
  <tr>
    <th width="50%">Grafik &amp; Daftar Komoditas</th>
    <th width="50%">Komoditi Ekspor &amp; Daftar Eksportir</th>
  </tr>
  <tr>
    <td valign="top">
      <img src="docs/screenshots/05-komoditas-publik.webp" alt="Halaman Grafik dan Daftar Harga Komoditas" width="100%" />
    </td>
    <td valign="top">
      <img src="docs/screenshots/06-komoditas-ekspor.webp" alt="Halaman Komoditi Ekspor dan Daftar Eksportir" width="100%" />
    </td>
  </tr>
</table>

---

### Layanan Teknis SOP, Profil DKUPP & Berita Pangan

Masyarakat dan pelaku usaha dapat mengunduh dokumen SOP perizinan perdagangan (`.docx`), melihat struktur & Perbup DKUPP Subang (`.pdf`), serta membaca berita ketahanan pangan daerah.

<table>
  <tr>
    <th width="50%">Layanan Teknis &amp; Persyaratan SOP</th>
    <th width="50%">Profil &amp; Tupoksi DKUPP Subang</th>
  </tr>
  <tr>
    <td valign="top">
      <img src="docs/screenshots/07-layanan-teknis-sop.webp" alt="Layanan Teknis dan Persyaratan SOP" width="100%" />
    </td>
    <td valign="top">
      <img src="docs/screenshots/08-profil-dkupp.webp" alt="Profil DKUPP Kabupaten Subang" width="100%" />
    </td>
  </tr>
</table>

<p align="center">
  <img src="docs/screenshots/09-berita-pangan.webp" alt="Halaman Berita dan Edukasi Pangan" width="100%" />
  <br />
  <sub><em>Indeks berita &amp; edukasi ketahanan pangan Kabupaten Subang</em></sub>
</p>

---

### Panel Pengelola & Dashboard Admin

Portal petugas menggunakan autentikasi Django dengan antarmuka dashboard gelap/terang berbasis **Tailwind CSS** dan **Alpine.js** untuk memantau kepatuhan input harian setiap pasar serta memperbarui harga komoditas secara massal maupun via CSV.

<p align="center">
  <img src="docs/screenshots/10-login-pengelola.webp" alt="Halaman Login Portal Pengelola SIPHP-PENI" width="100%" />
  <br />
  <sub><em>Portal masuk khusus Petugas Admin Pasar dan Admin Utama DKUPP Subang</em></sub>
</p>

<table>
  <tr>
    <th width="50%">Overview Dashboard Admin</th>
    <th width="50%">Kelola Harga Pangan Harian</th>
  </tr>
  <tr>
    <td valign="top">
      <img src="docs/screenshots/11-admin-overview.webp" alt="Overview Dashboard Admin SIPHP-PENI" width="100%" />
    </td>
    <td valign="top">
      <img src="docs/screenshots/12-admin-kelola-harga.webp" alt="Halaman Kelola Harga Pangan Admin" width="100%" />
    </td>
  </tr>
</table>

---

## Peran & Fitur Utama

### 1. Publik / Masyarakat (`/`, `/komoditas/`, `/layanan-teknis/`, `/profil/`, `/berita/`, `/kontak/`)

- **Dashboard Harga Pokok Harian**: Rata-rata harga harian seluruh komoditas, jumlah komoditas mengalami kenaikan/penurunan terhadap kemarin, serta tanggal pembaruan data terakhir.
- **Filter Pasar & Grafik Interaktif**: Filter tabel dan grafik tren harga per pasar tertentu maupun rata-rata seluruh pasar.
- **Peta Sebaran Pasar (Leaflet)**: Titik koordinat pasar Kabupaten Subang dengan informasi harga komoditas acuan di setiap marker.
- **Direktori Komoditi Ekspor**: Tabel profil eksportir, jenis komoditas, volume pengiriman, dan negara tujuan ekspor.
- **Layanan Teknis & Unduh SOP**: Daftar persyaratan berkas serta unduhan file `.docx` untuk **SOP Rekomendasi STPW**, **SOP Rekomendasi TDG**, **SOP & Formulir BBM Subsidi**, dan **SOP Rekomendasi BBG Agen**.
- **Profil Dinas & Perbup PDF**: Informasi kedudukan dinas, struktur organisasi, tugas pokok bidang, dasar hukum, program bidang perdagangan, serta unduhan salinan **Perbup No. 14 Tahun 2022**.
- **Kontak & Aspirasi Warga**: Formulir kirim pesan publik langsung ke kotak masuk Admin Utama (`PesanKontak`).

### 2. Petugas Admin Pasar (`/dashboard/`, `/dashboard/harga/`)

- Akun staf dengan relasi `ProfilAdmin.pasar` terikat ke **1 pasar spesifik** (dikelola melalui `accounts/models.py`).
- Melihat ringkasan status kelengkapan input seluruh pasar di `/dashboard/`.
- Memasukkan dan memperbarui harga pangan harian **hanya pada pasar yang ditugaskan** (mencegah penimpaan data pasar lain; `user_pasar` dipaksa di sisi backend pada `harga/views.py`).
- Ekspor & impor rekap harga format **CSV** serta fitur ubah password akun (`/ubah-password/`).

### 3. Admin Utama DKUPP (`/dashboard/*`)

- Superuser / akun pengelola tanpa keterikatan pasar tunggal (`profil_admin.pasar` kosong).
- Memilih, menambah, maupun menghapus pasar pemantauan (`Pasar`) langsung dari modul kelola harga.
- **Master Komoditas** (`/dashboard/komoditas/`): CRUD nama, kategori (misal *Komoditi Ekspor*, *Bapokting*), satuan, dan keterangan.
- **Daftar Eksportir** (`/dashboard/eksportir/`): CRUD profil perusahaan eksportir, komoditas, volume, satuan, dan tujuan ekspor.
- **Kelola Berita** (`/dashboard/berita/`): Publikasi, sunting, dan unggah gambar berita pangan atau tautan sumber eksternal.
- **Pesan Warga** (`/dashboard/kontak/`): Membaca dan menghapus pesan pengaduan/masukan dari form kontak publik.
- **Kelola Admin & User** (`/dashboard/users/`): Manajemen daftar akun petugas pasar dan administrator sistem (khusus `is_superuser`).

---

## Matriks Hak Akses (RBAC)

| Modul / Fitur | Publik (Tanpa Login) | Petugas Admin Pasar | Admin Utama / Superuser |
| :--- | :---: | :---: | :---: |
| Beranda, Peta Pasar, Grafik & Berita | Baca | Baca | Baca |
| Komoditas, Ekspor, Layanan SOP & Profil | Baca + Unduh | Baca + Unduh | Baca + Unduh |
| Kirim Pesan Kontak Warga (`/kontak/`) | Kirim | Kirim | Kirim & Kelola |
| Endpoint JSON Publik (`/api/*`) | Baca | Baca | Baca |
| Dashboard Overview (`/dashboard/`) | Ditolak | Lihat | Lihat |
| Input / Edit Harga & Export-Import CSV | Ditolak | Khusus Pasar Sendiri | Semua Pasar |
| Tambah / Hapus Pasar & Master Komoditas | Ditolak | Ditolak | Penuh |
| Kelola Eksportir, Berita & Pesan Warga | Ditolak | Ditolak | Penuh |
| Kelola Admin & User (`/dashboard/users/`) | Ditolak | Ditolak | Khusus Superuser |

---

## Endpoint API & Layanan Data

Aplikasi menyediakan tiga endpoint REST JSON baca-publik serta utilitas pertukaran data CSV di panel admin:

| Endpoint / Rute | Metode | Akses | Deskripsi |
| :--- | :---: | :---: | :--- |
| `/api/harga/` | `GET` | Publik | Daftar hingga 100 entri harga komoditas terbaru; mendukung query parameter `pasar_id` dan `tanggal` (`YYYY-MM-DD`). |
| `/api/komoditas/` | `GET` | Publik | Daftar seluruh master komoditas lengkap dengan `id`, `nama`, `kategori`, `satuan`, dan `keterangan`. |
| `/api/berita/` | `GET` | Publik | Daftar 20 berita pangan terbaru lengkap dengan judul, ringkasan, `url_sumber`, dan path gambar. |
| `/dashboard/harga/export/` | `GET` | Staf / Admin | Mengunduh file `.csv` UTF-8 BOM berisi rekap harga pasar aktif pada tanggal terpilih untuk dibuka langsung di Excel. |
| `/dashboard/harga/import/` | `POST` | Staf / Admin | Memperbarui harga komoditas secara massal dari unggahan file `.csv` hasil ekspor/template. |

---

## Arsitektur & Teknologi

| Komponen | Teknologi / Implementasi |
| :--- | :--- |
| **Backend & ORM** | Python 3.12, Django (`accounts`, `berita`, `core`, `harga`, `komoditas`) |
| **Frontend UI** | Django Templates, Tailwind CSS (CDN), Alpine.js 3, Plus Jakarta Sans |
| **Visualisasi Data** | Chart.js (grafik garis tren harga multi-komoditas) & Leaflet.js (peta interaktif Subang) |
| **Basis Data** | PostgreSQL (via `DATABASE_URL` + `dj-database-url` & `psycopg2-binary`) atau SQLite lokal (`db.sqlite3`) |
| **Static Assets & Media** | WhiteNoise (`whitenoise.storage.CompressedStaticFilesStorage`) & Pillow |
| **Deployment Produksi** | Vercel Python Runtime (`config/wsgi.py`, `@vercel/python`) pada domain `siphp-peni.com` |

---

## Struktur Proyek

```text
siphp-main/
├── config/                     # Konfigurasi inti Django (settings, urls, wsgi, asgi)
├── accounts/                   # Autentikasi, register/ubah password, model Pasar & ProfilAdmin
├── harga/                      # Beranda, dashboard admin, kelola harga, CSV export/import, /api/harga/
├── komoditas/                  # Master komoditas, komoditi ekspor & eksportir, /api/komoditas/
├── berita/                     # Portal berita pangan, detail berita, CRUD admin, /api/berita/
├── core/                       # Layanan teknis SOP, profil & Tupoksi dinas, kontak & kelola pesan
├── templates/                  # Template modular Django (base, navbar, footer, dashboard, admin_dashboard, auth_custom)
├── static/                     # Aset statis: doc/*.docx (SOP & formulir), pdf/ (Perbup), image/ & img/
├── staticfiles/                # Hasil collectstatic yang dilayani WhiteNoise di produksi
├── docs/                       # Aset dokumentasi (logo.png & screenshots/*.webp)
├── manage.py                   # Entry point CLI manajemen Django
├── requirements.txt            # Daftar dependensi Python
├── vercel.json                 # Konfigurasi build & routing WSGI untuk Vercel
├── .env.example                # Template variabel lingkungan (.env)
├── db.sqlite3                  # Basis data SQLite bawaan pengembangan lokal
├── dummy_data.py               # Skrip pengisi data harga contoh harian
└── tambah_pasar.py             # Skrip utilitas penambahan daftar pasar
```

---

## Instalasi & Menjalankan Aplikasi

### 1. Prasyarat

- **Python 3.10+** (rekomendasi **Python 3.12** sesuai `vercel.json`)
- **pip** / `venv`
- Opsional: **PostgreSQL / Supabase** apabila ingin menggunakan basis data cloud via `DATABASE_URL`

### 2. Pengaturan Lokal

1. **Kloning repositori & buat virtual environment**
   ```bash
   git clone https://github.com/doaibu0000000/siphp-main.git
   cd siphp-main
   python -m venv .venv
   # Windows PowerShell:
   .venv\Scripts\Activate.ps1
   # macOS / Linux:
   # source .venv/bin/activate
   ```

2. **Pasang dependensi Python**
   ```bash
   pip install -r requirements.txt
   ```

3. **Salin dan sesuaikan file konfigurasi `.env`**
   ```bash
   cp .env.example .env
   ```
   Isi `SECRET_KEY`, `DEBUG=True`, dan `ALLOWED_HOSTS=127.0.0.1,localhost`. Untuk basis data lokal, Django otomatis memakai `db.sqlite3` apabila `DATABASE_URL` tidak diatur.

4. **Jalankan migrasi & buat akun Admin Utama (jika menggunakan DB kosong)**
   ```bash
   python manage.py migrate
   python manage.py createsuperuser
   ```

5. **Kumpulkan file statis & jalankan server pengembangan**
   ```bash
   python manage.py collectstatic --noinput
   python manage.py runserver
   ```
   Akses portal publik di `http://127.0.0.1:8000/` dan panel admin di `http://127.0.0.1:8000/login/`.

### 3. Deployment ke Vercel

Proyek sudah menyertakan [`vercel.json`](vercel.json) dengan runtime `@vercel/python` (`config/wsgi.py`). Atur variabel lingkungan di Dashboard Vercel:

| Variabel | Contoh Nilai | Keterangan |
| :--- | :--- | :--- |
| `SECRET_KEY` | String acak kuat Django | Wajib diisi pada mode produksi |
| `DEBUG` | `False` | Nonaktifkan debug di server publik |
| `ALLOWED_HOSTS` | `.vercel.app,siphp-peni.com,www.siphp-peni.com` | Host domain produksi yang diizinkan |
| `DATABASE_URL` | `postgresql://user:pass@host:5432/db` | Koneksi PostgreSQL/Supabase produksi |
| `CSRF_TRUSTED_ORIGINS` | `https://siphp-peni.com,https://www.siphp-peni.com` | Origin HTTPS tepercaya untuk form & CSRF |

---

<p align="center">
  <sub><strong>SIPHP-PENI Kabupaten Subang</strong> &mdash; Bidang Perdagangan, Dinas Koperasi, UKM, Perindustrian, dan Perdagangan (DKUPP) Kabupaten Subang</sub>
</p>
