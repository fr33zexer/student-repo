# STUDENT CREATIVE HUB - THE ULTIMATE RECONSTRUCTION BLUEPRINT

> [!WARNING]
> **PURPOSE OF THIS DOCUMENT**
> Dokumen ini dirancang sebagai spesifikasi teknis tingkat granular (Blueprint). Dokumen ini memiliki detail yang cukup mendalam sehingga sebuah entitas AI (atau tim *developer* manusia) yang *tidak memiliki memori sama sekali* tentang proyek ini, dapat merekonstruksinya dari nol (*from scratch*) dengan hasil yang 100% sama persis dan tanpa *error*. Dokumen ini bertindak sebagai *Single Source of Truth*.

---

## 1. PROJECT SPECIFICATIONS & DEPENDENCIES

### 1.1. Core Tech Stack
* **Framework**: Laravel 12.0 (PHP 8.2+)
* **Database**: MySQL 8+ (InnoDB Engine)
* **Frontend Setup**: Vite (`vite.config.js`), Bootstrap 5, TailwindCSS 4, Sass.

### 1.2. Exact Composer Dependencies (`composer.json`)
```json
"require": {
    "php": "^8.2",
    "laravel/framework": "^12.0",
    "laravel/tinker": "^2.10.1",
    "laravel/ui": "^4.6",
    "simplesoftwareio/simple-qrcode": "^4.2"
}
```

### 1.3. Exact NPM Dependencies (`package.json`)
```json
"devDependencies": {
    "@popperjs/core": "^2.11.6",
    "@tailwindcss/vite": "^4.0.0",
    "axios": "^1.11.0",
    "bootstrap": "^5.2.3",
    "concurrently": "^9.0.1",
    "laravel-vite-plugin": "^2.0.0",
    "sass": "^1.56.1",
    "tailwindcss": "^4.0.0",
    "vite": "^7.0.7"
}
```

---

## 2. EXACT DATABASE SCHEMA & MIGRATIONS

*Urutan eksekusi migrasi sangat penting untuk menghindari error Foreign Key.*

### 2.1. Tabel Dasar & Autentikasi
1. `users`
   - `id` (bigint unsigned, PK)
   - `name` (varchar 255)
   - `email` (varchar 255, UNIQUE)
   - `password` (varchar 255)
   - `role` (enum: 'admin', 'mahasiswa', default: 'mahasiswa')
   - `status` (enum: 'active', 'inactive', 'suspended', default: 'active')
   - `remember_token` (varchar 100, nullable)
   - `created_at`, `updated_at` (timestamp, nullable)

2. `mahasiswa`
   - `id` (bigint unsigned, PK)
   - `user_id` (bigint unsigned, FK -> users.id on delete cascade)
   - `nim` (varchar 20, UNIQUE, INDEX)
   - `slug` (varchar 255, UNIQUE)
   - `nama_lengkap` (varchar 255, INDEX)
   - `prodi` (varchar 100)
   - `angkatan` (year 4)
   - `foto_profil` (varchar 255, nullable)
   - `bio` (text, nullable)
   - `github`, `linkedin`, `instagram` (varchar 255, nullable)
   - `cv_file` (varchar 255, nullable)
   - `created_at`, `updated_at`

### 2.2. Master Data (Dependencies)
3. `categories`
   - `id` (PK)
   - `nama_kategori` (varchar 100, UNIQUE)
   - `created_at`, `updated_at`

4. `skills`
   - `id` (PK)
   - `nama_skill` (varchar 100, UNIQUE)
   - `kategori` (varchar 100, nullable)
   - `created_at`, `updated_at`

### 2.3. Transaksional & Relasional
5. `mahasiswa_skills`
   - `id` (PK)
   - `mahasiswa_id` (FK -> mahasiswa.id)
   - `skill_id` (FK -> skills.id)
   - `level` (enum: 'beginner', 'intermediate', 'advanced', default: 'beginner')
   - `created_at`, `updated_at`

