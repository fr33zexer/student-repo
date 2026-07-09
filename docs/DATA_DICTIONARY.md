# Data Dictionary - Student Creative Hub

Dokumen ini memuat spesifikasi rinci dari struktur tabel, kolom, tipe data, *constraints*, dan indeks yang akan diterapkan pada basis data sistem menggunakan MySQL 8+ serta standar migrasi Laravel 12.

---

## 1. Table: `users`
**Purpose**: Menyimpan data autentikasi dan pengaturan status pengguna sistem (Admin & Mahasiswa).

| Column | Data Type | Nullable | Default | Constraints & Keys | Description |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `id` | `bigint unsigned` | NO | - | **PK**, Auto Increment | Identifier unik user. |
| `name` | `varchar(255)` | NO | - | - | Nama lengkap user. |
| `email` | `varchar(255)` | NO | - | **UNIQUE** | Email untuk login. |
| `password` | `varchar(255)` | NO | - | - | Password yang telah di-hash (Bcrypt/Argon2). |
| `role` | `enum('admin', 'mahasiswa')` | NO | `'mahasiswa'` | - | Peran user dalam sistem. |
| `status` | `enum('active', 'inactive', 'suspended')` | NO | `'active'` | - | Status akun user saat ini. |
| `remember_token` | `varchar(100)` | YES | `NULL` | - | Token sesi "Remember Me". |
| `created_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |
| `updated_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |

---

## 2. Table: `mahasiswa`
**Purpose**: Menyimpan informasi mendetail mengenai profil personal, akademik, dan profesional dari mahasiswa.

| Column | Data Type | Nullable | Default | Constraints & Keys | Description |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `id` | `bigint unsigned` | NO | - | **PK**, Auto Increment | Identifier unik mahasiswa. |
| `user_id` | `bigint unsigned` | NO | - | **FK** -> `users(id)` | Relasi 1:1 ke tabel users. |
| `nim` | `varchar(20)` | NO | - | **UNIQUE**, **INDEX** | Nomor Induk Mahasiswa. |
| `slug` | `varchar(255)` | NO | - | **UNIQUE** | URL friendly identifier (e.g. `john-doe-123`). |
| `nama_lengkap` | `varchar(255)` | NO | - | **INDEX** | Nama lengkap untuk keperluan sertifikat & pencarian. |
| `prodi` | `varchar(100)` | NO | - | - | Program Studi. |
| `angkatan` | `year(4)` | NO | - | - | Tahun masuk perkuliahan. |
| `foto_profil` | `varchar(255)` | YES | `NULL` | - | Path file foto (Max 5MB). |
| `bio` | `text` | YES | `NULL` | - | Ringkasan/bio profesional. |
| `github` | `varchar(255)` | YES | `NULL` | - | URL profil GitHub. |
| `linkedin` | `varchar(255)` | YES | `NULL` | - | URL profil LinkedIn. |
| `instagram` | `varchar(255)` | YES | `NULL` | - | URL profil Instagram. |
| `cv_file` | `varchar(255)` | YES | `NULL` | - | Path file Curriculum Vitae (PDF, Max 5MB). |
| `created_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |
| `updated_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |

---

## 3. Table: `categories`
**Purpose**: Menyimpan daftar kategori project secara dinamis untuk pengelompokan karya.

| Column | Data Type | Nullable | Default | Constraints & Keys | Description |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `id` | `bigint unsigned` | NO | - | **PK**, Auto Increment | Identifier kategori. |
| `nama_kategori` | `varchar(100)` | NO | - | **UNIQUE** | Nama dari kategori. |
| `created_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |
| `updated_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |

---

## 4. Table: `skills`
**Purpose**: Menyimpan master data skill/kemampuan yang dapat ditambahkan oleh mahasiswa.

| Column | Data Type | Nullable | Default | Constraints & Keys | Description |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `id` | `bigint unsigned` | NO | - | **PK**, Auto Increment | Identifier skill. |
| `nama_skill` | `varchar(100)` | NO | - | **UNIQUE** | Nama kemampuan/skill (e.g. `Laravel`). |
| `kategori` | `varchar(100)` | YES | `NULL` | - | Pengelompokan (e.g. `Programming`, `Design`). |
| `created_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |
| `updated_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |

---

## 5. Table: `mahasiswa_skills`
**Purpose**: Tabel pivot untuk mengaitkan skill yang dimiliki oleh mahasiswa berserta tingkat kemampuannya.

