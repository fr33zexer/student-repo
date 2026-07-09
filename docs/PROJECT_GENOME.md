# PROJECT GENOME — Student Creative Hub

> **This document is the complete DNA of the project.**
> If all source code, chat history, and memory are deleted, this file alone must be sufficient to recreate the entire system with near-identical behavior.

---

## TABLE OF CONTENTS

1. [Project Overview](#1-project-overview)
2. [Technology Stack](#2-technology-stack)
3. [Environment Configuration](#3-environment-configuration)
4. [Source Tree Snapshot](#4-source-tree-snapshot)
5. [Database Genome](#5-database-genome)
6. [Model Genome](#6-model-genome)
7. [Route Genome](#7-route-genome)
8. [Controller Genome](#8-controller-genome)
9. [Service Genome](#9-service-genome)
10. [Validation Genome](#10-validation-genome)
11. [Policy & Security Genome](#11-policy--security-genome)
12. [Middleware Genome](#12-middleware-genome)
13. [View Genome](#13-view-genome)
14. [Dashboard Genome](#14-dashboard-genome)
15. [File Storage Genome](#15-file-storage-genome)
16. [Audit Log Genome](#16-audit-log-genome)
17. [Seeder Genome](#17-seeder-genome)
18. [Complete Request Flows](#18-complete-request-flows)
19. [Technical Debt & Limitations](#19-technical-debt--limitations)
20. [Reconstruction Mode](#20-reconstruction-mode)

---

## 1. PROJECT OVERVIEW

**Name:** Student Creative Hub
**Purpose:** A portfolio management platform for university students (Universitas Malikussaleh) to store, showcase, and manage their creative projects, skills, certificates, and achievements. Admin users curate and verify content before it goes public.

**Core Concepts:**

- Two user roles: **admin** and **mahasiswa** (student)
- Projects go through a lifecycle: draft → pending → approved/rejected
- Approved projects can be featured in a **Campus Showcase**
- Public pages allow exploring, viewing profiles, liking projects
- QR code generation for public portfolio URLs
- Revision and deletion request workflows for approved projects
- Comprehensive audit logging

---

## 2. TECHNOLOGY STACK

| Layer             | Technology                                                              |
| ----------------- | ----------------------------------------------------------------------- |
| **Framework**     | Laravel 12 (PHP ^8.2)                                                   |
| **Auth Scaffold** | laravel/ui ^4.6 (Bootstrap auth scaffolding)                            |
| **Frontend CSS**  | Bootstrap 5.2+ (via Sass), Bootstrap Icons CDN                          |
| **Frontend JS**   | Vite 7, laravel-vite-plugin 2, Axios, Chart.js CDN, SweetAlert2 CDN     |
| **QR Generation** | simplesoftwareio/simple-qrcode ^4.2                                     |
| **Database**      | MySQL (host: 127.0.0.1, port: 3306, db: student_creative_hub)           |
| **Session**       | Database driver                                                         |
| **Cache**         | Database driver                                                         |
| **Queue**         | Database driver                                                         |
| **Mail**          | Log driver (development)                                                |
| **File Storage**  | Local public disk (`storage/app/public`), symlinked to `public/storage` |
| **Pagination**    | Bootstrap Five (configured in AppServiceProvider)                       |

### composer.json dependencies (require):

```
php: ^8.2
laravel/framework: ^12.0
laravel/tinker: ^2.10.1
laravel/ui: ^4.6
simplesoftwareio/simple-qrcode: ^4.2
```

### package.json devDependencies:

```
@popperjs/core: ^2.11.6
@tailwindcss/vite: ^4.0.0
axios: ^1.11.0
bootstrap: ^5.2.3
concurrently: ^9.0.1
laravel-vite-plugin: ^2.0.0
sass: ^1.56.1
tailwindcss: ^4.0.0
vite: ^7.0.7
```

### vite.config.js

```js
import { defineConfig } from "vite";
import laravel from "laravel-vite-plugin";
export default defineConfig({
    plugins: [
        laravel({
            input: ["resources/sass/app.scss", "resources/js/app.js"],
            refresh: true,
        }),
    ],
});
```

---

## 3. ENVIRONMENT CONFIGURATION

```
APP_NAME="Student Creative Hub"
APP_ENV=local
APP_DEBUG=true
APP_URL=http://student_creative_hub.test
APP_LOCALE=en
BCRYPT_ROUNDS=12
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=student_creative_hub
DB_USERNAME=root
DB_PASSWORD=
SESSION_DRIVER=database
SESSION_LIFETIME=120
CACHE_STORE=database
QUEUE_CONNECTION=database
MAIL_MAILER=log
FILESYSTEM_DISK=local
```

### Middleware Aliases (bootstrap/app.php):

```php
'role' => \App\Http\Middleware\RoleMiddleware::class
'check.status' => \App\Http\Middleware\CheckUserStatus::class
```

---

## 4. SOURCE TREE SNAPSHOT

```
Student_Creative_Hub/
├── app/
│   ├── Http/
│   │   ├── Controllers/
│   │   │   ├── Admin/
│   │   │   │   ├── AuditLogController.php         # Audit log listing
│   │   │   │   ├── CategoryController.php          # CRUD categories
│   │   │   │   ├── DashboardController.php         # Admin dashboard stats
│   │   │   │   ├── ProjectDeletionController.php   # Approve/reject delete requests
│   │   │   │   ├── ProjectRevisionController.php   # Approve/reject revisions
│   │   │   │   ├── ProjectVerificationController.php # Approve/reject/verify projects
│   │   │   │   ├── ShowcaseController.php          # Add/remove showcases
│   │   │   │   ├── SkillController.php             # CRUD skills
│   │   │   │   └── UserController.php              # User management (approve/suspend/delete)
│   │   │   ├── Auth/
│   │   │   │   ├── ConfirmPasswordController.php
│   │   │   │   ├── ForgotPasswordController.php
│   │   │   │   ├── LoginController.php             # Login with audit logging
│   │   │   │   ├── RegisterController.php          # Registration creates mahasiswa profile
│   │   │   │   ├── ResetPasswordController.php
│   │   │   │   └── VerificationController.php
│   │   │   ├── Mahasiswa/
│   │   │   │   ├── AchievementController.php       # CRUD achievements
│   │   │   │   ├── CertificateController.php       # CRUD certificates with file upload
│   │   │   │   ├── DashboardController.php         # Mahasiswa dashboard
│   │   │   │   ├── ProfileController.php           # Edit profile
│   │   │   │   ├── ProjectController.php           # Full project lifecycle
│   │   │   │   ├── QrController.php                # QR code generation
│   │   │   │   └── SkillController.php             # Manage own skills
│   │   │   ├── Controller.php                      # Base controller
│   │   │   ├── HomeController.php                  # Legacy home (unused, /home is closure)
│   │   │   ├── LikeController.php                  # Toggle likes by IP
│   │   │   └── PublicController.php                # Public pages (home, explore, showcase, profile, project detail)
│   │   ├── Middleware/
│   │   │   ├── CheckUserStatus.php                 # Blocks inactive/suspended users
│   │   │   └── RoleMiddleware.php                  # Role-based access control
│   │   └── Requests/
│   │       ├── Admin/
│   │       │   ├── CategoryRequest.php
│   │       │   ├── RejectProjectRequest.php
│   │       │   └── SkillRequest.php
│   │       └── Mahasiswa/
│   │           ├── AchievementRequest.php
│   │           ├── CertificateRequest.php
│   │           ├── MahasiswaSkillRequest.php
│   │           ├── MediaFileRequest.php
│   │           ├── ProfileRequest.php
│   │           └── ProjectRequest.php
│   ├── Models/
│   │   ├── Achievement.php
│   │   ├── AuditLog.php
│   │   ├── Category.php
│   │   ├── Certificate.php
│   │   ├── Like.php
│   │   ├── Mahasiswa.php
│   │   ├── MediaFile.php
│   │   ├── Project.php
│   │   ├── ProjectRevision.php
│   │   ├── ProjectRevisionMedia.php
│   │   ├── ProjectRevisionTechnology.php
│   │   ├── ProjectTechnology.php
│   │   ├── QrPortfolio.php
│   │   ├── Showcase.php
│   │   ├── Skill.php
│   │   └── User.php
│   ├── Policies/
│   │   └── ProjectPolicy.php                       # Authorization for project actions
│   ├── Providers/
│   │   └── AppServiceProvider.php                  # Paginator uses Bootstrap 5
│   └── Services/
│       ├── AuditLogService.php                     # Centralized audit logging
│       ├── FileService.php                         # File upload/delete/replace
│       ├── ProfileService.php                      # Profile update + completion %
│       ├── ProjectService.php                      # Project CRUD + media + technologies
│       └── UserService.php                         # User file cleanup before soft delete
├── bootstrap/
│   ├── app.php                                     # Middleware aliases, routing config
│   └── providers.php
├── config/                                         # Standard Laravel configs
├── database/
│   ├── migrations/                                 # 18 migration files
│   ├── seeders/
│   │   ├── AdminSeeder.php                         # Default admin user
│   │   ├── CategorySeeder.php                      # ~120 categories
│   │   ├── DatabaseSeeder.php                      # Master seeder
│   │   └── SkillSeeder.php                         # ~200 skills
│   └── database.sqlite
├── resources/
│   ├── css/app.css
│   ├── js/app.js, bootstrap.js
│   ├── sass/_variables.scss, app.scss
│   └── views/
│       ├── layouts/app.blade.php                   # Master layout
│       ├── welcome.blade.php                       # Public homepage
│       ├── home.blade.php                          # Legacy home view
│       ├── auth/                                   # Login, register, verify, passwords
│       ├── admin/                                  # Dashboard, categories, skills, users, verifications, revisions, deletions, audit_logs
│       ├── mahasiswa/                              # Dashboard, profile, projects, skills, certificates, achievements
│       └── public/                                 # explore, showcase, profile, project-detail
├── routes/
│   ├── web.php                                     # All web routes
│   └── console.php
├── storage/app/public/                             # Public file storage
│   ├── cv/                                         # CV uploads
│   ├── foto_profil/                                # Profile photos
│   ├── media/                                      # Revision media files
│   ├── projects/
│   │   ├── media/                                  # Project media files
│   │   └── thumbnails/                             # Project thumbnails
│   ├── qrcodes/                                    # QR code SVGs
│   ├── sertifikat/                                 # Certificate files
│   └── thumbnails/                                 # Revision thumbnails
├── .env, composer.json, package.json, vite.config.js
└── artisan
```

---

## 5. DATABASE GENOME

### 5.1 Complete Entity Relationship Diagram

```
users (1) ────── (1) mahasiswa
  │                    │
  │                    ├── (M) projects
  │                    │     ├── (M) media_files
  │                    │     ├── (M) project_technologies
  │                    │     ├── (M) likes
  │                    │     ├── (1) showcase
  │                    │     └── (M) project_revisions
  │                    │           ├── (M) project_revision_media
  │                    │           └── (M) project_revision_technologies
  │                    │
  │                    ├── (M:M) skills (via mahasiswa_skills pivot)
  │                    ├── (M) certificates
  │                    ├── (M) achievements
  │                    └── (1) qr_portfolios
  │
  ├── (M) showcases (featured_by)
  ├── (M) audit_logs
  └── (M) sessions

categories (1) ── (M) projects
categories (1) ── (M) project_revisions
```

### 5.2 Table Specifications

#### `users`

**WHY:** Core authentication table. Stores both admin and mahasiswa accounts.

| Column            | Type                                  | Constraints         | Notes             |
| ----------------- | ------------------------------------- | ------------------- | ----------------- |
| id                | bigint unsigned                       | PK, auto-increment  |                   |
| name              | varchar(255)                          | required            | Display name      |
| email             | varchar(255)                          | unique, required    | Login email       |
| email_verified_at | timestamp                             | nullable            |                   |
| password          | varchar(255)                          | required            | Hashed via cast   |
| role              | enum('admin','mahasiswa')             | default 'mahasiswa' | Role-based access |
| status            | enum('active','inactive','suspended') | default 'active'    | Account status    |
| remember_token    | varchar(100)                          | nullable            |                   |
| created_at        | timestamp                             |                     |                   |
| updated_at        | timestamp                             |                     |                   |
| deleted_at        | timestamp                             | nullable            | Soft deletes      |

#### `password_reset_tokens`

| Column     | Type         | Constraints |
| ---------- | ------------ | ----------- |
| email      | varchar(255) | PK          |
| token      | varchar(255) | required    |
| created_at | timestamp    | nullable    |

#### `sessions`

| Column        | Type            | Constraints                      |
| ------------- | --------------- | -------------------------------- |
| id            | varchar(255)    | PK                               |
| user_id       | bigint unsigned | nullable, FK → users.id, indexed |
| ip_address    | varchar(45)     | nullable                         |
| user_agent    | text            | nullable                         |
| payload       | longText        | required                         |
| last_activity | integer         | indexed                          |

#### `mahasiswa`

**WHY:** Extended profile data for student users. One-to-one with users.

| Column       | Type            | Constraints                     | Notes                     |
| ------------ | --------------- | ------------------------------- | ------------------------- |
| id           | bigint unsigned | PK, auto-increment              |                           |
| user_id      | bigint unsigned | FK → users.id ON DELETE CASCADE |                           |
| nim          | varchar(20)     | unique, indexed                 | Student ID number         |
| slug         | varchar(255)    | unique                          | URL-friendly profile slug |
| nama_lengkap | varchar(255)    | indexed                         | Full name                 |
| prodi        | varchar(100)    |                                 | Study program             |
| angkatan     | year            |                                 | Enrollment year           |
| foto_profil  | varchar(255)    | nullable                        | Profile photo path        |
| bio          | text            | nullable                        |                           |
| github       | varchar(255)    | nullable                        | GitHub URL                |
| linkedin     | varchar(255)    | nullable                        | LinkedIn URL              |
| instagram    | varchar(255)    | nullable                        | Instagram handle          |
| cv_file      | varchar(255)    | nullable                        | CV file path              |
| created_at   | timestamp       |                                 |                           |
| updated_at   | timestamp       |                                 |                           |
| deleted_at   | timestamp       | nullable                        | Soft deletes              |

#### `categories`

**WHY:** Classifies projects into domains (e.g., Web Development, AI, IoT).

| Column        | Type            | Constraints |
| ------------- | --------------- | ----------- |
| id            | bigint unsigned | PK          |
| nama_kategori | varchar(100)    | unique      |
| created_at    | timestamp       |             |
| updated_at    | timestamp       |             |

#### `skills`

**WHY:** Master list of skills (PHP, React, etc.) managed by admin.

| Column     | Type            | Constraints |
| ---------- | --------------- | ----------- |
| id         | bigint unsigned | PK          |
| nama_skill | varchar(100)    | unique      |
| kategori   | varchar(100)    | nullable    |
| created_at | timestamp       |             |
| updated_at | timestamp       |             |

**Skill categories enum values:** Programming, Database, UI/UX Design, Graphic Design, Multimedia, Networking, Cloud Computing, Cyber Security, Soft Skills

#### `mahasiswa_skills` (pivot)

**WHY:** Many-to-many relationship between mahasiswa and skills with proficiency level.

| Column       | Type                                       | Constraints                         |
| ------------ | ------------------------------------------ | ----------------------------------- |
| id           | bigint unsigned                            | PK                                  |
| mahasiswa_id | bigint unsigned                            | FK → mahasiswa.id ON DELETE CASCADE |
| skill_id     | bigint unsigned                            | FK → skills.id ON DELETE CASCADE    |
| level        | enum('beginner','intermediate','advanced') | default 'beginner'                  |
| created_at   | timestamp                                  |                                     |
| updated_at   | timestamp                                  |                                     |

#### `projects`

**WHY:** Core entity. Stores student projects with full lifecycle management.

| Column                  | Type                                                               | Constraints                                    | Notes                                 |
| ----------------------- | ------------------------------------------------------------------ | ---------------------------------------------- | ------------------------------------- |
| id                      | bigint unsigned                                                    | PK                                             |                                       |
| mahasiswa_id            | bigint unsigned                                                    | FK → mahasiswa.id ON DELETE CASCADE            |                                       |
| category_id             | bigint unsigned                                                    | FK → categories.id ON DELETE RESTRICT, indexed |                                       |
| judul                   | varchar(255)                                                       | indexed                                        | Project title                         |
| slug                    | varchar(255)                                                       | unique                                         | URL slug                              |
| deskripsi               | text                                                               |                                                | Description                           |
| thumbnail               | varchar(255)                                                       |                                                | Thumbnail path                        |
| project_url             | varchar(255)                                                       | nullable                                       | Live demo URL                         |
| github_url              | varchar(255)                                                       | nullable                                       | Source code URL                       |
| visibility              | enum('public','private')                                           | default 'public'                               |                                       |
| status                  | enum('draft','pending','approved','rejected','deletion_requested') | default 'draft'                                | Lifecycle status                      |
| rejection_reason        | text                                                               | nullable                                       | Admin rejection reason                |
| admin_delete_reason     | text                                                               | nullable                                       | Admin delete reason                   |
| deletion_reason         | text                                                               | nullable                                       | Mahasiswa's deletion request reason   |
| delete_rejection_reason | text                                                               | nullable                                       | Admin's reason for rejecting deletion |
| created_at              | timestamp                                                          |                                                |                                       |
| updated_at              | timestamp                                                          |                                                |                                       |
| deleted_at              | timestamp                                                          | nullable                                       | Soft deletes                          |

**Indexes:** judul, status, category_id

#### `media_files`

**WHY:** Stores multiple media attachments per project (images, videos).

| Column     | Type            | Constraints                        |
| ---------- | --------------- | ---------------------------------- |
| id         | bigint unsigned | PK                                 |
| project_id | bigint unsigned | FK → projects.id ON DELETE CASCADE |
| file_name  | varchar(255)    | Original filename                  |
| file_path  | varchar(255)    | Storage path                       |
| file_type  | varchar(50)     | MIME type                          |
| created_at | timestamp       |                                    |
| updated_at | timestamp       |                                    |

#### `project_technologies`

**WHY:** Free-text technology tags per project (e.g., "Laravel", "React").

| Column          | Type            | Constraints                        |
| --------------- | --------------- | ---------------------------------- |
| id              | bigint unsigned | PK                                 |
| project_id      | bigint unsigned | FK → projects.id ON DELETE CASCADE |
| technology_name | varchar(100)    |                                    |
| created_at      | timestamp       |                                    |
| updated_at      | timestamp       |                                    |

#### `certificates`

**WHY:** Stores student certificate uploads with metadata.

| Column          | Type            | Constraints                         |
| --------------- | --------------- | ----------------------------------- |
| id              | bigint unsigned | PK                                  |
| mahasiswa_id    | bigint unsigned | FK → mahasiswa.id ON DELETE CASCADE |
| nama_kegiatan   | varchar(255)    | Activity name                       |
| penyelenggara   | varchar(255)    | Organizer                           |
| tahun           | year            | Year                                |
| file_sertifikat | varchar(255)    | File path                           |
| created_at      | timestamp       |                                     |
| updated_at      | timestamp       |                                     |

#### `achievements`

**WHY:** Stores student achievements/awards.

| Column       | Type            | Constraints                                           |
| ------------ | --------------- | ----------------------------------------------------- |
| id           | bigint unsigned | PK                                                    |
| mahasiswa_id | bigint unsigned | FK → mahasiswa.id ON DELETE CASCADE                   |
| judul        | varchar(255)    | Title                                                 |
| level        | varchar(100)    | Achievement level (e.g., "National", "International") |
| tahun        | year            | Year                                                  |
| deskripsi    | text            | nullable                                              |
| created_at   | timestamp       |                                                       |
| updated_at   | timestamp       |                                                       |

#### `likes`

**WHY:** Anonymous IP-based like system for public projects.

| Column     | Type            | Constraints                        |
| ---------- | --------------- | ---------------------------------- |
| id         | bigint unsigned | PK                                 |
| project_id | bigint unsigned | FK → projects.id ON DELETE CASCADE |
| visitor_ip | varchar(45)     | Visitor IP address                 |
| created_at | timestamp       |                                    |
| updated_at | timestamp       |                                    |

**Unique constraint:** (project_id, visitor_ip) — one like per IP per project

#### `showcases`

**WHY:** Admin-curated featured projects displayed on homepage/showcase page.

| Column      | Type            | Constraints                                |
| ----------- | --------------- | ------------------------------------------ |
| id          | bigint unsigned | PK                                         |
| project_id  | bigint unsigned | unique, FK → projects.id ON DELETE CASCADE |
| featured_by | bigint unsigned | FK → users.id ON DELETE CASCADE            |
| featured_at | timestamp       | When it was featured                       |
| created_at  | timestamp       |                                            |
| updated_at  | timestamp       |                                            |

**Business rule:** project_id is unique — each project can only be showcased once.

#### `qr_portfolios`

**WHY:** Stores generated QR code linking to student's public profile.

| Column       | Type            | Constraints                                 |
| ------------ | --------------- | ------------------------------------------- |
| id           | bigint unsigned | PK                                          |
| mahasiswa_id | bigint unsigned | unique, FK → mahasiswa.id ON DELETE CASCADE |
| qr_path      | varchar(255)    | Path to SVG file                            |
| created_at   | timestamp       |                                             |
| updated_at   | timestamp       |                                             |

#### `audit_logs`

**WHY:** Tracks all significant actions in the system for accountability.

| Column      | Type            | Constraints                                |
| ----------- | --------------- | ------------------------------------------ |
| id          | bigint unsigned | PK                                         |
| user_id     | bigint unsigned | nullable, FK → users.id ON DELETE SET NULL |
| action      | varchar(255)    | Action identifier                          |
| description | text            | Human-readable description                 |
| ip_address  | varchar(45)     | nullable                                   |
| created_at  | timestamp       |                                            |
| updated_at  | timestamp       |                                            |

#### `project_revisions`

**WHY:** Stores proposed changes to approved projects, pending admin review.

| Column           | Type                                  | Constraints                                     |
| ---------------- | ------------------------------------- | ----------------------------------------------- |
| id               | bigint unsigned                       | PK                                              |
| project_id       | bigint unsigned                       | FK → projects.id ON DELETE CASCADE              |
| category_id      | bigint unsigned                       | nullable, FK → categories.id ON DELETE SET NULL |
| judul            | varchar(255)                          | Revised title                                   |
| deskripsi        | text                                  | Revised description                             |
| thumbnail        | varchar(255)                          | nullable                                        |
| project_url      | varchar(255)                          | nullable                                        |
| github_url       | varchar(255)                          | nullable                                        |
| visibility       | enum('public','private')              | default 'public'                                |
| status           | enum('pending','approved','rejected') | default 'pending'                               |
| rejection_reason | text                                  | nullable                                        |
| created_at       | timestamp                             |                                                 |
| updated_at       | timestamp                             |                                                 |

#### `project_revision_media`

**WHY:** Media files attached to a revision (replaces original media on approval).

| Column              | Type            | Constraints                                 |
| ------------------- | --------------- | ------------------------------------------- |
| id                  | bigint unsigned | PK                                          |
| project_revision_id | bigint unsigned | FK → project_revisions.id ON DELETE CASCADE |
| file_name           | varchar(255)    |                                             |
| file_path           | varchar(255)    |                                             |
| file_type           | varchar(255)    |                                             |
| created_at          | timestamp       |                                             |
| updated_at          | timestamp       |                                             |

#### `project_revision_technologies`

**WHY:** Technology tags for a revision (replaces original on approval).

| Column              | Type            | Constraints                                 |
| ------------------- | --------------- | ------------------------------------------- |
| id                  | bigint unsigned | PK                                          |
| project_revision_id | bigint unsigned | FK → project_revisions.id ON DELETE CASCADE |
| technology_name     | varchar(255)    |                                             |
| created_at          | timestamp       |                                             |
| updated_at          | timestamp       |                                             |

---

## 6. MODEL GENOME

### 6.1 User (`App\Models\User`)

- **Table:** `users`
- **Traits:** HasFactory, Notifiable, SoftDeletes
- **Fillable:** name, email, password, role, status
- **Hidden:** password, remember_token
- **Casts:** email_verified_at → datetime, password → hashed
- **Relationships:**
    - `mahasiswa()` → HasOne(Mahasiswa)
    - `showcases()` → HasMany(Showcase, FK: featured_by)
    - `auditLogs()` → HasMany(AuditLog)
- **Methods:**
    - `isAdmin(): bool` — checks `$this->role === 'admin'`
    - `isMahasiswa(): bool` — checks `$this->role === 'mahasiswa'`
    - `isActive(): bool` — checks `$this->status === 'active'`

### 6.2 Mahasiswa (`App\Models\Mahasiswa`)

- **Table:** `mahasiswa` (explicit, not pluralized)
- **Traits:** HasFactory, SoftDeletes
- **Fillable:** user_id, nim, slug, nama_lengkap, prodi, angkatan, foto_profil, bio, github, linkedin, instagram, cv_file
- **Relationships:**
    - `user()` → BelongsTo(User)
    - `skills()` → BelongsToMany(Skill, pivot: `mahasiswa_skills`, withPivot: level, withTimestamps)
    - `projects()` → HasMany(Project, FK: mahasiswa_id)
    - `certificates()` → HasMany(Certificate, FK: mahasiswa_id)
    - `achievements()` → HasMany(Achievement, FK: mahasiswa_id)
    - `qrPortfolio()` → HasOne(QrPortfolio, FK: mahasiswa_id)

### 6.3 Project (`App\Models\Project`)

- **Table:** `projects`
- **Traits:** HasFactory, SoftDeletes
- **Fillable:** mahasiswa_id, category_id, judul, slug, deskripsi, thumbnail, project_url, github_url, visibility, status, rejection_reason, admin_delete_reason
- **Relationships:**
    - `mahasiswa()` → BelongsTo(Mahasiswa)
    - `category()` → BelongsTo(Category)
    - `mediaFiles()` → HasMany(MediaFile)
    - `technologies()` → HasMany(ProjectTechnology)
    - `likes()` → HasMany(Like)
    - `showcase()` → HasOne(Showcase)
    - `revisions()` → HasMany(ProjectRevision)
- **Scopes:**
    - `scopePublic($query)` — where status='approved' AND visibility='public'
    - `scopeApproved($query)` — where status='approved'

### 6.4 Category (`App\Models\Category`)

- **Fillable:** nama_kategori
- **Relationships:** `projects()` → HasMany(Project)

### 6.5 Skill (`App\Models\Skill`)

- **Fillable:** nama_skill, kategori
- **Relationships:** `mahasiswas()` → BelongsToMany(Mahasiswa, pivot: `mahasiswa_skills`, withPivot: level, withTimestamps)

### 6.6 MediaFile (`App\Models\MediaFile`)

- **Fillable:** project_id, file_name, file_path, file_type
- **Relationships:** `project()` → BelongsTo(Project)

### 6.7 ProjectTechnology (`App\Models\ProjectTechnology`)

- **Fillable:** project_id, technology_name
- **Relationships:** `project()` → BelongsTo(Project)

### 6.8 Certificate (`App\Models\Certificate`)

- **Fillable:** mahasiswa_id, nama_kegiatan, penyelenggara, tahun, file_sertifikat
- **Relationships:** `mahasiswa()` → BelongsTo(Mahasiswa)

### 6.9 Achievement (`App\Models\Achievement`)

- **Fillable:** mahasiswa_id, judul, level, tahun, deskripsi
- **Relationships:** `mahasiswa()` → BelongsTo(Mahasiswa)

### 6.10 Like (`App\Models\Like`)

- **Fillable:** project_id, visitor_ip
- **Relationships:** `project()` → BelongsTo(Project)

### 6.11 Showcase (`App\Models\Showcase`)

- **Fillable:** project_id, featured_by, featured_at
- **Casts:** featured_at → datetime
- **Relationships:**
    - `project()` → BelongsTo(Project)
    - `featuredBy()` → BelongsTo(User, FK: featured_by)

### 6.12 QrPortfolio (`App\Models\QrPortfolio`)

- **Fillable:** mahasiswa_id, qr_path
- **Relationships:** `mahasiswa()` → BelongsTo(Mahasiswa)

### 6.13 AuditLog (`App\Models\AuditLog`)

- **Fillable:** user_id, action, description, ip_address
- **Relationships:** `user()` → BelongsTo(User)

### 6.14 ProjectRevision (`App\Models\ProjectRevision`)

- **Fillable:** project_id, category_id, judul, deskripsi, thumbnail, project_url, github_url, visibility, status, rejection_reason
- **Relationships:**
    - `project()` → BelongsTo(Project)
    - `category()` → BelongsTo(Category)
    - `mediaFiles()` → HasMany(ProjectRevisionMedia)
    - `technologies()` → HasMany(ProjectRevisionTechnology)

### 6.15 ProjectRevisionMedia (`App\Models\ProjectRevisionMedia`)

- **Fillable:** project_revision_id, file_name, file_path, file_type
- **Relationships:** `projectRevision()` → BelongsTo(ProjectRevision)

### 6.16 ProjectRevisionTechnology (`App\Models\ProjectRevisionTechnology`)

- **Fillable:** project_revision_id, technology_name
- **Relationships:** `projectRevision()` → BelongsTo(ProjectRevision)

---

## 7. ROUTE GENOME

### 7.1 Public Routes (no auth required)

| Method | URI                       | Controller@Method              | Name                  | Purpose                         |
| ------ | ------------------------- | ------------------------------ | --------------------- | ------------------------------- |
| GET    | `/`                       | PublicController@index         | home.public           | Homepage with showcase carousel |
| GET    | `/explore`                | PublicController@explore       | public.explore        | Advanced search/filter projects |
| GET    | `/showcase`               | PublicController@showcase      | public.showcase       | Dedicated showcase page         |
| GET    | `/p/{slug}`               | PublicController@profile       | public.profile        | Public student profile          |
| GET    | `/project/{slug}`         | PublicController@projectDetail | public.project_detail | Public project detail           |
| POST   | `/project/{project}/like` | LikeController@toggleLike      | public.project.like   | Toggle like by IP               |
| \*     | `Auth::routes()`          | Auth controllers               | login, register, etc. | Standard Laravel auth           |

### 7.2 Authenticated Home Redirect

| Method | URI     | Handler                                                       | Middleware         | Purpose             |
| ------ | ------- | ------------------------------------------------------------- | ------------------ | ------------------- |
| GET    | `/home` | Closure → redirects to admin.dashboard or mahasiswa.dashboard | auth, check.status | Role-based redirect |

### 7.3 Admin Routes (prefix: `admin`, middleware: `auth`, `role:admin`, `check.status`)

| Method | URI                                      | Controller@Method                     | Name                        | Purpose                        |
| ------ | ---------------------------------------- | ------------------------------------- | --------------------------- | ------------------------------ |
| GET    | `/admin/dashboard`                       | DashboardController@index             | admin.dashboard             | Stats dashboard                |
| GET    | `/admin/categories`                      | CategoryController@index              | admin.categories.index      | List categories                |
| GET    | `/admin/categories/create`               | CategoryController@create             | admin.categories.create     | Create form                    |
| POST   | `/admin/categories`                      | CategoryController@store              | admin.categories.store      | Store category                 |
| GET    | `/admin/categories/{category}/edit`      | CategoryController@edit               | admin.categories.edit       | Edit form                      |
| PUT    | `/admin/categories/{category}`           | CategoryController@update             | admin.categories.update     | Update category                |
| DELETE | `/admin/categories/{category}`           | CategoryController@destroy            | admin.categories.destroy    | Delete category                |
| GET    | `/admin/skills`                          | SkillController@index                 | admin.skills.index          | List skills                    |
| GET    | `/admin/skills/create`                   | SkillController@create                | admin.skills.create         | Create form                    |
| POST   | `/admin/skills`                          | SkillController@store                 | admin.skills.store          | Store skill                    |
| GET    | `/admin/skills/{skill}/edit`             | SkillController@edit                  | admin.skills.edit           | Edit form                      |
| PUT    | `/admin/skills/{skill}`                  | SkillController@update                | admin.skills.update         | Update skill                   |
| DELETE | `/admin/skills/{skill}`                  | SkillController@destroy               | admin.skills.destroy        | Delete skill                   |
| GET    | `/admin/verifications`                   | ProjectVerificationController@index   | admin.verifications.index   | List projects by status        |
| GET    | `/admin/verifications/{project}`         | ProjectVerificationController@show    | admin.verifications.show    | View project detail            |
| POST   | `/admin/verifications/{project}/approve` | ProjectVerificationController@approve | admin.verifications.approve | Approve project                |
| POST   | `/admin/verifications/{project}/reject`  | ProjectVerificationController@reject  | admin.verifications.reject  | Reject project                 |
| DELETE | `/admin/verifications/{project}`         | ProjectVerificationController@destroy | admin.verifications.destroy | Soft-delete project            |
| POST   | `/admin/showcase/{project}`              | ShowcaseController@store              | admin.showcase.store        | Add to showcase                |
| DELETE | `/admin/showcase/{project}`              | ShowcaseController@destroy            | admin.showcase.destroy      | Remove from showcase           |
| GET    | `/admin/users`                           | UserController@index                  | admin.users.index           | List mahasiswa users           |
| POST   | `/admin/users/{user}/approve`            | UserController@approve                | admin.users.approve         | Activate pending user          |
| POST   | `/admin/users/{user}/suspend`            | UserController@suspend                | admin.users.suspend         | Suspend active user            |
| POST   | `/admin/users/{user}/activate`           | UserController@activate               | admin.users.activate        | Reactivate suspended user      |
| DELETE | `/admin/users/{user}`                    | UserController@destroy                | admin.users.destroy         | Soft-delete user + clean files |
| GET    | `/admin/audit-logs`                      | AuditLogController@index              | admin.audit_logs.index      | Searchable audit log           |
| GET    | `/admin/revisions`                       | ProjectRevisionController@index       | admin.revisions.index       | List revisions                 |
| GET    | `/admin/revisions/{revision}`            | ProjectRevisionController@show        | admin.revisions.show        | View revision detail           |
| POST   | `/admin/revisions/{revision}/approve`    | ProjectRevisionController@approve     | admin.revisions.approve     | Apply revision to project      |
| POST   | `/admin/revisions/{revision}/reject`     | ProjectRevisionController@reject      | admin.revisions.reject      | Reject revision                |
| GET    | `/admin/deletions`                       | ProjectDeletionController@index       | admin.deletions.index       | List deletion requests         |
| POST   | `/admin/deletions/{project}/approve`     | ProjectDeletionController@approve     | admin.deletions.approve     | Approve deletion               |
| POST   | `/admin/deletions/{project}/reject`      | ProjectDeletionController@reject      | admin.deletions.reject      | Reject deletion                |

### 7.4 Mahasiswa Routes (prefix: `mahasiswa`, middleware: `auth`, `role:mahasiswa`, `check.status`)

| Method | URI                                            | Controller@Method                | Name                               | Purpose                |
| ------ | ---------------------------------------------- | -------------------------------- | ---------------------------------- | ---------------------- |
| GET    | `/mahasiswa/dashboard`                         | DashboardController@index        | mahasiswa.dashboard                | Dashboard              |
| GET    | `/mahasiswa/profile/edit`                      | ProfileController@edit           | mahasiswa.profile.edit             | Edit profile form      |
| PUT    | `/mahasiswa/profile`                           | ProfileController@update         | mahasiswa.profile.update           | Update profile         |
| GET    | `/mahasiswa/skills`                            | SkillController@index            | mahasiswa.skills.index             | My skills              |
| GET    | `/mahasiswa/skills/create`                     | SkillController@create           | mahasiswa.skills.create            | Add skill form         |
| POST   | `/mahasiswa/skills`                            | SkillController@store            | mahasiswa.skills.store             | Attach skill           |
| GET    | `/mahasiswa/skills/{skill}/edit`               | SkillController@edit             | mahasiswa.skills.edit              | Edit level             |
| PUT    | `/mahasiswa/skills/{skill}`                    | SkillController@update           | mahasiswa.skills.update            | Update level           |
| DELETE | `/mahasiswa/skills/{skill}`                    | SkillController@destroy          | mahasiswa.skills.destroy           | Detach skill           |
| GET    | `/mahasiswa/certificates`                      | CertificateController@index      | mahasiswa.certificates.index       | List certificates      |
| GET    | `/mahasiswa/certificates/create`               | CertificateController@create     | mahasiswa.certificates.create      | Create form            |
| POST   | `/mahasiswa/certificates`                      | CertificateController@store      | mahasiswa.certificates.store       | Upload certificate     |
| GET    | `/mahasiswa/certificates/{certificate}`        | CertificateController@show       | mahasiswa.certificates.show        | View certificate       |
| GET    | `/mahasiswa/certificates/{certificate}/edit`   | CertificateController@edit       | mahasiswa.certificates.edit        | Edit form              |
| PUT    | `/mahasiswa/certificates/{certificate}`        | CertificateController@update     | mahasiswa.certificates.update      | Update certificate     |
| DELETE | `/mahasiswa/certificates/{certificate}`        | CertificateController@destroy    | mahasiswa.certificates.destroy     | Delete certificate     |
| GET    | `/mahasiswa/achievements`                      | AchievementController@index      | mahasiswa.achievements.index       | List achievements      |
| GET    | `/mahasiswa/achievements/create`               | AchievementController@create     | mahasiswa.achievements.create      | Create form            |
| POST   | `/mahasiswa/achievements`                      | AchievementController@store      | mahasiswa.achievements.store       | Store achievement      |
| GET    | `/mahasiswa/achievements/{achievement}/edit`   | AchievementController@edit       | mahasiswa.achievements.edit        | Edit form              |
| PUT    | `/mahasiswa/achievements/{achievement}`        | AchievementController@update     | mahasiswa.achievements.update      | Update achievement     |
| DELETE | `/mahasiswa/achievements/{achievement}`        | AchievementController@destroy    | mahasiswa.achievements.destroy     | Delete achievement     |
| POST   | `/mahasiswa/projects/{project}/submit`         | ProjectController@submit         | mahasiswa.projects.submit          | Submit for review      |
| POST   | `/mahasiswa/projects/{project}/media`          | ProjectController@uploadMedia    | mahasiswa.projects.media.store     | Upload media           |
| DELETE | `/mahasiswa/projects/{project}/media/{media}`  | ProjectController@destroyMedia   | mahasiswa.projects.media.destroy   | Delete media           |
| GET    | `/mahasiswa/projects/{project}/revision`       | ProjectController@createRevision | mahasiswa.projects.revision.create | Revision form          |
| POST   | `/mahasiswa/projects/{project}/revision`       | ProjectController@storeRevision  | mahasiswa.projects.revision.store  | Submit revision        |
| POST   | `/mahasiswa/projects/{project}/request-delete` | ProjectController@requestDelete  | mahasiswa.projects.request_delete  | Request deletion       |
| GET    | `/mahasiswa/projects`                          | ProjectController@index          | mahasiswa.projects.index           | List projects          |
| GET    | `/mahasiswa/projects/create`                   | ProjectController@create         | mahasiswa.projects.create          | Create form            |
| POST   | `/mahasiswa/projects`                          | ProjectController@store          | mahasiswa.projects.store           | Store project          |
| GET    | `/mahasiswa/projects/{project}/edit`           | ProjectController@edit           | mahasiswa.projects.edit            | Edit form              |
| PUT    | `/mahasiswa/projects/{project}`                | ProjectController@update         | mahasiswa.projects.update          | Update project         |
| DELETE | `/mahasiswa/projects/{project}`                | ProjectController@destroy        | mahasiswa.projects.destroy         | Delete project         |
| POST   | `/mahasiswa/qr/generate`                       | QrController@generate            | mahasiswa.qr.generate              | Generate/regenerate QR |

**IMPORTANT route ordering note:** The custom project routes (submit, media, revision, request-delete) are defined BEFORE `Route::resource('projects', ...)` to avoid route conflicts.

---

## 8. CONTROLLER GENOME

### 8.1 PublicController

**Responsibilities:** Serve all public-facing pages.

- **index()**: Queries Showcase with public projects, takes 6, passes to `welcome` view.
- **explore(Request)**: Advanced search — filters by keyword (judul, nama_lengkap, technology_name), category, skill. Sorts by latest or most_liked. Paginates 12.
- **showcase()**: Paginated showcase listing with likes count. 12 per page.
- **projectDetail($slug)**: Finds project by slug where public scope. Loads media, technologies, likes. Checks if visitor IP has liked.
- **profile($slug)**: Finds mahasiswa by slug. Loads public projects, achievements, certificates, skills.

### 8.2 LikeController

**Responsibilities:** Anonymous IP-based like/unlike toggle.

- **toggleLike(Request, Project)**: Checks project is approved+public. If IP already liked → delete like. Else → create like. Logs to audit. Redirects back.

### 8.3 Admin\DashboardController

**Responsibilities:** Platform-wide statistics.

- **index()**: Computes totalUsers, totalProjects, pendingProjects, approvedProjects. Queries project status distribution for doughnut chart. Queries top 7 categories by project count for bar chart. Gets top 5 most-liked approved public projects.

### 8.4 Admin\CategoryController

**Responsibilities:** CRUD for project categories.

- Uses `CategoryRequest` for validation.
- **destroy()**: Blocks deletion if category has associated projects (FK restrict).

### 8.5 Admin\SkillController

**Responsibilities:** CRUD for skill master list.

- Uses `SkillRequest` for validation.
- Hardcoded category list passed to views: Programming, Database, UI/UX Design, Graphic Design, Multimedia, Networking, Cloud Computing, Cyber Security, Soft Skills.
- **destroy()**: Blocks deletion if skill is used by any mahasiswa.

### 8.6 Admin\ProjectVerificationController

**Responsibilities:** Review, approve, reject, or delete projects.

- **index(Request)**: Filters by status (default: pending). Paginates 20.
- **show(Project)**: Loads full project details for review.
- **approve(Project)**: Only if status='pending'. Sets status='approved', clears rejection_reason. Logs PROJECT_APPROVED.
- **reject(RejectProjectRequest, Project)**: Only if status='pending'. Sets status='rejected' with reason. Logs PROJECT_REJECTED.
- **destroy(Request, Project)**: Validates admin_delete_reason (required, 10-500 chars). Deletes physical files. Soft-deletes project. Logs PROJECT_DELETED_BY_ADMIN.

### 8.7 Admin\ShowcaseController

**Responsibilities:** Manage Campus Showcase.

- **store(Project)**: Only approved projects. Checks not already showcased. Creates showcase record with admin's user_id and now() timestamp. Logs SHOWCASE_ADDED.
- **destroy(Project)**: Removes showcase record. Logs SHOWCASE_REMOVED.

### 8.8 Admin\UserController

**Responsibilities:** Manage mahasiswa user accounts.

- **index(Request)**: Filters by status (all/pending/active/suspended). Only shows role=mahasiswa. Paginates 20.
- **approve(User)**: Only if status='inactive'. Sets status='active'. Logs USER_APPROVED.
- **suspend(User)**: Only if status='active'. Sets status='suspended'. Logs USER_SUSPENDED.
- **activate(User)**: Only if status='suspended'. Sets status='active'. Logs USER_ACTIVATED.
- **destroy(User)**: Cleans all files via UserService. Soft-deletes mahasiswa then user. Logs USER_DELETED.

### 8.9 Admin\AuditLogController

**Responsibilities:** Read-only audit trail viewer.

- **index(Request)**: Searchable by action, description, ip_address, user name. Paginates 20.

### 8.10 Admin\ProjectRevisionController

**Responsibilities:** Review and apply/reject project revisions.

- **index(Request)**: Filters by status (default: pending). Paginates 15.
- **show(ProjectRevision)**: Loads revision + original project for comparison.
- **approve(ProjectRevision)**: Transaction-wrapped. Copies revision data (judul, deskripsi, category, URLs, visibility, thumbnail, technologies, media) to original project. Deletes old media files physically, replaces technologies. Marks revision as 'approved'. Logs PROJECT_REVISION_APPROVED.
- **reject(Request, ProjectRevision)**: Validates rejection_reason (required, 10-1000 chars). Sets status='rejected'. Logs PROJECT_REVISION_REJECTED.

### 8.11 Admin\ProjectDeletionController

**Responsibilities:** Handle mahasiswa deletion requests for approved projects.

- **index(Request)**: Shows deletion_requested or rejected deletions. Paginates 15.
- **approve(Project)**: Transaction-wrapped. Deletes physical files. Sets admin_delete_reason. Soft-deletes. Logs PROJECT_DELETE_APPROVED.
- **reject(Request, Project)**: Validates delete_rejection_reason (required, 10-1000 chars). Resets status to 'approved'. Logs PROJECT_DELETE_REJECTED.

### 8.12 Mahasiswa\DashboardController

**Responsibilities:** Student dashboard with stats and QR code.

- **index()**: Computes profile completion %, total projects/certificates/achievements/skills.

### 8.13 Mahasiswa\ProfileController

**Responsibilities:** Edit and update mahasiswa profile.

- **edit()**: Shows edit form with completion percentage.
- **update(ProfileRequest)**: Delegates to ProfileService which handles photo/CV file replacement.

### 8.14 Mahasiswa\ProjectController

**Responsibilities:** Full project lifecycle management.

- **index()**: Lists own projects, paginated 10.
- **create()**: Create form with categories.
- **store(ProjectRequest)**: Creates project as 'draft'. Uploads thumbnail + media. Syncs technologies. Logs PROJECT_CREATED.
- **edit(Project)**: Authorizes via ProjectPolicy (only draft/rejected). Loads existing tech as comma string.
- **update(ProjectRequest)**: Authorizes update. If rejected, resets to 'pending' and clears rejection_reason. Logs PROJECT_UPDATED.
- **destroy(Project)**: Authorizes delete (only non-approved). Physically deletes files. Logs PROJECT_DELETED.
- **submit(Project)**: Changes status from draft/rejected to 'pending'. Logs PROJECT_SUBMITTED.
- **uploadMedia(MediaFileRequest, Project)**: Max 10 media files per project. Logs upload.
- **destroyMedia(Project, MediaFile)**: Validates media belongs to project. Deletes physically and from DB.
- **createRevision(Project)**: Only approved projects. Blocks if pending revision exists. Pre-loads existing tech.
- **storeRevision(ProjectRequest, Project)**: Creates revision record. Handles thumbnail upload to 'thumbnails' disk. Copies or replaces media. Logs PROJECT_REVISION_REQUESTED.
- **requestDelete(Request, Project)**: Validates deletion_reason (10-1000 chars). Sets status='deletion_requested'. Logs PROJECT_DELETE_REQUESTED.

### 8.15 Mahasiswa\SkillController

**Responsibilities:** Manage own skill assignments.

- **create()**: Shows only unassigned skills.
- **store(MahasiswaSkillRequest)**: Attaches skill with level via pivot.
- **update(MahasiswaSkillRequest)**: Updates pivot level only.
- **destroy(Skill)**: Detaches skill from pivot.

### 8.16 Mahasiswa\CertificateController

**Responsibilities:** CRUD certificates with file upload.

- Private `authorizeCertificate()` method checks ownership.
- File uploaded to 'sertifikat' directory via FileService.
- On update, file is optional (replaces only if new file provided).

### 8.17 Mahasiswa\AchievementController

**Responsibilities:** CRUD achievements (no file upload).

- Private `authorizeAchievement()` method checks ownership.
- `except(['show'])` on resource route — no public show page.

### 8.18 Mahasiswa\QrController

**Responsibilities:** Generate QR code SVG for public portfolio URL.

- **generate()**: Creates URL `/p/{slug}`. Generates SVG via SimpleSoftwareIO QR. Stores in `qrcodes/` directory. Updates or creates QrPortfolio record. Deletes old QR file on regeneration.

### 8.19 Auth\RegisterController

**Responsibilities:** Student registration with auto-profile creation.

- **validator()**: Validates name, email, password (min 8, confirmed), nim (numeric, 8-15 digits, unique in mahasiswa).
- **create()**: Creates User with role='mahasiswa', status='inactive'. Creates Mahasiswa with slug (auto-generated, unique), prodi='-', angkatan=current year. Logs USER_REGISTER.
- **registered()**: Immediately logs out user. Redirects to login with success message about pending admin approval.

### 8.20 Auth\LoginController

**Responsibilities:** Authentication with audit logging and rate limiting.

- **maxAttempts()**: 5
- **decayMinutes()**: 1
- **authenticated()**: Logs USER_LOGIN if active, USER_LOGIN_FAILED if not active.
- **logout()**: Logs USER_LOGOUT. Invalidates session.

---

## 9. SERVICE GENOME

### 9.1 FileService

**Purpose:** Centralized file operations on the 'public' storage disk.

| Method                                                                | Input                     | Output                | Logic                                |
| --------------------------------------------------------------------- | ------------------------- | --------------------- | ------------------------------------ |
| `upload(UploadedFile, string $directory)`                             | File + directory path     | string (storage path) | `$file->store($directory, 'public')` |
| `delete(?string $path)`                                               | Storage path              | void                  | Checks existence, deletes if exists  |
| `replace(?string $oldPath, UploadedFile $newFile, string $directory)` | Old path + new file + dir | string (new path)     | Deletes old, uploads new             |

### 9.2 ProjectService

**Purpose:** Project CRUD with file and technology management.

| Method                                                                        | Input                                       | Output    | Logic                                                                                                                      |
| ----------------------------------------------------------------------------- | ------------------------------------------- | --------- | -------------------------------------------------------------------------------------------------------------------------- |
| `store(array $data, UploadedFile $thumbnail, array $technologies)`            | Validated data + thumbnail + tech names     | Project   | Generates unique slug (appends -1, -2 if taken). Uploads thumbnail to 'projects/thumbnails'. Creates project. Syncs techs. |
| `update(Project, array $data, ?UploadedFile $thumbnail, array $technologies)` | Project + data + optional thumbnail + techs | Project   | Replaces thumbnail if provided. Updates project. Re-syncs techs.                                                           |
| `syncTechnologies(Project, array $technologies)`                              | Project + tech names                        | void      | Deletes all existing techs, creates new ones (trimmed).                                                                    |
| `uploadMedia(Project, UploadedFile $file)`                                    | Project + file                              | MediaFile | Uploads to 'projects/media'. Creates MediaFile record with original name, path, MIME type.                                 |
| `deleteMedia(MediaFile $media)`                                               | MediaFile                                   | void      | Deletes physical file. Deletes DB record.                                                                                  |
| `deleteProject(Project)`                                                      | Project                                     | void      | Deletes all media files (physical + DB). Deletes thumbnail. Deletes technologies. Soft-deletes project.                    |

### 9.3 ProfileService

**Purpose:** Profile update and completion calculation.

| Method                                                                    | Input                             | Output      | Logic                                                                                                                                                       |
| ------------------------------------------------------------------------- | --------------------------------- | ----------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `update(Mahasiswa, array $data, ?UploadedFile $photo, ?UploadedFile $cv)` | Mahasiswa + data + optional files | Mahasiswa   | Replaces foto_profil (to 'foto_profil' dir) and cv_file (to 'cv' dir) if provided. Updates mahasiswa.                                                       |
| `completionPercentage(Mahasiswa)`                                         | Mahasiswa                         | int (0-100) | Checks 7 criteria: foto_profil, bio, github, linkedin, instagram, cv_file (6 fields) + has at least 1 skill (1 check). Formula: `round((filled / 7) * 100)` |

### 9.4 UserService

**Purpose:** Pre-deletion file cleanup for users.

| Method             | Input | Output | Logic                                                                                                                                                                               |
| ------------------ | ----- | ------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `cleanFiles(User)` | User  | void   | Only for mahasiswa role. Deletes: profile photo, CV, all certificate files + records, all project media + thumbnails + technologies (soft-deletes projects), QR code file + record. |

### 9.5 AuditLogService

**Purpose:** Centralized audit trail creation.

| Method                                                   | Input                                      | Output   | Logic                                                                                                |
| -------------------------------------------------------- | ------------------------------------------ | -------- | ---------------------------------------------------------------------------------------------------- |
| `log(string $action, string $description, ?int $userId)` | Action name, description, optional user ID | AuditLog | Creates AuditLog with user_id (or Auth::id() if null), action, description, ip_address from request. |

---

## 10. VALIDATION GENOME

### 10.1 Registration (RegisterController)

| Field    | Rules                                                        |
| -------- | ------------------------------------------------------------ |
| name     | required, string, max:255                                    |
| email    | required, string, email, max:255, unique:users               |
| password | required, string, min:8, confirmed                           |
| nim      | required, numeric, digits_between:8,15, unique:mahasiswa,nim |

### 10.2 ProfileRequest (Mahasiswa)

| Field        | Rules                                               |
| ------------ | --------------------------------------------------- |
| nama_lengkap | required, string, max:255                           |
| prodi        | nullable, string, max:100                           |
| angkatan     | nullable, string, max:10                            |
| bio          | nullable, string, max:1000                          |
| github       | nullable, url, max:255                              |
| linkedin     | nullable, url, max:255                              |
| instagram    | nullable, string, max:255                           |
| foto_profil  | nullable, image, mimes:jpg,jpeg,png, max:5120 (5MB) |
| cv_file      | nullable, file, mimes:pdf, max:5120 (5MB)           |

### 10.3 ProjectRequest (Mahasiswa)

| Field           | Rules                                                                     |
| --------------- | ------------------------------------------------------------------------- |
| category_id     | required, exists:categories,id                                            |
| judul           | required, string, max:255                                                 |
| deskripsi       | required, string                                                          |
| thumbnail       | POST: required / PUT: nullable, image, mimes:jpg,jpeg,png, max:5120 (5MB) |
| project_url     | nullable, url, max:255                                                    |
| github_url      | nullable, url, max:255                                                    |
| media           | nullable, array, max:5                                                    |
| media.\*        | file, mimes:jpg,jpeg,png,mp4, max:20480 (20MB)                            |
| visibility      | required, in:public,private                                               |
| technologies    | nullable, array                                                           |
| technologies.\* | string, max:100                                                           |

### 10.4 MediaFileRequest (Mahasiswa)

| Field      | Rules                                                    |
| ---------- | -------------------------------------------------------- |
| file_media | required, file, mimes:jpg,jpeg,png,mp4, max:20480 (20MB) |

### 10.5 MahasiswaSkillRequest (Mahasiswa)

| Field    | Rules                                       |
| -------- | ------------------------------------------- |
| skill_id | POST only: required, exists:skills,id       |
| level    | required, in:Beginner,Intermediate,Advanced |

### 10.6 CertificateRequest (Mahasiswa)

| Field           | Rules                                                                        |
| --------------- | ---------------------------------------------------------------------------- |
| nama_kegiatan   | required, string, max:255                                                    |
| penyelenggara   | required, string, max:255                                                    |
| tahun           | required, integer, min:2000, max:current_year                                |
| file_sertifikat | POST: required / PUT: nullable, file, mimes:jpg,jpeg,png,pdf, max:5120 (5MB) |

### 10.7 AchievementRequest (Mahasiswa)

| Field     | Rules                                         |
| --------- | --------------------------------------------- |
| judul     | required, string, max:255                     |
| level     | required, string, max:50                      |
| tahun     | required, integer, min:2000, max:current_year |
| deskripsi | nullable, string, max:1000                    |

### 10.8 CategoryRequest (Admin)

| Field         | Rules                                                                               |
| ------------- | ----------------------------------------------------------------------------------- |
| nama_kategori | required, string, max:100, unique:categories,nama_kategori (ignores self on update) |

### 10.9 SkillRequest (Admin)

| Field      | Rules                                                                                                                                    |
| ---------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| nama_skill | required, string, max:100, unique:skills,nama_skill (ignores self on update)                                                             |
| kategori   | required, in:[Programming, Database, UI/UX Design, Graphic Design, Multimedia, Networking, Cloud Computing, Cyber Security, Soft Skills] |

### 10.10 RejectProjectRequest (Admin)

| Field            | Rules                      |
| ---------------- | -------------------------- |
| rejection_reason | required, string, max:1000 |

### 10.11 Inline Validations (no FormRequest class)

| Context                    | Field                   | Rules                              |
| -------------------------- | ----------------------- | ---------------------------------- |
| Admin project delete       | admin_delete_reason     | required, string, min:10, max:500  |
| Admin revision reject      | rejection_reason        | required, string, min:10, max:1000 |
| Admin deletion reject      | delete_rejection_reason | required, string, min:10, max:1000 |
| Mahasiswa deletion request | deletion_reason         | required, string, min:10, max:1000 |

---

## 11. POLICY & SECURITY GENOME

### 11.1 ProjectPolicy (`App\Policies\ProjectPolicy`)

| Method                           | Condition                                                  | Returns |
| -------------------------------- | ---------------------------------------------------------- | ------- |
| `viewAny(User)`                  | User is mahasiswa                                          | bool    |
| `view(User, Project)`            | User is admin OR (mahasiswa AND owns project)              | bool    |
| `create(User)`                   | User is mahasiswa                                          | bool    |
| `update(User, Project)`          | Mahasiswa AND owns project AND status in [draft, rejected] | bool    |
| `delete(User, Project)`          | Mahasiswa AND owns project AND status ≠ 'approved'         | bool    |
| `submit(User, Project)`          | Mahasiswa AND owns project AND status in [draft, rejected] | bool    |
| `requestRevision(User, Project)` | Mahasiswa AND owns project AND status = 'approved'         | bool    |
| `requestDelete(User, Project)`   | Mahasiswa AND owns project AND status = 'approved'         | bool    |

**Registration:** Policy is auto-discovered by Laravel convention (ProjectPolicy for Project model).

### 11.2 Authorization Flow

1. **Route middleware** `role:admin` or `role:mahasiswa` blocks cross-role access.
2. **Route middleware** `check.status` blocks inactive/suspended users.
3. **Policy** methods (`$this->authorize()`) enforce ownership and status-based access on individual resources.
4. **Inline authorization** in controllers (e.g., `authorizeCertificate()`, `authorizeAchievement()`) for non-policy resources.

### 11.3 Role Access Matrix

| Feature                                | Guest | Mahasiswa            | Admin |
| -------------------------------------- | ----- | -------------------- | ----- |
| Homepage, Explore, Showcase            | Yes   | Yes                  | Yes   |
| Public Profile/Project                 | Yes   | Yes                  | Yes   |
| Like projects                          | Yes   | Yes                  | Yes   |
| Register/Login                         | Yes   | -                    | -     |
| Dashboard                              | -     | Own                  | Own   |
| Profile editing                        | -     | Own                  | -     |
| Project CRUD                           | -     | Own (draft/rejected) | -     |
| Project submit/revision/delete request | -     | Own                  | -     |
| Skill/Certificate/Achievement CRUD     | -     | Own                  | -     |
| QR Generation                          | -     | Own                  | -     |
| User management                        | -     | -                    | All   |
| Project verification                   | -     | -                    | All   |
| Revision management                    | -     | -                    | All   |
| Deletion management                    | -     | -                    | All   |
| Showcase management                    | -     | -                    | All   |
| Category/Skill management              | -     | -                    | All   |
| Audit logs                             | -     | -                    | All   |

---

## 12. MIDDLEWARE GENOME

### 12.1 RoleMiddleware (`role`)

- **Parameter:** role name ('admin' or 'mahasiswa')
- **Logic:** If not authenticated → redirect to /login. If authenticated but wrong role → redirect to own dashboard with error flash.
- **Applied to:** All admin/_ and mahasiswa/_ route groups.

### 12.2 CheckUserStatus (`check.status`)

- **Logic:** If authenticated and user is NOT active:
    - Logout user, invalidate session, regenerate CSRF token.
    - If status='inactive': Show "Account Not Yet Verified" SweetAlert.
    - If status='suspended': Show "Account Suspended" SweetAlert.
    - Redirect to /login with `swal_error` flash data.
- **Applied to:** /home route, admin/_ group, mahasiswa/_ group.

---

## 13. VIEW GENOME

### 13.1 Layout

**File:** `resources/views/layouts/app.blade.php`

- Bootstrap 5 (via Vite Sass), Nunito font (Bunny CDN)
- Bootstrap Icons CDN, Chart.js CDN, SweetAlert2 CDN
- Navigation bar with:
    - Left: Explore, Showcase links (public)
    - Left (admin): Dashboard, Manage dropdown (Verifications, Revisions, Delete Requests, Users, Categories, Skills, Audit Logs)
    - Left (mahasiswa): Dashboard, Profile, My Data dropdown (Projects, Skills, Certificates, Achievements)
    - Right: Login/Register (guest) or User name dropdown with Logout (auth)
- Content yielded via `@yield('content')`

### 13.2 View File Inventory

| Directory                 | Files                                                                        | Purpose                                                                        |
| ------------------------- | ---------------------------------------------------------------------------- | ------------------------------------------------------------------------------ |
| `welcome.blade.php`       | 1                                                                            | Homepage: hero section with showcase carousel, features section, showcase grid |
| `home.blade.php`          | 1                                                                            | Legacy home view (unused)                                                      |
| `auth/`                   | login, register, verify, passwords/confirm, passwords/email, passwords/reset | Auth pages                                                                     |
| `admin/`                  | dashboard.blade.php                                                          | Stats cards, doughnut chart, bar chart, top 5 table                            |
| `admin/categories/`       | index, create, edit                                                          | Category CRUD views                                                            |
| `admin/skills/`           | index, create, edit                                                          | Skill CRUD views                                                               |
| `admin/users/`            | index                                                                        | User management with status filtering                                          |
| `admin/verifications/`    | index, show                                                                  | Project verification list + detail                                             |
| `admin/revisions/`        | index, show                                                                  | Revision review list + comparison view                                         |
| `admin/deletions/`        | index                                                                        | Deletion request management                                                    |
| `admin/audit_logs/`       | index                                                                        | Searchable audit log table                                                     |
| `mahasiswa/`              | dashboard.blade.php                                                          | Profile card, stats, QR code, latest projects                                  |
| `mahasiswa/profile/`      | edit                                                                         | Profile edit form with completion bar                                          |
| `mahasiswa/projects/`     | index, create, edit, revision                                                | Project management views                                                       |
| `mahasiswa/skills/`       | index, create, edit                                                          | Skill management views                                                         |
| `mahasiswa/certificates/` | index, create, edit, show                                                    | Certificate CRUD + detail                                                      |
| `mahasiswa/achievements/` | index, create, edit                                                          | Achievement CRUD views                                                         |
| `public/`                 | explore, showcase, profile, project-detail                                   | Public-facing pages                                                            |

### 13.3 Navigation Flow

```
Guest → Homepage (/) → Explore (/explore) → Project Detail (/project/{slug})
                  ↘ Showcase (/showcase)
                  ↘ Public Profile (/p/{slug})
                  ↘ Register → Login → /home → (redirect by role)

Mahasiswa → /home → /mahasiswa/dashboard
                   → /mahasiswa/profile/edit
                   → /mahasiswa/projects → create / edit / revision
                   → /mahasiswa/skills
                   → /mahasiswa/certificates
                   → /mahasiswa/achievements

Admin → /home → /admin/dashboard
               → /admin/verifications → show → approve/reject
               → /admin/revisions → show → approve/reject
               → /admin/deletions → approve/reject
               → /admin/users → approve/suspend/activate/delete
               → /admin/categories → CRUD
               → /admin/skills → CRUD
               → /admin/audit-logs
```

---

## 14. DASHBOARD GENOME

### 14.1 Admin Dashboard

**Data Source:** `Admin\DashboardController@index`

| Widget                         | Query                                                                                                                         | Formula                                       |
| ------------------------------ | ----------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------- |
| Total Users                    | `User::count()`                                                                                                               | Simple count                                  |
| Total Projects                 | `Project::count()`                                                                                                            | Simple count                                  |
| Pending Approval               | `Project::where('status','pending')->count()`                                                                                 | Filtered count                                |
| Approved Projects              | `Project::where('status','approved')->count()`                                                                                | Filtered count                                |
| Status Distribution (Doughnut) | `Project::select('status', DB::raw('count(*)'))->groupBy('status')`                                                           | Ensures all 4 statuses present with default 0 |
| Projects per Category (Bar)    | JOIN projects + categories, GROUP BY category, ORDER BY count DESC, LIMIT 7                                                   | Top 7 categories                              |
| Top 5 Most Liked               | `Project::withCount('likes')->where('status','approved')->where('visibility','public')->orderByDesc('likes_count')->limit(5)` | Approved + public only                        |

### 14.2 Mahasiswa Dashboard

**Data Source:** `Mahasiswa\DashboardController@index`

| Widget             | Query                                       | Formula                                                                      |
| ------------------ | ------------------------------------------- | ---------------------------------------------------------------------------- |
| Profile Completion | `ProfileService::completionPercentage()`    | `round((filled_count / 7) * 100)` where 7 = 6 profile fields + 1 skill check |
| Total Projects     | `$mahasiswa->projects()->count()`           |                                                                              |
| Total Skills       | `$mahasiswa->skills()->count()`             |                                                                              |
| Total Certificates | `$mahasiswa->certificates()->count()`       |                                                                              |
| Total Achievements | `$mahasiswa->achievements()->count()`       |                                                                              |
| Latest Projects    | `$mahasiswa->projects()->latest()->take(4)` | Last 4 with status badges                                                    |
| QR Code            | `$mahasiswa->qrPortfolio`                   | Display SVG or generate button                                               |

---

## 15. FILE STORAGE GENOME

### 15.1 Storage Configuration

- **Disk:** `public` → `storage/app/public`
- **Public URL:** `{APP_URL}/storage/`
- **Symlink:** `public/storage` → `storage/app/public` (created via `php artisan storage:link`)

### 15.2 Upload Paths & Naming

| File Type          | Directory              | Naming                      | Max Size | Accepted Formats    |
| ------------------ | ---------------------- | --------------------------- | -------- | ------------------- |
| Project thumbnail  | `projects/thumbnails/` | Auto (Laravel hash)         | 5MB      | jpg, jpeg, png      |
| Project media      | `projects/media/`      | Auto (Laravel hash)         | 20MB     | jpg, jpeg, png, mp4 |
| Profile photo      | `foto_profil/`         | Auto (Laravel hash)         | 5MB      | jpg, jpeg, png      |
| CV file            | `cv/`                  | Auto (Laravel hash)         | 5MB      | pdf                 |
| Certificate        | `sertifikat/`          | Auto (Laravel hash)         | 5MB      | jpg, jpeg, png, pdf |
| QR Code            | `qrcodes/`             | `qr_{slug}_{timestamp}.svg` | N/A      | svg                 |
| Revision thumbnail | `thumbnails/`          | Auto (Laravel hash)         | 5MB      | jpg, jpeg, png      |
| Revision media     | `media/`               | Auto (Laravel hash)         | 20MB     | jpg, jpeg, png, mp4 |

### 15.3 File Lifecycle Rules

| Action                | Rule                                                                                                                           |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------------ |
| **Thumbnail upload**  | Stored on create. Replaced (old deleted, new uploaded) on update.                                                              |
| **Media upload**      | Max 10 files per project. Individual delete supported.                                                                         |
| **Profile photo**     | Replaced on update (old deleted).                                                                                              |
| **CV file**           | Replaced on update (old deleted).                                                                                              |
| **Certificate file**  | Required on create, optional on update (replaced if new provided).                                                             |
| **QR code**           | Old file deleted on regeneration.                                                                                              |
| **Project deletion**  | All media files + thumbnail physically deleted. Technologies deleted from DB. Project soft-deleted.                            |
| **User deletion**     | All files (profile photo, CV, certificates, project files, QR) physically deleted. All related records cleaned.                |
| **Revision approval** | Old project media physically deleted. Old thumbnail deleted if changed. Revision media/thumbnail paths transferred to project. |
| **Deletion approval** | All project files physically deleted. Project soft-deleted.                                                                    |

---

## 16. AUDIT LOG GENOME

### 16.1 All Tracked Actions

| Action                       | Trigger                      | User        | Description Pattern                                                                         |
| ---------------------------- | ---------------------------- | ----------- | ------------------------------------------------------------------------------------------- |
| `USER_REGISTER`              | Registration                 | New user ID | "User '{name}' (NIM: {nim}) registered successfully as inactive."                           |
| `USER_LOGIN`                 | Successful login (active)    | User ID     | "User '{name}' logged in successfully."                                                     |
| `USER_LOGIN_FAILED`          | Login attempt (non-active)   | User ID     | "User '{name}' attempted login but account is {status}."                                    |
| `USER_LOGOUT`                | Logout                       | User ID     | "User '{name}' logged out."                                                                 |
| `USER_APPROVED`              | Admin approves user          | Admin       | "Admin menyetujui akun mahasiswa: {name} (Email: {email})"                                  |
| `USER_SUSPENDED`             | Admin suspends user          | Admin       | "Admin mensuspensi akun mahasiswa: {name} (Email: {email})"                                 |
| `USER_ACTIVATED`             | Admin reactivates user       | Admin       | "Admin mengaktifkan kembali akun mahasiswa: {name} (Email: {email})"                        |
| `USER_DELETED`               | Admin soft-deletes user      | Admin       | "Admin menghapus (soft-delete) akun mahasiswa: {name} (Email: {email})"                     |
| `PROJECT_CREATED`            | Mahasiswa creates project    | Mahasiswa   | "Mahasiswa '{name}' membuat project: '{judul}'"                                             |
| `PROJECT_UPDATED`            | Mahasiswa updates project    | Mahasiswa   | "Mahasiswa memperbarui project: '{judul}'"                                                  |
| `PROJECT_DELETED`            | Mahasiswa deletes project    | Mahasiswa   | "Mahasiswa menghapus project: '{judul}'"                                                    |
| `PROJECT_SUBMITTED`          | Mahasiswa submits for review | Mahasiswa   | "Mahasiswa mengajukan project '{judul}' untuk diverifikasi."                                |
| `PROJECT_APPROVED`           | Admin approves project       | Admin       | "Admin menyetujui project: '{judul}' milik {name}"                                          |
| `PROJECT_REJECTED`           | Admin rejects project        | Admin       | "Admin menolak project: '{judul}' milik {name}. Alasan: {reason}"                           |
| `PROJECT_DELETED_BY_ADMIN`   | Admin force-deletes project  | Admin       | "Admin menghapus project: '{judul}'. Alasan: {reason}"                                      |
| `PROJECT_REVISION_REQUESTED` | Mahasiswa submits revision   | Mahasiswa   | "Mahasiswa '{name}' mengajukan revisi untuk project: '{judul}'"                             |
| `PROJECT_REVISION_APPROVED`  | Admin approves revision      | Admin       | "Admin menyetujui revisi project: '{judul}' milik {name}"                                   |
| `PROJECT_REVISION_REJECTED`  | Admin rejects revision       | Admin       | "Admin menolak revisi project: '{judul}' milik {name}. Alasan: {reason}"                    |
| `PROJECT_DELETE_REQUESTED`   | Mahasiswa requests deletion  | Mahasiswa   | "Mahasiswa '{name}' mengajukan permohonan hapus untuk project: '{judul}'. Alasan: {reason}" |
| `PROJECT_DELETE_APPROVED`    | Admin approves deletion      | Admin       | "Admin menyetujui permintaan hapus project: '{judul}' milik {name}"                         |
| `PROJECT_DELETE_REJECTED`    | Admin rejects deletion       | Admin       | "Admin menolak permintaan hapus project: '{judul}' milik {name}. Alasan: {reason}"          |
| `PROJECT_LIKED`              | Visitor likes project        | null        | "IP {ip} menyukai project '{judul}'"                                                        |
| `PROJECT_UNLIKED`            | Visitor unlikes project      | null        | "IP {ip} membatalkan like pada project '{judul}'"                                           |
| `SHOWCASE_ADDED`             | Admin adds to showcase       | Admin       | "Admin menambahkan project '{judul}' ke Campus Showcase."                                   |
| `SHOWCASE_REMOVED`           | Admin removes from showcase  | Admin       | "Admin menghapus project '{judul}' dari Campus Showcase."                                   |

---

## 17. SEEDER GENOME

### 17.1 DatabaseSeeder

Calls: AdminSeeder, SkillSeeder, CategorySeeder. Also creates a test user via factory.

### 17.2 AdminSeeder

Creates default admin:

- Email: `admin@studentcreativehub.local`
- Password: `Admin123!`
- Name: Administrator
- Role: admin
- Status: active
- email_verified_at: now()

### 17.3 CategorySeeder

Creates ~120 categories via `firstOrCreate`. Categories span: Software Development, AI, Cyber Security, Networking, IoT, Multimedia, Game Development, Information Systems, E-Commerce, Research, Robotics, Blockchain, Mobile Apps, Cloud Tech, Data Visualization, Audio/Video, and specific project types.

### 17.4 SkillSeeder

Creates ~200 skills via `firstOrCreate`. Skills span: Programming languages, Web frontend/backend frameworks, Mobile dev, Database management, Cloud platforms, AI/ML tools, DevOps tools, Security tools, Design tools, Multimedia/game tools, Testing frameworks, Architecture patterns, and general tools.

---

## 18. COMPLETE REQUEST FLOWS

### 18.1 Registration Flow

```
Guest → GET /register → Fill form (name, email, password, password_confirmation, nim)
  → POST /register → RegisterController@validator validates input
  → RegisterController@create:
    1. Create User (role=mahasiswa, status=inactive)
    2. Generate unique slug from name
    3. Create Mahasiswa (prodi='-', angkatan=current year)
    4. Log USER_REGISTER
  → registered(): Logout, invalidate session
  → Redirect to /login with success message "waiting for admin approval"
```

### 18.2 Login Flow

```
User → GET /login → Fill email + password
  → POST /login → LoginController authenticates (max 5 attempts, 1 min throttle)
  → authenticated():
    - If active: Log USER_LOGIN
    - If not active: Log USER_LOGIN_FAILED
  → Redirect to /home
  → /home closure: check.status middleware fires
    - If inactive/suspended: Logout + SweetAlert error
    - If active: Redirect by role (admin→admin.dashboard, mahasiswa→mahasiswa.dashboard)
```

### 18.3 Project Creation Flow

```
Mahasiswa → GET /mahasiswa/projects/create → Select category, fill form
  → POST /mahasiswa/projects → ProjectRequest validates
  → ProjectController@store:
    1. Set mahasiswa_id, status='draft'
    2. ProjectService@store:
       a. Generate unique slug (append -N if collision)
       b. Upload thumbnail to projects/thumbnails/
       c. Create Project record
       d. Sync technologies (delete old, create new)
    3. Upload media files if present
    4. Log PROJECT_CREATED
  → Redirect to projects index with success
```

### 18.4 Project Submission Flow

```
Mahasiswa → POST /mahasiswa/projects/{project}/submit
  → ProjectController@submit:
    1. Authorize via ProjectPolicy@submit (must be owner, status in [draft, rejected])
    2. Set status='pending', clear rejection_reason
    3. Log PROJECT_SUBMITTED
  → Redirect with success
```

### 18.5 Project Verification Flow

```
Admin → GET /admin/verifications?status=pending → See pending projects
  → GET /admin/verifications/{project} → Review details, media, technologies

  APPROVE:
  → POST /admin/verifications/{project}/approve
    1. Verify status='pending'
    2. Update: status='approved', rejection_reason=null
    3. Log PROJECT_APPROVED

  REJECT:
  → POST /admin/verifications/{project}/reject
    1. Verify status='pending'
    2. Validate rejection_reason (required, max:1000)
    3. Update: status='rejected', rejection_reason={reason}
    4. Log PROJECT_REJECTED

  DELETE:
  → DELETE /admin/verifications/{project}
    1. Validate admin_delete_reason (required, 10-500 chars)
    2. Delete all media files physically
    3. Delete thumbnail physically
    4. Set admin_delete_reason
    5. Soft-delete project
    6. Log PROJECT_DELETED_BY_ADMIN
```

### 18.6 Project Revision Flow

```
Mahasiswa → GET /mahasiswa/projects/{project}/revision
  → Authorize via ProjectPolicy@requestRevision (must be owner, status='approved')
  → Check no pending revision exists
  → Show revision form pre-filled with current data

  → POST /mahasiswa/projects/{project}/revision
    1. Authorize, check no pending revision
    2. Create ProjectRevision record (status='pending')
    3. Upload thumbnail to thumbnails/ if changed
    4. Create revision technologies
    5. Copy existing media OR upload new media to revision
    6. Log PROJECT_REVISION_REQUESTED

Admin → GET /admin/revisions → See pending revisions
  → GET /admin/revisions/{revision} → Compare original vs revision

  APPROVE:
  → POST /admin/revisions/{revision}/approve (Transaction)
    1. Copy revision data to original project
    2. Replace thumbnail if changed (delete old)
    3. Replace technologies (delete old, create from revision)
    4. Replace media (delete old files, transfer revision media)
    5. Mark revision as 'approved'
    6. Log PROJECT_REVISION_APPROVED

  REJECT:
  → POST /admin/revisions/{revision}/reject
    1. Validate rejection_reason (10-1000 chars)
    2. Mark revision as 'rejected'
    3. Log PROJECT_REVISION_REJECTED
```

### 18.7 Project Deletion Flow

```
Mahasiswa → POST /mahasiswa/projects/{project}/request-delete
  → Authorize via ProjectPolicy@requestDelete (owner, status='approved')
  → Validate deletion_reason (10-1000 chars)
  → Set status='deletion_requested', store deletion_reason
  → Log PROJECT_DELETE_REQUESTED

Admin → GET /admin/deletions → See deletion requests

  APPROVE:
  → POST /admin/deletions/{project}/approve (Transaction)
    1. Delete physical files (media + thumbnail)
    2. Set admin_delete_reason
    3. Soft-delete project
    4. Log PROJECT_DELETE_APPROVED

  REJECT:
  → POST /admin/deletions/{project}/reject
    1. Validate delete_rejection_reason (10-1000 chars)
    2. Set status='approved', store delete_rejection_reason
    3. Log PROJECT_DELETE_REJECTED
```

### 18.8 Like System Flow

```
Visitor → POST /project/{project}/like
  → LikeController@toggleLike:
    1. Check project is approved + public (else 403)
    2. Get visitor IP
    3. If IP already liked → Delete like, log PROJECT_UNLIKED
    4. Else → Create like (project_id + visitor_ip), log PROJECT_LIKED
    5. Redirect back with message
  Note: Unique constraint (project_id, visitor_ip) prevents duplicate likes
```

### 18.9 QR Generation Flow

```
Mahasiswa → POST /mahasiswa/qr/generate
  → QrController@generate:
    1. Get mahasiswa profile
    2. Generate URL: /p/{slug}
    3. Create filename: qr_{slug}_{timestamp}.svg
    4. Ensure qrcodes/ directory exists
    5. Generate SVG (300px, 1px margin) via SimpleSoftwareIO
    6. If existing QR: delete old file, update record
    7. Else: save file, create new record
    8. Redirect back with success
```

### 18.10 Showcase Management Flow

```
Admin → POST /admin/showcase/{project}
  → ShowcaseController@store:
    1. Check project status='approved' (else 403)
    2. Check not already showcased (else error flash)
    3. Create Showcase record (project_id, featured_by=admin_id, featured_at=now)
    4. Log SHOWCASE_ADDED

Admin → DELETE /admin/showcase/{project}
  → ShowcaseController@destroy:
    1. Find showcase record
    2. Delete record
    3. Log SHOWCASE_REMOVED
```

### 18.11 Public Portfolio Flow

```
Visitor → GET /p/{slug}
  → PublicController@profile:
    1. Find Mahasiswa by slug (with projects, achievements, certificates, skills)
    2. Filter projects: only public + approved, with likes count, latest first
    3. Render public profile page
```

### 18.12 Explore Search Flow

```
Visitor → GET /explore?q={keyword}&category={id}&skill={id}&sort={latest|most_liked}
  → PublicController@explore:
    1. Base query: public projects with mahasiswa, category, technologies, likes count
    2. If 'q': search in judul OR mahasiswa.nama_lengkap OR technology_name
    3. If 'category': filter by category_id
    4. If 'skill': filter projects where mahasiswa has that skill
    5. Sort: 'most_liked' → orderByDesc(likes_count), else → latest
    6. Paginate 12 with query string preservation
    7. Pass categories and skills for filter dropdowns
```

### 18.13 Skill Management Flow

```
Mahasiswa → GET /mahasiswa/skills/create → Shows unassigned skills only
  → POST /mahasiswa/skills → Attach skill_id with level to pivot table
  → GET /mahasiswa/skills/{skill}/edit → Edit level
  → PUT /mahasiswa/skills/{skill} → Update pivot level
  → DELETE /mahasiswa/skills/{skill} → Detach from pivot
```

### 18.14 Certificate Management Flow

```
Mahasiswa → GET /mahasiswa/certificates/create
  → POST /mahasiswa/certificates → Upload file to sertifikat/, create record
  → GET /mahasiswa/certificates/{cert} → View detail (ownership checked)
  → GET /mahasiswa/certificates/{cert}/edit → Edit form
  → PUT /mahasiswa/certificates/{cert} → Replace file if new one provided
  → DELETE /mahasiswa/certificates/{cert} → Delete file + record
```

### 18.15 Achievement Management Flow

```
Mahasiswa → GET /mahasiswa/achievements/create
  → POST /mahasiswa/achievements → Create record (no file upload)
  → GET /mahasiswa/achievements/{ach}/edit → Edit form (ownership checked)
  → PUT /mahasiswa/achievements/{ach} → Update record
  → DELETE /mahasiswa/achievements/{ach} → Delete record
```

---

## 19. TECHNICAL DEBT & LIMITATIONS

### 19.1 Unfinished/Partial Features

- **Email verification:** VerificationController exists but User model doesn't implement `MustVerifyEmail` interface. Email verification is scaffolded but not enforced.
- **Password reset:** Configured via laravel/ui but mail driver is `log` in development — emails aren't actually sent.
- **Tailwind CSS:** Listed in package.json devDependencies but project uses Bootstrap 5 (conflict/unused dependency).

### 19.2 Limitations

- **Like system:** IP-based, not user-based. Users behind NAT/proxy share one vote. Easily bypassed by changing IP.
- **Media limit:** Hardcoded max 10 media files per project (checked in controller, not validation).
- **No API routes:** Entirely server-rendered Blade views. No REST API or SPA support.
- **No image optimization:** Uploaded images stored as-is without resizing or compression.
- **No pagination for certificates/achievements:** Uses `->get()` instead of `->paginate()`.
- **Revision media handling:** When no new media is uploaded during revision, existing media paths are copied by reference (not physically duplicated). If original media is deleted during the revision pending period, the path reference becomes stale.
- **Soft deletes inconsistency:** Users and Mahasiswa use SoftDeletes. Projects use SoftDeletes. But categories, skills, certificates, achievements, etc., do hard deletes.

### 19.3 Assumptions

- All mahasiswa register through the web form. No bulk import.
- Admin accounts are only created via seeder (no admin creation UI).
- One admin can manage the entire platform.
- Projects are reviewed manually — no automated content moderation.

### 19.4 Risks

- **File orphaning:** If file deletion fails but DB record is deleted, orphan files accumulate.
- **SQL injection potential:** The explore search uses `LIKE` with raw string concatenation. Laravel's query builder parameterizes these, but it's worth noting.
- **No rate limiting on likes:** Only the unique constraint prevents duplicate likes. A user can rapidly like/unlike.
- **Revision race condition:** No locking mechanism when approving revisions — concurrent approvals could cause data corruption.

### 19.5 Missing Tests

- Only `ExampleTest.php` exists in both Feature and Unit directories.
- No tests for any controller, service, policy, or validation logic.

### 19.6 Scalability Concerns

- **File storage:** All files on local disk. Not suitable for multi-server deployment without shared storage.
- **Like counting:** `withCount('likes')` on every query can be slow with millions of likes.
- **No caching:** Dashboard stats computed on every request.
- **Explore search:** Full-text search across multiple relationships without indexes optimized for search.
- **Audit logs:** No log rotation or archival strategy.

---

## 20. RECONSTRUCTION MODE

### Step 1: Project Initialization

```bash
composer create-project laravel/laravel Student_Creative_Hub
cd Student_Creative_Hub
composer require laravel/ui ^4.6
composer require simplesoftwareio/simple-qrcode ^4.2
php artisan ui bootstrap --auth
npm install
```

### Step 2: Environment Setup

Configure `.env`:

```
APP_NAME="Student Creative Hub"
DB_CONNECTION=mysql
DB_DATABASE=student_creative_hub
DB_USERNAME=root
DB_PASSWORD=
SESSION_DRIVER=database
CACHE_STORE=database
QUEUE_CONNECTION=database
```

### Step 3: Build Database

Run migrations in this exact order (all migrations are in `database/migrations/`):

1. `0001_01_01_000000_create_users_table.php` — users, password_reset_tokens, sessions
2. `0001_01_01_000001_create_cache_table.php` — Laravel cache
3. `0001_01_01_000002_create_jobs_table.php` — Laravel jobs
4. `2026_06_17_000001_create_mahasiswa_table.php` — mahasiswa (FK: user_id)
5. `2026_06_17_000002_create_categories_table.php` — categories
6. `2026_06_17_000003_create_skills_table.php` — skills
7. `2026_06_17_000004_create_mahasiswa_skills_table.php` — pivot (FK: mahasiswa_id, skill_id)
8. `2026_06_17_000005_create_projects_table.php` — projects (FK: mahasiswa_id, category_id)
9. `2026_06_17_000006_create_media_files_table.php` — media_files (FK: project_id)
10. `2026_06_17_000007_create_project_technologies_table.php` — project_technologies (FK: project_id)
11. `2026_06_17_000008_create_certificates_table.php` — certificates (FK: mahasiswa_id)
12. `2026_06_17_000009_create_achievements_table.php` — achievements (FK: mahasiswa_id)
13. `2026_06_17_000010_create_likes_table.php` — likes (FK: project_id, unique: project_id+visitor_ip)
14. `2026_06_17_000011_create_showcases_table.php` — showcases (FK: project_id unique, featured_by)
15. `2026_06_17_000012_create_qr_portfolios_table.php` — qr_portfolios (FK: mahasiswa_id unique)
16. `2026_06_17_000013_create_audit_logs_table.php` — audit_logs (FK: user_id nullable)
17. `2026_06_17_095024_add_rejection_reason_to_projects_table.php` — adds rejection_reason to projects
18. `2026_06_17_184232_add_soft_deletes_and_delete_reason.php` — adds soft_deletes to users, mahasiswa, projects + admin_delete_reason
19. `2026_06_17_184400_add_deletion_requested_to_project_status.php` — alters ENUM to add 'deletion_requested'
20. `2026_06_18_104506_create_project_revisions_table.php` — project_revisions, project_revision_media, project_revision_technologies
21. `2026_06_18_110047_add_deletion_fields_to_projects_table.php` — adds deletion_reason, delete_rejection_reason

```bash
php artisan migrate
php artisan storage:link
```

### Step 4: Build Models

Create all 16 models with exact fillable, relationships, casts, scopes, and methods as documented in Section 6.

**Key points:**

- User: SoftDeletes, hashed password cast, role/status helpers
- Mahasiswa: explicit `$table = 'mahasiswa'`, SoftDeletes
- Project: SoftDeletes, scopes public() and approved()
- Skill/Mahasiswa: BelongsToMany with pivot table `mahasiswa_skills`, withPivot('level'), withTimestamps

### Step 5: Build Services

Create 5 services in `app/Services/`:

1. **FileService** — upload, delete, replace on 'public' disk
2. **ProjectService** — depends on FileService. store (slug generation, thumbnail upload, tech sync), update, uploadMedia, deleteMedia, deleteProject
3. **ProfileService** — depends on FileService. update (photo/CV), completionPercentage (7 criteria)
4. **UserService** — depends on FileService + ProjectService. cleanFiles (cascade file deletion)
5. **AuditLogService** — log action with Auth::id() fallback and request IP

### Step 6: Build Middleware

Create 2 middleware in `app/Http/Middleware/`:

1. **RoleMiddleware** — parameter-based role check, redirect to own dashboard on failure
2. **CheckUserStatus** — logout + SweetAlert for inactive/suspended users

Register in `bootstrap/app.php`:

```php
->withMiddleware(function (Middleware $middleware): void {
    $middleware->alias([
        'role' => \App\Http\Middleware\RoleMiddleware::class,
        'check.status' => \App\Http\Middleware\CheckUserStatus::class,
    ]);
})
```

### Step 7: Build Policy

Create `ProjectPolicy` with 8 methods: viewAny, view, create, update, delete, submit, requestRevision, requestDelete. Each checks role + ownership + project status as documented in Section 11.

### Step 8: Build Form Requests

Create 9 FormRequest classes with exact validation rules as documented in Section 10.

### Step 9: Build Controllers

Create controllers in order:

1. **PublicController** — index, explore, showcase, projectDetail, profile
2. **LikeController** — toggleLike
3. **Auth controllers** — RegisterController (custom validator + create + registered), LoginController (custom authenticated + logout + rate limiting)
4. **Admin controllers** — Dashboard, Category, Skill, ProjectVerification, Showcase, User, AuditLog, ProjectRevision, ProjectDeletion
5. **Mahasiswa controllers** — Dashboard, Profile, Project (with submit, media, revision, requestDelete), Skill, Certificate, Achievement, Qr

### Step 10: Build Routes

Define routes in `routes/web.php` exactly as documented in Section 7:

- Public routes (no middleware)
- `Auth::routes()`
- `/home` closure with auth + check.status
- Admin group: prefix `admin`, middleware `auth, role:admin, check.status`
- Mahasiswa group: prefix `mahasiswa`, middleware `auth, role:mahasiswa, check.status`
- **CRITICAL:** Custom project routes (submit, media, revision, request-delete) must be defined BEFORE `Route::resource('projects', ...)` to avoid route conflicts.

### Step 11: Build Views

1. **Layout** (`layouts/app.blade.php`): Bootstrap 5 + Icons CDN + Chart.js CDN + SweetAlert2 CDN + Vite. Navbar with role-aware menus.
2. **Welcome** (`welcome.blade.php`): Hero carousel + features cards + showcase grid
3. **Admin views**: dashboard (stats + Chart.js charts), CRUD views for categories/skills/users/verifications/revisions/deletions/audit_logs
4. **Mahasiswa views**: dashboard (profile card + stats + QR + latest projects), CRUD views for profile/projects/skills/certificates/achievements
5. **Public views**: explore (search + filters), showcase, profile, project-detail (with like button)
6. **Auth views**: login, register (add NIM field), password reset, verify

### Step 12: Build Seeders

1. **AdminSeeder** — default admin account
2. **CategorySeeder** — ~120 categories via firstOrCreate
3. **SkillSeeder** — ~200 skills via firstOrCreate
4. **DatabaseSeeder** — calls all three + creates test user

### Step 13: Configure AppServiceProvider

```php
public function boot(): void
{
    Paginator::useBootstrapFive();
}
```

### Step 14: Build Frontend

```bash
npm install
npm run build   # or npm run dev for development
```

### Step 15: Seed and Launch

```bash
php artisan db:seed
php artisan serve
```

Login as admin: `admin@studentcreativehub.local` / `Admin123!`

---

---

## APPENDIX A: FRONTEND ASSETS

### Sass Configuration

**File:** `resources/sass/app.scss`

```scss
@import url("https://fonts.bunny.net/css?family=Nunito");
@import "variables";
@import "bootstrap/scss/bootstrap";
```

**File:** `resources/sass/_variables.scss`

```scss
$body-bg: #f8fafc;
$font-family-sans-serif: "Nunito", sans-serif;
$font-size-base: 0.9rem;
$line-height-base: 1.6;
```

### JavaScript Entry

**File:** `resources/js/app.js`

```js
import "./bootstrap";
```

(Uses laravel/ui's bootstrap.js which imports Axios and sets up CSRF headers.)

---

## APPENDIX B: PROJECT LIFECYCLE STATE MACHINE

```
                  ┌──────────┐
                  │  DRAFT   │ ◄─── created
                  └────┬─────┘
                       │ submit
                       ▼
                  ┌──────────┐
         ┌────── │ PENDING  │ ──────┐
         │       └──────────┘       │
         │ approve                  │ reject
         ▼                          ▼
  ┌──────────────┐          ┌──────────────┐
  │  APPROVED    │          │  REJECTED    │
  └──┬───┬───┬───┘          └──────┬───────┘
     │   │   │                     │
     │   │   │ request_delete      │ edit & resubmit
     │   │   ▼                     ▼
     │   │ ┌─────────────────┐  returns to PENDING
     │   │ │DELETION_REQUESTED│
     │   │ └────┬────────┬───┘
     │   │      │        │
     │   │  approve    reject
     │   │      │        │
     │   │      ▼        ▼
     │   │   SOFT-    back to APPROVED
     │   │   DELETED  (with delete_rejection_reason)
     │   │
     │   │ request_revision → creates ProjectRevision (status=pending)
     │   │                     → revision approved: project updated in place
     │   │                     → revision rejected: revision marked rejected, project unchanged
     │   │
     │   └─── admin showcase: creates Showcase record
     │
     └─── admin force-delete: soft-delete with admin_delete_reason
```

---

## APPENDIX C: COMPLETE MIGRATION SQL (Reference)

The final state of the `projects` table after all migrations includes these columns:

```
id, mahasiswa_id, category_id, judul, slug, deskripsi, thumbnail,
project_url, github_url, visibility, status (ENUM: draft,pending,approved,rejected,deletion_requested DEFAULT 'draft'),
rejection_reason, admin_delete_reason, deletion_reason, delete_rejection_reason,
created_at, updated_at, deleted_at
```

The `users` table after all migrations:

```
id, name, email (unique), email_verified_at, password, role (ENUM: admin,mahasiswa DEFAULT 'mahasiswa'),
status (ENUM: active,inactive,suspended DEFAULT 'active'), remember_token,
created_at, updated_at, deleted_at
```

---

## APPENDIX D: HOME ROUTE REDIRECT LOGIC

The `/home` route is defined as a closure (not a controller):

```php
Route::get('/home', function () {
    if (Auth::user()->isAdmin()) {
        return redirect()->route('admin.dashboard');
    }
    return redirect()->route('mahasiswa.dashboard');
})->middleware(['auth', 'check.status']);
```

Both LoginController and RegisterController set `$redirectTo = '/home'`, which triggers this redirect logic. The `check.status` middleware ensures inactive users are immediately logged out.

---

## APPENDIX E: REGISTRATION POST-FLOW DETAILS

After registration:

1. User is created with `status='inactive'` (pending admin approval)
2. Mahasiswa profile auto-created with:
    - `prodi = '-'` (placeholder)
    - `angkatan = current year`
    - `slug = Str::slug(name)` with collision avoidance (-1, -2, etc.)
3. User is **immediately logged out** (`$this->guard()->logout()`)
4. Session is invalidated and CSRF token regenerated
5. Redirect to `/login` with flash: "Akun berhasil dibuat dan sedang menunggu persetujuan Admin."

This means new users **cannot** access the platform until an admin explicitly approves them via `admin.users.approve`.

---

## APPENDIX F: SWEETALERT2 INTEGRATION

The layout includes SweetAlert2 CDN. The CheckUserStatus middleware passes `swal_error` flash data:

```php
$alertData = [
    'title' => 'Account Not Yet Verified',
    'message' => 'Your account is still waiting for Admin approval.',
    'type' => 'info'  // or 'error' for suspended
];
return redirect('/login')->with('swal_error', $alertData);
```

The login view should consume this to display a SweetAlert popup. Standard `session('success')` and `session('error')` flashes are used throughout for Bootstrap alerts.

---

## APPENDIX G: CHART.JS CONFIGURATION

### Admin Dashboard Doughnut Chart (Status Distribution)

- **Type:** doughnut
- **Labels:** Approved, Pending, Rejected, Draft
- **Colors:** #198754 (green), #ffc107 (yellow), #dc3545 (red), #6c757d (gray)
- **Options:** cutout 70%, legend at bottom, maintainAspectRatio false

### Admin Dashboard Bar Chart (Projects per Category)

- **Type:** bar
- **Data:** Top 7 categories by project count
- **Color:** #0d6efd (Bootstrap primary blue)
- **Options:** y-axis starts at 0 with stepSize 1, x-axis grid hidden, no legend

---

> **END OF GENOME**
> This document contains the complete genetic code of Student Creative Hub. Every table, every relationship, every route, every business rule, every workflow, and every implementation detail required to reconstruct the system from scratch is documented above.