6. `projects`
   - `id` (PK)
   - `mahasiswa_id` (FK -> mahasiswa.id)
   - `category_id` (FK -> categories.id, INDEX)
   - `judul` (varchar 255, INDEX)
   - `slug` (varchar 255, UNIQUE)
   - `deskripsi` (text)
   - `thumbnail` (varchar 255)
   - `project_url`, `github_url` (varchar 255, nullable)
   - `visibility` (enum: 'public', 'private', default: 'public')
   - `status` (enum: 'draft', 'pending', 'approved', 'rejected', 'deletion_requested', default: 'pending', INDEX)
   - `rejection_reason` (text, nullable)
   - `admin_delete_reason` (text, nullable)
   - `deleted_at` (timestamp, nullable) - **SoftDeletes**
   - `created_at`, `updated_at`

7. `media_files`
   - `id` (PK)
   - `project_id` (FK -> projects.id cascade)
   - `file_name` (varchar 255)
   - `file_path` (varchar 255)
   - `file_type` (varchar 50)
   - `created_at`, `updated_at`

8. `project_technologies`
   - `id` (PK)
   - `project_id` (FK -> projects.id cascade)
   - `technology_name` (varchar 100)
   - `created_at`, `updated_at`

9. `certificates`
   - `id` (PK)
   - `mahasiswa_id` (FK -> mahasiswa.id cascade)
   - `nama_kegiatan` (varchar 255)
   - `penyelenggara` (varchar 255)
   - `tahun` (year 4)
   - `file_sertifikat` (varchar 255)
   - `created_at`, `updated_at`

10. `achievements`
    - `id` (PK)
    - `mahasiswa_id` (FK -> mahasiswa.id cascade)
    - `judul` (varchar 255)
    - `level` (varchar 100)
    - `tahun` (year 4)
    - `deskripsi` (text, nullable)
    - `created_at`, `updated_at`

11. `likes`
    - `id` (PK)
    - `project_id` (FK -> projects.id cascade)
    - `visitor_ip` (varchar 45)
    - `created_at`, `updated_at`
    - **Constraint**: `UNIQUE(project_id, visitor_ip)`

12. `showcases`
    - `id` (PK)
    - `project_id` (FK -> projects.id cascade, UNIQUE)
    - `featured_by` (FK -> users.id)
    - `featured_at` (timestamp)
    - `created_at`, `updated_at`

13. `qr_portfolios`
    - `id` (PK)
    - `mahasiswa_id` (FK -> mahasiswa.id cascade, UNIQUE)
    - `qr_path` (varchar 255)
    - `created_at`, `updated_at`

14. `audit_logs`
    - `id` (PK)
    - `user_id` (FK -> users.id nullable)
    - `action` (varchar 255)
    - `description` (text)
    - `ip_address` (varchar 45, nullable)
    - `created_at`, `updated_at`

15. `project_revisions` (Tabel Staging untuk revisi karya *Approved*)
    - `id` (PK)
    - `project_id` (FK -> projects.id cascade)
    - `category_id` (FK -> categories.id)
    - `judul`, `deskripsi`, `thumbnail`, `project_url`, `github_url`, `visibility`, `status`, `rejection_reason`
    - Terhubung dengan `ProjectRevisionMedia` dan `ProjectRevisionTechnology`.

---

## 3. COMPLETE ERD & ELOQUENT RELATIONSHIPS

### 3.1. Entity Relationship Diagram (ERD)

```mermaid
erDiagram
    USERS ||--o| MAHASISWA : "has one"
    USERS ||--o{ SHOWCASES : "features"
    USERS ||--o{ AUDIT_LOGS : "triggers"
    
    MAHASISWA ||--o{ PROJECTS : "creates"
    MAHASISWA ||--o{ CERTIFICATES : "owns"
    MAHASISWA ||--o{ ACHIEVEMENTS : "earns"
    MAHASISWA ||--o{ MAHASISWA_SKILLS : "has"
    MAHASISWA ||--o| QR_PORTFOLIOS : "has one"
    
    SKILLS ||--o{ MAHASISWA_SKILLS : "assigned to"
    
    CATEGORIES ||--o{ PROJECTS : "categorizes"
    CATEGORIES ||--o{ PROJECT_REVISIONS : "categorizes"
    
    PROJECTS ||--o{ MEDIA_FILES : "contains"
    PROJECTS ||--o{ PROJECT_TECHNOLOGIES : "uses"
    PROJECTS ||--o{ LIKES : "receives"
    PROJECTS ||--o| SHOWCASES : "featured in"
    PROJECTS ||--o{ PROJECT_REVISIONS : "has"
    
    PROJECT_REVISIONS ||--o{ PROJECT_REVISION_MEDIA : "contains"
    PROJECT_REVISIONS ||--o{ PROJECT_REVISION_TECHNOLOGY : "uses"
```

