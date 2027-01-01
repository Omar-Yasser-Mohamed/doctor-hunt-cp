# Doctor Hunt 🩺

<div align="center">

<img src="assets/icons/app_icon.png" width="110" height="110" alt="Doctor Hunt Logo" style="border-radius: 22px;" />

### Advanced Doctor Discovery & Appointment Booking Ecosystem

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Supabase](https://img.shields.io/badge/Supabase-%233ECF8E.svg?style=for-the-badge&logo=supabase&logoColor=white)](https://supabase.com)
[![Firebase](https://img.shields.io/badge/Firebase_FCM-%23FFCA28.svg?style=for-the-badge&logo=firebase&logoColor=black)](https://firebase.google.com)
[![BLoC](https://img.shields.io/badge/State_Management-BLoC%2FCubit-blue.svg?style=for-the-badge)](https://bloclibrary.dev)
[![Architecture](https://img.shields.io/badge/Architecture-Feature--First%20MVVM%20%2B%20EDA-purple.svg?style=for-the-badge)](#technical-architecture)
[![License](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](#license)

<br/>

**Doctor Hunt** is an enterprise-grade medical consultation and clinic appointment management platform built with **Flutter** and powered by **Supabase**. Built on a Feature-First MVVM + EDA architecture — BLoC/Cubit as the ViewModel layer, and `AppEventBus` for reactive cross-feature event synchronization — alongside a zero-latency appointment scheduling engine.

</div>

---

## 📑 Table of Contents

- [Overview](#-overview)
- [Vision & Core Invariants](#-vision--core-invariants)
- [Video Demonstrations](#-video-demonstrations)
- [Feature Matrix](#-feature-matrix)
  - [Patient Experience](#patient-experience)
  - [Admin Clinic Management](#admin-clinic-management)
  - [Notifications & Real-Time Alerts (Shared)](#notifications--real-time-alerts-shared)
- [Notifications & Push Ecosystem](#-notifications--push-ecosystem)
- [Technical Architecture](#-technical-architecture)
- [Technology Stack](#-technology-stack)
- [Database & Backend Design](#-database--backend-design)
- [Folder Structure](#-folder-structure)
- [Testing & Quality Assurance](#-testing--quality-assurance)

---

## 💡 Overview

Finding the right doctor and booking an appointment should be effortless — but in most clinics, it's still fragmented, manual, and frustrating for both patients and administrators.

**Doctor Hunt** is a mobile platform that connects patients with specialist doctors at a single clinic through a clean, guided booking experience — while giving the clinic administrator a powerful management portal to oversee every doctor, appointment, and operation in one place.

### Who Uses It

- 🧑‍⚕️ **Patients** — Browse doctors, book slots, track appointments, leave reviews, save favorites
- 🏥 **Clinic Admin** — Manage doctors, control availability, oversee all appointments, configure clinic location

### The Flow in One Line
```
Patient: Find Doctor ➔ View Profile ➔ Pick Date & Slot ➔ Book ➔ Get Reminders ➔ Rate After Visit
Admin:   Add Doctor ➔ Set Schedule ➔ Receive Live Alerts ➔ Monitor Appointments ➔ Complete / Cancel
```

---

## 🎯 Vision & Core Invariants

Doctor Hunt eliminates operational clinic overhead by providing a streamlined, linear patient-to-doctor booking journey combined with centralized administrative control.

```
Find Doctor ➔ Doctor Details ➔ Select Date & Slot ➔ Instant Booking ➔ Post-Visit Review
```

### Core Architectural Invariants:
1. **Centralized Location Inheritance**: Doctors do not define individual clinic locations. All doctors inherit the physical clinic location set centrally by the Clinic Administrator. Changing it updates all doctors platform-wide in real time.
2. **Strict 3-State Lifecycle**: Appointments follow an immutable 3-state state machine: `Upcoming` ➔ `Completed` or `Cancelled`.
3. **No Standalone Doctor Login**: Doctors are managed and scheduled exclusively through the Clinic Admin Portal, keeping doctor management agile and operationally secure.
4. **Resilient Scheduling Engine**: Dynamic slot generation based on weekly working days, start/end hours, configurable slot durations, and automatic exclusion of booked slots and elapsed past times.
5. **Transactional Outbox & Reliable Push Delivery**: Every notification event is persisted atomically inside PostgreSQL alongside an outbox job (`notification_outbox`), dispatched immediately via webhook with a `pg_cron` fallback worker, tracked per device in `notification_deliveries`, and streamed live to the inbox via Supabase Realtime.

---

## 🎥 Video Demonstrations

<div align="center">

> 📌 **Videos will be available after the first push** — upload them via GitHub's drag & drop editor to get a permanent CDN link, then replace the placeholders below.

| 📱 Patient Demo | 🖥️ Admin Demo |
| :---: | :---: |
| https://github.com/user-attachments/assets/c8cf23c0-be22-4244-91d0-bc5b4d34bb6d | https://github.com/user-attachments/assets/3ee3731a-634e-496d-9bf7-d6c97c2a3d38 |
| *Doctor discovery, live search, 1-tap favorites, real-time slot booking, rating & review.* | *Doctor management, working hours & availability setup, clinic map location, appointment control.* |

</div>

---

## 🚀 Feature Matrix

### Patient Experience
- **Onboarding & Splash**: Smooth onboarding walkthrough with brand animations, skip/get started triggers, and native splash screens.
- **Authentication**:
  - Email & Password Sign Up and Sign In.
  - Native Google OAuth integration with ID Token verification.
  - Forgot password flow with 6-digit OTP verification and secure password reset.
- **Home & Discovery**:
  - Personalized patient greeting and profile avatar.
  - Quick Specialty Filters: Dental, Cardiology, Ophthalmology, Dermatology with customized gradients.
  - **Popular Doctors**: Real-time listing sorted by review counts (`reviews_count` descending).
  - **Top Rated Doctors**: Highly rated medical professionals sorted by rating (`rating` descending).
- **Search & Filtering**:
  - Live doctor search by name with active-status verification (`is_active = true`).
  - Specialty filtering chips and dedicated category screens.
- **1-Tap Favorites**:
  - Instant toggle to save/remove favorite doctors.
  - Dedicated Favorites screen with search and instant state synchronization across the app.
- **Doctor Details**:
  - Profile avatar, full name, specialty, consultation fees, and aggregate rating.
  - Interactive Leaflet / OpenStreetMap clinic location preview.
  - Direct "Book Now" CTA linking into the booking engine.
- **Interactive Booking Engine**:
  - Calendar date picker with working days synchronization.
  - Automatic time slot generation based on doctor shift times and interval duration (e.g. 30 min).
  - Past-time protection: automatically excludes elapsed times on the current day.
  - Instant booking confirmation powered by an atomic Supabase RPC procedure.
- **Appointment Management**:
  - 3 dedicated status tabs: `Upcoming`, `Completed`, and `Cancelled`.
  - Self-service cancellation for upcoming visits with confirmation dialog.
  - Detailed Appointment view with doctor, schedule, and location cards.
- **Post-Visit Reviews Engine**:
  - Strictly restricted to `Completed` appointments.
  - Interactive 1–5 star rating with optional text comment.
  - View submitted reviews or leave feedback instantly.
- **Settings & Localization**:
  - Arabic and English multi-language support (RTL/LTR) with persistent local storage.
  - Change password and profile info.
  - Secure session termination with in-memory state flushing (`RemoveUserEvent`).

---

### Admin Clinic Management
- **Role Entry Separation**: Explicit entry point for Clinic Administrators.
- **Doctor Catalog Directory**:
  - Real-time statistics counters for **Total Doctors** and **Active Doctors**.
  - Doctor search by name and specialty filter tabs.
  - Dedicated doctor card preview with fee, specialty, rating, and live operational status pill.
- **Strict Doctor Creation & Modification**:
  - Add doctor with: Photo, Full Name, Medical Specialty, and Consultation Fee.
  - Adheres strictly to central location inheritance (no duplicate address entry).
  - High-performance image upload and atomic record management via Supabase Edge Functions.
- **Operational Status Control**:
  - Instant Toggle between **Active** and **Inactive** instead of permanent deletion, preserving patient booking histories.
- **Doctor Availability Engine**:
  - Configure working days (Monday through Sunday toggle switches).
  - Set working hours (Start Time and End Time via native time picker).
  - Configure slot duration intervals (30m, 45m, 60m).
- **Clinic Location & Central Propagation**:
  - Pin-drop interactive map picker (`flutter_map` & `latlong2`) for the physical clinic headquarters.
  - Instantly propagates coordinates and physical address to all doctor profiles.
- **Appointment Operations**:
  - Comprehensive oversight across `Upcoming`, `Completed`, and `Cancelled` appointments.
  - Actionable controls: Cancel appointment or Mark as Completed.
  - Patient contact details embedded directly within appointment details.

---

### Notifications & Real-Time Alerts (Shared)
- **In-App Notifications Inbox**:
  - Dedicated `NotificationsScreen` accessible to both Patients and Admins with live unread badge counter.
  - Paginated history ordered chronologically with pull-to-refresh and shimmer loading states.
  - Swipe-to-mark-as-read (`flutter_slidable`) on unread cards and one-tap **Mark All as Read**.
- **Real-Time Inbox Sync**:
  - Subscribed directly to Supabase Realtime (`INSERT` & `UPDATE` Postgres changes) scoped to `recipient_user_id` for instant badge and list updates without manual refreshes.
- **Push & Foreground Notifications**:
  - **Firebase Cloud Messaging (FCM)** for background and terminated-state push notifications across user devices.
  - **Local Heads-Up Notifications** (`flutter_local_notifications`) for clean foreground alert presentation.
- **8 Localized Notification Types**:
  - `appointment_booked`, `appointment_cancelled`, `appointment_completed`, `review_submitted`, `appointment_reminder_24h`, `appointment_reminder_1h`, `doctor_deactivated`, and `daily_appointments_summary` — with bilingual Arabic/English rendering and contextual icons/colors.
- **Smart Role-Aware Deep Linking (`NotificationRouter`)**:
  - Handles notification taps seamlessly from **foreground**, **background**, and **cold start / terminated** states.
  - Defers navigation safely when unauthenticated or before router readiness, and enforces role-based access (e.g., blocking admin-only `review_submitted` and `daily_appointments_summary` routes for non-admin accounts).
- **Device Lifecycle & Preferences**:
  - Multi-device registration keyed by installation ID and Firebase Installation ID (FID), syncing preferred language (`ar`/`en`) for localized push payloads.
  - Settings toggle synced with OS notification permissions — disabling cleanly deactivates the device token on the backend.

---

## 🔔 Notifications & Push Ecosystem

Doctor Hunt implements an end-to-end, fault-tolerant notification pipeline powered by **Supabase PostgreSQL**, **Transactional Outbox**, **Edge Functions**, **`pg_cron`**, **Supabase Realtime**, and **Firebase Cloud Messaging (FCM)**.

```mermaid
flowchart LR
    A["DB Triggers<br/>(appointments / reviews)"] --> C["create_notification()"]
    B["pg_cron Scheduler<br/>(24h & 1h reminders)"] --> C
    C --> D["notifications"]
    C --> E["notification_outbox"]
    D -- "Realtime Channel" --> F["Flutter Inbox<br/>(Live Badge & List)"]
    E -- "Immediate Webhook<br/>+ pg_cron Fallback" --> G["Edge Function:<br/>dispatch-notifications"]
    G --> H["FCM v1 Push API"]
    H --> I["Patient / Admin Devices<br/>(notification_deliveries)"]
    I -- "Tap / Deep Link" --> J["NotificationRouter<br/>(Role-Validated Route)"]
```

- **Zero Dropped Notifications**: Events write to `notifications` and `notification_outbox` inside the same database transaction as the triggering appointment or review change.
- **Low-Latency + Resilient Dispatch**: An `AFTER INSERT` trigger fires the `dispatch-notifications` Edge Function immediately via `pg_net`, while a `pg_cron` job (`*/5 * * * *`) enqueues due appointment reminders and retries any pending outbox items using `claim_notification_outbox`.
- **Per-Device Delivery Tracking**: Active devices are tracked in `user_devices` with language preference (`preferred_language`), and every send attempt, provider message ID, and error is recorded in `notification_deliveries`.

### Notification Events & Recipients
- **New Appointment Booked**: Sent to the **Admin** as soon as a patient books a new appointment.
- **Appointment Cancelled by Patient**: Sent to the **Admin** when a patient cancels an upcoming appointment.
- **Appointment Cancelled by Admin**: Sent to the **Patient** when the clinic admin cancels their upcoming appointment.
- **Appointment Completed**: Sent to the **Patient** once the admin marks the visit as completed, prompting them to leave a review.
- **New Review Submitted**: Sent to the **Admin** when a patient submits a rating and review after a completed visit.
- **24-Hour & 1-Hour Reminders**: Sent automatically to the **Patient** before any upcoming appointment (24 hours before and 1 hour before).
- **Extensible Client Support**: The app is also ready to display and route **Doctor Deactivated** alerts and **Daily Appointments Summary** notifications for admins.

### Automated Appointment Reminder System
- **Automatic Sync (`sync_appointment_reminders` trigger)**: Whenever an `upcoming` appointment is created (or rescheduled), PostgreSQL automatically schedules two reminder entries in `appointment_reminders`: **24 hours before** (`24_hours`) and **1 hour before** (`1_hour`) — skipping any interval that is already in the past.
- **Auto-Cleanup on Cancellation / Completion**: If an appointment is cancelled, completed, or rescheduled, any unprocessed (`processed_at IS NULL`) reminders for it are automatically removed or recalculated so patients never receive stale alerts.
- **Scheduled Dispatch (`pg_cron`)**: Every **5 minutes** (`*/5 * * * *`), `enqueue_due_appointment_reminders()` locks due reminders using `FOR UPDATE SKIP LOCKED`, verifies the appointment is still `upcoming`, generates bilingual (`en` / `ar`) notifications, and pushes them through the same outbox → Edge Function → FCM pipeline.

---

## 🏗️ Technical Architecture

Doctor Hunt follows a **Feature-First MVVM** architecture, where code is organized around **features/domains** rather than layers, and the **BLoC/Cubit** acts as the `ViewModel` in MVVM — holding business logic and state while remaining completely decoupled from the UI.

| MVVM Role | Implementation |
| :--- | :--- |
| **View** | Flutter Widgets (`*_screen.dart`, `*_widget.dart`) |
| **ViewModel** | BLoC / Cubit (`*_bloc.dart`, `*_cubit.dart`) |
| **Model** | Repositories, Services, Supabase DataSources, Domain Models |

```
lib/
├── app/
│   ├── core/                  # Shared framework & cross-cutting concerns
│   │   ├── app_events/        # Reactive AppEventBus for cross-bloc synchronization
│   │   ├── constants/         # Supabase, Hive, Maps constants
│   │   ├── di/                # Injectable & GetIt configuration
│   │   ├── error/             # ErrorHandler, Failure, and FailureCodes
│   │   ├── extensions/        # Context, SizedBox, String, and SnackBar extensions
│   │   ├── routing/           # Type-safe GoRouter routes ($appRoutes)
│   │   ├── shared/            # Shared models, enums, services & controllers
│   │   │   └── notifications/ # Notification payload, types & deep-link router
│   │   ├── theme/             # AppColors, Typography extensions, AppTheme
│   │   └── widgets/           # Reusable UI widgets (AppButton, AppTextField, Shimmers)
│   └── features/              # Modular domain features
│       ├── admin/             # Admin features (doctors, availability, appointments, profile)
│       ├── common/            # Shared features (auth, onboarding, splash, choose role)
│       └── patient/           # Patient features (home, booking, appointments, details, favorites)
├── generated/                 # Slang translation delegates & code-gen
├── doctor_hunt_app.dart       # Root application widget & Global Bloc providers
└── main.dart                  # Application entry point & service bootstrap
```

### Architectural Highlights:
- **Feature-First Folder Structure**: Each feature (`patient_home`, `admin_doctors`, etc.) encapsulates its own `data/` (services, models, repos) and `presentation/` (BLoC, screens, widgets), keeping features independently navigable and scalable.
- **Reactive Event Bus (`AppEventBus`)**: Bridges cross-feature side-effects without coupling BLoCs directly. Cancelling or completing an appointment notifies the list BLoC instantly through a broadcast stream — no callback chains, no prop-drilling.
- **Type-Safe Routing (`go_router`)**: Fully declarative routing via `go_router_builder`. Uses `StatefulShellRoute` for preserved bottom-navigation tab state.
- **Design System & Scalability**: Screen dimensions adapt responsively using `flutter_screenutil` (375×812 base design). Micro-spacing is strictly standardized using `.height` and `.width` extension getters.
- **Consistent Skeleton Loading**: Loading states mirror the real widget geometry with co-located `AppShimmer` skeletons, eliminating generic spinner flicker.

---

## 🛠️ Technology Stack

| Layer | Technologies & Packages |
| :--- | :--- |
| **Framework & Language** | Flutter 3.44+, Dart 3.11+ |
| **State Management** | `flutter_bloc` 9.1+, `bloc_concurrency`, `stream_transform`, `equatable` |
| **Backend & Cloud** | Supabase (`supabase_flutter` 2.17+), PostgreSQL 17, Realtime, Edge Functions, `pg_cron`, `pg_net`, Vault |
| **Push & Notifications** | Firebase Core (`firebase_core` 5.3+), FCM (`firebase_messaging` 17.2+), `flutter_local_notifications` 23.2+, `uuid` |
| **Authentication** | Supabase Auth, Google Sign-In (`google_sign_in` 7.2+) |
| **Navigation** | `go_router` 18.0+, `go_router_builder` |
| **Dependency Injection** | `get_it` 9.3+, `injectable` 3.0+ |
| **Local Storage & Cache** | `hive_ce` 2.20+, `hive_ce_flutter`, `cached_network_image`, `flutter_dotenv` |
| **Maps & Geolocation** | `flutter_map` 8.4+, `latlong2` 0.10+, `geolocator`, `permission_handler` |
| **Internationalization** | `slang` 4.19+, `slang_flutter`, `flutter_localizations` |
| **UI Components** | `flutter_screenutil`, `flutter_slidable`, `pinput`, `date_picker_plus`, `flutter_svg`, `lottie`, `shimmer`, `toastification` |
| **Testing & Mocking** | `flutter_test`, `bloc_test`, `mocktail` |

---

## 🗄️ Database & Backend Design

The backend is built on Supabase PostgreSQL with strict relational integrity, custom enum types, Row Level Security (RLS), and atomic procedures.

<div align="center">

<img src="assets/images/database_schema.png" width="85%" alt="Doctor Hunt Database Schema Diagram" style="border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.15);" />

</div>

### Relational Schema Breakdown (12 Tables):

#### Core Clinical & Booking Schema
- **`auth.users` ➔ `public.users`**: 1:1 foreign key binding user authentication credentials to public profile records (`id`, `name`, `email`, `user_role`, `image`, `created_at`, `updated_at`).
- **`admins`**: 1:1 link to `users` via `user_id` storing the single source of truth for the physical clinic headquarters (`address`, `latitude`, `longitude`).
- **`doctors`**: Managed by admin via `admin_id` (`name`, `specialty`, `photo`, `fees`, `is_active`, `rating`, `reviews_count`).
- **`doctor_availability`**: 1:1 schedule configuration linked to doctor via `doctor_id` (`working_days` as `jsonb`, `start_time`, `end_time`, `slot_duration`).
- **`appointments`**: Relational junction connecting `doctor_id` and `patient_id` (`appointment_at`, `status` of type `appointment_status`, `created_at`).
- **`appointment_reviews`**: 1:1 post-consultation feedback record linked via `appointment_id` (`rating` as `int2`, `review` text, `created_at`).
- **`favorites`**: Many-to-many bookmark junction binding `patient_id` and `doctor_id` with unique composite constraints.

#### Notification & Push Delivery Schema
- **`notifications`**: Persistent in-app inbox linked to `recipient_user_id`, optional `actor_user_id`, and optional `appointment_id` (`type`, `title`, `body`, `data` as `jsonb`, `reference_type`, `reference_id`, `action`, `read_at`, `created_at`).
- **`user_devices`**: Registered client installations linked to `user_id` with unique `installation_id` and `fid` (`platform`, `is_active`, `preferred_language`, `last_seen_at`, `created_at`, `updated_at`).
- **`notification_outbox`**: Transactional outbox queue with 1:1 link to `notifications` (`status`, `attempts`, `available_at`, `locked_at`, `processed_at`, `last_error`, `created_at`).
- **`notification_deliveries`**: Per-device push delivery audit log linking `notification_id` and `device_id` (`status`, `provider_message_id`, `attempts`, `last_error`, `sent_at`, `created_at`).
- **`appointment_reminders`**: Scheduled 24h / 1h reminder slots linked to `appointment_id` with unique `(appointment_id, reminder_interval)` (`scheduled_at`, `processed_at`, `created_at`).

### Stored Procedures & Database Functions:
- **Booking & Analytics**:
  - `book_appointment`: Validates slot concurrency, doctor operational status, and creates the appointment atomically.
  - `complete_appointment`: Verifies admin authorization and transitions upcoming visits to completed.
  - `submit_appointment_review`: Enforces single-review constraints, verifies completion eligibility, and recalibrates aggregate doctor ratings and review counts in a single transaction.
  - `get_doctor_stats` & `get_doctor_specialty_counts`: Compute live active/total doctor counts and specialty breakdowns.
- **Notifications & Devices**:
  - `register_device`, `deactivate_device`, `update_device_language`: Manage active FCM installations and preferred notification language per device.
  - `create_notification`: Inserts a notification record and enqueues its outbox entry atomically.
  - `claim_notification_outbox`: Safely leases pending outbox jobs for worker dispatch without duplicate sends.
  - `enqueue_due_appointment_reminders`: Picks up due 24h/1h reminder rows and creates corresponding notifications.
  - `dispatch_notification_outbox_webhook`: Fires the Edge Function immediately on new outbox rows via `pg_net`.

### Triggers & Scheduled Jobs (`pg_cron`):
- `on_appointment_notification` (`appointments`, `AFTER INSERT / UPDATE`): Generates booking, cancellation, and completion notifications.
- `on_review_notification` (`appointment_reviews`, `AFTER INSERT`): Notifies admins when a patient submits a review.
- `sync_appointment_reminders` (`appointments`, `AFTER INSERT / UPDATE`): Schedules or invalidates 24h/1h reminders automatically.
- `dispatch_notification_outbox_immediately` (`notification_outbox`, `AFTER INSERT`): Triggers low-latency push dispatch via `pg_net`.
- `on_appointment_review_changed` (`appointment_reviews`) & `on_doctor_created` (`doctors`): Recalculate doctor ratings and create default availability.
- **Cron Job — `dispatch-notifications-every-minute`** (`*/5 * * * *`): Calls `enqueue_due_appointment_reminders()` and invokes the `dispatch-notifications` Edge Function as a resilient fallback worker using a Vault-stored secret.

### Supabase Edge Functions:
- `dispatch-notifications`: Claims queued outbox jobs, formats localized push payloads, sends notifications via FCM v1, and logs results in `notification_deliveries`.
- `create-doctor`: Processes multipart image upload to Supabase Storage and creates doctor record atomically.
- `update-doctor`: Handles metadata updates, status toggles, and photo replacement.
- `delete-doctor`: Secure administrative cleanup endpoint.
- `update-admin-profile`: Updates central clinic geolocation coordinates and address.
- `update-patient-profile`: Synchronizes patient personal profile and avatar.

---

## 📁 Folder Structure

```
lib/
├── app/
│   ├── core/
│   │   ├── app_events/
│   │   ├── constants/
│   │   ├── di/
│   │   ├── error/
│   │   ├── extensions/
│   │   ├── routing/
│   │   ├── shared/
│   │   │   ├── controllers/   # Locale & notification preferences BLoCs
│   │   │   ├── enums/
│   │   │   ├── models/
│   │   │   ├── notifications/ # Payload parser, type enum & deep-link router
│   │   │   └── services/      # FCM, local notifications, device registration & permissions
│   │   ├── theme/
│   │   └── widgets/
│   └── features/
│       ├── admin/
│       │   ├── admin_appointments/
│       │   ├── admin_doctor_availability/
│       │   ├── admin_doctor_details/
│       │   ├── admin_doctor_manager/
│       │   ├── admin_doctors/
│       │   ├── admin_profile/
│       │   └── admin_settings/
│       ├── common/
│       │   ├── appointments/
│       │   ├── auth/
│       │   ├── choose_role/
│       │   ├── location/
│       │   ├── notifications/ # Real-time inbox, BLoC, swipe actions & shimmers
│       │   ├── onboarding/
│       │   ├── splash/
│       │   └── user/
│       └── patient/
│           ├── patient_appointments/
│           ├── patient_booking/
│           ├── patient_doctor_details/
│           ├── patient_favorite_doctors/
│           ├── patient_find_doctors/
│           ├── patient_home/
│           ├── patient_profile/
│           └── patient_settings/
├── generated/
├── doctor_hunt_app.dart
└── main.dart
```

---

## 🧪 Testing & Quality Assurance

The codebase maintains strict code quality and test coverage:

```bash
# Run static code analysis
flutter analyze

# Execute the full automated unit and widget test suite
flutter test
```

- **Static Analysis**: Verified with `flutter_lints` and zero analysis errors.
- **Test Suite**: 146 automated unit, BLoC, and widget tests covering repositories, BLoCs, notification routing & FCM services, form validators, models, and UI flows.

---

## 📄 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

<div align="center">
Developed with ❤️ by the <b>Doctor Hunt Engineering Team</b>
</div>
