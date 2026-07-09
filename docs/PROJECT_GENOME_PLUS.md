# PROJECT_GENOME_PLUS.md — The Ultimate Knowledge Archive

> **Project:** Student Creative Hub  
> **Framework:** Laravel 12 (PHP 8.2+)  
> **Frontend:** Bootstrap 5 + Sass + Vite 7  
> **Database:** MySQL  
> **Purpose:** Complete source code preservation and reconstruction blueprint  
> **Scope:** Every file, every line of logic, every business rule extracted from the live codebase

---

## TABLE OF CONTENTS

1. [Project Identity](#1-project-identity)
2. [Complete Project Tree](#2-complete-project-tree)
3. [Database Genome](#3-database-genome)
4. [Model Genome](#4-model-genome)
5. [Route Genome](#5-route-genome)
6. [Controller Genome](#6-controller-genome)
7. [Service Genome](#7-service-genome)
8. [Validation Genome](#8-validation-genome)
9. [Policy & Security Genome](#9-policy--security-genome)
10. [View Genome](#10-view-genome)
11. [UI Screen Inventory](#11-ui-screen-inventory)
12. [Dashboard Genome](#12-dashboard-genome)
13. [File Storage Genome](#13-file-storage-genome)
14. [Audit Log Genome](#14-audit-log-genome)
15. [Request Flow Genome](#15-request-flow-genome)
16. [Dependency Genome](#16-dependency-genome)
17. [Configuration Genome](#17-configuration-genome)
18. [Known Limitations & Technical Debt](#18-known-limitations--technical-debt)
19. [Reconstruction Blueprint](#19-reconstruction-blueprint)
20. [AI Handover Section](#20-ai-handover-section)

---

## 1. PROJECT IDENTITY

### 1.1 Project Name

**Student Creative Hub** — A digital portfolio and showcase platform for university students.

### 1.2 Purpose

A centralized platform where students of Universitas Malikussaleh can:

- Build and maintain a professional digital portfolio
- Upload and manage creative/technical projects
- Store certificates and achievements
- Have their best work featured in a Campus Showcase curated by admins
- Generate QR codes linking to their public profile
- Get their projects reviewed and approved by administrators

### 1.3 Core Business Goals

1. Provide students with a professional online portfolio presence
2. Create a curated showcase of the best student work for industry visibility
3. Maintain quality control through admin verification workflows
4. Enable public exploration of student projects with advanced search
5. Track all system actions through comprehensive audit logging

### 1.4 Target Users

| Role               | Description                                                                                                         |
| ------------------ | ------------------------------------------------------------------------------------------------------------------- |
| **Admin**          | University staff who manage users, verify projects, curate showcases, manage categories/skills, and view audit logs |
| **Mahasiswa**      | University students who build portfolios, upload projects, manage skills/certificates/achievements                  |
| **Public Visitor** | Anyone browsing the explore page, showcase, project details, and public profiles (no login required)                |

### 1.5 Main Features

- **Registration with Admin Approval** — New accounts start as `inactive`, require admin activation
- **Project Lifecycle** — Draft → Submit → Pending → Approved/Rejected → Revision/Deletion workflows
- **Advanced Explore Search** — Filter by keyword, category, skill; sort by latest or most liked
- **Campus Showcase** — Admin-curated featured projects displayed on homepage
- **IP-Based Like System** — Anonymous likes tracked by visitor IP address
- **QR Portfolio Generator** — SVG QR codes linking to public student profiles
- **Profile Completion Tracker** — Percentage-based completion meter
- **Comprehensive Audit Logging** — 25+ tracked actions across the system
- **Project Revision System** — Propose changes to approved projects via admin review
- **Project Deletion Request** — Students request deletion of approved projects, admin approves/rejects

### 1.6 Functional Modules

| Module                     | Description                                                  |
| -------------------------- | ------------------------------------------------------------ |
| Authentication             | Registration, login, logout, password reset (laravel/ui)     |
| Public Pages               | Homepage, Explore, Showcase, Project Detail, Public Profile  |
| Admin Dashboard            | Statistics, charts, top projects                             |
| Admin User Management      | Approve, suspend, activate, delete users                     |
| Admin Project Verification | Approve, reject, delete projects                             |
| Admin Showcase Management  | Add/remove featured projects                                 |
| Admin Category/Skill CRUD  | Manage master data tables                                    |
| Admin Audit Logs           | Searchable activity log viewer                               |
| Admin Revision Management  | Approve/reject project revisions                             |
| Admin Deletion Management  | Approve/reject deletion requests                             |
| Mahasiswa Dashboard        | Profile completion, stats overview, QR code, latest projects |
| Mahasiswa Profile          | Edit personal data, photo, CV                                |
| Mahasiswa Projects         | Create, edit, submit, delete, revision, deletion request     |
| Mahasiswa Skills           | Attach/detach skills with proficiency levels                 |
| Mahasiswa Certificates     | Upload, view, edit, delete certificates with files           |
| Mahasiswa Achievements     | Create, edit, delete achievement records                     |
| Mahasiswa QR Generator     | Generate/regenerate QR code for public profile               |

---

## 2. COMPLETE PROJECT TREE

```
Student_Creative_Hub/
├── app/
│   ├── Http/
│   │   ├── Controllers/
│   │   │   ├── Admin/
│   │   │   │   ├── AuditLogController.php          — Audit log viewer with search
│   │   │   │   ├── CategoryController.php           — Category CRUD (index,create,store,edit,update,destroy)
│   │   │   │   ├── DashboardController.php          — Admin dashboard with stats/charts
│   │   │   │   ├── ProjectDeletionController.php    — Approve/reject deletion requests
│   │   │   │   ├── ProjectRevisionController.php    — Approve/reject project revisions
│   │   │   │   ├── ProjectVerificationController.php — Approve/reject/delete projects
│   │   │   │   ├── ShowcaseController.php           — Add/remove showcase items
│   │   │   │   ├── SkillController.php              — Skill CRUD with category filter
│   │   │   │   └── UserController.php               — User approval, suspension, deletion
│   │   │   ├── Auth/
│   │   │   │   ├── ConfirmPasswordController.php    — laravel/ui default
│   │   │   │   ├── ForgotPasswordController.php     — laravel/ui default
│   │   │   │   ├── LoginController.php              — Login with audit logging, rate limiting
│   │   │   │   ├── RegisterController.php           — Registration with mahasiswa creation, immediate logout
│   │   │   │   ├── ResetPasswordController.php      — laravel/ui default
│   │   │   │   └── VerificationController.php       — laravel/ui default
│   │   │   ├── Mahasiswa/
│   │   │   │   ├── AchievementController.php        — Achievement CRUD (no show)
│   │   │   │   ├── CertificateController.php        — Certificate CRUD with file handling
│   │   │   │   ├── DashboardController.php          — Student dashboard with profile completion
│   │   │   │   ├── ProfileController.php            — Profile edit/update
│   │   │   │   ├── ProjectController.php            — Full project lifecycle management
│   │   │   │   ├── QrController.php                 — QR code generation
│   │   │   │   └── SkillController.php              — Student skill attachment
│   │   │   ├── Controller.php                       — Base controller with AuthorizesRequests, ValidatesRequests
│   │   │   ├── HomeController.php                   — Default laravel/ui home (unused, /home redirects)
│   │   │   ├── LikeController.php                   — Toggle like by IP with audit log
│   │   │   └── PublicController.php                 — Homepage, explore, showcase, project detail, profile
│   │   ├── Middleware/
│   │   │   ├── CheckUserStatus.php                  — Logout inactive/suspended users with SweetAlert
│   │   │   └── RoleMiddleware.php                   — Block cross-role access, redirect to own dashboard
│   │   └── Requests/
│   │       ├── Admin/
│   │       │   ├── CategoryRequest.php              — Category validation (nama_kategori unique)
│   │       │   ├── RejectProjectRequest.php         — Rejection reason validation
│   │       │   └── SkillRequest.php                 — Skill validation (nama_skill unique, kategori enum)
│   │       └── Mahasiswa/
│   │           ├── AchievementRequest.php           — Achievement validation (tahun min:2000)
│   │           ├── CertificateRequest.php           — Certificate validation (file required on POST)
│   │           ├── MahasiswaSkillRequest.php        — Skill attachment validation (level enum)
│   │           ├── MediaFileRequest.php             — Media upload validation (max:20MB)
│   │           ├── ProfileRequest.php               — Profile validation (photo, CV file rules)
│   │           └── ProjectRequest.php               — Project validation (thumbnail, media, visibility)
│   ├── Models/
│   │   ├── Achievement.php                          — Student achievement records
│   │   ├── AuditLog.php                             — System-wide activity tracking
│   │   ├── Category.php                             — Project categories (~120 seeded)
│   │   ├── Certificate.php                          — Student certificates with file attachments
│   │   ├── Like.php                                 — IP-based project likes
│   │   ├── Mahasiswa.php                            — Student profile (extended user data)
│   │   ├── MediaFile.php                            — Project media attachments
│   │   ├── Project.php                              — Core project entity with lifecycle
│   │   ├── ProjectRevision.php                      — Proposed changes to approved projects
│   │   ├── ProjectRevisionMedia.php                 — Media files for revisions
│   │   ├── ProjectRevisionTechnology.php            — Technologies for revisions
│   │   ├── ProjectTechnology.php                    — Technologies used in projects
│   │   ├── QrPortfolio.php                          — QR code linking to public profile
│   │   ├── Showcase.php                             — Admin-curated featured projects
│   │   ├── Skill.php                                — Master skill list (~200 seeded)
│   │   └── User.php                                 — Authentication user with role/status
│   ├── Policies/
│   │   └── ProjectPolicy.php                        — 8 authorization methods for project actions
│   ├── Providers/
│   │   └── AppServiceProvider.php                   — Paginator::useBootstrapFive()
│   └── Services/
│       ├── AuditLogService.php                      — Centralized audit logging
│       ├── FileService.php                          — File upload/delete/replace operations
│       ├── ProfileService.php                       — Profile update + completion percentage
│       ├── ProjectService.php                       — Project CRUD, media, technology sync
│       └── UserService.php                          — Cascading file cleanup before user deletion
├── bootstrap/
│   ├── app.php                                      — Application configuration, middleware aliases
│   ├── cache/                                       — Framework cache files
│   └── providers.php                                — Service provider registration
├── config/
│   ├── app.php                                      — Application config
│   ├── auth.php                                     — Auth guards, providers, password reset
│   ├── cache.php                                    — Cache configuration
│   ├── database.php                                 — Database connections (MySQL active)
│   ├── filesystems.php                              — Storage disks (local, public, s3)
│   ├── logging.php                                  — Log channels
│   ├── mail.php                                     — Mail configuration (log driver)
│   ├── queue.php                                    — Queue configuration
│   ├── services.php                                 — Third-party service keys
│   └── session.php                                  — Session config (database driver)
├── database/
│   ├── factories/
│   │   └── UserFactory.php                          — User factory for testing
│   ├── migrations/
│   │   ├── 0001_01_01_000000_create_users_table.php           — users, password_reset_tokens, sessions
│   │   ├── 0001_01_01_000001_create_cache_table.php           — cache tables
│   │   ├── 0001_01_01_000002_create_jobs_table.php            — jobs tables
│   │   ├── 2026_06_17_000001_create_mahasiswa_table.php       — mahasiswa (student profiles)
│   │   ├── 2026_06_17_000002_create_categories_table.php      — categories
│   │   ├── 2026_06_17_000003_create_skills_table.php          — skills
│   │   ├── 2026_06_17_000004_create_mahasiswa_skills_table.php — pivot table
│   │   ├── 2026_06_17_000005_create_projects_table.php        — projects
│   │   ├── 2026_06_17_000006_create_media_files_table.php     — media_files
│   │   ├── 2026_06_17_000007_create_project_technologies_table.php — project_technologies
│   │   ├── 2026_06_17_000008_create_certificates_table.php    — certificates
│   │   ├── 2026_06_17_000009_create_achievements_table.php    — achievements
│   │   ├── 2026_06_17_000010_create_likes_table.php           — likes
│   │   ├── 2026_06_17_000011_create_showcases_table.php       — showcases
│   │   ├── 2026_06_17_000012_create_qr_portfolios_table.php   — qr_portfolios
│   │   ├── 2026_06_17_000013_create_audit_logs_table.php      — audit_logs
│   │   ├── 2026_06_17_095024_add_rejection_reason_to_projects_table.php
│   │   ├── 2026_06_17_184232_add_soft_deletes_and_delete_reason.php
│   │   ├── 2026_06_17_184400_add_deletion_requested_to_project_status.php
│   │   ├── 2026_06_18_104506_create_project_revisions_table.php
│   │   └── 2026_06_18_110047_add_deletion_fields_to_projects_table.php
│   ├── seeders/
│   │   ├── AdminSeeder.php                          — Creates admin user
│   │   ├── CategorySeeder.php                       — Seeds ~120 categories
│   │   ├── DatabaseSeeder.php                       — Orchestrates all seeders
│   │   └── SkillSeeder.php                          — Seeds ~200 skills
│   └── database.sqlite                              — SQLite database (unused, MySQL is active)
├── public/
│   ├── build/                                       — Vite compiled assets
│   ├── .htaccess                                    — Apache rewrite rules
│   ├── favicon.ico
│   ├── index.php                                    — Application entry point
│   └── robots.txt
├── resources/
│   ├── css/
│   │   └── app.css                                  — Empty/default CSS
│   ├── js/
│   │   ├── app.js                                   — import './bootstrap'
│   │   └── bootstrap.js                             — Axios setup
│   ├── sass/
│   │   ├── _variables.scss                          — Bootstrap variable overrides
│   │   └── app.scss                                 — Main SCSS entry (Nunito + Bootstrap)
│   └── views/
│       ├── admin/
│       │   ├── audit_logs/
│       │   │   └── index.blade.php                  — Searchable audit log list
│       │   ├── categories/
│       │   │   ├── index.blade.php                  — Category list with pagination
│       │   │   ├── create.blade.php                 — Category creation form
│       │   │   └── edit.blade.php                   — Category edit form
│       │   ├── deletions/
│       │   │   └── index.blade.php                  — Deletion request management
│       │   ├── revisions/
│       │   │   ├── index.blade.php                  — Revision request list
│       │   │   └── show.blade.php                   — Side-by-side revision comparison
│       │   ├── skills/
│       │   │   ├── index.blade.php                  — Skill list with category sort
│       │   │   ├── create.blade.php                 — Skill creation form
│       │   │   └── edit.blade.php                   — Skill edit form
│       │   ├── users/
│       │   │   └── index.blade.php                  — User management with status filters
│       │   ├── verifications/
│       │   │   ├── index.blade.php                  — Project verification queue
│       │   │   └── show.blade.php                   — Project detail for admin review
│       │   └── dashboard.blade.php                  — Stats cards, Chart.js charts, top projects
│       ├── auth/
│       │   ├── passwords/
│       │   │   ├── email.blade.php                  — Password reset email form
│       │   │   └── reset.blade.php                  — Password reset form
│       │   ├── login.blade.php                      — Login form with SweetAlert error support
│       │   ├── register.blade.php                   — Registration form (name, email, NIM, password)
│       │   └── verify.blade.php                     — Email verification notice
│       ├── layouts/
│       │   └── app.blade.php                        — Master layout (CDN: Bootstrap Icons, Chart.js, SweetAlert2)
│       ├── mahasiswa/
│       │   ├── achievements/
│       │   │   ├── index.blade.php                  — Achievement list
│       │   │   ├── create.blade.php                 — Achievement creation form
│       │   │   └── edit.blade.php                   — Achievement edit form
│       │   ├── certificates/
│       │   │   ├── index.blade.php                  — Certificate list
│       │   │   ├── create.blade.php                 — Certificate creation form
│       │   │   ├── edit.blade.php                   — Certificate edit form
│       │   │   └── show.blade.php                   — Certificate detail view
│       │   ├── profile/
│       │   │   └── edit.blade.php                   — Profile edit form with completion meter
│       │   ├── projects/
│       │   │   ├── index.blade.php                  — Project list with status badges
│       │   │   ├── create.blade.php                 — Project creation form
│       │   │   ├── edit.blade.php                   — Project edit form with media management
│       │   │   └── revision.blade.php               — Revision request form
│       │   ├── skills/
│       │   │   ├── index.blade.php                  — Attached skills list
│       │   │   ├── create.blade.php                 — Skill attachment form
│       │   │   └── edit.blade.php                   — Skill level edit form
│       │   └── dashboard.blade.php                  — Profile card, stats, QR code, latest projects
│       ├── public/
│       │   ├── explore.blade.php                    — Advanced search with filters
│       │   ├── profile.blade.php                    — Public student profile
│       │   ├── project-detail.blade.php             — Project detail with like button
│       │   └── showcase.blade.php                   — Campus showcase grid
│       ├── home.blade.php                           — Default laravel/ui dashboard (unused)
│       └── welcome.blade.php                        — Homepage with hero, features, showcase carousel
├── routes/
│   ├── console.php                                  — Artisan console routes
│   └── web.php                                      — All web routes (99 lines)
├── storage/
│   ├── app/
│   │   ├── public/
│   │   │   ├── cv/                                  — Student CV files (PDF)
│   │   │   ├── foto_profil/                         — Profile photos
│   │   │   ├── media/                               — Project media files
│   │   │   ├── projects/                            — Project-related uploads
│   │   │   │   ├── media/                           — Media gallery files
│   │   │   │   └── thumbnails/                      — Project thumbnails
│   │   │   ├── qrcodes/                             — Generated QR code SVGs
│   │   │   ├── sertifikat/                          — Certificate files
│   │   │   └── thumbnails/                          — Additional thumbnail storage
│   │   └── private/                                 — Private storage
│   ├── framework/                                   — Framework cache/sessions/views
│   └── logs/                                        — Application logs
├── tests/
│   ├── Feature/
│   │   └── ExampleTest.php                          — Placeholder test
│   ├── Unit/
│   │   └── ExampleTest.php                          — Placeholder test
│   └── TestCase.php                                 — Base test case
├── .env                                             — Environment configuration (MySQL)
├── .env.example                                     — Environment template
├── composer.json                                    — PHP dependencies
├── package.json                                     — Node.js dependencies
├── vite.config.js                                   — Vite build configuration
├── phpunit.xml                                      — PHPUnit configuration
└── student_creative_hub.sql                         — Database backup/export
```

---

## 3. DATABASE GENOME

### 3.1 Entity Relationship Diagram

```
users (1) ──< (1) mahasiswa
mahasiswa (1) ──< (N) projects
mahasiswa (N) >──< (N) skills  [via mahasiswa_skills pivot]
mahasiswa (1) ──< (N) certificates
mahasiswa (1) ──< (N) achievements
mahasiswa (1) ──< (1) qr_portfolios
projects (1) ──< (N) media_files
projects (1) ──< (N) project_technologies
projects (1) ──< (N) likes
projects (1) ──< (1) showcases
projects (1) ──< (N) project_revisions
project_revisions (1) ──< (N) project_revision_media
project_revisions (1) ──< (N) project_revision_technologies
categories (1) ──< (N) projects
users (1) ──< (N) audit_logs
users (1) ──< (N) showcases [as featured_by]
```

### 3.2 Table: users

| Column            | Type                                  | Nullable | Default        | Index   | Notes                                   |
| ----------------- | ------------------------------------- | -------- | -------------- | ------- | --------------------------------------- |
| id                | bigint unsigned                       | NO       | auto_increment | PRIMARY |                                         |
| name              | varchar(255)                          | NO       | —              | —       | Display name                            |
| email             | varchar(255)                          | NO       | —              | UNIQUE  | Login credential                        |
| email_verified_at | timestamp                             | YES      | NULL           | —       | Not enforced in app                     |
| password          | varchar(255)                          | NO       | —              | —       | Bcrypt hashed                           |
| role              | enum('admin','mahasiswa')             | NO       | 'mahasiswa'    | —       | Role-based access                       |
| status            | enum('active','inactive','suspended') | NO       | 'active'       | —       | Account lifecycle                       |
| remember_token    | varchar(100)                          | YES      | NULL           | —       | Laravel remember me                     |
| created_at        | timestamp                             | YES      | NULL           | —       |                                         |
| updated_at        | timestamp                             | YES      | NULL           | —       |                                         |
| deleted_at        | timestamp                             | YES      | NULL           | —       | Soft delete (added in migration 184232) |

**Traits:** SoftDeletes, HasFactory, Notifiable  
**Business Rule:** New registrations create users with `role=mahasiswa, status=inactive`. Admin seeder creates `role=admin, status=active`.

### 3.3 Table: password_reset_tokens

| Column     | Type         | Nullable | Default | Index   |
| ---------- | ------------ | -------- | ------- | ------- |
| email      | varchar(255) | NO       | —       | PRIMARY |
| token      | varchar(255) | NO       | —       | —       |
| created_at | timestamp    | YES      | NULL    | —       |

### 3.4 Table: sessions

| Column        | Type            | Nullable | Default | Index   |
| ------------- | --------------- | -------- | ------- | ------- |
| id            | varchar(255)    | NO       | —       | PRIMARY |
| user_id       | bigint unsigned | YES      | NULL    | INDEX   |
| ip_address    | varchar(45)     | YES      | NULL    | —       |
| user_agent    | text            | YES      | NULL    | —       |
| payload       | longtext        | NO       | —       | —       |
| last_activity | int             | NO       | —       | INDEX   |

### 3.5 Table: mahasiswa

| Column       | Type            | Nullable | Default        | Index                          | Notes                                   |
| ------------ | --------------- | -------- | -------------- | ------------------------------ | --------------------------------------- |
| id           | bigint unsigned | NO       | auto_increment | PRIMARY                        |                                         |
| user_id      | bigint unsigned | NO       | —              | FK→users(id) ON DELETE CASCADE |                                         |
| nim          | varchar(20)     | NO       | —              | UNIQUE, INDEX                  | Student ID number                       |
| slug         | varchar(255)    | NO       | —              | UNIQUE                         | URL-friendly identifier                 |
| nama_lengkap | varchar(255)    | NO       | —              | INDEX                          | Full name                               |
| prodi        | varchar(100)    | NO       | —              | —                              | Study program (default: '-')            |
| angkatan     | year            | NO       | —              | —                              | Enrollment year                         |
| foto_profil  | varchar(255)    | YES      | NULL           | —                              | Profile photo path                      |
| bio          | text            | YES      | NULL           | —                              | Personal bio                            |
| github       | varchar(255)    | YES      | NULL           | —                              | GitHub URL                              |
| linkedin     | varchar(255)    | YES      | NULL           | —                              | LinkedIn URL                            |
| instagram    | varchar(255)    | YES      | NULL           | —                              | Instagram handle/URL                    |
| cv_file      | varchar(255)    | YES      | NULL           | —                              | CV/Resume file path                     |
| created_at   | timestamp       | YES      | NULL           | —                              |                                         |
| updated_at   | timestamp       | YES      | NULL           | —                              |                                         |
| deleted_at   | timestamp       | YES      | NULL           | —                              | Soft delete (added in migration 184232) |

**Table name override:** `protected $table = 'mahasiswa'` (not `mahasiswas`)

### 3.6 Table: categories

| Column        | Type            | Nullable | Default        | Index   |
| ------------- | --------------- | -------- | -------------- | ------- |
| id            | bigint unsigned | NO       | auto_increment | PRIMARY |
| nama_kategori | varchar(100)    | NO       | —              | UNIQUE  |
| created_at    | timestamp       | YES      | NULL           | —       |
| updated_at    | timestamp       | YES      | NULL           | —       |

**Seeded with ~120 categories** spanning Software Development, AI, Cyber Security, IoT, Multimedia, Game Development, Information Systems, E-Commerce, Research, Robotics, Blockchain, Mobile Apps, Cloud Tech, Data Visualization, Audio/Video, and Specific Projects.

### 3.7 Table: skills

| Column     | Type            | Nullable | Default        | Index   |
| ---------- | --------------- | -------- | -------------- | ------- |
| id         | bigint unsigned | NO       | auto_increment | PRIMARY |
| nama_skill | varchar(100)    | NO       | —              | UNIQUE  |
| kategori   | varchar(100)    | YES      | NULL           | —       |
| created_at | timestamp       | YES      | NULL           | —       |
| updated_at | timestamp       | YES      | NULL           | —       |

**Skill Categories (hardcoded in SkillController):**
Programming, Database, UI/UX Design, Graphic Design, Multimedia, Networking, Cloud Computing, Cyber Security, Soft Skills

**Seeded with ~200 skills** across 14 subcategories.

### 3.8 Table: mahasiswa_skills (Pivot)

| Column       | Type                                       | Nullable | Default        | Index                              |
| ------------ | ------------------------------------------ | -------- | -------------- | ---------------------------------- |
| id           | bigint unsigned                            | NO       | auto_increment | PRIMARY                            |
| mahasiswa_id | bigint unsigned                            | NO       | —              | FK→mahasiswa(id) ON DELETE CASCADE |
| skill_id     | bigint unsigned                            | NO       | —              | FK→skills(id) ON DELETE CASCADE    |
| level        | enum('beginner','intermediate','advanced') | NO       | 'beginner'     | —                                  |
| created_at   | timestamp                                  | YES      | NULL           | —                                  |
| updated_at   | timestamp                                  | YES      | NULL           | —                                  |

**Note:** Migration uses lowercase enum values (`beginner`, `intermediate`, `advanced`), but MahasiswaSkillRequest validates `Beginner`, `Intermediate`, `Advanced` (capitalized). This is a known mismatch — the FormRequest validation passes capitalized values but the database enum expects lowercase. This works because MySQL enum is case-insensitive by default.

### 3.9 Table: projects

| Column                  | Type                                                               | Nullable | Default        | Index                                       | Notes                                 |
| ----------------------- | ------------------------------------------------------------------ | -------- | -------------- | ------------------------------------------- | ------------------------------------- |
| id                      | bigint unsigned                                                    | NO       | auto_increment | PRIMARY                                     |                                       |
| mahasiswa_id            | bigint unsigned                                                    | NO       | —              | FK→mahasiswa(id) ON DELETE CASCADE, INDEX   |                                       |
| category_id             | bigint unsigned                                                    | NO       | —              | FK→categories(id) ON DELETE RESTRICT, INDEX |                                       |
| judul                   | varchar(255)                                                       | NO       | —              | INDEX                                       | Project title                         |
| slug                    | varchar(255)                                                       | NO       | —              | UNIQUE                                      | URL-friendly identifier               |
| deskripsi               | text                                                               | NO       | —              | —                                           | Description                           |
| thumbnail               | varchar(255)                                                       | NO       | —              | —                                           | Thumbnail file path                   |
| project_url             | varchar(255)                                                       | YES      | NULL           | —                                           | Live demo URL                         |
| github_url              | varchar(255)                                                       | YES      | NULL           | —                                           | GitHub repository URL                 |
| visibility              | enum('public','private')                                           | NO       | 'public'       | —                                           | Visibility setting                    |
| status                  | enum('draft','pending','approved','rejected','deletion_requested') | NO       | 'draft'        | INDEX                                       | Lifecycle status                      |
| rejection_reason        | text                                                               | YES      | NULL           | —                                           | Admin's rejection explanation         |
| admin_delete_reason     | text                                                               | YES      | NULL           | —                                           | Admin's delete explanation            |
| deletion_reason         | text                                                               | YES      | NULL           | —                                           | Student's deletion request reason     |
| delete_rejection_reason | text                                                               | YES      | NULL           | —                                           | Admin's reason for rejecting deletion |
| created_at              | timestamp                                                          | YES      | NULL           | —                                           |                                       |
| updated_at              | timestamp                                                          | YES      | NULL           | —                                           |                                       |
| deleted_at              | timestamp                                                          | YES      | NULL           | —                                           | Soft delete                           |

**Status Enum Evolution:**

- Initial migration: `draft, pending, approved, rejected` (default: `pending`)
- Migration 184400: Added `deletion_requested`, changed default to `draft`
- Note: Default was changed from `pending` to `draft` in the ALTER TABLE statement

### 3.10 Table: media_files

| Column     | Type            | Nullable | Default        | Index                             |
| ---------- | --------------- | -------- | -------------- | --------------------------------- |
| id         | bigint unsigned | NO       | auto_increment | PRIMARY                           |
| project_id | bigint unsigned | NO       | —              | FK→projects(id) ON DELETE CASCADE |
| file_name  | varchar(255)    | NO       | —              | —                                 |
| file_path  | varchar(255)    | NO       | —              | —                                 |
| file_type  | varchar(50)     | NO       | —              | —                                 |
| created_at | timestamp       | YES      | NULL           | —                                 |
| updated_at | timestamp       | YES      | NULL           | —                                 |

### 3.11 Table: project_technologies

| Column          | Type            | Nullable | Default        | Index                             |
| --------------- | --------------- | -------- | -------------- | --------------------------------- |
| id              | bigint unsigned | NO       | auto_increment | PRIMARY                           |
| project_id      | bigint unsigned | NO       | —              | FK→projects(id) ON DELETE CASCADE |
| technology_name | varchar(100)    | NO       | —              | —                                 |
| created_at      | timestamp       | YES      | NULL           | —                                 |
| updated_at      | timestamp       | YES      | NULL           | —                                 |

### 3.12 Table: certificates

| Column          | Type            | Nullable | Default        | Index                              |
| --------------- | --------------- | -------- | -------------- | ---------------------------------- |
| id              | bigint unsigned | NO       | auto_increment | PRIMARY                            |
| mahasiswa_id    | bigint unsigned | NO       | —              | FK→mahasiswa(id) ON DELETE CASCADE |
| nama_kegiatan   | varchar(255)    | NO       | —              | —                                  |
| penyelenggara   | varchar(255)    | NO       | —              | —                                  |
| tahun           | year            | NO       | —              | —                                  |
| file_sertifikat | varchar(255)    | NO       | —              | —                                  |
| created_at      | timestamp       | YES      | NULL           | —                                  |
| updated_at      | timestamp       | YES      | NULL           | —                                  |

### 3.13 Table: achievements

| Column       | Type            | Nullable | Default        | Index                              |
| ------------ | --------------- | -------- | -------------- | ---------------------------------- |
| id           | bigint unsigned | NO       | auto_increment | PRIMARY                            |
| mahasiswa_id | bigint unsigned | NO       | —              | FK→mahasiswa(id) ON DELETE CASCADE |
| judul        | varchar(255)    | NO       | —              | —                                  |
| level        | varchar(100)    | NO       | —              | —                                  |
| tahun        | year            | NO       | —              | —                                  |
| deskripsi    | text            | YES      | NULL           | —                                  |
| created_at   | timestamp       | YES      | NULL           | —                                  |
| updated_at   | timestamp       | YES      | NULL           | —                                  |

### 3.14 Table: likes

| Column     | Type            | Nullable | Default        | Index                             |
| ---------- | --------------- | -------- | -------------- | --------------------------------- |
| id         | bigint unsigned | NO       | auto_increment | PRIMARY                           |
| project_id | bigint unsigned | NO       | —              | FK→projects(id) ON DELETE CASCADE |
| visitor_ip | varchar(45)     | NO       | —              | —                                 |
| created_at | timestamp       | YES      | NULL           | —                                 |
| updated_at | timestamp       | YES      | NULL           | —                                 |

**Unique Constraint:** `UNIQUE (project_id, visitor_ip)` — one like per IP per project

### 3.15 Table: showcases

| Column      | Type            | Nullable | Default        | Index                                     |
| ----------- | --------------- | -------- | -------------- | ----------------------------------------- |
| id          | bigint unsigned | NO       | auto_increment | PRIMARY                                   |
| project_id  | bigint unsigned | NO       | —              | FK→projects(id) ON DELETE CASCADE, UNIQUE |
| featured_by | bigint unsigned | NO       | —              | FK→users(id) ON DELETE CASCADE            |
| featured_at | timestamp       | NO       | —              | —                                         |
| created_at  | timestamp       | YES      | NULL           | —                                         |
| updated_at  | timestamp       | YES      | NULL           | —                                         |

**Business Rule:** `project_id` is UNIQUE — each project can only be in showcase once.

### 3.16 Table: qr_portfolios

| Column       | Type            | Nullable | Default        | Index                                      |
| ------------ | --------------- | -------- | -------------- | ------------------------------------------ |
| id           | bigint unsigned | NO       | auto_increment | PRIMARY                                    |
| mahasiswa_id | bigint unsigned | NO       | —              | FK→mahasiswa(id) ON DELETE CASCADE, UNIQUE |
| qr_path      | varchar(255)    | NO       | —              | —                                          |
| created_at   | timestamp       | YES      | NULL           | —                                          |
| updated_at   | timestamp       | YES      | NULL           | —                                          |

**Business Rule:** `mahasiswa_id` is UNIQUE — each student has at most one QR code.

### 3.17 Table: audit_logs

| Column      | Type            | Nullable | Default        | Index                           |
| ----------- | --------------- | -------- | -------------- | ------------------------------- |
| id          | bigint unsigned | NO       | auto_increment | PRIMARY                         |
| user_id     | bigint unsigned | YES      | NULL           | FK→users(id) ON DELETE SET NULL |
| action      | varchar(255)    | NO       | —              | —                               |
| description | text            | NO       | —              | —                               |
| ip_address  | varchar(45)     | YES      | NULL           | —                               |
| created_at  | timestamp       | YES      | NULL           | —                               |
| updated_at  | timestamp       | YES      | NULL           | —                               |

### 3.18 Table: project_revisions

| Column           | Type                                  | Nullable | Default        | Index                                |
| ---------------- | ------------------------------------- | -------- | -------------- | ------------------------------------ |
| id               | bigint unsigned                       | NO       | auto_increment | PRIMARY                              |
| project_id       | bigint unsigned                       | NO       | —              | FK→projects(id) ON DELETE CASCADE    |
| category_id      | bigint unsigned                       | YES      | NULL           | FK→categories(id) ON DELETE SET NULL |
| judul            | varchar(255)                          | NO       | —              | —                                    |
| deskripsi        | text                                  | NO       | —              | —                                    |
| thumbnail        | varchar(255)                          | YES      | NULL           | —                                    |
| project_url      | varchar(255)                          | YES      | NULL           | —                                    |
| github_url       | varchar(255)                          | YES      | NULL           | —                                    |
| visibility       | enum('public','private')              | NO       | 'public'       | —                                    |
| status           | enum('pending','approved','rejected') | NO       | 'pending'      | —                                    |
| rejection_reason | text                                  | YES      | NULL           | —                                    |
| created_at       | timestamp                             | YES      | NULL           | —                                    |
| updated_at       | timestamp                             | YES      | NULL           | —                                    |

### 3.19 Table: project_revision_media

| Column              | Type            | Nullable | Default        | Index                                      |
| ------------------- | --------------- | -------- | -------------- | ------------------------------------------ |
| id                  | bigint unsigned | NO       | auto_increment | PRIMARY                                    |
| project_revision_id | bigint unsigned | NO       | —              | FK→project_revisions(id) ON DELETE CASCADE |
| file_name           | varchar(255)    | NO       | —              | —                                          |
| file_path           | varchar(255)    | NO       | —              | —                                          |
| file_type           | varchar(255)    | NO       | —              | —                                          |
| created_at          | timestamp       | YES      | NULL           | —                                          |
| updated_at          | timestamp       | YES      | NULL           | —                                          |

### 3.20 Table: project_revision_technologies

| Column              | Type            | Nullable | Default        | Index                                      |
| ------------------- | --------------- | -------- | -------------- | ------------------------------------------ |
| id                  | bigint unsigned | NO       | auto_increment | PRIMARY                                    |
| project_revision_id | bigint unsigned | NO       | —              | FK→project_revisions(id) ON DELETE CASCADE |
| technology_name     | varchar(255)    | NO       | —              | —                                          |
| created_at          | timestamp       | YES      | NULL           | —                                          |
| updated_at          | timestamp       | YES      | NULL           | —                                          |

### 3.21 Enum Reference

| Enum                | Table             | Values                                                           |
| ------------------- | ----------------- | ---------------------------------------------------------------- |
| User Role           | users             | `admin`, `mahasiswa`                                             |
| User Status         | users             | `active`, `inactive`, `suspended`                                |
| Project Status      | projects          | `draft`, `pending`, `approved`, `rejected`, `deletion_requested` |
| Project Visibility  | projects          | `public`, `private`                                              |
| Revision Status     | project_revisions | `pending`, `approved`, `rejected`                                |
| Revision Visibility | project_revisions | `public`, `private`                                              |
| Skill Level         | mahasiswa_skills  | `beginner`, `intermediate`, `advanced`                           |

---

## 4. MODEL GENOME

### 4.1 User Model (`App\Models\User`)

```
Table: users
Traits: HasFactory, Notifiable, SoftDeletes
Fillable: name, email, password, role, status
Hidden: password, remember_token
Casts: email_verified_at → datetime, password → hashed
```

**Relationships:**
| Method | Type | Target | FK | Notes |
|--------|------|--------|----|----|
| `mahasiswa()` | HasOne | Mahasiswa | user_id | Student profile |
| `showcases()` | HasMany | Showcase | featured_by | Admin-featured projects |
| `auditLogs()` | HasMany | AuditLog | user_id | Activity history |

**Helper Methods:**
| Method | Return | Logic |
|--------|--------|-------|
| `isAdmin()` | bool | `$this->role === 'admin'` |
| `isMahasiswa()` | bool | `$this->role === 'mahasiswa'` |
| `isActive()` | bool | `$this->status === 'active'` |

### 4.2 Mahasiswa Model (`App\Models\Mahasiswa`)

```
Table: mahasiswa (explicit override, not 'mahasiswas')
Traits: HasFactory, SoftDeletes
Fillable: user_id, nim, slug, nama_lengkap, prodi, angkatan, foto_profil, bio, github, linkedin, instagram, cv_file
```

**Relationships:**
| Method | Type | Target | FK | Extra |
|--------|------|--------|----|----|
| `user()` | BelongsTo | User | user_id | |
| `skills()` | BelongsToMany | Skill | mahasiswa_skills pivot | `withPivot('level')`, `withTimestamps()` |
| `projects()` | HasMany | Project | mahasiswa_id | |
| `certificates()` | HasMany | Certificate | mahasiswa_id | |
| `achievements()` | HasMany | Achievement | mahasiswa_id | |
| `qrPortfolio()` | HasOne | QrPortfolio | mahasiswa_id | |

### 4.3 Project Model (`App\Models\Project`)

```
Table: projects
Traits: HasFactory, SoftDeletes
Fillable: mahasiswa_id, category_id, judul, slug, deskripsi, thumbnail, project_url, github_url, visibility, status, rejection_reason, admin_delete_reason
```

**Relationships:**
| Method | Type | Target | FK |
|--------|------|--------|----|
| `mahasiswa()` | BelongsTo | Mahasiswa | mahasiswa_id |
| `category()` | BelongsTo | Category | category_id |
| `mediaFiles()` | HasMany | MediaFile | project_id |
| `technologies()` | HasMany | ProjectTechnology | project_id |
| `likes()` | HasMany | Like | project_id |
| `showcase()` | HasOne | Showcase | project_id |
| `revisions()` | HasMany | ProjectRevision | project_id |

**Scopes:**
| Scope | Logic |
|-------|-------|
| `scopePublic($query)` | `WHERE status = 'approved' AND visibility = 'public'` |
| `scopeApproved($query)` | `WHERE status = 'approved'` |

### 4.4 Category Model (`App\Models\Category`)

```
Table: categories
Traits: HasFactory
Fillable: nama_kategori
```

**Relationships:**
| Method | Type | Target |
|--------|------|--------|
| `projects()` | HasMany | Project |

### 4.5 Skill Model (`App\Models\Skill`)

```
Table: skills
Traits: HasFactory
Fillable: nama_skill, kategori
```

**Relationships:**
| Method | Type | Target | Extra |
|--------|------|--------|----|
| `mahasiswas()` | BelongsToMany | Mahasiswa | `withPivot('level')`, `withTimestamps()` |

### 4.6 Certificate Model (`App\Models\Certificate`)

```
Table: certificates
Traits: HasFactory
Fillable: mahasiswa_id, nama_kegiatan, penyelenggara, tahun, file_sertifikat
```

**Relationships:** `mahasiswa()` → BelongsTo → Mahasiswa

### 4.7 Achievement Model (`App\Models\Achievement`)

```
Table: achievements
Traits: HasFactory
Fillable: mahasiswa_id, judul, level, tahun, deskripsi
```

**Relationships:** `mahasiswa()` → BelongsTo → Mahasiswa

### 4.8 MediaFile Model (`App\Models\MediaFile`)

```
Table: media_files
Traits: HasFactory
Fillable: project_id, file_name, file_path, file_type
```

**Relationships:** `project()` → BelongsTo → Project

### 4.9 ProjectTechnology Model (`App\Models\ProjectTechnology`)

```
Table: project_technologies
Traits: HasFactory
Fillable: project_id, technology_name
```

**Relationships:** `project()` → BelongsTo → Project

### 4.10 Like Model (`App\Models\Like`)

```
Table: likes
Traits: HasFactory
Fillable: project_id, visitor_ip
```

**Relationships:** `project()` → BelongsTo → Project

### 4.11 Showcase Model (`App\Models\Showcase`)

```
Table: showcases
Traits: HasFactory
Fillable: project_id, featured_by, featured_at
Casts: featured_at → datetime
```

**Relationships:**
| Method | Type | Target | FK |
|--------|------|--------|----|
| `project()` | BelongsTo | Project | project_id |
| `featuredBy()` | BelongsTo | User | featured_by |

### 4.12 QrPortfolio Model (`App\Models\QrPortfolio`)

```
Table: qr_portfolios
Traits: HasFactory
Fillable: mahasiswa_id, qr_path
```

**Relationships:** `mahasiswa()` → BelongsTo → Mahasiswa

### 4.13 AuditLog Model (`App\Models\AuditLog`)

```
Table: audit_logs
Traits: HasFactory
Fillable: user_id, action, description, ip_address
```

**Relationships:** `user()` → BelongsTo → User

### 4.14 ProjectRevision Model (`App\Models\ProjectRevision`)

```
Table: project_revisions
Traits: HasFactory
Fillable: project_id, category_id, judul, deskripsi, thumbnail, project_url, github_url, visibility, status, rejection_reason
```

**Relationships:**
| Method | Type | Target |
|--------|------|--------|
| `project()` | BelongsTo | Project |
| `category()` | BelongsTo | Category |
| `mediaFiles()` | HasMany | ProjectRevisionMedia |
| `technologies()` | HasMany | ProjectRevisionTechnology |

### 4.15 ProjectRevisionMedia Model (`App\Models\ProjectRevisionMedia`)

```
Table: project_revision_media
Traits: HasFactory
Fillable: project_revision_id, file_name, file_path, file_type
```

**Relationships:** `projectRevision()` → BelongsTo → ProjectRevision

### 4.16 ProjectRevisionTechnology Model (`App\Models\ProjectRevisionTechnology`)

```
Table: project_revision_technologies
Traits: HasFactory
Fillable: project_revision_id, technology_name
```

**Relationships:** `projectRevision()` → BelongsTo → ProjectRevision

---

## 5. ROUTE GENOME

### 5.1 Public Routes (No Authentication)

| URI                       | Method | Name                  | Controller@Action              | Purpose                         |
| ------------------------- | ------ | --------------------- | ------------------------------ | ------------------------------- |
| `/`                       | GET    | home.public           | PublicController@index         | Homepage with showcase carousel |
| `/explore`                | GET    | public.explore        | PublicController@explore       | Advanced project search         |
| `/showcase`               | GET    | public.showcase       | PublicController@showcase      | Campus showcase page            |
| `/p/{slug}`               | GET    | public.profile        | PublicController@profile       | Public student profile          |
| `/project/{slug}`         | GET    | public.project_detail | PublicController@projectDetail | Project detail page             |
| `/project/{project}/like` | POST   | public.project.like   | LikeController@toggleLike      | Toggle like by IP               |

### 5.2 Auth Routes (laravel/ui generated)

| URI                         | Method   | Name                | Purpose                    |
| --------------------------- | -------- | ------------------- | -------------------------- |
| `/login`                    | GET/POST | login               | Authentication             |
| `/register`                 | GET/POST | register            | Registration               |
| `/logout`                   | POST     | logout              | Logout                     |
| `/password/reset`           | GET/POST | password.request    | Password reset request     |
| `/password/reset/{token}`   | GET/POST | password.reset      | Password reset form        |
| `/password/confirm`         | GET/POST | password.confirm    | Password confirmation      |
| `/email/verify`             | GET      | verification.notice | Email verification notice  |
| `/email/verify/{id}/{hash}` | GET      | verification.verify | Email verification handler |
| `/email/resend`             | POST     | verification.send   | Resend verification email  |

### 5.3 Home Route (Authenticated, middleware: auth + check.status)

| URI     | Method | Logic                                                                                       |
| ------- | ------ | ------------------------------------------------------------------------------------------- |
| `/home` | GET    | Closure: if `isAdmin()` → redirect `admin.dashboard`; else → redirect `mahasiswa.dashboard` |

### 5.4 Admin Routes (prefix: /admin, middleware: auth, role:admin, check.status)

| URI                                      | Method    | Name                        | Controller@Action                     | Purpose              |
| ---------------------------------------- | --------- | --------------------------- | ------------------------------------- | -------------------- |
| `/admin/dashboard`                       | GET       | admin.dashboard             | DashboardController@index             | Stats dashboard      |
| `/admin/categories`                      | GET       | admin.categories.index      | CategoryController@index              | List categories      |
| `/admin/categories/create`               | GET       | admin.categories.create     | CategoryController@create             | Create form          |
| `/admin/categories`                      | POST      | admin.categories.store      | CategoryController@store              | Store category       |
| `/admin/categories/{category}`           | GET       | admin.categories.show       | CategoryController@show               | View category        |
| `/admin/categories/{category}/edit`      | GET       | admin.categories.edit       | CategoryController@edit               | Edit form            |
| `/admin/categories/{category}`           | PUT/PATCH | admin.categories.update     | CategoryController@update             | Update category      |
| `/admin/categories/{category}`           | DELETE    | admin.categories.destroy    | CategoryController@destroy            | Delete category      |
| `/admin/skills`                          | GET       | admin.skills.index          | SkillController@index                 | List skills          |
| `/admin/skills/create`                   | GET       | admin.skills.create         | SkillController@create                | Create form          |
| `/admin/skills`                          | POST      | admin.skills.store          | SkillController@store                 | Store skill          |
| `/admin/skills/{skill}`                  | GET       | admin.skills.show           | SkillController@show                  | View skill           |
| `/admin/skills/{skill}/edit`             | GET       | admin.skills.edit           | SkillController@edit                  | Edit form            |
| `/admin/skills/{skill}`                  | PUT/PATCH | admin.skills.update         | SkillController@update                | Update skill         |
| `/admin/skills/{skill}`                  | DELETE    | admin.skills.destroy        | SkillController@destroy               | Delete skill         |
| `/admin/verifications`                   | GET       | admin.verifications.index   | ProjectVerificationController@index   | Verification queue   |
| `/admin/verifications/{project}`         | GET       | admin.verifications.show    | ProjectVerificationController@show    | Review project       |
| `/admin/verifications/{project}/approve` | POST      | admin.verifications.approve | ProjectVerificationController@approve | Approve project      |
| `/admin/verifications/{project}/reject`  | POST      | admin.verifications.reject  | ProjectVerificationController@reject  | Reject project       |
| `/admin/verifications/{project}`         | DELETE    | admin.verifications.destroy | ProjectVerificationController@destroy | Delete project       |
| `/admin/showcase/{project}`              | POST      | admin.showcase.store        | ShowcaseController@store              | Add to showcase      |
| `/admin/showcase/{project}`              | DELETE    | admin.showcase.destroy      | ShowcaseController@destroy            | Remove from showcase |
| `/admin/users`                           | GET       | admin.users.index           | UserController@index                  | User list            |
| `/admin/users/{user}/approve`            | POST      | admin.users.approve         | UserController@approve                | Approve user         |
| `/admin/users/{user}/suspend`            | POST      | admin.users.suspend         | UserController@suspend                | Suspend user         |
| `/admin/users/{user}/activate`           | POST      | admin.users.activate        | UserController@activate               | Reactivate user      |
| `/admin/users/{user}`                    | DELETE    | admin.users.destroy         | UserController@destroy                | Delete user          |
| `/admin/audit-logs`                      | GET       | admin.audit_logs.index      | AuditLogController@index              | View audit logs      |
| `/admin/revisions`                       | GET       | admin.revisions.index       | ProjectRevisionController@index       | Revision queue       |
| `/admin/revisions/{revision}`            | GET       | admin.revisions.show        | ProjectRevisionController@show        | Review revision      |
| `/admin/revisions/{revision}/approve`    | POST      | admin.revisions.approve     | ProjectRevisionController@approve     | Approve revision     |
| `/admin/revisions/{revision}/reject`     | POST      | admin.revisions.reject      | ProjectRevisionController@reject      | Reject revision      |
| `/admin/deletions`                       | GET       | admin.deletions.index       | ProjectDeletionController@index       | Deletion requests    |
| `/admin/deletions/{project}/approve`     | POST      | admin.deletions.approve     | ProjectDeletionController@approve     | Approve deletion     |
| `/admin/deletions/{project}/reject`      | POST      | admin.deletions.reject      | ProjectDeletionController@reject      | Reject deletion      |

### 5.5 Mahasiswa Routes (prefix: /mahasiswa, middleware: auth, role:mahasiswa, check.status)

| URI                                            | Method    | Name                               | Controller@Action                | Purpose            |
| ---------------------------------------------- | --------- | ---------------------------------- | -------------------------------- | ------------------ |
| `/mahasiswa/dashboard`                         | GET       | mahasiswa.dashboard                | DashboardController@index        | Student dashboard  |
| `/mahasiswa/profile/edit`                      | GET       | mahasiswa.profile.edit             | ProfileController@edit           | Edit profile form  |
| `/mahasiswa/profile`                           | PUT       | mahasiswa.profile.update           | ProfileController@update         | Save profile       |
| `/mahasiswa/skills`                            | GET       | mahasiswa.skills.index             | SkillController@index            | My skills          |
| `/mahasiswa/skills/create`                     | GET       | mahasiswa.skills.create            | SkillController@create           | Attach skill form  |
| `/mahasiswa/skills`                            | POST      | mahasiswa.skills.store             | SkillController@store            | Attach skill       |
| `/mahasiswa/skills/{skill}`                    | GET       | mahasiswa.skills.show              | SkillController@show             | View skill         |
| `/mahasiswa/skills/{skill}/edit`               | GET       | mahasiswa.skills.edit              | SkillController@edit             | Edit skill level   |
| `/mahasiswa/skills/{skill}`                    | PUT/PATCH | mahasiswa.skills.update            | SkillController@update           | Update skill level |
| `/mahasiswa/skills/{skill}`                    | DELETE    | mahasiswa.skills.destroy           | SkillController@destroy          | Detach skill       |
| `/mahasiswa/certificates`                      | GET       | mahasiswa.certificates.index       | CertificateController@index      | My certificates    |
| `/mahasiswa/certificates/create`               | GET       | mahasiswa.certificates.create      | CertificateController@create     | Create form        |
| `/mahasiswa/certificates`                      | POST      | mahasiswa.certificates.store       | CertificateController@store      | Store certificate  |
| `/mahasiswa/certificates/{certificate}`        | GET       | mahasiswa.certificates.show        | CertificateController@show       | View certificate   |
| `/mahasiswa/certificates/{certificate}/edit`   | GET       | mahasiswa.certificates.edit        | CertificateController@edit       | Edit form          |
| `/mahasiswa/certificates/{certificate}`        | PUT/PATCH | mahasiswa.certificates.update      | CertificateController@update     | Update certificate |
| `/mahasiswa/certificates/{certificate}`        | DELETE    | mahasiswa.certificates.destroy     | CertificateController@destroy    | Delete certificate |
| `/mahasiswa/achievements`                      | GET       | mahasiswa.achievements.index       | AchievementController@index      | My achievements    |
| `/mahasiswa/achievements/create`               | GET       | mahasiswa.achievements.create      | AchievementController@create     | Create form        |
| `/mahasiswa/achievements`                      | POST      | mahasiswa.achievements.store       | AchievementController@store      | Store achievement  |
| `/mahasiswa/achievements/{achievement}/edit`   | GET       | mahasiswa.achievements.edit        | AchievementController@edit       | Edit form          |
| `/mahasiswa/achievements/{achievement}`        | PUT/PATCH | mahasiswa.achievements.update      | AchievementController@update     | Update achievement |
| `/mahasiswa/achievements/{achievement}`        | DELETE    | mahasiswa.achievements.destroy     | AchievementController@destroy    | Delete achievement |
| `/mahasiswa/projects`                          | GET       | mahasiswa.projects.index           | ProjectController@index          | My projects        |
| `/mahasiswa/projects/create`                   | GET       | mahasiswa.projects.create          | ProjectController@create         | Create form        |
| `/mahasiswa/projects`                          | POST      | mahasiswa.projects.store           | ProjectController@store          | Store project      |
| `/mahasiswa/projects/{project}`                | GET       | mahasiswa.projects.show            | ProjectController@show           | View project       |
| `/mahasiswa/projects/{project}/edit`           | GET       | mahasiswa.projects.edit            | ProjectController@edit           | Edit form          |
| `/mahasiswa/projects/{project}`                | PUT/PATCH | mahasiswa.projects.update          | ProjectController@update         | Update project     |
| `/mahasiswa/projects/{project}`                | DELETE    | mahasiswa.projects.destroy         | ProjectController@destroy        | Delete project     |
| `/mahasiswa/projects/{project}/submit`         | POST      | mahasiswa.projects.submit          | ProjectController@submit         | Submit for review  |
| `/mahasiswa/projects/{project}/media`          | POST      | mahasiswa.projects.media.store     | ProjectController@uploadMedia    | Upload media       |
| `/mahasiswa/projects/{project}/media/{media}`  | DELETE    | mahasiswa.projects.media.destroy   | ProjectController@destroyMedia   | Delete media       |
| `/mahasiswa/projects/{project}/revision`       | GET       | mahasiswa.projects.revision.create | ProjectController@createRevision | Revision form      |
| `/mahasiswa/projects/{project}/revision`       | POST      | mahasiswa.projects.revision.store  | ProjectController@storeRevision  | Submit revision    |
| `/mahasiswa/projects/{project}/request-delete` | POST      | mahasiswa.projects.request_delete  | ProjectController@requestDelete  | Request deletion   |
| `/mahasiswa/qr/generate`                       | POST      | mahasiswa.qr.generate              | QrController@generate            | Generate QR code   |

**Important Route Ordering Note:** The custom project routes (`submit`, `media`, `revision`, `request-delete`) are defined BEFORE `Route::resource('projects', ...)` to prevent route model binding conflicts where `{project}` would match literal strings like "create".

### 5.6 Route Authorization Matrix

| Route Group                  | Auth       | Role        | Status Check       |
| ---------------------------- | ---------- | ----------- | ------------------ |
| Public routes                | No         | No          | No                 |
| Auth routes (login/register) | Guest only | No          | No                 |
| /home                        | Yes        | Via closure | Yes (check.status) |
| /admin/\*                    | Yes        | admin       | Yes (check.status) |
| /mahasiswa/\*                | Yes        | mahasiswa   | Yes (check.status) |

---

## 6. CONTROLLER GENOME

### 6.1 PublicController (`app/Http/Controllers/PublicController.php`)

**Responsibility:** Serves all unauthenticated public pages.
**Dependencies:** Category, Mahasiswa, Project, Showcase, Skill models.
**Services Used:** None.

#### Methods:

| Method                 | Route                 | Input                    | Logic                                                                                                                                                                                                                                                                                                                                                                                                 | Response                                                       |
| ---------------------- | --------------------- | ------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------- |
| `index()`              | `GET /`               | None                     | Query Showcase::with('project.mahasiswa') where project is public, latest by featured_at, take 6                                                                                                                                                                                                                                                                                                      | `view('welcome', compact('showcases'))`                        |
| `explore(Request)`     | `GET /explore`        | q, category, skill, sort | Build query on Project::public() with eager loads (mahasiswa, category, technologies) + withCount('likes'). Keyword search across judul, mahasiswa.nama_lengkap, technologies.technology_name. Filter by category_id. Filter by mahasiswa.skills. Sort: 'most_liked' → orderByDesc('likes_count'), else → latest(). Paginate 12 with query string. Load all categories + skills for filter dropdowns. | `view('public.explore')`                                       |
| `showcase()`           | `GET /showcase`       | None                     | Showcase::with('project.mahasiswa','project.category') withCount likes, where project public, latest featured_at, paginate 12. Post-process collection to loadCount likes on each project.                                                                                                                                                                                                            | `view('public.showcase')`                                      |
| `projectDetail($slug)` | `GET /project/{slug}` | slug                     | Project::public() with eager loads (mahasiswa, category, mediaFiles, technologies) + withCount likes, where slug, firstOrFail. Check hasLiked via visitor IP.                                                                                                                                                                                                                                         | `view('public.project-detail', compact('project','hasLiked'))` |
| `profile($slug)`       | `GET /p/{slug}`       | slug                     | Mahasiswa::with('projects' (public, withCount likes, latest), achievements, certificates, skills) where slug, firstOrFail.                                                                                                                                                                                                                                                                            | `view('public.profile')`                                       |

---

### 6.2 LikeController (`app/Http/Controllers/LikeController.php`)

**Responsibility:** Toggle anonymous likes on public projects using IP address.
**Dependencies:** Project model, AuditLogService.
**Services Used:** AuditLogService.

#### Methods:

| Method                         | Route                          | Input                   | Logic                                                                                                                                                                                     | Audit                           | Response                  |
| ------------------------------ | ------------------------------ | ----------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------- | ------------------------- |
| `toggleLike(Request, Project)` | `POST /project/{project}/like` | Project (route binding) | Guard: project.status must be 'approved' AND visibility 'public', else abort(403). Get visitor IP. If like exists → delete + log PROJECT_UNLIKED. Else → create like + log PROJECT_LIKED. | PROJECT_LIKED / PROJECT_UNLIKED | `back()->with('success')` |

---

### 6.3 HomeController (`app/Http/Controllers/HomeController.php`)

**Responsibility:** Post-login redirect router. Middleware: `auth`.
**Logic:** `index()` returns `view('home')`. The `/home` route in web.php is actually a closure that redirects admin→admin.dashboard, mahasiswa→mahasiswa.dashboard.

---

### 6.4 Auth Controllers

#### 6.4.1 RegisterController (`app/Http/Controllers/Auth/RegisterController.php`)

**Responsibility:** New mahasiswa registration.
**Middleware:** `guest`.
**Post-registration:** Immediate logout, session invalidation, redirect to /login.

**`validator(array $data)` rules:**
| Field | Rules |
|-------|-------|
| name | required, string, max:255 |
| email | required, string, email, max:255, unique:users |
| password | required, string, min:8, confirmed |
| nim | required, numeric, digits_between:8,15, unique:mahasiswa,nim |

**`create(array $data)` flow:**

1. Create User: name, email, Hash::make(password), role='mahasiswa', status='inactive'
2. Generate slug: Str::slug(name) with uniqueness loop (append -1, -2, ...)
3. Create Mahasiswa: user_id, nim, nama_lengkap=name, prodi='-', angkatan=date('Y'), slug
4. Audit log: USER_REGISTER with user_id
5. Return user

**`registered()` callback:**

1. `$this->guard()->logout()`
2. `$request->session()->invalidate()`
3. `$request->session()->regenerateToken()`
4. Redirect to /login with success flash: "Akun berhasil dibuat dan sedang menunggu persetujuan Admin."

#### 6.4.2 LoginController (`app/Http/Controllers/Auth/LoginController.php`)

**Responsibility:** Authentication with rate limiting.
**Middleware:** `guest` (except logout), `auth` (only logout).
**Rate Limit:** maxAttempts=5, decayMinutes=1.

**`authenticated()` callback:**

- If user.isActive() → audit log USER_LOGIN
- Else → audit log USER_LOGIN_FAILED

**`logout()` method:**

1. Get current user
2. Audit log USER_LOGOUT
3. `$this->guard()->logout()`
4. `$request->session()->invalidate()`
5. `$request->session()->regenerateToken()`
6. Redirect to `/`

---

### 6.5 Admin Controllers

#### 6.5.1 DashboardController (`app/Http/Controllers/Admin/DashboardController.php`)

**Responsibility:** Admin dashboard with statistics and charts.

**`index()` queries:**
| Variable | Query | Purpose |
|----------|-------|---------|
| `$totalUsers` | User::count() | Summary card |
| `$totalProjects` | Project::count() | Summary card |
| `$pendingProjects` | Project::where('status','pending')->count() | Summary card |
| `$approvedProjects` | Project::where('status','approved')->count() | Summary card |
| `$projectStatusData` | Project::select('status', count) groupBy('status') pluck('total','status') → ensure keys: approved, pending, rejected, draft (default 0) | Doughnut chart |
| `$categoryLabels/$categoryData` | DB::table('projects') join categories, select nama_kategori + count, whereNull deleted_at, groupBy, orderByDesc total, limit 7 | Bar chart |
| `$topProjects` | Project::with('mahasiswa','category') withCount('likes') where status=approved, visibility=public, orderByDesc likes_count, limit 5 | Top 5 table |

---

#### 6.5.2 CategoryController (`app/Http/Controllers/Admin/CategoryController.php`)

**Responsibility:** CRUD for project categories.
**Validation:** CategoryRequest.

| Method                              | Logic                                                                           | Audit |
| ----------------------------------- | ------------------------------------------------------------------------------- | ----- |
| `index()`                           | Category::orderBy('nama_kategori')->paginate(10)                                | —     |
| `create()`                          | Return empty form view                                                          | —     |
| `store(CategoryRequest)`            | Category::create($validated)                                                    | —     |
| `edit(Category)`                    | Return form with category                                                       | —     |
| `update(CategoryRequest, Category)` | $category->update($validated)                                                   | —     |
| `destroy(Category)`                 | Guard: if category has projects → block delete with error flash. Else → delete. | —     |

---

#### 6.5.3 SkillController (`app/Http/Controllers/Admin/SkillController.php`)

**Responsibility:** CRUD for skills master data.
**Validation:** SkillRequest.
**Hardcoded skill categories (9):** Programming, Database, UI/UX Design, Graphic Design, Multimedia, Networking, Cloud Computing, Cyber Security, Soft Skills.

| Method                        | Logic                                                           |
| ----------------------------- | --------------------------------------------------------------- |
| `index()`                     | Skill::orderBy('kategori')->orderBy('nama_skill')->paginate(10) |
| `create()`                    | Pass hardcoded $categories array to view                        |
| `store(SkillRequest)`         | Skill::create($validated)                                       |
| `edit(Skill)`                 | Pass hardcoded $categories array to view                        |
| `update(SkillRequest, Skill)` | $skill->update($validated)                                      |
| `destroy(Skill)`              | Guard: if skill has mahasiswas → block. Else → delete.          |

---

#### 6.5.4 ProjectVerificationController (`app/Http/Controllers/Admin/ProjectVerificationController.php`)

**Responsibility:** Approve/reject/delete student projects.
**Dependencies:** AuditLogService, ProjectService.

| Method                                  | Logic                                                                                                                                                                  | Audit                    |
| --------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------ |
| `index(Request)`                        | Filter by status (default 'pending'), paginate 20                                                                                                                      | —                        |
| `show(Project)`                         | Load mahasiswa, category, mediaFiles, technologies                                                                                                                     | —                        |
| `approve(Project)`                      | Guard: status must be 'pending', else abort(404). Update: status='approved', rejection_reason=null                                                                     | PROJECT_APPROVED         |
| `reject(RejectProjectRequest, Project)` | Guard: status must be 'pending', else abort(404). Update: status='rejected', rejection_reason from request                                                             | PROJECT_REJECTED         |
| `destroy(Request, Project)`             | Inline validate: admin_delete_reason required, string, min:10, max:500. Delete all media files + thumbnail physically. Store admin_delete_reason. Soft delete project. | PROJECT_DELETED_BY_ADMIN |

---

#### 6.5.5 ShowcaseController (`app/Http/Controllers/Admin/ShowcaseController.php`)

**Responsibility:** Add/remove projects from campus showcase.
**Dependencies:** AuditLogService.

| Method             | Logic                                                                                                                                                        | Audit            |
| ------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------ | ---------------- |
| `store(Project)`   | Guard: project.status must be 'approved'. Guard: showcase must not already exist. Create Showcase with project_id, featured_by=Auth::id(), featured_at=now() | SHOWCASE_ADDED   |
| `destroy(Project)` | Get showcase from project. If exists → delete + log. Else → error flash.                                                                                     | SHOWCASE_REMOVED |

---

#### 6.5.6 UserController (`app/Http/Controllers/Admin/UserController.php`)

**Responsibility:** Manage mahasiswa users (approve, suspend, activate, delete).
**Dependencies:** UserService, AuditLogService.

| Method           | Logic                                                                                                              | Audit          |
| ---------------- | ------------------------------------------------------------------------------------------------------------------ | -------------- |
| `index(Request)` | Filter by status (all/pending/active/suspended). Query User::with('mahasiswa') where role='mahasiswa', paginate 20 | —              |
| `approve(User)`  | Guard: status must be 'inactive'. Update status='active'                                                           | USER_APPROVED  |
| `suspend(User)`  | Guard: status must be 'active'. Update status='suspended'                                                          | USER_SUSPENDED |
| `activate(User)` | Guard: status must be 'suspended'. Update status='active'                                                          | USER_ACTIVATED |
| `destroy(User)`  | 1. userService->cleanFiles(user) 2. Soft delete mahasiswa 3. Soft delete user 4. Audit log                         | USER_DELETED   |

---

#### 6.5.7 AuditLogController (`app/Http/Controllers/Admin/AuditLogController.php`)

**Responsibility:** View and search audit logs.

**`index(Request)` logic:**

- Query AuditLog::with('user')->latest()
- Search keyword 'q' across: action, description, ip_address, user.name (LIKE)
- Paginate 20 with query string

---

#### 6.5.8 ProjectRevisionController (`app/Http/Controllers/Admin/ProjectRevisionController.php`)

**Responsibility:** Review and approve/reject project revision requests.
**Dependencies:** AuditLogService, ProjectService.

| Method                             | Logic                                                                                                                                                                                                                                                                                                                                                                                                      | Audit                     |
| ---------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------- |
| `index(Request)`                   | Filter by status (default 'pending'), with eager loads, paginate 15                                                                                                                                                                                                                                                                                                                                        | —                         |
| `show(ProjectRevision)`            | Load revision data + original project with full relations                                                                                                                                                                                                                                                                                                                                                  | —                         |
| `approve(ProjectRevision)`         | Guard: status must be 'pending'. DB::transaction: Copy revision fields to project (category_id, judul, deskripsi, project_url, github_url, visibility). If thumbnail changed → delete old, set new. Replace technologies: delete all old → create from revision. Replace media: delete old physical files → delete records → create from revision records. Mark revision approved, clear rejection_reason. | PROJECT_REVISION_APPROVED |
| `reject(Request, ProjectRevision)` | Guard: status must be 'pending'. Inline validate: rejection_reason required, string, min:10, max:1000. Update revision: status='rejected', set rejection_reason.                                                                                                                                                                                                                                           | PROJECT_REVISION_REJECTED |

---

#### 6.5.9 ProjectDeletionController (`app/Http/Controllers/Admin/ProjectDeletionController.php`)

**Responsibility:** Review and approve/reject project deletion requests.
**Dependencies:** AuditLogService, ProjectService.

| Method                     | Logic                                                                                                                                                                                                                       | Audit                   |
| -------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------- |
| `index(Request)`           | Filter: 'deletion_requested' (default) or 'approved' with delete_rejection_reason not null. Paginate 15.                                                                                                                    | —                       |
| `approve(Project)`         | Guard: status must be 'deletion_requested'. DB::transaction: Delete all media + thumbnail physically. Set admin_delete_reason = "Disetujui dari permintaan penghapusan mahasiswa: " + deletion_reason. Soft delete project. | PROJECT_DELETE_APPROVED |
| `reject(Request, Project)` | Guard: status must be 'deletion_requested'. Inline validate: delete_rejection_reason required, string, min:10, max:1000. Update: status='approved', set delete_rejection_reason.                                            | PROJECT_DELETE_REJECTED |

---

### 6.6 Mahasiswa Controllers

#### 6.6.1 DashboardController (`app/Http/Controllers/Mahasiswa/DashboardController.php`)

**Responsibility:** Student dashboard with profile stats.
**Dependencies:** ProfileService.

**`index()` data:**
| Variable | Source |
|----------|--------|
| `$user` | Auth::user() |
| `$mahasiswa` | $user->mahasiswa |
| `$profileCompletion`| profileService->completionPercentage($mahasiswa) |
|`$totalProjects` | $mahasiswa->projects()->count() |
| `$totalCertificates`| $mahasiswa->certificates()->count() |
|`$totalAchievements` | $mahasiswa->achievements()->count() |
| `$totalSkills` | $mahasiswa->skills()->count() |

---

#### 6.6.2 ProfileController (`app/Http/Controllers/Mahasiswa/ProfileController.php`)

**Responsibility:** Edit/update mahasiswa profile.
**Dependencies:** ProfileService.
**Validation:** ProfileRequest.

| Method                   | Logic                                                                                                  |
| ------------------------ | ------------------------------------------------------------------------------------------------------ |
| `edit()`                 | Get mahasiswa from Auth, calculate completion %, return view                                           |
| `update(ProfileRequest)` | Get validated data, extract file('foto_profil'), file('cv_file'), delegate to profileService->update() |

---

#### 6.6.3 ProjectController (`app/Http/Controllers/Mahasiswa/ProjectController.php`)

**Responsibility:** Full project lifecycle management. Most complex controller (270 lines).
**Dependencies:** ProjectService, AuditLogService.
**Validation:** ProjectRequest, MediaFileRequest.

| Method                                   | Logic                                                                                                                                                                                                                                            | Audit                      | Policy Check                                    |
| ---------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | -------------------------- | ----------------------------------------------- |
| `index()`                                | Auth->mahasiswa->projects with category, latest, paginate 10                                                                                                                                                                                     | —                          | —                                               |
| `create()`                               | Load categories, return empty form                                                                                                                                                                                                               | —                          | —                                               |
| `store(ProjectRequest)`                  | Set mahasiswa_id, status='draft'. Delegate to projectService->store(). Upload media files if present.                                                                                                                                            | PROJECT_CREATED            | —                                               |
| `edit(Project)`                          | Load categories, implode technologies to comma string                                                                                                                                                                                            | —                          | `$this->authorize('update', $project)`          |
| `update(ProjectRequest, Project)`        | If status='rejected' → set status='pending', clear rejection_reason. Delegate to projectService->update().                                                                                                                                       | PROJECT_UPDATED            | `$this->authorize('update', $project)`          |
| `destroy(Project)`                       | projectService->deleteProject()                                                                                                                                                                                                                  | PROJECT_DELETED            | `$this->authorize('delete', $project)`          |
| `submit(Project)`                        | Update: status='pending', rejection_reason=null                                                                                                                                                                                                  | PROJECT_SUBMITTED          | `$this->authorize('submit', $project)`          |
| `uploadMedia(MediaFileRequest, Project)` | Guard: max 10 media files per project. projectService->uploadMedia().                                                                                                                                                                            | —                          | `$this->authorize('update', $project)`          |
| `destroyMedia(Project, MediaFile)`       | Guard: media.project_id must match project.id, else abort(404). projectService->deleteMedia().                                                                                                                                                   | —                          | `$this->authorize('update', $project)`          |
| `createRevision(Project)`                | Guard: no pending revision exists. Load categories + technologies.                                                                                                                                                                               | —                          | `$this->authorize('requestRevision', $project)` |
| `storeRevision(ProjectRequest, Project)` | Guard: no pending revision. Create ProjectRevision with project data. Upload new thumbnail to 'thumbnails' disk. Sync technologies. If new media → create from uploads; else → copy existing media paths (reference sharing, NOT physical copy). | PROJECT_REVISION_REQUESTED | `$this->authorize('requestRevision', $project)` |
| `requestDelete(Request, Project)`        | Inline validate: deletion_reason required, string, min:10, max:1000. Update: status='deletion_requested', set deletion_reason, clear delete_rejection_reason.                                                                                    | PROJECT_DELETE_REQUESTED   | `$this->authorize('requestDelete', $project)`   |

---

#### 6.6.4 SkillController (`app/Http/Controllers/Mahasiswa/SkillController.php`)

**Responsibility:** Manage student skill assignments (pivot table).
**Validation:** MahasiswaSkillRequest.

| Method                                 | Logic                                                                                               |
| -------------------------------------- | --------------------------------------------------------------------------------------------------- |
| `index()`                              | Get mahasiswa's skills ordered by nama_skill                                                        |
| `create()`                             | Get assigned skill IDs, query Skill::whereNotIn('id', $assignedIds) ordered by kategori, nama_skill |
| `store(MahasiswaSkillRequest)`         | attach(skill_id, ['level' => $request->level])                                                      |
| `edit(Skill)`                          | Get pivot record for this skill via mahasiswa->skills()->where('skill_id')                          |
| `update(MahasiswaSkillRequest, Skill)` | updateExistingPivot(skill_id, ['level' => ...])                                                     |
| `destroy(Skill)`                       | detach(skill_id)                                                                                    |

---

#### 6.6.5 CertificateController (`app/Http/Controllers/Mahasiswa/CertificateController.php`)

**Responsibility:** CRUD for certificates with file upload.
**Dependencies:** FileService.
**Validation:** CertificateRequest.
**Authorization:** Manual `authorizeCertificate()` method checks mahasiswa_id match.

| Method                                    | Logic                                                                       |
| ----------------------------------------- | --------------------------------------------------------------------------- |
| `index()`                                 | Get mahasiswa's certificates ordered by tahun desc                          |
| `create()`                                | Return empty form                                                           |
| `store(CertificateRequest)`               | Set mahasiswa_id, upload file to 'sertifikat' dir, create record            |
| `show(Certificate)`                       | authorizeCertificate → return view                                          |
| `edit(Certificate)`                       | authorizeCertificate → return view                                          |
| `update(CertificateRequest, Certificate)` | authorizeCertificate. If new file → replace via fileService. Update record. |
| `destroy(Certificate)`                    | authorizeCertificate. Delete physical file + record.                        |

**`authorizeCertificate()`:** If certificate.mahasiswa_id !== Auth::user()->mahasiswa->id → abort(403).

---

#### 6.6.6 AchievementController (`app/Http/Controllers/Mahasiswa/AchievementController.php`)

**Responsibility:** CRUD for achievements (no file upload).
**Validation:** AchievementRequest.
**Authorization:** Manual `authorizeAchievement()` method checks mahasiswa_id match.

| Method                                    | Logic                                              |
| ----------------------------------------- | -------------------------------------------------- |
| `index()`                                 | Get mahasiswa's achievements ordered by tahun desc |
| `create()`                                | Return empty form                                  |
| `store(AchievementRequest)`               | mahasiswa->achievements()->create($validated)      |
| `edit(Achievement)`                       | authorizeAchievement → return view                 |
| `update(AchievementRequest, Achievement)` | authorizeAchievement → update($validated)          |
| `destroy(Achievement)`                    | authorizeAchievement → delete()                    |

**Note:** Achievement resource excludes 'show' (Route::resource()->except(['show'])).

---

#### 6.6.7 QrController (`app/Http/Controllers/Mahasiswa/QrController.php`)

**Responsibility:** Generate/regenerate QR code for portfolio.
**Dependencies:** SimpleSoftwareIO\QrCode\Facades\QrCode, Storage.

**`generate()` flow:**

1. Get mahasiswa from Auth (abort 404 if null)
2. Generate URL: `url('/p/' . $mahasiswa->slug)`
3. File name: `'qr_' . $mahasiswa->slug . '_' . time() . '.svg'`
4. Path: `'qrcodes/' . $fileName`
5. Ensure `qrcodes/` directory exists on public disk
6. Generate QR: `QrCode::format('svg')->size(300)->margin(1)->generate($url)`
7. If existing qrPortfolio → delete old SVG from storage, update qr_path
8. Else → save new file, create qrPortfolio record
9. Return back with success flash

---

### Controller → Service → Model Flow

```
RegisterController → AuditLogService → User, Mahasiswa
LoginController → AuditLogService → User
LikeController → AuditLogService → Like

Admin\ProjectVerificationController → ProjectService → FileService → Project, MediaFile
Admin\ProjectRevisionController → ProjectService → FileService → ProjectRevision, Project
Admin\ProjectDeletionController → ProjectService → FileService → Project
Admin\ShowcaseController → AuditLogService → Showcase
Admin\UserController → UserService → FileService, ProjectService → User, Mahasiswa, Project, Certificate, QrPortfolio

Mahasiswa\ProjectController → ProjectService → FileService → Project, MediaFile, ProjectTechnology
Mahasiswa\ProfileController → ProfileService → FileService → Mahasiswa
Mahasiswa\CertificateController → FileService → Certificate
Mahasiswa\QrController → QrPortfolio (direct Storage)
```

---

## 7. SERVICE GENOME

### 7.1 FileService (`app/Services/FileService.php`)

**Responsibility:** Centralized file operations on `public` disk.

| Method                                                                | Input                           | Logic                                                                    | Output            |
| --------------------------------------------------------------------- | ------------------------------- | ------------------------------------------------------------------------ | ----------------- |
| `upload(UploadedFile $file, string $directory)`                       | File + directory path           | `$file->store($directory, 'public')` — Laravel generates unique filename | `string $path`    |
| `delete(?string $path)`                                               | File path (nullable)            | If path not null AND exists on public disk → delete                      | `void`            |
| `replace(?string $oldPath, UploadedFile $newFile, string $directory)` | Old path + new file + directory | Delete old → upload new                                                  | `string $newPath` |

**Storage disk:** `'public'` (local filesystem, publicly accessible via `storage/` symlink).

---

### 7.2 ProjectService (`app/Services/ProjectService.php`)

**Responsibility:** Project CRUD with file and technology management.
**Dependencies:** FileService (injected).

#### `store(array $data, UploadedFile $thumbnail, array $technologies = []): Project`

```
PSEUDO-CODE:
  slug = Str::slug(data['judul'])
  originalSlug = slug
  count = 1
  WHILE Project::where('slug', slug)->exists():
    slug = originalSlug + '-' + count++
  data['slug'] = slug
  data['thumbnail'] = fileService->upload(thumbnail, 'projects/thumbnails')
  project = Project::create(data
  syncTechnologies(project, technologies)
  RETURN project
```

#### `update(Project $project, array $data, ?UploadedFile $thumbnail, array $technologies = []): Project`

```
PSEUDO-CODE:
  IF thumbnail provided:
    data['thumbnail'] = fileService->replace(project.thumbnail, thumbnail, 'projects/thumbnails')
  project->update(data)
  syncTechnologies(project, technologies)
  RETURN project
```

#### `syncTechnologies(Project $project, array $technologies): void` (protected)

```
PSEUDO-CODE:
  project->technologies()->delete()  // Delete all existing
  FOREACH technologies AS tech:
    project->technologies()->create(['technology_name' => trim(tech)])
```

**Business Rule:** Full replace strategy (delete + recreate), not diff-based sync.

#### `uploadMedia(Project $project, UploadedFile $file): MediaFile`

```
PSEUDO-CODE:
  path = fileService->upload(file, 'projects/media')
  RETURN project->mediaFiles()->create([
    'file_name' => file->getClientOriginalName(),
    'file_path' => path,
    'file_type' => file->getMimeType()
  ])
```

#### `deleteMedia(MediaFile $media): void`

```
PSEUDO-CODE:
  fileService->delete(media.file_path)
  media->delete()
```

#### `deleteProject(Project $project): void`

```
PSEUDO-CODE:
  FOREACH project->mediaFiles AS media:
    deleteMedia(media)
  fileService->delete(project.thumbnail)
  project->technologies()->delete()
  project->delete()  // soft delete
```

---

### 7.3 ProfileService (`app/Services/ProfileService.php`)

**Responsibility:** Profile update with file handling + completion calculation.
**Dependencies:** FileService (injected).

#### `update(Mahasiswa $mahasiswa, array $data, ?UploadedFile $photo, ?UploadedFile $cv): Mahasiswa`

```
PSEUDO-CODE:
  IF photo: data['foto_profil'] = fileService->replace(mahasiswa.foto_profil, photo, 'foto_profil')
  IF cv: data['cv_file'] = fileService->replace(mahasiswa.cv_file, cv, 'cv')
  mahasiswa->update(data)
  RETURN mahasiswa
```

#### `completionPercentage(Mahasiswa $mahasiswa): int`

```
PSEUDO-CODE:
  fields = ['foto_profil', 'bio', 'github', 'linkedin', 'instagram', 'cv_file']
  filled = count(fields where mahasiswa->$f is not empty)
  hasSkill = mahasiswa->skills()->exists() ? 1 : 0
  totalCriteria = 6 + 1 = 7
  totalFilled = filled + hasSkill
  RETURN round((totalFilled / 7) * 100)
```

**7 Criteria for Profile Completion:**

1. foto_profil (profile photo)
2. bio
3. github (GitHub URL)
4. linkedin (LinkedIn URL)
5. instagram (Instagram handle)
6. cv_file (CV PDF)
7. has at least 1 skill

---

### 7.4 AuditLogService (`app/Services/AuditLogService.php`)

**Responsibility:** Centralized audit logging.

#### `log(string $action, string $description, ?int $userId = null): AuditLog`

```
PSEUDO-CODE:
  RETURN AuditLog::create([
    'user_id' => userId ?? Auth::id(),
    'action' => action,
    'description' => description,
    'ip_address' => request()->ip()
  ])
```

**Business Rule:** If userId not provided, falls back to current authenticated user. Always captures request IP.

---

### 7.5 UserService (`app/Services/UserService.php`)

**Responsibility:** User lifecycle management — specifically cleaning all physical files before soft delete.
**Dependencies:** FileService, ProjectService.

#### `cleanFiles(User $user): void`

```
PSEUDO-CODE:
  IF user.role !== 'mahasiswa': RETURN
  mahasiswa = user.mahasiswa
  IF !mahasiswa: RETURN

  // 1. Profile photo + CV
  IF mahasiswa.foto_profil: fileService->delete(foto_profil); set null
  IF mahasiswa.cv_file: fileService->delete(cv_file); set null
  mahasiswa->save()

  // 2. Certificates
  FOREACH mahasiswa.certificates:
    fileService->delete(cert.file_sertifikat)
    cert->delete()

  // 3. Projects
  FOREACH mahasiswa.projects:
    FOREACH project.mediaFiles: projectService->deleteMedia(media)
    fileService->delete(project.thumbnail)
    project->technologies()->delete()
    project->delete()  // soft delete

  // 4. QR Code
  qr = mahasiswa.qrPortfolio
  IF qr: fileService->delete(qr.qr_path); qr->delete()
```

**Side Effects:** Physically deletes ALL files from public storage. Irreversible.

---

## 8. VALIDATION GENOME

### 8.1 FormRequest: CategoryRequest (`app/Http/Requests/Admin/CategoryRequest.php`)

**Authorize:** `auth()->check() && auth()->user()->isAdmin()`

| Field         | Rules                                                           | Messages                                                                                          |
| ------------- | --------------------------------------------------------------- | ------------------------------------------------------------------------------------------------- |
| nama_kategori | required, string, max:100, unique:categories,nama_kategori,{id} | required→"Nama kategori wajib diisi.", unique→"Nama kategori sudah ada.", max→"max 100 karakter." |

**Dynamic rule:** On update, unique rule excludes current category ID via `$this->route('category')?->id`.

---

### 8.2 FormRequest: SkillRequest (`app/Http/Requests/Admin/SkillRequest.php`)

**Authorize:** `auth()->check() && auth()->user()->isAdmin()`

| Field      | Rules                                                                                                                                           | Messages                                                       |
| ---------- | ----------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------- |
| nama_skill | required, string, max:100, unique:skills,nama_skill,{id}                                                                                        | required, unique, max:100                                      |
| kategori   | required, Rule::in([Programming, Database, UI/UX Design, Graphic Design, Multimedia, Networking, Cloud Computing, Cyber Security, Soft Skills]) | required→"Kategori wajib dipilih.", in→"Kategori tidak valid." |

---

### 8.3 FormRequest: RejectProjectRequest (`app/Http/Requests/Admin/RejectProjectRequest.php`)

**Authorize:** `auth()->check() && auth()->user()->isAdmin()`

| Field            | Rules                      | Messages                                                        |
| ---------------- | -------------------------- | --------------------------------------------------------------- |
| rejection_reason | required, string, max:1000 | required, string→"harus berupa teks.", max→"max 1000 karakter." |

---

### 8.4 FormRequest: ProjectRequest (`app/Http/Requests/Mahasiswa/ProjectRequest.php`)

**Authorize:** `auth()->check() && auth()->user()->isMahasiswa()`

| Field           | Rules                                                                     | Messages                                                                                            |
| --------------- | ------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------- |
| category_id     | required, exists:categories,id                                            | required→"Kategori wajib dipilih.", exists→"tidak valid."                                           |
| judul           | required, string, max:255                                                 | required                                                                                            |
| deskripsi       | required, string                                                          | required                                                                                            |
| thumbnail       | POST: required / PUT: nullable, image, mimes:jpg,jpeg,png, max:5120 (5MB) | required→"wajib diunggah untuk project baru.", image, mimes→"JPG, JPEG, atau PNG.", max→"max 5 MB." |
| project_url     | nullable, url, max:255                                                    | url→"Format URL Project tidak valid."                                                               |
| github_url      | nullable, url, max:255                                                    | url→"Format URL GitHub tidak valid."                                                                |
| media           | nullable, array, max:5                                                    | —                                                                                                   |
| media.\*        | file, mimes:jpg,jpeg,png,mp4, max:20480 (20MB)                            | —                                                                                                   |
| visibility      | required, Rule::in([public, private])                                     | required, in→"tidak valid."                                                                         |
| technologies    | nullable, array                                                           | —                                                                                                   |
| technologies.\* | string, max:100                                                           | max→"max 100 karakter."                                                                             |

**Conditional rule:** thumbnail is required on POST (create) but nullable on PUT (update).

---

### 8.5 FormRequest: ProfileRequest (`app/Http/Requests/Mahasiswa/ProfileRequest.php`)

**Authorize:** `auth()->check() && auth()->user()->isMahasiswa()`

| Field        | Rules                                               | Messages                                             |
| ------------ | --------------------------------------------------- | ---------------------------------------------------- |
| nama_lengkap | required, string, max:255                           | required                                             |
| prodi        | nullable, string, max:100                           | —                                                    |
| angkatan     | nullable, string, max:10                            | —                                                    |
| bio          | nullable, string, max:1000                          | max                                                  |
| github       | nullable, url, max:255                              | url                                                  |
| linkedin     | nullable, url, max:255                              | url                                                  |
| instagram    | nullable, string, max:255                           | —                                                    |
| foto_profil  | nullable, image, mimes:jpg,jpeg,png, max:5120 (5MB) | image, mimes→"JPG, JPEG, atau PNG.", max→"max 5 MB." |
| cv_file      | nullable, file, mimes:pdf, max:5120 (5MB)           | mimes→"harus berformat PDF.", max→"max 5 MB."        |

---

### 8.6 FormRequest: CertificateRequest (`app/Http/Requests/Mahasiswa/CertificateRequest.php`)

**Authorize:** `auth()->check() && auth()->user()->isMahasiswa()`

| Field           | Rules                                                                        | Messages                                                     |
| --------------- | ---------------------------------------------------------------------------- | ------------------------------------------------------------ |
| nama_kegiatan   | required, string, max:255                                                    | required                                                     |
| penyelenggara   | required, string, max:255                                                    | required                                                     |
| tahun           | required, integer, min:2000, max:now()->year                                 | required, integer                                            |
| file_sertifikat | POST: required / PUT: nullable, file, mimes:jpg,jpeg,png,pdf, max:5120 (5MB) | required, mimes→"JPG, JPEG, PNG, atau PDF.", max→"max 5 MB." |

---

### 8.7 FormRequest: AchievementRequest (`app/Http/Requests/Mahasiswa/AchievementRequest.php`)

**Authorize:** `auth()->check() && auth()->user()->isMahasiswa()`

| Field     | Rules                                        | Messages          |
| --------- | -------------------------------------------- | ----------------- |
| judul     | required, string, max:255                    | required          |
| level     | required, string, max:50                     | required          |
| tahun     | required, integer, min:2000, max:now()->year | required, integer |
| deskripsi | nullable, string, max:1000                   | max               |

---

### 8.8 FormRequest: MahasiswaSkillRequest (`app/Http/Requests/Mahasiswa/MahasiswaSkillRequest.php`)

**Authorize:** `auth()->check() && auth()->user()->isMahasiswa()`

| Field    | Rules                                                  | Messages                                                                                 |
| -------- | ------------------------------------------------------ | ---------------------------------------------------------------------------------------- |
| level    | required, Rule::in([Beginner, Intermediate, Advanced]) | required→"Level skill wajib dipilih.", in→"harus Beginner, Intermediate, atau Advanced." |
| skill_id | POST only: required, exists:skills,id                  | required, exists→"Skill tidak ditemukan."                                                |

**Conditional rule:** skill_id only required on POST (adding new skill), not on PUT (updating level).

---

### 8.9 FormRequest: MediaFileRequest (`app/Http/Requests/Mahasiswa/MediaFileRequest.php`)

**Authorize:** `auth()->check() && auth()->user()->isMahasiswa()`

| Field      | Rules                                                    | Messages                                                                                 |
| ---------- | -------------------------------------------------------- | ---------------------------------------------------------------------------------------- |
| file_media | required, file, mimes:jpg,jpeg,png,mp4, max:20480 (20MB) | required, file→"harus berupa file.", mimes→"JPG, JPEG, PNG, atau MP4.", max→"max 20 MB." |

---

### 8.10 Inline Validations (in Controllers)

| Controller                          | Method            | Field                   | Rules                              |
| ----------------------------------- | ----------------- | ----------------------- | ---------------------------------- |
| Admin\ProjectVerificationController | `destroy()`       | admin_delete_reason     | required, string, min:10, max:500  |
| Admin\ProjectRevisionController     | `reject()`        | rejection_reason        | required, string, min:10, max:1000 |
| Admin\ProjectDeletionController     | `reject()`        | delete_rejection_reason | required, string, min:10, max:1000 |
| Mahasiswa\ProjectController         | `requestDelete()` | deletion_reason         | required, string, min:10, max:1000 |

### 8.11 Registration Validation (RegisterController::validator)

| Field    | Rules                                                        |
| -------- | ------------------------------------------------------------ |
| name     | required, string, max:255                                    |
| email    | required, string, email, max:255, unique:users               |
| password | required, string, min:8, confirmed                           |
| nim      | required, numeric, digits_between:8,15, unique:mahasiswa,nim |

---

## 9. POLICY & SECURITY GENOME

### 9.1 ProjectPolicy (`app/Policies/ProjectPolicy.php`)

| Method                           | Allow Conditions                                                                                             | Deny Conditions                                                           |
| -------------------------------- | ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------- |
| `viewAny(User)`                  | user.isMahasiswa()                                                                                           | Admin or guest                                                            |
| `view(User, Project)`            | user.isAdmin() OR (user.isMahasiswa() AND user.mahasiswa.id === project.mahasiswa_id)                        | Guest or other mahasiswa                                                  |
| `create(User)`                   | user.isMahasiswa()                                                                                           | Admin or guest                                                            |
| `update(User, Project)`          | user.isMahasiswa() AND user.mahasiswa.id === project.mahasiswa_id AND project.status in ['draft','rejected'] | Admin, other mahasiswa, or project in pending/approved/deletion_requested |
| `delete(User, Project)`          | user.isMahasiswa() AND user.mahasiswa.id === project.mahasiswa_id AND project.status !== 'approved'          | Admin, other mahasiswa, or approved project                               |
| `submit(User, Project)`          | user.isMahasiswa() AND user.mahasiswa.id === project.mahasiswa_id AND project.status in ['draft','rejected'] | Admin, other mahasiswa, or pending/approved/deletion_requested            |
| `requestRevision(User, Project)` | user.isMahasiswa() AND user.mahasiswa.id === project.mahasiswa_id AND project.status === 'approved'          | Admin, other mahasiswa, or non-approved project                           |
| `requestDelete(User, Project)`   | user.isMahasiswa() AND user.mahasiswa.id === project.mahasiswa_id AND project.status === 'approved'          | Admin, other mahasiswa, or non-approved project                           |

**Policy Registration:** Auto-registered via Laravel convention (App\Policies\ProjectPolicy maps to App\Models\Project). Registered in AppServiceProvider (uses default Gate::guessPolicyNamesUsing).

---

### 9.2 Middleware: RoleMiddleware (`app/Http/Middleware/RoleMiddleware.php`)

**Alias:** `role` (registered in bootstrap/app.php)

**Logic:**

```
IF !Auth::check():
  redirect('/login')
IF Auth::user()->role !== $role:
  IF Auth::check():
    redirect to own dashboard (admin→/admin/dashboard, mahasiswa→/mahasiswa/dashboard)
    flash error: "Anda tidak memiliki akses ke halaman tersebut."
  ELSE:
    redirect('/login')
ELSE:
  $next($request)
```

---

### 9.3 Middleware: CheckUserStatus (`app/Http/Middleware/CheckUserStatus.php`)

**Alias:** `check.status` (registered in bootstrap/app.php)

**Logic:**

```
IF Auth::check() AND !Auth::user()->isActive():
  status = Auth::user()->status
  Auth::logout()
  session->invalidate()
  session->regenerateToken()

  IF status === 'inactive':
    swal: title="Account Not Yet Verified", message="...waiting for Admin approval...", type="info"
  ELIF status === 'suspended':
    swal: title="Account Suspended", message="...temporarily suspended...", type="error"
  ELSE:
    swal: title="Access Denied", message="...dinonaktifkan atau disuspensi...", type="error"

  redirect('/login')->with('swal_error', alertData)
ELSE:
  $next($request)
```

---

### 9.4 Authorization Matrix

| Action                           | Public      | Mahasiswa (own) | Mahasiswa (other) | Admin    |
| -------------------------------- | ----------- | --------------- | ----------------- | -------- |
| View public pages                | Yes         | Yes             | Yes               | Yes      |
| Like projects                    | Yes         | Yes             | Yes               | Yes      |
| Register                         | Yes (guest) | No              | No                | No       |
| Login                            | Yes (guest) | Yes             | Yes               | Yes      |
| View dashboard                   | No          | Own only        | No                | Own only |
| Create project                   | No          | Yes             | No                | No       |
| Edit project (draft/rejected)    | No          | Own only        | No                | No       |
| Delete project (non-approved)    | No          | Own only        | No                | No       |
| Submit project                   | No          | Own only        | No                | No       |
| Request revision (approved)      | No          | Own only        | No                | No       |
| Request deletion (approved)      | No          | Own only        | No                | No       |
| Approve/reject project           | No          | No              | No                | Yes      |
| Delete any project (with reason) | No          | No              | No                | Yes      |
| Manage categories                | No          | No              | No                | Yes      |
| Manage skills                    | No          | No              | No                | Yes      |
| Manage users                     | No          | No              | No                | Yes      |
| Manage showcase                  | No          | No              | No                | Yes      |
| View audit logs                  | No          | No              | No                | Yes      |
| Manage revisions                 | No          | No              | No                | Yes      |
| Manage deletion requests         | No          | No              | No                | Yes      |
| Edit profile                     | No          | Own only        | No                | No       |
| Manage certificates              | No          | Own only        | No                | No       |
| Manage achievements              | No          | Own only        | No                | No       |
| Manage skills (pivot)            | No          | Own only        | No                | No       |
| Generate QR                      | No          | Own only        | No                | No       |

---

### 9.5 Manual Authorization Guards

| Controller                          | Method                       | Guard                                                             |
| ----------------------------------- | ---------------------------- | ----------------------------------------------------------------- |
| LikeController                      | toggleLike                   | project.status === 'approved' AND project.visibility === 'public' |
| Admin\ShowcaseController            | store                        | project.status === 'approved'                                     |
| Admin\ProjectVerificationController | approve/reject               | project.status === 'pending'                                      |
| Admin\ProjectRevisionController     | approve/reject               | revision.status === 'pending'                                     |
| Admin\ProjectDeletionController     | approve/reject               | project.status === 'deletion_requested'                           |
| Admin\UserController                | approve                      | user.status === 'inactive'                                        |
| Admin\UserController                | suspend                      | user.status === 'active'                                          |
| Admin\UserController                | activate                     | user.status === 'suspended'                                       |
| Admin\CategoryController            | destroy                      | !category.projects()->exists()                                    |
| Admin\SkillController               | destroy                      | !skill.mahasiswas()->exists()                                     |
| Mahasiswa\CertificateController     | \*                           | certificate.mahasiswa_id === Auth::user()->mahasiswa->id          |
| Mahasiswa\AchievementController     | \*                           | achievement.mahasiswa_id === Auth::user()->mahasiswa->id          |
| Mahasiswa\ProjectController         | uploadMedia                  | mediaFiles count < 10                                             |
| Mahasiswa\ProjectController         | destroyMedia                 | media.project_id === project.id                                   |
| Mahasiswa\ProjectController         | createRevision/storeRevision | no pending revision exists                                        |

---

## 10. VIEW GENOME

### 10.1 Master Layout (`resources/views/layouts/app.blade.php`)

**Purpose:** Base layout for all pages.
**CDN Dependencies:**

- Bootstrap Icons 1.11.3 (`cdn.jsdelivr.net`)
- Chart.js (`cdn.jsdelivr.net`)
- SweetAlert2 v11.7.3 (`cdn.jsdelivr.net`)

**Structure:**

- `<head>`: Meta tags, CSRF token, Vite assets (`resources/sass/app.scss`, `resources/js/app.js`), yield('styles')
- **Navbar:** Role-aware navigation
    - Guest: Home, Explore, Showcase, Login, Register
    - Admin: Home, Dashboard dropdown (Dashboard, Users, Categories, Skills, Verifications, Revisions, Deletions, Audit Logs), Logout
    - Mahasiswa: Home, Dashboard dropdown (Dashboard, Profile, Projects, Skills, Certificates, Achievements), Logout
- **Content:** `@yield('content')`
- **Footer:** Standard footer
- **Scripts:** `@yield('scripts')`, SweetAlert toast handler for flash messages (success, error, swal_error)

**SweetAlert Integration:**

- `session('success')` → toast with icon 'success'
- `session('error')` → toast with icon 'error'
- `session('swal_error')` → SweetAlert.fire with title, html message, icon from session data

---

### 10.2 Public Views

| View File                         | Route                 | Controller                     | Data Sources                                                   | Key Components                                                                                                    |
| --------------------------------- | --------------------- | ------------------------------ | -------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------- |
| `welcome.blade.php`               | `GET /`               | PublicController@index         | $showcases (max 6)                                             | Hero section, showcase grid (cards with thumbnail, title, student name)                                           |
| `public/explore.blade.php`        | `GET /explore`        | PublicController@explore       | $projects (paginated 12), $categories, $skills                 | Search form (keyword, category select, skill select, sort select), project cards grid with like count, pagination |
| `public/showcase.blade.php`       | `GET /showcase`       | PublicController@showcase      | $showcases (paginated 12)                                      | Grid of showcase cards with project info and like count, pagination                                               |
| `public/project-detail.blade.php` | `GET /project/{slug}` | PublicController@projectDetail | $project (with media, techs, likes), $hasLiked                 | Project info, media gallery, technology tags, like button (POST form), student info link                          |
| `public/profile.blade.php`        | `GET /p/{slug}`       | PublicController@profile       | $mahasiswa (with projects, achievements, certificates, skills) | Profile header (foto, bio, social links), projects grid, skills list, certificates, achievements                  |

---

### 10.3 Auth Views

| View File                          | Route                  | Key Elements                                                                                                                                                                  |
| ---------------------------------- | ---------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `auth/login.blade.php`             | `GET /login`           | Email + password form, remember me checkbox, links to register/forgot password. SweetAlert popup for session('swal_error') — handles inactive/suspended account notifications |
| `auth/register.blade.php`          | `GET /register`        | Name, email, password, password_confirmation, NIM fields                                                                                                                      |
| `auth/passwords/email.blade.php`   | `GET /password/reset`  | Password reset email form                                                                                                                                                     |
| `auth/passwords/reset.blade.php`   | `POST /password/reset` | New password form                                                                                                                                                             |
| `auth/passwords/confirm.blade.php` | Confirm password       | Password confirmation gate                                                                                                                                                    |
| `auth/verify.blade.php`            | Email verification     | Verify email notice                                                                                                                                                           |

---

### 10.4 Home View

| View File        | Purpose                                                                                                                             |
| ---------------- | ----------------------------------------------------------------------------------------------------------------------------------- |
| `home.blade.php` | Intermediate redirect page. The `/home` route closure redirects to admin.dashboard or mahasiswa.dashboard. This view is a fallback. |

---

### 10.5 Admin Views

| View File                             | Route                     | Data                                                                                                                               | Key Components                                                                                                                                                                        |
| ------------------------------------- | ------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `admin/dashboard.blade.php`           | admin.dashboard           | $totalUsers, $totalProjects, $pendingProjects, $approvedProjects, $projectStatusData, $categoryLabels, $categoryData, $topProjects | 4 stat cards (total users, total projects, pending, approved). Chart.js Doughnut chart (status distribution). Chart.js Bar chart (top 7 categories). Top 5 most liked projects table. |
| `admin/categories/index.blade.php`    | admin.categories.index    | $categories (paginated 10)                                                                                                         | Table with nama_kategori, edit/delete buttons. Delete button shows confirm dialog.                                                                                                    |
| `admin/categories/create.blade.php`   | admin.categories.create   | —                                                                                                                                  | Form with nama_kategori input                                                                                                                                                         |
| `admin/categories/edit.blade.php`     | admin.categories.edit     | $category                                                                                                                          | Pre-filled edit form                                                                                                                                                                  |
| `admin/skills/index.blade.php`        | admin.skills.index        | $skills (paginated 10)                                                                                                             | Table with nama_skill, kategori, edit/delete buttons                                                                                                                                  |
| `admin/skills/create.blade.php`       | admin.skills.create       | $categories (9 hardcoded)                                                                                                          | Form with nama_skill input + kategori select dropdown                                                                                                                                 |
| `admin/skills/edit.blade.php`         | admin.skills.edit         | $skill, $categories                                                                                                                | Pre-filled edit form                                                                                                                                                                  |
| `admin/verifications/index.blade.php` | admin.verifications.index | $projects (paginated 20)                                                                                                           | Status filter tabs (pending/approved/rejected/draft), project table with status badge, approve/reject/delete buttons                                                                  |
| `admin/verifications/show.blade.php`  | admin.verifications.show  | $project (full relations)                                                                                                          | Full project details: thumbnail, media gallery, technologies, links. Approve button, reject form (textarea), delete form (admin_delete_reason textarea)                               |
| `admin/users/index.blade.php`         | admin.users.index         | $users (paginated 20), $status                                                                                                     | Status filter tabs (all/pending/active/suspended), user table with approve/suspend/activate/delete buttons                                                                            |
| `admin/audit_logs/index.blade.php`    | admin.audit_logs.index    | $logs (paginated 20)                                                                                                               | Search box, table with action, description, user name, IP address, timestamp                                                                                                          |
| `admin/revisions/index.blade.php`     | admin.revisions.index     | $revisions (paginated 15), $status                                                                                                 | Status filter (pending/approved/rejected), revision table with project info                                                                                                           |
| `admin/revisions/show.blade.php`      | admin.revisions.show      | $revision, $originalProject                                                                                                        | Side-by-side comparison: original vs revision data. Approve/reject buttons.                                                                                                           |
| `admin/deletions/index.blade.php`     | admin.deletions.index     | $projects (paginated 15), $status                                                                                                  | Filter (deletion_requested/rejected), table with approve/reject buttons                                                                                                               |

---

### 10.6 Mahasiswa Views

| View File                                 | Route                              | Data                                                                                                        | Key Components                                                                                                                                                         |
| ----------------------------------------- | ---------------------------------- | ----------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `mahasiswa/dashboard.blade.php`           | mahasiswa.dashboard                | $user, $mahasiswa, $profileCompletion, $totalProjects, $totalCertificates, $totalAchievements, $totalSkills | Profile completion progress bar (Bootstrap), stat cards, latest projects list with delete request modals, QR code generate section                                     |
| `mahasiswa/profile/edit.blade.php`        | mahasiswa.profile.edit             | $mahasiswa, $completion                                                                                     | Profile edit form: nama_lengkap, prodi, angkatan, bio, github, linkedin, instagram, foto_profil (file), cv_file (file). Completion percentage display.                 |
| `mahasiswa/projects/index.blade.php`      | mahasiswa.projects.index           | $projects (paginated 10)                                                                                    | Project table with status badges (color-coded), action buttons (edit, delete, submit, revision, request-delete based on status)                                        |
| `mahasiswa/projects/create.blade.php`     | mahasiswa.projects.create          | $categories                                                                                                 | Form: category select, judul, deskripsi, thumbnail upload, project_url, github_url, visibility select, technologies (dynamic tag input), media upload (multiple files) |
| `mahasiswa/projects/edit.blade.php`       | mahasiswa.projects.edit            | $project, $categories, $technologies                                                                        | Pre-filled edit form. Media gallery with delete buttons. Media upload form.                                                                                            |
| `mahasiswa/projects/revision.blade.php`   | mahasiswa.projects.revision.create | $project, $categories, $technologies                                                                        | Revision form: same fields as edit but creates ProjectRevision instead of updating Project directly                                                                    |
| `mahasiswa/skills/index.blade.php`        | mahasiswa.skills.index             | $mahasiswaSkills                                                                                            | Skills table with level badges, edit/delete buttons                                                                                                                    |
| `mahasiswa/skills/create.blade.php`       | mahasiswa.skills.create            | $availableSkills                                                                                            | Skill select (only unassigned) + level select (Beginner/Intermediate/Advanced)                                                                                         |
| `mahasiswa/skills/edit.blade.php`         | mahasiswa.skills.edit              | $skill, $pivot                                                                                              | Level select update form                                                                                                                                               |
| `mahasiswa/certificates/index.blade.php`  | mahasiswa.certificates.index       | $certificates                                                                                               | Certificate cards/list with tahun, nama_kegiatan, penyelenggara, view/edit/delete                                                                                      |
| `mahasiswa/certificates/create.blade.php` | mahasiswa.certificates.create      | —                                                                                                           | Form: nama_kegiatan, penyelenggara, tahun, file_sertifikat upload                                                                                                      |
| `mahasiswa/certificates/edit.blade.php`   | mahasiswa.certificates.edit        | $certificate                                                                                                | Pre-filled edit form with optional file replacement                                                                                                                    |
| `mahasiswa/certificates/show.blade.php`   | mahasiswa.certificates.show        | $certificate                                                                                                | Certificate detail view with file preview/download                                                                                                                     |
| `mahasiswa/achievements/index.blade.php`  | mahasiswa.achievements.index       | $achievements                                                                                               | Achievement list with judul, level, tahun, edit/delete                                                                                                                 |
| `mahasiswa/achievements/create.blade.php` | mahasiswa.achievements.create      | —                                                                                                           | Form: judul, level, tahun, deskripsi                                                                                                                                   |
| `mahasiswa/achievements/edit.blade.php`   | mahasiswa.achievements.edit        | $achievement                                                                                                | Pre-filled edit form                                                                                                                                                   |

---

## 11. UI SCREEN INVENTORY

### 11.1 Public Screens

| Screen             | Route                 | Purpose                                                                                                                                                |
| ------------------ | --------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Homepage (Welcome) | `GET /`               | Landing page with hero section and top 6 showcase projects in a responsive card grid                                                                   |
| Explore            | `GET /explore`        | Advanced search with keyword/category/skill filters, sort options (latest/most_liked), paginated project cards (12/page)                               |
| Showcase           | `GET /showcase`       | Admin-curated showcase gallery, paginated (12/page), each card shows project thumbnail, title, student name, like count                                |
| Project Detail     | `GET /project/{slug}` | Full project page: thumbnail, media gallery, technology tags, project URL, GitHub link, description, like/unlike button (via IP), student profile link |
| Public Profile     | `GET /p/{slug}`       | Student public portfolio: profile photo, bio, social links, projects grid, skills with levels, certificates list, achievements list                    |

### 11.2 Auth Screens

| Screen               | Route                         | Purpose                                                                                                |
| -------------------- | ----------------------------- | ------------------------------------------------------------------------------------------------------ |
| Login                | `GET /login`                  | Email + password form, remember me, link to register. SweetAlert popup for inactive/suspended accounts |
| Register             | `GET /register`               | Name, email, NIM, password, confirm password. Creates inactive account                                 |
| Password Reset Email | `GET /password/reset`         | Request password reset link                                                                            |
| Password Reset Form  | `GET /password/reset/{token}` | Set new password                                                                                       |
| Password Confirm     | `GET /password/confirm`       | Re-enter password gate                                                                                 |
| Email Verify         | `GET /email/verify`           | Email verification notice (scaffolded but not actively enforced)                                       |

### 11.3 Admin Screens

| Screen              | Route                     | Purpose                                                                                                |
| ------------------- | ------------------------- | ------------------------------------------------------------------------------------------------------ |
| Admin Dashboard     | admin.dashboard           | 4 stat cards + 2 Chart.js charts (doughnut status dist, bar top 7 categories) + top 5 most liked table |
| Categories Index    | admin.categories.index    | Paginated table (10/page) with create/edit/delete buttons. Delete guarded by project count             |
| Category Create     | admin.categories.create   | Single input form (nama_kategori)                                                                      |
| Category Edit       | admin.categories.edit     | Pre-filled single input form                                                                           |
| Skills Index        | admin.skills.index        | Paginated table (10/page) with nama_skill, kategori badge, CRUD buttons                                |
| Skill Create        | admin.skills.create       | Form: nama_skill + kategori dropdown (9 hardcoded options)                                             |
| Skill Edit          | admin.skills.edit         | Pre-filled form                                                                                        |
| Verifications Index | admin.verifications.index | Status filter tabs, paginated table (20/page), project list with approve/reject/view actions           |
| Verification Show   | admin.verifications.show  | Full project detail with approve button, reject form (reason textarea), delete form (reason textarea)  |
| Users Index         | admin.users.index         | Status filter tabs (all/pending/active/suspended), user table with approve/suspend/activate/delete     |
| Audit Logs          | admin.audit_logs.index    | Searchable log table (20/page): action, description, user, IP, timestamp                               |
| Revisions Index     | admin.revisions.index     | Status filter (pending/approved/rejected), revision table (15/page)                                    |
| Revision Show       | admin.revisions.show      | Side-by-side: original project vs revision data, approve/reject buttons                                |
| Deletions Index     | admin.deletions.index     | Filter (deletion_requested/rejected), project table with approve/reject actions                        |

### 11.4 Mahasiswa Screens

| Screen              | Route                              | Purpose                                                                                                                                                                                              |
| ------------------- | ---------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Mahasiswa Dashboard | mahasiswa.dashboard                | Profile overview card (photo, name, NIM, completion bar), 4 stat cards (projects/skills/certificates/achievements), QR code section, latest 4 projects with action buttons and delete request modals |
| Profile Edit        | mahasiswa.profile.edit             | Full profile form with completion %, file uploads for photo and CV                                                                                                                                   |
| Projects Index      | mahasiswa.projects.index           | Paginated table (10/page) with status badges, contextual action buttons per status                                                                                                                   |
| Project Create      | mahasiswa.projects.create          | Multi-field form: category, judul, deskripsi, thumbnail, URLs, visibility, technologies (dynamic tags), media gallery upload                                                                         |
| Project Edit        | mahasiswa.projects.edit            | Pre-filled form + existing media gallery with individual delete buttons + media upload form                                                                                                          |
| Project Revision    | mahasiswa.projects.revision.create | Same fields as edit but creates a ProjectRevision record instead                                                                                                                                     |
| Skills Index        | mahasiswa.skills.index             | Table of assigned skills with level badges, edit/delete                                                                                                                                              |
| Skill Create        | mahasiswa.skills.create            | Skill select (only unassigned shown) + level select                                                                                                                                                  |
| Skill Edit          | mahasiswa.skills.edit              | Level update only                                                                                                                                                                                    |
| Certificates Index  | mahasiswa.certificates.index       | Certificate cards/list with CRUD                                                                                                                                                                     |
| Certificate Create  | mahasiswa.certificates.create      | Form: nama_kegiatan, penyelenggara, tahun, file upload                                                                                                                                               |
| Certificate Edit    | mahasiswa.certificates.edit        | Pre-filled form, optional file replacement                                                                                                                                                           |
| Certificate Show    | mahasiswa.certificates.show        | Detail view with file preview/download link                                                                                                                                                          |
| Achievements Index  | mahasiswa.achievements.index       | Achievement list with CRUD                                                                                                                                                                           |
| Achievement Create  | mahasiswa.achievements.create      | Form: judul, level, tahun, deskripsi                                                                                                                                                                 |
| Achievement Edit    | mahasiswa.achievements.edit        | Pre-filled form                                                                                                                                                                                      |

---

## 12. DASHBOARD GENOME

### 12.1 Admin Dashboard (`admin/dashboard.blade.php`)

#### Summary Cards (4)

| Card              | Variable            | Query                                          | Formula                          |
| ----------------- | ------------------- | ---------------------------------------------- | -------------------------------- |
| Total Users       | `$totalUsers`       | `User::count()`                                | Raw count of all users           |
| Total Projects    | `$totalProjects`    | `Project::count()`                             | Raw count including all statuses |
| Pending Approval  | `$pendingProjects`  | `Project::where('status','pending')->count()`  | Only pending status              |
| Approved Projects | `$approvedProjects` | `Project::where('status','approved')->count()` | Only approved status             |

#### Doughnut Chart: Project Status Distribution

| Property   | Value                                                                                                            |
| ---------- | ---------------------------------------------------------------------------------------------------------------- |
| Variable   | `$projectStatusData`                                                                                             |
| Query      | `Project::select('status', DB::raw('count(*) as total'))->groupBy('status')->pluck('total','status')->toArray()` |
| Processing | Ensure keys exist with default 0: `['approved' => ??0, 'pending' => ??0, 'rejected' => ??0, 'draft' => ??0]`     |
| Chart Type | Chart.js Doughnut                                                                                                |
| Colors     | Approved=#198754, Pending=#ffc107, Rejected=#dc3545, Draft=#6c757d                                               |
| Options    | cutout='70%', legend position=bottom                                                                             |

#### Bar Chart: Projects by Category (Top 7)

| Property   | Value                                                                                                                                                                                                                                                                                            |
| ---------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Variables  | `$categoryLabels`, `$categoryData`                                                                                                                                                                                                                                                               |
| Query      | `DB::table('projects')->join('categories','projects.category_id','=','categories.id')->select('categories.nama_kategori', DB::raw('count(projects.id) as total'))->whereNull('projects.deleted_at')->groupBy('categories.id','categories.nama_kategori')->orderByDesc('total')->limit(7)->get()` |
| Chart Type | Chart.js Bar                                                                                                                                                                                                                                                                                     |
| Colors     | Bar=#0d6efd, Hover=#0b5ed7                                                                                                                                                                                                                                                                       |
| Options    | y.beginAtZero=true, y.ticks.stepSize=1, x.grid.display=false, legend.display=false, borderRadius=4                                                                                                                                                                                               |

#### Top 5 Most Liked Projects Table

| Property | Value                                                                                                                                                                |
| -------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Variable | `$topProjects`                                                                                                                                                       |
| Query    | `Project::with(['mahasiswa','category'])->withCount('likes')->where('status','approved')->where('visibility','public')->orderByDesc('likes_count')->limit(5)->get()` |
| Columns  | Title (thumbnail + judul + date), Author, Category badge, Likes count (heart badge), View button                                                                     |

---

### 12.2 Mahasiswa Dashboard (`mahasiswa/dashboard.blade.php`)

#### Profile Overview Card

| Element                | Source                                                                  |
| ---------------------- | ----------------------------------------------------------------------- |
| Profile photo          | `$mahasiswa->foto_profil` via `Storage::url()` or initial letter avatar |
| Name                   | `$user->name`                                                           |
| NIM                    | `$mahasiswa->nim`                                                       |
| Prodi                  | `$mahasiswa->prodi ?? 'Prodi Belum Diatur'`                             |
| Public profile link    | `route('public.profile', $mahasiswa->slug)`                             |
| Completion bar         | `$profileCompletion`% — green progress bar                              |
| Completion calculation | `ProfileService::completionPercentage()` — 7 criteria (see Section 7.3) |

#### Stat Cards (4)

| Card         | Variable             | Query                                 | Link                         |
| ------------ | -------------------- | ------------------------------------- | ---------------------------- |
| Projects     | `$totalProjects`     | `$mahasiswa->projects()->count()`     | mahasiswa.projects.index     |
| Skills       | `$totalSkills`       | `$mahasiswa->skills()->count()`       | mahasiswa.skills.index       |
| Certificates | `$totalCertificates` | `$mahasiswa->certificates()->count()` | mahasiswa.certificates.index |
| Achievements | `$totalAchievements` | `$mahasiswa->achievements()->count()` | mahasiswa.achievements.index |

#### QR Code Section

| State  | Display                                                                                           |
| ------ | ------------------------------------------------------------------------------------------------- |
| Has QR | Show QR image from `asset('storage/' . $mahasiswa->qrPortfolio->qr_path)`, "Regenerate QR" button |
| No QR  | Placeholder icon + message, "Generate QR Code" button                                             |
| Action | POST to `route('mahasiswa.qr.generate')`                                                          |

#### Latest Projects (4 max)

| Property           | Value                                                                                                                        |
| ------------------ | ---------------------------------------------------------------------------------------------------------------------------- |
| Query              | `$mahasiswa->projects()->latest()->take(4)->get()` (executed in Blade `@php` block)                                          |
| Display            | List group: thumbnail, judul (truncated 40 chars), relative time, status badge                                               |
| Status colors      | draft=secondary, pending=warning, approved=success, rejected=danger                                                          |
| Actions per status | draft/rejected → edit button; approved → revision button (if no pending revision) + delete request modal                     |
| Delete modal       | Bootstrap modal with form: textarea(name=deletion_reason, required, minlength=10), POST to mahasiswa.projects.request_delete |

---

## 13. FILE STORAGE GENOME

### 13.1 Storage Configuration

| Setting          | Value                                                                    |
| ---------------- | ------------------------------------------------------------------------ |
| Default Disk     | `local` (via env `FILESYSTEM_DISK`)                                      |
| Public Disk Root | `storage/app/public/`                                                    |
| Public URL       | `{APP_URL}/storage`                                                      |
| Symlink          | `public/storage` → `storage/app/public` (via `php artisan storage:link`) |
| Visibility       | `public`                                                                 |

### 13.2 Upload Directory Map

| Directory              | Purpose                       | Uploaded By                                 | Naming Convention                |
| ---------------------- | ----------------------------- | ------------------------------------------- | -------------------------------- |
| `projects/thumbnails/` | Project thumbnail images      | ProjectService (store/update)               | Laravel auto-generated hash name |
| `projects/media/`      | Project media gallery files   | ProjectService (uploadMedia)                | Laravel auto-generated hash name |
| `thumbnails/`          | Revision thumbnail uploads    | Mahasiswa\ProjectController (storeRevision) | Laravel auto-generated hash name |
| `media/`               | Revision media uploads        | Mahasiswa\ProjectController (storeRevision) | Laravel auto-generated hash name |
| `foto_profil/`         | Student profile photos        | ProfileService (update)                     | Laravel auto-generated hash name |
| `cv/`                  | Student CV PDF files          | ProfileService (update)                     | Laravel auto-generated hash name |
| `sertifikat/`          | Certificate files (image/PDF) | CertificateController (store/update)        | Laravel auto-generated hash name |
| `qrcodes/`             | QR code SVG files             | QrController (generate)                     | `qr_{slug}_{timestamp}.svg`      |

### 13.3 File Naming Convention

All files use Laravel's default `$file->store($directory, 'public')` which generates:

- A random 40-character hash as filename
- Original file extension preserved
- Example: `projects/thumbnails/a1b2c3d4e5f6...xyz.jpg`

**Exception:** QR codes use custom naming: `qr_{mahasiswa.slug}_{unix_timestamp}.svg`

### 13.4 File Replacement Logic

| Entity      | Field           | Replacement Logic                                                                                         |
| ----------- | --------------- | --------------------------------------------------------------------------------------------------------- |
| Project     | thumbnail       | `FileService::replace()`: delete old → upload new. Only replaced if new file provided on update.          |
| Mahasiswa   | foto_profil     | `FileService::replace()`: delete old → upload new                                                         |
| Mahasiswa   | cv_file         | `FileService::replace()`: delete old → upload new                                                         |
| Certificate | file_sertifikat | `FileService::replace()`: only if `hasFile('file_sertifikat')` on update                                  |
| QrPortfolio | qr_path         | Manual: delete old SVG via `Storage::disk('public')->delete()`, then `Storage::disk('public')->put()` new |

### 13.5 File Deletion Logic

| Trigger                          | Files Deleted                                                              | Method                                                                                              |
| -------------------------------- | -------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------- |
| Delete project (mahasiswa)       | All media files (physical + DB) + thumbnail (physical) + technologies (DB) | `ProjectService::deleteProject()`                                                                   |
| Delete project (admin)           | All media files + thumbnail                                                | `ProjectService::deleteMedia()` + `FileService::delete(thumbnail)` in ProjectVerificationController |
| Delete approved deletion request | All media + thumbnail                                                      | Same as admin delete in ProjectDeletionController                                                   |
| Delete user (admin)              | Profile photo + CV + all certificates + all project files + QR code        | `UserService::cleanFiles()`                                                                         |
| Delete individual media          | Single media file (physical + DB)                                          | `ProjectService::deleteMedia()`                                                                     |
| Delete certificate               | Certificate file (physical + DB)                                           | CertificateController::destroy                                                                      |
| Regenerate QR                    | Old QR SVG file                                                            | QrController::generate                                                                              |
| Approve revision                 | Old project media files (physical) + old thumbnail if changed              | ProjectRevisionController::approve                                                                  |

### 13.6 Physical Storage Tree (storage/app/public/)

```
storage/app/public/
├── foto_profil/          # Student profile photos
├── cv/                   # Student CV PDFs
├── projects/
│   ├── thumbnails/       # Project thumbnail images
│   └── media/            # Project media gallery files
├── thumbnails/           # Revision thumbnail uploads
├── media/                # Revision media uploads
├── sertifikat/           # Certificate files
└── qrcodes/              # QR code SVG files
```

---

## 14. AUDIT LOG GENOME

### 14.1 Complete Audit Action Catalog

| #   | Action Name                | Trigger Source              | Controller/Method                            | Description Pattern                                                                                 | User ID        |
| --- | -------------------------- | --------------------------- | -------------------------------------------- | --------------------------------------------------------------------------------------------------- | -------------- |
| 1   | USER_REGISTER              | Registration                | Auth\RegisterController::create              | "User '{name}' (NIM: {nim}) registered successfully as inactive."                                   | New user's ID  |
| 2   | USER_LOGIN                 | Login (active user)         | Auth\LoginController::authenticated          | "User '{name}' logged in successfully."                                                             | Auth user      |
| 3   | USER_LOGIN_FAILED          | Login (non-active user)     | Auth\LoginController::authenticated          | "User '{name}' attempted login but account is {status}."                                            | Auth user      |
| 4   | USER_LOGOUT                | Logout                      | Auth\LoginController::logout                 | "User '{name}' logged out."                                                                         | Auth user      |
| 5   | USER_APPROVED              | Admin approves user         | Admin\UserController::approve                | "Admin menyetujui akun mahasiswa: {name} (Email: {email})"                                          | Admin          |
| 6   | USER_SUSPENDED             | Admin suspends user         | Admin\UserController::suspend                | "Admin mensuspensi akun mahasiswa: {name} (Email: {email})"                                         | Admin          |
| 7   | USER_ACTIVATED             | Admin reactivates user      | Admin\UserController::activate               | "Admin mengaktifkan kembali akun mahasiswa: {name} (Email: {email})"                                | Admin          |
| 8   | USER_DELETED               | Admin deletes user          | Admin\UserController::destroy                | "Admin menghapus (soft-delete) akun mahasiswa: {name} (Email: {email})"                             | Admin          |
| 9   | PROJECT_CREATED            | Create project              | Mahasiswa\ProjectController::store           | "Mahasiswa '{nama_lengkap}' membuat project: '{judul}'"                                             | Mahasiswa user |
| 10  | PROJECT_UPDATED            | Update project              | Mahasiswa\ProjectController::update          | "Mahasiswa memperbarui project: '{judul}'"                                                          | Mahasiswa user |
| 11  | PROJECT_DELETED            | Delete project              | Mahasiswa\ProjectController::destroy         | "Mahasiswa menghapus project: '{judul}'"                                                            | Mahasiswa user |
| 12  | PROJECT_SUBMITTED          | Submit for review           | Mahasiswa\ProjectController::submit          | "Mahasiswa mengajukan project '{judul}' untuk diverifikasi."                                        | Mahasiswa user |
| 13  | PROJECT_APPROVED           | Admin approves project      | Admin\ProjectVerificationController::approve | "Admin menyetujui project: '{judul}' milik {nama_lengkap}"                                          | Admin          |
| 14  | PROJECT_REJECTED           | Admin rejects project       | Admin\ProjectVerificationController::reject  | "Admin menolak project: '{judul}' milik {nama_lengkap}. Alasan: {reason}"                           | Admin          |
| 15  | PROJECT_DELETED_BY_ADMIN   | Admin force-deletes project | Admin\ProjectVerificationController::destroy | "Admin menghapus project: '{judul}'. Alasan: {reason}"                                              | Admin          |
| 16  | PROJECT_REVISION_REQUESTED | Student requests revision   | Mahasiswa\ProjectController::storeRevision   | "Mahasiswa '{nama_lengkap}' mengajukan revisi untuk project: '{judul}'"                             | Mahasiswa user |
| 17  | PROJECT_REVISION_APPROVED  | Admin approves revision     | Admin\ProjectRevisionController::approve     | "Admin menyetujui revisi project: '{judul}' milik {nama_lengkap}"                                   | Admin          |
| 18  | PROJECT_REVISION_REJECTED  | Admin rejects revision      | Admin\ProjectRevisionController::reject      | "Admin menolak revisi project: '{judul}' milik {nama_lengkap}. Alasan: {reason}"                    | Admin          |
| 19  | PROJECT_DELETE_REQUESTED   | Student requests deletion   | Mahasiswa\ProjectController::requestDelete   | "Mahasiswa '{nama_lengkap}' mengajukan permohonan hapus untuk project: '{judul}'. Alasan: {reason}" | Mahasiswa user |
| 20  | PROJECT_DELETE_APPROVED    | Admin approves deletion     | Admin\ProjectDeletionController::approve     | "Admin menyetujui permintaan hapus project: '{judul}' milik {nama_lengkap}"                         | Admin          |
| 21  | PROJECT_DELETE_REJECTED    | Admin rejects deletion      | Admin\ProjectDeletionController::reject      | "Admin menolak permintaan hapus project: '{judul}' milik {nama_lengkap}. Alasan: {reason}"          | Admin          |
| 22  | PROJECT_LIKED              | Anonymous like              | LikeController::toggleLike                   | "IP {ip} menyukai project '{judul}'"                                                                | null           |
| 23  | PROJECT_UNLIKED            | Anonymous unlike            | LikeController::toggleLike                   | "IP {ip} membatalkan like pada project '{judul}'"                                                   | null           |
| 24  | SHOWCASE_ADDED             | Add to showcase             | Admin\ShowcaseController::store              | "Admin menambahkan project '{judul}' ke Campus Showcase."                                           | Admin          |
| 25  | SHOWCASE_REMOVED           | Remove from showcase        | Admin\ShowcaseController::destroy            | "Admin menghapus project '{judul}' dari Campus Showcase."                                           | Admin          |

### 14.2 Audit Log Record Structure

Every audit log entry contains:

- `user_id`: int|null (null for anonymous actions like likes)
- `action`: string (one of the 25 action names above)
- `description`: string (human-readable with interpolated values)
- `ip_address`: string (from `request()->ip()`)
- `created_at` / `updated_at`: timestamps

---

## 15. REQUEST FLOW GENOME

### 15.1 Registration Flow

```
Guest → GET /register → register form
Guest → POST /register
  ├─ Validate: name, email, password (min:8, confirmed), nim (unique:mahasiswa)
  ├─ Create User (role=mahasiswa, status=inactive)
  ├─ Generate slug (Str::slug(name) + uniqueness loop)
  ├─ Create Mahasiswa (user_id, nim, nama_lengkap, prodi='-', angkatan=date('Y'), slug)
  ├─ Audit: USER_REGISTER
  ├─ Logout user immediately
  ├─ Invalidate session + regenerate token
  └─ Redirect to /login with success flash
```

### 15.2 Login Flow

```
Guest → GET /login → login form
Guest → POST /login
  ├─ Rate limit: max 5 attempts per minute
  ├─ Authenticate with email + password
  ├─ authenticated() callback:
  │   ├─ IF user.isActive() → Audit: USER_LOGIN
  │   └─ ELSE → Audit: USER_LOGIN_FAILED
  ├─ Redirect to /home
  └─ /home closure:
      ├─ IF admin → redirect admin.dashboard
      └─ IF mahasiswa → redirect mahasiswa.dashboard

  ─── CheckUserStatus middleware fires on every admin/mahasiswa request ───
  ├─ IF !user.isActive():
  │   ├─ Logout + invalidate session
  │   ├─ Prepare SweetAlert data (inactive→info, suspended→error)
  │   └─ Redirect to /login with swal_error
  └─ ELSE → proceed
```

### 15.3 User Approval Flow

```
Admin → POST /admin/users/{user}/approve
  ├─ Guard: user.status must be 'inactive'
  ├─ Update: status = 'active'
  ├─ Audit: USER_APPROVED
  └─ Back with success flash
```

### 15.4 User Suspension Flow

```
Admin → POST /admin/users/{user}/suspend
  ├─ Guard: user.status must be 'active'
  ├─ Update: status = 'suspended'
  ├─ Audit: USER_SUSPENDED
  └─ Back with success flash

  ─── On next request by suspended user ───
  └─ CheckUserStatus middleware boots them out
```

### 15.5 Project Creation Flow

```
Mahasiswa → GET /mahasiswa/projects/create → empty form
Mahasiswa → POST /mahasiswa/projects
  ├─ Validate via ProjectRequest (category, judul, deskripsi, thumbnail required, etc.)
  ├─ Set mahasiswa_id, status='draft'
  ├─ ProjectService::store():
  │   ├─ Generate unique slug (Str::slug(judul) + increment loop)
  │   ├─ Upload thumbnail to 'projects/thumbnails'
  │   ├─ Project::create(data)
  │   └─ syncTechnologies: delete all → create each
  ├─ Upload media files if present (each via ProjectService::uploadMedia)
  ├─ Audit: PROJECT_CREATED
  └─ Redirect to mahasiswa.projects.index with success
```

### 15.6 Project Submission Flow

```
Mahasiswa → POST /mahasiswa/projects/{project}/submit
  ├─ Policy check: submit → must be owner + status in [draft, rejected]
  ├─ Update: status='pending', rejection_reason=null
  ├─ Audit: PROJECT_SUBMITTED
  └─ Redirect with success
```

### 15.7 Project Approval Flow

```
Admin → POST /admin/verifications/{project}/approve
  ├─ Guard: project.status must be 'pending', else abort(404)
  ├─ Update: status='approved', rejection_reason=null
  ├─ Audit: PROJECT_APPROVED
  └─ Redirect to verifications.index with success
```

### 15.8 Project Rejection Flow

```
Admin → POST /admin/verifications/{project}/reject
  ├─ Guard: project.status must be 'pending', else abort(404)
  ├─ Validate via RejectProjectRequest: rejection_reason required, string, max:1000
  ├─ Update: status='rejected', rejection_reason from request
  ├─ Audit: PROJECT_REJECTED
  └─ Redirect with success

  ─── Mahasiswa can then edit (policy allows draft+rejected) ───
  ─── On update, if status was 'rejected' → auto-set status='pending' ───
```

### 15.9 Project Revision Flow

```
Mahasiswa → GET /mahasiswa/projects/{project}/revision
  ├─ Policy: requestRevision → owner + status='approved'
  ├─ Guard: no pending revision exists
  └─ Return revision form

Mahasiswa → POST /mahasiswa/projects/{project}/revision
  ├─ Policy: requestRevision → owner + status='approved'
  ├─ Guard: no pending revision
  ├─ Validate via ProjectRequest
  ├─ Create ProjectRevision (copies project data + status='pending')
  ├─ Upload new thumbnail to 'thumbnails/' if provided
  ├─ Sync technologies on revision
  ├─ Media handling:
  │   ├─ IF new media uploaded → create media records from uploads
  │   └─ ELSE → copy existing media paths to revision_media (reference sharing, NOT physical copy)
  ├─ Audit: PROJECT_REVISION_REQUESTED
  └─ Redirect to mahasiswa.dashboard

Admin → POST /admin/revisions/{revision}/approve
  ├─ Guard: revision.status must be 'pending'
  ├─ DB::transaction:
  │   ├─ Copy revision fields to original project
  │   ├─ If thumbnail changed → delete old, set new
  │   ├─ Replace technologies (delete all → recreate from revision)
  │   ├─ Replace media (delete old physical files → delete records → create from revision)
  │   └─ Mark revision approved
  ├─ Audit: PROJECT_REVISION_APPROVED
  └─ Redirect

Admin → POST /admin/revisions/{revision}/reject
  ├─ Guard: revision.status must be 'pending'
  ├─ Validate: rejection_reason required, string, min:10, max:1000
  ├─ Update revision: status='rejected', set rejection_reason
  ├─ Audit: PROJECT_REVISION_REJECTED
  └─ Redirect
```

### 15.10 Project Deletion Flow

```
Mahasiswa → POST /mahasiswa/projects/{project}/request-delete
  ├─ Policy: requestDelete → owner + status='approved'
  ├─ Validate: deletion_reason required, string, min:10, max:1000
  ├─ Update: status='deletion_requested', set deletion_reason, clear delete_rejection_reason
  ├─ Audit: PROJECT_DELETE_REQUESTED
  └─ Redirect to mahasiswa.dashboard

Admin → POST /admin/deletions/{project}/approve
  ├─ Guard: project.status must be 'deletion_requested'
  ├─ DB::transaction:
  │   ├─ Delete all media files physically
  │   ├─ Delete thumbnail physically
  │   ├─ Set admin_delete_reason
  │   └─ Soft delete project
  ├─ Audit: PROJECT_DELETE_APPROVED
  └─ Redirect

Admin → POST /admin/deletions/{project}/reject
  ├─ Guard: project.status must be 'deletion_requested'
  ├─ Validate: delete_rejection_reason required, string, min:10, max:1000
  ├─ Update: status='approved' (reverts), set delete_rejection_reason
  ├─ Audit: PROJECT_DELETE_REJECTED
  └─ Redirect
```

### 15.11 QR Generation Flow

```
Mahasiswa → POST /mahasiswa/qr/generate
  ├─ Get mahasiswa from Auth
  ├─ Generate URL: url('/p/' + mahasiswa.slug)
  ├─ Filename: 'qr_' + slug + '_' + time() + '.svg'
  ├─ Path: 'qrcodes/' + filename
  ├─ Ensure 'qrcodes/' directory exists
  ├─ QrCode::format('svg')->size(300)->margin(1)->generate(url)
  ├─ IF existing qrPortfolio:
  │   ├─ Delete old SVG from storage
  │   ├─ Put new SVG
  │   └─ Update qr_path
  ├─ ELSE:
  │   ├─ Put new SVG
  │   └─ Create qrPortfolio record
  └─ Back with success
```

### 15.12 Showcase Management Flow

```
Admin → POST /admin/showcase/{project}
  ├─ Guard: project.status === 'approved'
  ├─ Guard: showcase must not already exist for this project
  ├─ Create Showcase (project_id, featured_by=Auth::id(), featured_at=now())
  ├─ Audit: SHOWCASE_ADDED
  └─ Back with success

Admin → DELETE /admin/showcase/{project}
  ├─ Get showcase from project
  ├─ IF exists → delete + Audit: SHOWCASE_REMOVED
  └─ ELSE → error flash
```

### 15.13 Explore Search Flow

```
Guest/Anyone → GET /explore?q=...&category=...&skill=...&sort=...
  ├─ Base query: Project::public() with eager loads + withCount('likes')
  ├─ IF q filled: WHERE judul LIKE %q% OR mahasiswa.nama_lengkap LIKE %q% OR technologies.technology_name LIKE %q%
  ├─ IF category filled: WHERE category_id = category
  ├─ IF skill filled: WHERE HAS mahasiswa.skills with skills.id = skill
  ├─ Sort:
  │   ├─ 'most_liked' → orderByDesc('likes_count')->latest()
  │   └─ default ('latest') → latest()
  ├─ Paginate 12 with query string preserved
  ├─ Load all categories + skills for filter dropdowns
  └─ Return explore view
```

### 15.14 Portfolio Viewing Flow

```
Anyone → GET /p/{slug}
  ├─ Mahasiswa::with('projects' (public, withCount likes, latest), 'achievements', 'certificates', 'skills')
  ├─ WHERE slug = {slug}, firstOrFail
  └─ Return public profile view
```

---

## 16. DEPENDENCY GENOME

### 16.1 PHP Dependencies (`composer.json`)

| Package                          | Version | Purpose                                                          | Where Used                                                                                           |
| -------------------------------- | ------- | ---------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| `php`                            | ^8.2    | Minimum PHP version                                              | Runtime requirement                                                                                  |
| `laravel/framework`              | ^12.0   | Core framework                                                   | Entire application                                                                                   |
| `laravel/tinker`                 | ^2.10.1 | Interactive REPL for debugging                                   | Development tool (`php artisan tinker`)                                                              |
| `laravel/ui`                     | ^4.6    | Auth scaffolding (Bootstrap-based login/register/password views) | Auth controllers, views, routes via `Auth::routes()`                                                 |
| `simplesoftwareio/simple-qrcode` | ^4.2    | QR code generation (SVG format)                                  | `Mahasiswa\QrController::generate()` — `QrCode::format('svg')->size(300)->margin(1)->generate($url)` |

**Dev Dependencies:**
| Package | Purpose |
|---------|---------|
| `fakerphp/faker` ^1.23 | Test data generation |
| `laravel/pail` ^1.2.2 | Real-time log tailing |
| `laravel/pint` ^1.24 | Code style fixer |
| `laravel/sail` ^1.41 | Docker development environment |
| `mockery/mockery` ^1.6 | Mocking framework for tests |
| `nunomaduro/collision` ^8.6 | Better error output in CLI |
| `phpunit/phpunit` ^11.5.50 | Testing framework |

### 16.2 Node Dependencies (`package.json`)

| Package               | Version | Purpose                                            | Where Used                                                                         |
| --------------------- | ------- | -------------------------------------------------- | ---------------------------------------------------------------------------------- |
| `bootstrap`           | ^5.2.3  | CSS framework                                      | All Blade views use Bootstrap 5 classes                                            |
| `@popperjs/core`      | ^2.11.6 | Tooltip/popover positioning (Bootstrap dependency) | Imported via `resources/js/bootstrap.js`                                           |
| `sass`                | ^1.56.1 | Sass/SCSS preprocessor                             | Compiles `resources/sass/app.scss`                                                 |
| `vite`                | ^7.0.7  | Build tool / dev server                            | `vite.config.js` with `laravel-vite-plugin`                                        |
| `laravel-vite-plugin` | ^2.0.0  | Vite integration for Laravel                       | Processes `resources/sass/app.scss` + `resources/js/app.js`                        |
| `axios`               | ^1.11.0 | HTTP client                                        | Available in `resources/js/bootstrap.js` (imported but not actively used in views) |
| `concurrently`        | ^9.0.1  | Run multiple processes                             | Used in `composer run dev` script                                                  |
| `@tailwindcss/vite`   | ^4.0.0  | Tailwind CSS Vite plugin                           | Listed in devDependencies but NOT used in the project (Bootstrap is used)          |
| `tailwindcss`         | ^4.0.0  | Tailwind CSS                                       | Listed but NOT actively used                                                       |

### 16.3 CDN Dependencies (loaded in `layouts/app.blade.php`)

| Library         | Version | CDN URL                                                                    | Purpose                                 |
| --------------- | ------- | -------------------------------------------------------------------------- | --------------------------------------- |
| Bootstrap Icons | 1.11.3  | `cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css` | Icon set used throughout all views      |
| Chart.js        | latest  | `cdn.jsdelivr.net/npm/chart.js`                                            | Admin dashboard charts (doughnut + bar) |
| SweetAlert2     | 11.7.3  | `cdn.jsdelivr.net/npm/sweetalert2@11.7.3`                                  | Toast notifications and modal dialogs   |

---

## 17. CONFIGURATION GENOME

### 17.1 Environment Variables (`.env`)

| Variable           | Actual Value           | Purpose                                 |
| ------------------ | ---------------------- | --------------------------------------- |
| `APP_NAME`         | "Student Creative Hub" | Application name                        |
| `APP_ENV`          | local                  | Environment                             |
| `APP_KEY`          | (generated)            | Encryption key                          |
| `APP_DEBUG`        | true                   | Debug mode                              |
| `APP_URL`          | http://localhost       | Base URL                                |
| `DB_CONNECTION`    | mysql                  | Database driver                         |
| `DB_HOST`          | 127.0.0.1              | Database host                           |
| `DB_PORT`          | 3306                   | Database port                           |
| `DB_DATABASE`      | student_creative_hub   | Database name                           |
| `DB_USERNAME`      | root                   | Database user                           |
| `DB_PASSWORD`      | (empty)                | Database password                       |
| `SESSION_DRIVER`   | database               | Session storage (uses `sessions` table) |
| `SESSION_LIFETIME` | 120                    | Session timeout in minutes              |
| `CACHE_STORE`      | database               | Cache storage (uses `cache` table)      |
| `FILESYSTEM_DISK`  | local                  | Default disk                            |
| `QUEUE_CONNECTION` | database               | Queue driver                            |
| `MAIL_MAILER`      | log                    | Mail driver (logs only, no real email)  |
| `BCRYPT_ROUNDS`    | 12                     | Password hashing cost                   |

### 17.2 Authentication Configuration (`config/auth.php`)

| Setting                       | Value                               |
| ----------------------------- | ----------------------------------- |
| Default Guard                 | `web` (session-based)               |
| User Provider                 | Eloquent, model = `App\Models\User` |
| Password Reset Table          | `password_reset_tokens`             |
| Password Reset Expiry         | 60 minutes                          |
| Password Reset Throttle       | 60 seconds                          |
| Password Confirmation Timeout | 10800 seconds (3 hours)             |

### 17.3 Session Configuration (`config/session.php`)

| Setting         | Value                       |
| --------------- | --------------------------- |
| Driver          | `database` (sessions table) |
| Lifetime        | 120 minutes                 |
| Expire on Close | false                       |
| Encrypt         | false                       |
| Cookie Name     | `{app_name}-session`        |
| Cookie Path     | `/`                         |
| Same Site       | `lax`                       |
| HTTP Only       | true                        |

### 17.4 Filesystem Configuration (`config/filesystems.php`)

| Disk   | Driver | Root                  | URL                 |
| ------ | ------ | --------------------- | ------------------- |
| local  | local  | `storage/app/private` | —                   |
| public | local  | `storage/app/public`  | `{APP_URL}/storage` |

**Symlink:** `public/storage` → `storage/app/public` (created via `php artisan storage:link`)

### 17.5 Middleware Registration (`bootstrap/app.php`)

| Alias          | Class                                 |
| -------------- | ------------------------------------- |
| `role`         | `App\Http\Middleware\RoleMiddleware`  |
| `check.status` | `App\Http\Middleware\CheckUserStatus` |

**Routing:** `routes/web.php` (web middleware group), `routes/console.php` (commands), health check at `/up`.

### 17.6 Service Provider Configuration (`app/Providers/AppServiceProvider.php`)

**Boot method:**

- `Paginator::useBootstrapFive()` — Configures Laravel pagination to use Bootstrap 5 markup

**No custom service registrations.** Policy auto-discovery is used (Laravel convention: `App\Policies\ProjectPolicy` auto-maps to `App\Models\Project`).

### 17.7 Build Configuration (`vite.config.js`)

```javascript
// vite.config.js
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

### 17.8 Sass/SCSS (`resources/sass/app.scss`)

- Imports Bootstrap via `~bootstrap/scss/bootstrap`
- Imports custom `_variables.scss`
- Custom styles for cards, buttons, etc.

### 17.9 JavaScript (`resources/js/app.js`)

- Imports `./bootstrap` which imports Bootstrap JS + Popper.js
- No custom JS modules — all interactive behavior handled by inline `<script>` blocks in Blade views (Chart.js, SweetAlert)

---

## 18. KNOWN LIMITATIONS & TECHNICAL DEBT

### 18.1 Security Concerns

| Issue                             | Details                                                                                                                                                           |
| --------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| IP-based likes                    | Like system uses `request()->ip()` for uniqueness. Behind a reverse proxy or CDN (Cloudflare), all requests may appear from same IP. No X-Forwarded-For handling. |
| SQL injection risk in explore     | Uses `LIKE "%{$keyword}%"` with raw string interpolation (though Laravel's query builder parameterizes this, it's still worth noting the pattern).                |
| No rate limiting on public routes | Only login has rate limiting (5/min). Public like endpoint and explore have no throttling.                                                                        |
| No CSRF on public like            | The like POST route is behind web middleware group (has CSRF), but the form is inline in Blade — acceptable but could be exploited if form extraction occurs.     |
| Mail not configured               | MAIL_MAILER=log — password reset emails don't actually send. Users cannot recover passwords via email in production without SMTP configuration.                   |

### 18.2 Architectural Limitations

| Issue                              | Details                                                                                                                   |
| ---------------------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| No API routes                      | All routes are web-based (server-rendered). No REST API for mobile apps or SPAs.                                          |
| No real-time features              | No WebSockets, broadcasting, or real-time notifications. Admin must manually refresh to see new submissions.              |
| No queue system in use             | QUEUE_CONNECTION=database configured but no jobs, listeners, or notifications are dispatched. Everything is synchronous.  |
| No file validation by MIME content | Uses `mimes:` validation which checks file extension, not actual MIME content type. Could be bypassed with renamed files. |
| Single database                    | No read replicas, no caching layer beyond database cache driver.                                                          |
| No search engine                   | Explore search uses SQL LIKE — no full-text search, no Elasticsearch/Meilisearch.                                         |

### 18.3 Missing Features

| Feature                 | Status                                                                                   |
| ----------------------- | ---------------------------------------------------------------------------------------- |
| Email verification      | Scaffolded via laravel/ui but not enforced (`email_verified_at` nullable, no middleware) |
| Notifications           | No notification system (database or email) for project approval/rejection                |
| File download tracking  | No tracking of CV or certificate downloads                                               |
| Pagination for media    | All media files loaded at once (max 10 per project)                                      |
| Bulk operations         | No bulk approve/reject/delete for admin                                                  |
| Export/Import           | No data export (CSV/PDF) for admin reports                                               |
| Multi-language          | All UI text is hardcoded in Indonesian (Bahasa) with some English mixed in               |
| Image optimization      | No image resizing/compression on upload. Full-size images stored.                        |
| Soft delete restoration | No UI for restoring soft-deleted records                                                 |

### 18.4 Code Quality Issues

| Issue                             | Details                                                                                                                                                                 |
| --------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Inconsistent authorization        | ProjectController uses `$this->authorize()` (Policy), but CertificateController and AchievementController use manual private methods. Inconsistent pattern.             |
| Hardcoded skill categories        | 9 skill categories hardcoded in SkillController create/edit methods AND in SkillRequest validation. Not from database.                                                  |
| No service layer for some actions | ShowcaseController, LikeController perform business logic directly without delegating to services.                                                                      |
| Revision media reference sharing  | When no new media uploaded in revision, media paths are copied by reference (same physical file). Deleting revision media could affect original project if not careful. |
| No repository pattern             | All database access is direct Eloquent calls. No repository abstraction.                                                                                                |
| Chart.js loaded globally          | Chart.js CDN loaded on every page via layout, but only used on admin dashboard.                                                                                         |
| SweetAlert2 loaded globally       | Same issue — loaded on every page for toast handling.                                                                                                                   |

### 18.5 Testing

| Status        | Details                                                                                  |
| ------------- | ---------------------------------------------------------------------------------------- |
| Feature Tests | Only `ExampleTest.php` (default Laravel placeholder)                                     |
| Unit Tests    | Only `ExampleTest.php` (default)                                                         |
| Coverage      | **Zero test coverage.** No tests for any business logic, controller, service, or policy. |

### 18.6 Performance Considerations

| Issue                | Details                                                                                                                                                       |
| -------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| N+1 queries possible | Some views access relationships without eager loading (e.g., `$mahasiswa->projects()->latest()->take(4)->get()` in Blade `@php` block on mahasiswa dashboard) |
| No caching           | No cache tags, no query caching, no view caching. Dashboard recalculates all stats on every request.                                                          |
| Large seed data      | ~120 categories + ~200 skills seeded. Acceptable but paginate queries could be optimized.                                                                     |
| No image thumbnails  | Original uploaded images served at full resolution. No thumbnail generation for different sizes.                                                              |

---

## 19. RECONSTRUCTION BLUEPRINT

### Phase 1: Foundation (Day 1)

**Step 1: Project Initialization**

```bash
composer create-project laravel/laravel Student_Creative_Hub
cd Student_Creative_Hub
composer require laravel/ui ^4.6
php artisan ui bootstrap --auth
composer require simplesoftwareio/simple-qrcode ^4.2
npm install bootstrap@^5.2.3 @popperjs/core@^2.11.6 sass@^1.56.1
npm install
```

**Step 2: Environment Configuration**

- Set `.env`: DB_CONNECTION=mysql, DB_DATABASE=student_creative_hub, SESSION_DRIVER=database
- Run `php artisan key:generate`
- Create MySQL database `student_creative_hub`

**Step 3: Middleware Registration**

- Create `app/Http/Middleware/RoleMiddleware.php`
- Create `app/Http/Middleware/CheckUserStatus.php`
- Register aliases in `bootstrap/app.php`: `role` → RoleMiddleware, `check.status` → CheckUserStatus

---

### Phase 2: Database (Day 1-2)

**Step 4: Migrations (in exact order)**

Create these 21 migrations in order:

1. `0001_01_01_000000_create_users_table` — (modify default): add role enum, status enum
2. `0001_01_01_000001_create_cache_table` — (keep default)
3. `0001_01_01_000002_create_jobs_table` — (keep default)
4. `2026_06_17_000001_create_mahasiswa_table` — with FK to users
5. `2026_06_17_000002_create_categories_table`
6. `2026_06_17_000003_create_skills_table`
7. `2026_06_17_000004_create_mahasiswa_skills_table` — pivot with level
8. `2026_06_17_000005_create_projects_table` — with FK to mahasiswa, categories
9. `2026_06_17_000006_create_media_files_table` — FK to projects
10. `2026_06_17_000007_create_project_technologies_table` — FK to projects
11. `2026_06_17_000008_create_certificates_table` — FK to mahasiswa
12. `2026_06_17_000009_create_achievements_table` — FK to mahasiswa
13. `2026_06_17_000010_create_likes_table` — FK to projects, unique(project_id,visitor_ip)
14. `2026_06_17_000011_create_showcases_table` — FK to projects, unique(project_id)
15. `2026_06_17_000012_create_qr_portfolios_table` — FK to mahasiswa
16. `2026_06_17_000013_create_audit_logs_table`
17. `2026_06_17_095024_add_rejection_reason_to_projects_table`
18. `2026_06_17_184232_add_soft_deletes_and_delete_reason`
19. `2026_06_17_184400_add_deletion_requested_to_project_status` — raw DB::statement ALTER ENUM
20. `2026_06_18_104506_create_project_revisions_table` — creates 3 tables
21. `2026_06_18_110047_add_deletion_fields_to_projects_table`

Run: `php artisan migrate`

**Step 5: Seeders**

- `AdminSeeder`: admin@studentcreativehub.local / Admin123!
- `CategorySeeder`: ~120 categories across 16 groups
- `SkillSeeder`: ~200 skills across 14 subcategories
- `DatabaseSeeder`: calls AdminSeeder, CategorySeeder, SkillSeeder

Run: `php artisan db:seed`

---

### Phase 3: Models (Day 2)

**Step 6: Create all 16 models**

In order: User → Mahasiswa → Category → Skill → Project → ProjectTechnology → MediaFile → Certificate → Achievement → Like → Showcase → QrPortfolio → AuditLog → ProjectRevision → ProjectRevisionMedia → ProjectRevisionTechnology

For each model, set: $table (if non-standard), $fillable, $hidden, $casts, relationships, scopes, methods.

**Critical model details to preserve:**

- User: SoftDeletes, role methods, status methods, password hashing cast
- Mahasiswa: $table='mahasiswa', SoftDeletes, BelongsToMany skills with pivot level
- Project: SoftDeletes, scopePublic (status=approved AND visibility=public), scopeApproved

---

### Phase 4: Services (Day 2-3)

**Step 7: Create 5 services**

1. `FileService` — upload, delete, replace on 'public' disk
2. `AuditLogService` — centralized logging with user_id fallback to Auth::id()
3. `ProjectService` — store (slug generation), update, syncTechnologies, uploadMedia, deleteMedia, deleteProject
4. `ProfileService` — update (with file handling), completionPercentage (7 criteria)
5. `UserService` — cleanFiles (cascade file deletion for user delete)

---

### Phase 5: Policies & Form Requests (Day 3)

**Step 8: Create ProjectPolicy**

- 8 methods: viewAny, view, create, update, delete, submit, requestRevision, requestDelete
- All require mahasiswa ownership checks with specific status conditions

**Step 9: Create 9 FormRequest classes**

- Admin: CategoryRequest, SkillRequest, RejectProjectRequest
- Mahasiswa: ProjectRequest, ProfileRequest, CertificateRequest, AchievementRequest, MahasiswaSkillRequest, MediaFileRequest

---

### Phase 6: Controllers (Day 3-4)

**Step 10: Create controllers in dependency order**

1. PublicController (no dependencies)
2. LikeController (AuditLogService)
3. HomeController (stub)
4. Auth controllers: RegisterController, LoginController
5. Admin controllers: Dashboard, Category, Skill, ProjectVerification, Showcase, User, AuditLog, ProjectRevision, ProjectDeletion
6. Mahasiswa controllers: Dashboard, Profile, Project, Skill, Certificate, Achievement, Qr

---

### Phase 7: Routes (Day 4)

**Step 11: Define all routes in `routes/web.php`**

Order matters:

1. Public routes (/, /explore, /showcase, /p/{slug}, /project/{slug}, POST /project/{project}/like)
2. Auth::routes()
3. /home closure (role-based redirect)
4. Admin group (prefix=admin, middleware=[auth, role:admin, check.status])
5. Mahasiswa group (prefix=mahasiswa, middleware=[auth, role:mahasiswa, check.status])
    - Custom project routes BEFORE Route::resource to prevent binding conflicts

---

### Phase 8: Views & Assets (Day 4-5)

**Step 12: Master Layout**

- `layouts/app.blade.php` with Bootstrap 5, CDN links, role-aware navbar, SweetAlert handler

**Step 13: Public views** — welcome, explore, showcase, project-detail, profile
**Step 14: Auth views** — login (with SweetAlert popup), register
**Step 15: Admin views** — dashboard (Chart.js), categories CRUD, skills CRUD, verifications, users, audit logs, revisions, deletions
**Step 16: Mahasiswa views** — dashboard, profile edit, projects CRUD+revision, skills, certificates, achievements

**Step 17: Compile assets**

```bash
npm run build  # or npm run dev for development
```

---

### Phase 9: Storage & Finalization (Day 5)

**Step 18: Storage link**

```bash
php artisan storage:link
```

**Step 19: AppServiceProvider**

- Add `Paginator::useBootstrapFive()` in boot()

**Step 20: Verify all workflows**

- Register → admin approves → login → create project → submit → admin approves → showcase → revision → deletion request

---

## 20. AI HANDOVER SECTION

### 20.1 Core Architecture Decisions

1. **Monolithic Laravel 12 MVC** — Server-rendered Blade views, no API layer, no SPA frontend.
2. **Service layer pattern** — Business logic in `app/Services/`, not controllers. Controllers orchestrate.
3. **Role-based access** — Two roles only: admin and mahasiswa. Enforced by RoleMiddleware at route group level.
4. **Soft deletes** — Used on User, Mahasiswa, and Project models. Physical files deleted before soft delete.
5. **IP-based anonymous likes** — No user authentication required for likes. Uniqueness via (project_id, visitor_ip) unique constraint.
6. **Project revision model** — Approved projects cannot be edited directly. Changes must go through revision workflow.
7. **Form Request validation** — All complex validation rules in dedicated FormRequest classes, not inline.

### 20.2 Critical Business Rules That Must Not Be Changed Carelessly

| Rule                                     | Why Critical                                                                                                                                                     |
| ---------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Registration creates inactive user       | Admin must approve before login. If changed to active-by-default, spam accounts can flood the platform.                                                          |
| Project status state machine             | draft→pending→approved/rejected→(revision→pending)→(deletion_requested→approved). Breaking this flow causes orphaned states.                                     |
| Policy update only allows draft/rejected | Prevents editing while under admin review or after approval.                                                                                                     |
| Revision media reference sharing         | When no new media uploaded, revision_media records point to same physical files as original. Deleting revision media files would destroy original project media. |
| Slug generation uniqueness loop          | Both Project and Mahasiswa use `Str::slug() + increment` pattern. Changing this could create duplicate slugs.                                                    |
| Admin soft-delete with reason            | Projects can only be admin-deleted with a reason (min 10 chars). This is an accountability measure.                                                              |
| CheckUserStatus middleware               | Boots out inactive/suspended users on every request. Must run AFTER auth middleware.                                                                             |
| Post-registration logout                 | RegisterController immediately logs out the new user. They cannot use the platform until admin approves.                                                         |

### 20.3 Critical Workflows

1. **Project lifecycle:** draft → submit → pending → approve/reject → (if approved: showcase, revise, request-delete)
2. **Revision approval:** DB transaction that replaces original project data, technologies, and media files atomically.
3. **User deletion cascade:** UserService::cleanFiles() physically deletes ALL user files before soft delete. This is irreversible.
4. **Login status enforcement:** LoginController logs audit event, then CheckUserStatus middleware on subsequent requests can boot non-active users.

### 20.4 Areas Safe for Extension

| Area                      | Extension Ideas                                                                    |
| ------------------------- | ---------------------------------------------------------------------------------- |
| Adding new project fields | Add migration, update Project $fillable, update ProjectRequest rules, update views |
| New admin features        | Add new admin controllers in Admin/ namespace with route group                     |
| Notification system       | Add Laravel notifications to User model, dispatch on project status changes        |
| Search improvements       | Replace SQL LIKE with Elasticsearch/Meilisearch for explore page                   |
| API layer                 | Add `routes/api.php` with API controllers + Sanctum auth                           |
| Image optimization        | Add intervention/image to resize thumbnails on upload                              |
| New user roles            | Add role values to User enum, create new middleware or extend RoleMiddleware       |
| Export features           | Add CSV/PDF export to admin dashboard and audit logs                               |
| Real-time updates         | Add Laravel Reverb/Pusher for real-time notifications                              |
| Testing                   | Add Feature and Unit tests — currently zero coverage                               |

### 20.5 Areas That Require Caution

| Area                        | Risk                                                                                                                                                                             |
| --------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Migration 19 (ALTER ENUM)   | Uses raw `DB::statement()` to modify project status enum. Migration order matters. Cannot easily add new statuses without new migration.                                         |
| Revision media file sharing | Revision media records can point to same physical files as original. The approve logic in ProjectRevisionController carefully handles this by deleting old physical files first. |
| Policy auto-discovery       | No explicit Gate registration — relies on Laravel convention matching `App\Policies\ProjectPolicy` to `App\Models\Project`. Renaming either breaks it silently.                  |
| Seeder idempotency          | Uses `firstOrCreate` / `updateOrCreate` — safe to re-run but category/skill names must match exactly.                                                                            |
| Middleware ordering         | `auth` must come before `role` and `check.status` in middleware array. Check.status assumes user is authenticated.                                                               |
| Storage symlink             | `php artisan storage:link` must be run or all uploaded files will return 404.                                                                                                    |

### 20.6 Immediate Development Priorities

1. **Add tests** — Zero test coverage. Start with Feature tests for project lifecycle and admin workflows.
2. **Configure email** — MAIL_MAILER=log means password reset doesn't work. Configure SMTP for production.
3. **Add image optimization** — Currently stores full-size images. Use intervention/image for thumbnails.
4. **Add notification system** — Students don't get notified when projects are approved/rejected.
5. **Fix Chart.js/SweetAlert global loading** — Move CDN links to dashboard-specific `@section('styles')` / `@section('scripts')` instead of loading on every page.
6. **Add API support** — If mobile app needed, add Sanctum + API routes.

### 20.7 Key File Reference for AI Context

| File                                                       | Lines | Importance                |
| ---------------------------------------------------------- | ----- | ------------------------- |
| `routes/web.php`                                           | 99    | Complete route map        |
| `app/Http/Controllers/Mahasiswa/ProjectController.php`     | 270   | Most complex controller   |
| `app/Services/ProjectService.php`                          | 117   | Core business logic       |
| `app/Policies/ProjectPolicy.php`                           | 85    | Authorization rules       |
| `app/Http/Middleware/CheckUserStatus.php`                  | 53    | Session enforcement       |
| `app/Http/Controllers/Admin/ProjectRevisionController.php` | 135   | Complex transaction logic |
| `app/Services/UserService.php`                             | 69    | Cascade file deletion     |
| `app/Http/Controllers/Auth/RegisterController.php`         | 111   | Registration flow         |
| `resources/views/layouts/app.blade.php`                    | ~140  | Master layout template    |
| `resources/views/admin/dashboard.blade.php`                | 239   | Chart.js integration      |

---

**END OF PROJECT_GENOME_PLUS.md**

_This document contains the complete digital twin of the Student Creative Hub repository. An AI system or software engineer should be able to reconstruct the application with near-identical behavior using only this file as reference._