### 3.2. Eloquent Relationship Documentation
Untuk mereplikasi *Model layer* dengan tepat, gunakan definisi berikut:

| Model | Relationship | Target Model | Alasan Penggunaan & Deskripsi |
| :--- | :--- | :--- | :--- |
| **User** | `hasOne` | Mahasiswa | Relasi 1-to-1 profil mahasiswa terkait dengan akun. |
| **User** | `hasMany` | AuditLog | Mengetahui seluruh aksi yang dilakukan seorang user. |
| **Mahasiswa** | `belongsTo` | User | Relasi balik ke autentikasi user. |
| **Mahasiswa** | `hasMany` | Project | Mahasiswa dapat memiliki banyak karya portofolio. |
| **Mahasiswa** | `hasMany` | Certificate | Mahasiswa dapat mengunggah banyak sertifikat. |
| **Mahasiswa** | `hasMany` | Achievement | Mahasiswa dapat mencatat banyak prestasi. |
| **Mahasiswa** | `belongsToMany` | Skill | Melalui tabel pivot `mahasiswa_skills` beserta atribut `level`. |
| **Mahasiswa** | `hasOne` | QrPortfolio | Satu mahasiswa hanya memiliki 1 QR Code resmi. |
| **Project** | `belongsTo` | Mahasiswa | Referensi kepemilikan karya. |
| **Project** | `belongsTo` | Category | Pengelompokan karya berdasarkan kategori master. |
| **Project** | `hasMany` | MediaFile | Galeri gambar/video pendukung untuk sebuah project. |
| **Project** | `hasMany` | ProjectTechnology | Tag teknologi yang digunakan (React, Laravel, dll). |
| **Project** | `hasMany` | Like | Relasi One-to-Many untuk mencatat riwayat likes. |
| **Project** | `hasOne` | Showcase | Sebuah project dapat terpilih menjadi satu item showcase. |
| **Project** | `hasMany` | ProjectRevision | History/staging revisi untuk project yang sudah *approved*. |
| **ProjectRevision**| `belongsTo` | Project | Referensi balik ke project utama yang direvisi. |

---

## 4. COMPLETE WORKFLOW DIAGRAMS

### 4.1. Registration Workflow
```mermaid
stateDiagram-v2
    [*] --> Register: User submits form
    Register --> Inactive: Account created (Default state)
    Inactive --> Active: Admin approves user
    Active --> [*]
```

### 4.2. Login Workflow
```mermaid
stateDiagram-v2
    [*] --> Login
    Login --> CheckStatus: Auth Middleware
    CheckStatus --> Active: Grant Access
    CheckStatus --> Inactive: Deny (Pending Approval)
    CheckStatus --> Suspended: Deny (Banned)
```

### 4.3. Project Verification Workflow
```mermaid
stateDiagram-v2
    [*] --> Draft: Project Created
    Draft --> Pending: Student Submits
    Pending --> Approved: Admin Reviews & Approves
    Pending --> Rejected: Admin Reviews & Rejects
    Rejected --> Draft: Student Edits
    Approved --> [*]: Publicly Visible
```

### 4.4. Project Revision Workflow
```mermaid
stateDiagram-v2
    [*] --> Approved_Project: Publicly Visible
    Approved_Project --> Request_Revision: Student Edits
    Request_Revision --> Pending_Review: Stored in project_revisions
    Pending_Review --> Approved_Revision: Admin Approves (Overwrites original)
    Pending_Review --> Rejected_Revision: Admin Rejects (Original unchanged)
    Approved_Revision --> [*]
```

### 4.5. Project Deletion Workflow
```mermaid
stateDiagram-v2
    [*] --> Approved_Project
    Approved_Project --> Delete_Request: Student requests deletion
    Delete_Request --> Admin_Review: Status = deletion_requested
    Admin_Review --> Approved_Delete: Project SoftDeleted/Destroyed
    Admin_Review --> Rejected_Delete: Returns to Approved
```

