[![Flutter CI](https://github.com/mmokhtarin/uniserve_unimas/actions/workflows/flutter_ci.yml/badge.svg)](https://github.com/mmokhtarin/uniserve_unimas/actions/workflows/flutter_ci.yml)
# UniServe UNIMAS

**Course:** TMA3084 Software Engineering Laboratory (Group 1)  
**Lab:** Lab 7 — Flutter Application with Firebase Authentication & CRUD Operations  
**Student:** MUHAMMAD MOKHTARIN BIN DAWARI (105256)

## Overview

**UniServe UNIMAS** is a Flutter mobile application for managing UNIMAS campus services. It integrates **Firebase Authentication** (Email/Password) and **Cloud Firestore** to provide secure user accounts and full CRUD (Create, Read, Update, Delete) service management.

## Features

- **Home / Startup Page:** Welcome screen with UNIMAS-inspired theme and navigation to registration and login.
- **New Account Page:** Email format validation, password confirmation check and Firebase Authentication registration.
- **Login Page & Session Persistence (`AuthGate`):** Firebase Authentication login, friendly error messages, automatic session persistence and safe logout.
- **Service Management (Full CRUD):**
  - **Create:** Add new campus services with title, description and selectable icon.
  - **Read:** Real-time list of services from Cloud Firestore.
  - **Update:** Edit existing service details.
  - **Delete:** Remove services with a confirmation dialog.
- **Automated Testing & CI:** Offline mocked widget tests (`firebase_auth_mocks` and `fake_cloud_firestore`) verified via GitHub Actions.

## Project Structure

```text
lib/
├── main.dart
├── models/
│   └── campus_service.dart
├── pages/
│   ├── auth_gate.dart
│   ├── home_page.dart
│   ├── login_page.dart
│   ├── register_page.dart
│   └── service_page.dart
├── services/
│   ├── auth_service.dart
│   └── service_repository.dart
├── theme/
│   └── app_theme.dart
├── utils/
│   └── service_icons.dart
└── widgets/
    └── service_form_dialog.dart