| Column | Data Type | Nullable | Default | Constraints & Keys | Description |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `id` | `bigint unsigned` | NO | - | **PK**, Auto Increment | Identifier unik relasi skill. |
| `mahasiswa_id` | `bigint unsigned` | NO | - | **FK** -> `mahasiswa(id)` | - |
| `skill_id` | `bigint unsigned` | NO | - | **FK** -> `skills(id)` | - |
| `level` | `enum('beginner', 'intermediate', 'advanced')` | NO | `'beginner'` | - | Tingkat kemahiran mahasiswa pada skill tersebut. |
| `created_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |
| `updated_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |

---

## 6. Table: `projects`
**Purpose**: Menyimpan informasi utama mengenai karya portofolio mahasiswa.

| Column | Data Type | Nullable | Default | Constraints & Keys | Description |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `id` | `bigint unsigned` | NO | - | **PK**, Auto Increment | Identifier unik project. |
| `mahasiswa_id` | `bigint unsigned` | NO | - | **FK** -> `mahasiswa(id)` | - |
| `category_id` | `bigint unsigned` | NO | - | **FK** -> `categories(id)`, **INDEX** | Kategori dari project. |
| `judul` | `varchar(255)` | NO | - | **INDEX** | Judul project. |
| `slug` | `varchar(255)` | NO | - | **UNIQUE** | URL friendly identifier untuk project. |
| `deskripsi` | `text` | NO | - | - | Deskripsi detail dari project. |
| `thumbnail` | `varchar(255)` | NO | - | - | Path gambar *cover* (Max 5MB). |
| `project_url` | `varchar(255)` | YES | `NULL` | - | Tautan *live demo* project. |
| `github_url` | `varchar(255)` | YES | `NULL` | - | Tautan repositori source code. |
| `visibility` | `enum('public', 'private')` | NO | `'public'` | - | Visibilitas project bagi visitor/umum. |
| `status` | `enum('draft', 'pending', 'approved', 'rejected')` | NO | `'pending'` | **INDEX** | Status alur verifikasi admin. |
| `created_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |
| `updated_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |

---

## 7. Table: `media_files`
**Purpose**: Menyimpan data multi-media tambahan (gallery gambar/video) yang terkait dengan sebuah project.

| Column | Data Type | Nullable | Default | Constraints & Keys | Description |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `id` | `bigint unsigned` | NO | - | **PK**, Auto Increment | Identifier file. |
| `project_id` | `bigint unsigned` | NO | - | **FK** -> `projects(id)` | - |
| `file_name` | `varchar(255)` | NO | - | - | Nama original/disimpan file media. |
| `file_path` | `varchar(255)` | NO | - | - | Path file di storage (Max 20MB per file). |
| `file_type` | `varchar(50)` | NO | - | - | MIME type (e.g., `image/png`, `video/mp4`). |
| `created_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |
| `updated_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |

---

## 8. Table: `project_technologies`
**Purpose**: Menyimpan data tag teknologi (seperti framework, library) yang digunakan pada sebuah project.

| Column | Data Type | Nullable | Default | Constraints & Keys | Description |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `id` | `bigint unsigned` | NO | - | **PK**, Auto Increment | Identifier tag. |
| `project_id` | `bigint unsigned` | NO | - | **FK** -> `projects(id)` | - |
| `technology_name` | `varchar(100)` | NO | - | - | Nama teknologi (e.g. `React`, `TensorFlow`). |
| `created_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |
| `updated_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |

---

## 9. Table: `certificates`
**Purpose**: Menyimpan dokumen pendukung berupa sertifikat pencapaian mahasiswa.

| Column | Data Type | Nullable | Default | Constraints & Keys | Description |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `id` | `bigint unsigned` | NO | - | **PK**, Auto Increment | Identifier sertifikat. |
| `mahasiswa_id` | `bigint unsigned` | NO | - | **FK** -> `mahasiswa(id)` | - |
| `nama_kegiatan` | `varchar(255)` | NO | - | - | Nama agenda atau sertifikasi. |
| `penyelenggara` | `varchar(255)` | NO | - | - | Nama lembaga penyelenggara. |
| `tahun` | `year(4)` | NO | - | - | Tahun sertifikat diterbitkan. |
| `file_sertifikat` | `varchar(255)` | NO | - | - | Path PDF sertifikat (Max 5MB). |
| `created_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |
| `updated_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |

---

## 10. Table: `achievements`
**Purpose**: Menyimpan jejak prestasi dan pencapaian akademik/non-akademik mahasiswa.