### 4.6. Showcase Workflow
```mermaid
stateDiagram-v2
    [*] --> Project_Approved
    Project_Approved --> Add_to_Showcase: Admin features project
    Add_to_Showcase --> Remove_from_Showcase: Admin removes
    Remove_from_Showcase --> [*]
```

### 4.7. QR Portfolio Workflow
```mermaid
stateDiagram-v2
    [*] --> Generate_QR: Request by Mahasiswa
    Generate_QR --> Save_File: simple-qrcode logic
    Save_File --> Store_Database: Update qr_portfolios table
    Store_Database --> Public_Access: QR scannable to profile
```

---

## 5. DASHBOARD DOCUMENTATION

### 5.1. Admin Dashboard
Dashboard admin menyajikan *helicopter view* performa platform.
- **Metric Cards**:
  - `Total Users`: Count dari tabel `users` (Active & Inactive).
  - `Total Mahasiswa`: Count dari tabel `mahasiswa`.
  - `Total Projects`: Count dari tabel `projects`.
  - `Pending Verifications`: Count dari `projects` where `status = pending`.
- **Doughnut Chart (Project Status)**: Distribusi status project (Approved, Pending, Rejected, Draft).
- **Category Distribution Chart**: Bar chart menampilkan jumlah project per `category_id`.
- **Top Liked Projects**: Menampilkan 5 project dengan count `likes` terbanyak untuk direkomendasikan masuk *Showcase*.

### 5.2. Mahasiswa Dashboard
Pusat kontrol bagi mahasiswa untuk mengelola portofolio mereka.
- **Profile Completion Metric**: 
  - *Algoritma*: Menghitung persentase isi field (`foto_profil`, `bio`, `github`, `linkedin`, `instagram`, `cv_file`, ditambah pengecekan apakah memiliki minimal 1 `skills()`). Rumus: `(Fields Filled + Has Skill) / Total Criteria * 100`.
- **Statistics Cards**: Total Projects, Total Skills, Total Certificates, Total Achievements.
- **Latest Project Overview**: Tabel ringkas 5 project terakhir yang dibuat beserta statusnya.
- **QR Generator Widget**: Tombol akses cepat untuk generate/view QR Code profil.

---

## 6. AUDIT LOG ACTION CATALOG
Log aktivitas terpusat digunakan untuk *security trail* menggunakan `AuditLogService`.

| Action | Trigger | Description |
| :--- | :--- | :--- |
| `USER_REGISTER` | RegisterController | Ketika user mahasiswa baru mendaftar. |
| `USER_LOGIN` | LoginController | Ketika user berhasil login. |
| `USER_LOGIN_FAILED` | LoginController | Ketika percobaan otentikasi gagal. |
| `USER_APPROVED` | Admin\UserController | Admin mengaktifkan akun Inactive. |
| `USER_SUSPENDED` | Admin\UserController | Admin men-suspend akun Active. |
| `PROJECT_CREATED` | Mahasiswa\ProjectController | Mahasiswa membuat project baru (Draft). |
| `PROJECT_UPDATED` | Mahasiswa\ProjectController | Mahasiswa mengedit data project. |
| `PROJECT_SUBMITTED`| Mahasiswa\ProjectController | Mahasiswa mensubmit project untuk verifikasi. |
| `PROJECT_APPROVED` | Admin\ProjectVerificationController | Admin menyetujui project. |
| `PROJECT_REJECTED` | Admin\ProjectVerificationController | Admin menolak project (dengan alasan). |
| `PROJECT_REVISION_REQUESTED` | Mahasiswa\ProjectController | Mahasiswa merevisi project yang sudah approved. |
| `PROJECT_REVISION_APPROVED` | Admin\ProjectRevisionController | Admin menyetujui revisi. |
| `PROJECT_REVISION_REJECTED` | Admin\ProjectRevisionController | Admin menolak revisi. |
| `PROJECT_DELETE_REQUESTED` | Mahasiswa\ProjectController | Mahasiswa meminta penghapusan project approved. |
| `PROJECT_DELETE_APPROVED`| Admin\ProjectDeletionController | Admin menyetujui penghapusan. |
| `PROJECT_DELETE_REJECTED`| Admin\ProjectDeletionController | Admin menolak penghapusan. |
| `PROJECT_LIKED` | LikeController | Visitor menyukai project publik. |
| `PROJECT_UNLIKED` | LikeController | Visitor membatalkan like. |
| `SHOWCASE_ADDED` | Admin\ShowcaseController | Admin menambahkan project ke showcase. |
| `SHOWCASE_REMOVED` | Admin\ShowcaseController | Admin mengeluarkan project dari showcase. |
| `QR_GENERATED` | Mahasiswa\QrController | Mahasiswa mem-generate QR Code. |

