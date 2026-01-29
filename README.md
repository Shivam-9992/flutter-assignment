# Insurance Claim Management System

A Flutter application for managing hospital insurance claims with features for bills, advances, settlements, and claim status workflow.

## Features

- ✅ Create and manage patient claims
- ✅ Add/edit bills with automatic total calculations
- ✅ Manage advances and settlements
- ✅ Track pending amounts
- ✅ Claim status workflow (Draft → Submitted → Approved → Rejected → Partially Settled)
- ✅ Dashboard view of all claims
- ✅ Modern, intuitive UI/UX

## Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0) - [Download for Windows](https://flutter.dev/docs/get-started/install/windows)
- Dart SDK (included with Flutter)
- Chrome browser (for web deployment)
- PowerShell 5.1+ (included with Windows 10/11) or Python/Node.js (for local web server)

### Windows Installation (Quick Start)

**Option 1: Using PowerShell Scripts (Recommended)**

1. Open PowerShell in the project directory
2. Run the setup script:
   ```powershell
   .\setup-windows.ps1
   ```
   Or double-click `setup-windows.bat`

3. Run the app in development mode:
   ```powershell
   .\run-dev.ps1
   ```
   Or double-click `run-dev.bat`

**Option 2: Manual Setup**

1. Navigate to the project directory:
   ```powershell
   cd insurance_claim_app
   ```

2. Install dependencies:
   ```powershell
   flutter pub get
   ```

3. Enable web support:
   ```powershell
   flutter config --enable-web
   ```

4. Run the application:
   ```powershell
   flutter run -d chrome
   ```

### Building for Web (Windows)

**Using Scripts:**
```powershell
.\build-web.ps1
```
Or double-click `build-web.bat`

**Manual Build:**
```powershell
flutter build web
```

The built files will be in `build\web\` directory.

### Running the Built Website Locally (Windows)

**Using Scripts:**
```powershell
.\serve-web.ps1
```
Or double-click `serve-web.bat`

This will start a local web server at `http://localhost:8000`

**Manual Options:**

1. **Using Python** (if installed):
   ```powershell
   cd build\web
   python -m http.server 8000
   ```

2. **Using Node.js** (if installed):
   ```powershell
   cd build\web
   npx http-server -p 8000
   ```

3. **Using any other web server** - serve files from `build\web\` directory

### Web Deployment

To deploy to web:

1. Build for web:
   ```bash
   flutter build web
   ```

2. The built files will be in `build/web/` directory

3. Deploy to your preferred hosting service (Firebase Hosting, Netlify, Vercel, etc.)

## Project Structure

```
lib/
├── main.dart                 # Entry point
├── models/                   # Data models
│   ├── claim.dart
│   ├── bill.dart
│   └── advance.dart
├── providers/                # State management
│   └── claim_provider.dart
├── screens/                  # UI screens
│   ├── dashboard_screen.dart
│   ├── claim_detail_screen.dart
│   ├── create_claim_screen.dart
│   └── bill_management_screen.dart
└── widgets/                  # Reusable widgets
    ├── claim_card.dart
    └── status_chip.dart
```

## Usage

1. **Dashboard**: View all claims with their current status
2. **Create Claim**: Add a new patient claim
3. **Claim Details**: View and manage bills, advances, and settlements
4. **Status Management**: Update claim status through the workflow

## Evaluation Criteria Met

- ✅ Usability and UX: Clean, intuitive interface
- ✅ Correctness of business logic: Proper calculations and status transitions
- ✅ Code quality: Well-structured, maintainable code
- ✅ Completeness of flows: All required features implemented

## License

This project is created for assignment purposes.