| Column | Data Type | Nullable | Default | Constraints & Keys | Description |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `id` | `bigint unsigned` | NO | - | **PK**, Auto Increment | Identifier prestasi. |
| `mahasiswa_id` | `bigint unsigned` | NO | - | **FK** -> `mahasiswa(id)` | - |
| `judul` | `varchar(255)` | NO | - | - | Judul prestasi atau lomba. |
| `level` | `varchar(100)` | NO | - | - | Tingkat (Kampus, Regional, Nasional, Internasional). |
| `tahun` | `year(4)` | NO | - | - | Tahun prestasi dicapai. |
| `deskripsi` | `text` | YES | `NULL` | - | Penjelasan singkat prestasi. |
| `created_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |
| `updated_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |

---

## 11. Table: `likes`
**Purpose**: Mencatat *likes* atau interaksi apresiasi dari pengunjung pada *public projects*.

| Column | Data Type | Nullable | Default | Constraints & Keys | Description |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `id` | `bigint unsigned` | NO | - | **PK**, Auto Increment | Identifier. |
| `project_id` | `bigint unsigned` | NO | - | **FK** -> `projects(id)` | - |
| `visitor_ip` | `varchar(45)` | NO | - | - | Alamat IP (IPv4/IPv6). |
| `created_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |
| `updated_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |

**Table Constraints**:
- `UNIQUE(project_id, visitor_ip)`: Menjamin satu IP hanya bisa me-like satu karya sebanyak satu kali (*anti-duplicate like*).

---

## 12. Table: `showcases`
**Purpose**: Menandai karya-karya terbaik (unggulan) yang telah dipilih kurator/admin untuk halaman Campus Showcase.

| Column | Data Type | Nullable | Default | Constraints & Keys | Description |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `id` | `bigint unsigned` | NO | - | **PK**, Auto Increment | Identifier showcase. |
| `project_id` | `bigint unsigned` | NO | - | **FK** -> `projects(id)`, **UNIQUE**| Menjamin project hanya masuk showcase sekali. |
| `featured_by` | `bigint unsigned` | NO | - | **FK** -> `users(id)` | ID admin yang melakukan pemilihan. |
| `featured_at` | `timestamp` | NO | - | - | Waktu ditambahkan ke showcase. |
| `created_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |
| `updated_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |

---

## 13. Table: `qr_portfolios`
**Purpose**: Menyimpan *file image* dari QR Code yang menuju halaman profil tiap mahasiswa.

| Column | Data Type | Nullable | Default | Constraints & Keys | Description |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `id` | `bigint unsigned` | NO | - | **PK**, Auto Increment | Identifier. |
| `mahasiswa_id` | `bigint unsigned` | NO | - | **FK** -> `mahasiswa(id)`, **UNIQUE**| Satu mahasiswa satu QR Portfolio. |
| `qr_path` | `varchar(255)` | NO | - | - | Lokasi gambar QR Code. |
| `created_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |
| `updated_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |

---

## 14. Table: `audit_logs`
**Purpose**: Menyimpan *trail record* (log) dari berbagai aksi modifikasi yang terjadi dalam sistem untuk alasan keamanan dan *monitoring*.

| Column | Data Type | Nullable | Default | Constraints & Keys | Description |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `id` | `bigint unsigned` | NO | - | **PK**, Auto Increment | Identifier log. |
| `user_id` | `bigint unsigned` | YES | `NULL` | **FK** -> `users(id)` | User yang melakukan aksi (NULL jika sistem/guest). |
| `action` | `varchar(255)` | NO | - | - | Nama aksi (e.g. `PROJECT_APPROVED`). |
| `description` | `text` | NO | - | - | Deskripsi detail dari aksi. |
| `ip_address` | `varchar(45)` | YES | `NULL` | - | IP pengunjung/user. |
| `created_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |
| `updated_at` | `timestamp` | YES | `NULL` | - | Laravel standard timestamp. |

---

## Summary of Indexes
1. **Primary Keys**: Terdapat pada kolom `id` (`bigint unsigned`) di semua tabel.
2. **Foreign Keys**: Terdapat pada semua kolom yang memiliki sufiks `_id`. Relasi di-*cascade* sesuai kebutuhan saat implementasi migrasi (misal: `onDelete('cascade')` pada relasi *mahasiswa* dengan *projects*).
3. **Unique Keys**:
   - `users.email`
   - `mahasiswa.nim`
   - `mahasiswa.slug`
   - `projects.slug`
   - `categories.nama_kategori`
   - `skills.nama_skill`
   - `likes(project_id, visitor_ip)`
   - `showcases.project_id`
   - `qr_portfolios.mahasiswa_id`
4. **Optimized Secondary Indexes**:
   - `mahasiswa.nim`
   - `mahasiswa.nama_lengkap`
   - `projects.judul`
   - `projects.status`
   - `projects.category_id`