---

## 7. AUTHORIZATION MATRIX
Keamanan dijamin menggunakan kombinasi Role Middleware dan Eloquent Policies.

| Feature Area | Admin | Mahasiswa | Policy/Middleware Terkait |
| :--- | :--- | :--- | :--- |
| **User Management** | Full Access | No Access | `role:admin` |
| **Category Management** | Full Access | Read Only | `role:admin` |
| **Skill Management (Master)**| Full Access | Read Only | `role:admin` |
| **Skill Assignment** | No Access | Full Access (Self) | `role:mahasiswa` |
| **Project Creation/Edit** | No Access | Full Access (Self) | `ProjectPolicy`, `role:mahasiswa` |
| **Project Submission** | No Access | Full Access (Self) | `ProjectPolicy` |
| **Project Verification**| Full Access | No Access | `role:admin` |
| **Project Revision** | Approve/Reject | Create Request | `role:admin` / `role:mahasiswa` |
| **Project Deletion** | Approve/Reject | Request Delete | `role:admin` / `role:mahasiswa` |
| **Showcase Management** | Full Access | No Access | `role:admin` |
| **Audit Logs Access** | Read Only | No Access | `role:admin` |
| **Admin Dashboard** | Read Only | No Access | `role:admin` |
| **Mahasiswa Dashboard**| No Access | Read Only | `role:mahasiswa` |
| **QR Portfolio** | No Access | Generate/View | `role:mahasiswa` |
| **Public Portfolio** | View | View | *Public Routes* |

---

## 8. SEEDER DOCUMENTATION
Data referensi utama dikendalikan melalui sistem Seeder untuk mencegah *data rot*.
- **CategorySeeder**: Mengisi tabel `categories` dengan domain IT & Kreatif (Web Development, Mobile App, UI/UX Design, Data Science, dll). Menggunakan metode `firstOrCreate()` untuk mencegah entri ganda ketika di-*seed* ulang.
- **SkillSeeder**: Mengisi tabel `skills` dengan tag keahlian terstandarisasi (PHP, Laravel, Figma, Python, React). Dikelompokkan berdasarkan kategori logis. Menggunakan strategi *array loop* dan `firstOrCreate(['nama_skill' => $skill])`.
- **AdminSeeder**: Meng-generate satu akun *Super Admin* default dengan status `active`.

---

## 9. STORAGE STRUCTURE & POLICIES
Sistem memanfaatkan local disk `storage/app/public` yang di-*symlink* ke folder `public/storage`.
Struktur direktori eksak:
- `/foto_profil`: File avatar mahasiswa. (Max 5MB, JPG/PNG)
- `/cv`: Curriculum Vitae mahasiswa. (Max 5MB, PDF)
- `/certificates`: File pindai sertifikat. (Max 5MB, PDF/JPG)
- `/projects/thumbnails`: Gambar sampul project. (Max 20MB)
- `/projects/media`: Gambar/video galeri detail project. (Max 20MB)
- `/qr_codes`: File gambar QR generik dari `simple-qrcode`.

**File Logic** (`FileService`):
- *Upload Flow*: File divalidasi, direname menggunakan nama *hash/unique*, lalu disimpan.
- *Replacement Flow*: Mengecek keberadaan file lama -> Menghapus fisik file lama -> Mengunggah file baru (Mencegah storage bloating).
- *Deletion Flow*: Menghapus file fisik di storage ketika *record database* dihapus (Cascade file deletion).

