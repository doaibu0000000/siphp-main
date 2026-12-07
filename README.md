<div align="center">
  <img src="docs/logo.png" alt="Logo SIPHP-PENI Kabupaten Subang" width="84" height="84" />

  <h1>SIPHP-PENI Kabupaten Subang</h1>
  <p><strong>Portal Pemantauan Harga Pokok - Bidang Perdagangan DKUPP Subang</strong></p>

  <p>
    Sistem informasi harga kebutuhan pokok masyarakat untuk Bidang Perdagangan DKUPP Kabupaten Subang.
    Masyarakat bisa memantau harga pasar terbaru, peta sebaran pasar, grafik tren harga, berita pangan,
    hingga mengunduh dokumen SOP layanan dinas.
  </p>

  <p>
    <img src="https://img.shields.io/badge/Python-Django-092E20?style=flat-square" alt="Python Django" />
    <img src="https://img.shields.io/badge/Hak%20Akses-Publik%20%26%20Admin%20Pasar-10B981?style=flat-square" alt="Hak Akses" />
    <a href="https://www.siphp-peni.com"><img src="https://img.shields.io/badge/Website-siphp--peni.com-046A53?style=flat-square" alt="siphp-peni.com" /></a>
  </p>

  <p>
    <a href="#tentang-proyek">Tentang</a> &bull;
    <a href="#tampilan-aplikasi">Tampilan</a> &bull;
    <a href="#fitur-utama">Fitur</a> &bull;
    <a href="#teknologi--keamanan">Teknologi</a>
  </p>
</div>

<p align="center">
  <img src="docs/screenshots/01-beranda-desktop.webp" alt="Portal SIPHP-PENI Kabupaten Subang" width="100%" />
  <br />
  <sub><em>Beranda portal <a href="https://www.siphp-peni.com">siphp-peni.com</a> menampilkan ringkasan harga harian, peta pasar Subang, dan daftar komoditas.</em></sub>
</p>

---

## Tentang Proyek

**SIPHP-PENI** membantu **DKUPP Kabupaten Subang** menyampaikan perkembangan harga kebutuhan pokok secara terbuka kepada warga sekaligus memudahkan petugas di tiap pasar melaporkan pembaruan harga harian dari satu panel admin.

---

## Tampilan Aplikasi

<table>
  <tr>
    <th width="66%">Portal Publik (Desktop)</th>
    <th width="34%">Portal Publik (Mobile)</th>
  </tr>
  <tr>
    <td valign="top">
      <img src="docs/screenshots/01-beranda-desktop.webp" alt="Beranda Desktop SIPHP-PENI" width="100%" />
    </td>
    <td valign="top">
      <img src="docs/screenshots/02-beranda-mobile.webp" alt="Beranda Mobile SIPHP-PENI" width="100%" />
    </td>
  </tr>
</table>

<table>
  <tr>
    <th width="50%">Peta Pasar &amp; Harga Harian</th>
    <th width="50%">Grafik Tren &amp; Berita Terkini</th>
  </tr>
  <tr>
    <td valign="top">
      <img src="docs/screenshots/03-peta-pasar-tabel-harga.webp" alt="Peta Sebaran Pasar Subang" width="100%" />
    </td>
    <td valign="top">
      <img src="docs/screenshots/04-grafik-tren-dan-berita.webp" alt="Grafik Tren Harga dan Berita" width="100%" />
    </td>
  </tr>
</table>

<table>
  <tr>
    <th width="50%">Pantauan Harga per Komoditas</th>
    <th width="50%">Layanan Teknis &amp; Unduh SOP</th>
  </tr>
  <tr>
    <td valign="top">
      <img src="docs/screenshots/05-komoditas-publik.webp" alt="Halaman Komoditas Publik" width="100%" />
    </td>
    <td valign="top">
      <img src="docs/screenshots/07-layanan-teknis-sop.webp" alt="Layanan Teknis dan SOP" width="100%" />
    </td>
  </tr>
</table>

<table>
  <tr>
    <th width="50%">Profil &amp; Tupoksi Dinas</th>
    <th width="50%">Berita Pangan</th>
  </tr>
  <tr>
    <td valign="top">
      <img src="docs/screenshots/08-profil-dkupp.webp" alt="Profil DKUPP Kabupaten Subang" width="100%" />
    </td>
    <td valign="top">
      <img src="docs/screenshots/09-berita-pangan.webp" alt="Berita Pangan Subang" width="100%" />
    </td>
  </tr>
</table>

<table>
  <tr>
    <th width="50%">Dashboard Overview Admin</th>
    <th width="50%">Input Harga Harian Pasar</th>
  </tr>
  <tr>
    <td valign="top">
      <img src="docs/screenshots/11-admin-overview.webp" alt="Dashboard Admin SIPHP-PENI" width="100%" />
    </td>
    <td valign="top">
      <img src="docs/screenshots/12-admin-kelola-harga.webp" alt="Kelola Harga Pangan Admin" width="100%" />
    </td>
  </tr>
</table>

---

## Fitur Utama

- **Pemantauan Harga Harian** - Perbandingan harga kemarin vs hari ini per pasar maupun rata-rata seluruh pasar, lengkap dengan indikator naik, turun, dan stabil.
- **Peta Pasar &amp; Grafik Tren** - Peta interaktif titik pasar di Kabupaten Subang beserta grafik pergerakan harga komoditas sejak awal bulan.
- **Layanan Publik &amp; Dokumen Dinas** - Informasi profil DKUPP, direktori komoditas ekspor, berita ketahanan pangan, unduhan dokumen SOP (STPW, TDG, BBM Subsidi, BBG Agen), serta form aspirasi warga.
- **Panel Pengelola Multi-Level** - Dilengkapi ekspor/impor rekap harga format CSV dan pemisahan tugas antar petugas pasar.

| Peran | Hak Akses |
| :--- | :--- |
| **Masyarakat (Publik)** | Melihat harga pasar, grafik, peta, berita, profil dinas, unduh SOP, dan kirim pesan |
| **Petugas Admin Pasar** | Input dan perbarui harga harian khusus untuk pasar tempatnya bertugas |
| **Admin Utama DKUPP** | Kelola semua pasar, master komoditas, data eksportir, berita, pesan warga, dan akun petugas |

---

## Teknologi &amp; Keamanan

Dibangun menggunakan **Python (Django)**, **Tailwind CSS**, **Alpine.js**, **Chart.js**, **Leaflet**, serta dukungan database **PostgreSQL / SQLite**.

> **Catatan Akses:** Akun administrator, petugas pasar, serta pengaturan lingkungan server dikelola secara privat oleh instansi dan tidak dipublikasikan di repositori.

```bash
pip install -r requirements.txt
python manage.py migrate
python manage.py runserver
```

---

<p align="center">
  <sub>SIPHP-PENI Kabupaten Subang &middot; Bidang Perdagangan DKUPP Kabupaten Subang</sub>
</p>