---

## 10. PUBLIC PORTFOLIO DOCUMENTATION
Halaman profil publik (`/p/{slug}`) bertindak sebagai CV digital interaktif.
- **Data Source**: Model `Mahasiswa` difilter berdasarkan `slug`.
- **Information Section**: Nama lengkap, Prodi, Angkatan, Avatar.
- **About Me**: Paragraf dinamis dari field `bio`. Social links ke Github/LinkedIn.
- **Skills**: Di-*query* melalui relasi `mahasiswa->skills()` beserta indikator *Level*.
- **Achievements & Certificates**: Di-*query* berurutan berdasarkan tahun terbaru.
- **Projects**: Daftar karya di-*query* melalui relasi `mahasiswa->projects()->public()->get()`.
- **Visibility Rules**: Hanya project dengan `status = approved` dan `visibility = public` yang akan dirender pada halaman publik. Project *private* atau *pending* otomatis diabaikan.

---

## 11. UI & NAVIGATION STRUCTURE

### 11.1. Admin Navigation
- **Dashboard** (Main Landing)
- **Verifications**
  - Pending Projects
  - Revision Requests
  - Deletion Requests
- **Master Data**
  - Categories
  - Skills
- **Showcase & Curation**
- **User Management**
- **System**
  - Audit Logs

### 11.2. Mahasiswa Navigation
- **Dashboard** (Overview & QR)
- **My Profile**
  - Biodata & Socials
  - Skills Assignment
- **My Portfolio**
  - Projects (Create, Edit, Submit)
- **Credentials**
  - Certificates
  - Achievements

---

## 12. CORE LOGIC & SERVICE LAYER
*Business logic* utama sistem ada di direktori `app/Services/`.
1. **`FileService`**: Utilitas untuk upload, replace, dan delete file storage.
2. **`ProjectService`**: Menangani pembuatan *slug*, upload relasi media/teknologi, sinkronisasi tag, dan metode *cascade delete*.
3. **`ProfileService`**: Menghitung kalkulasi kelengkapan profil dan upload relasi CV/Foto.
4. **`AuditLogService`**: Utilitas pencatatan log.

## 13. CONTROLLERS & ROUTING MAPPING
Arsitektur aplikasi dipisahkan menjadi 3 zona di `routes/web.php`.
1. **Zona Publik**: `PublicController` (Home, Explore, Showcase, Public Profile, Detail Project), `LikeController`.
2. **Zona Admin (`/admin/*`)**: `DashboardController`, `CategoryController`, `SkillController`, `ProjectVerificationController`, `ShowcaseController`, `UserController`, `AuditLogController`, `ProjectRevisionController`, `ProjectDeletionController`.
3. **Zona Mahasiswa (`/mahasiswa/*`)**: `DashboardController`, `ProfileController`, `SkillController`, `CertificateController`, `AchievementController`, `ProjectController`, `QrController`.

---

## 14. SYSTEM REBUILD EXECUTION STEPS
Jika AI/Developer perlu mem-*bootstrap* ulang aplikasi ini secara persis dari nol:
1. `composer create-project laravel/laravel:^12.0 .`
2. `composer require laravel/ui simplesoftwareio/simple-qrcode` -> `php artisan ui bootstrap --auth`.
3. `npm i @tailwindcss/vite tailwindcss sass` -> set Vite config.
4. Set `.env` (MySQL connection).
5. Buat Migrasi persis berurutan seperti **Bagian 2**. Set `softDeletes` pada projects.
6. Buat Model berserta relasi Eloquent (`hasMany`, `belongsTo`) seperti **Bagian 3.2**.
7. Buat Seeder kategori dan skill dengan fungsi `firstOrCreate`.
8. Bangun folder `app/Services` dan tempatkan 4 Service utama.
9. Implementasi routing `/admin` dan `/mahasiswa` disertai *Role Middleware*.
10. Bangun Controller sesuai **Bagian 13**, panggil Service class di *Constructor*.
11. Susun tampilan antarmuka (Views) mengikuti hierarki Navigasi **Bagian 11**.
12. `php artisan storage:link` lalu `php artisan migrate --seed`.

*End of Blueprint Document.*
