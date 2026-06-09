# Student Management App

A professional, enterprise-grade Flutter application for educational institution management. This application demonstrates modern Flutter development practices with clean architecture, responsive design, and comprehensive UI/UX patterns.

## Project Overview

This Mini Student Management App is a functional prototype featuring:

- **5 Core Screens** with seamless navigation
- **Professional UI Design** with enterprise aesthetic
- **Form Validation** with real-time feedback
- **Responsive Layouts** optimized for mobile and tablet
- **Mock Data Management** for rapid prototyping
- **Clean Code Architecture** with modular structure

## Features

### 1. Login Screen
- Email and password input fields with validation
- Form validation with detailed error messages
- Password visibility toggle
- Simulated authentication flow
- Professional branding and layout

### 2. Dashboard
- Welcome section with personalized greeting
- Statistics cards displaying:
  - Total Enrolled Students
  - Active Courses
  - Completion Rate
- Quick action cards for common tasks
- Navigation hub to other screens
- Responsive grid layout for tablet support

### 3. Student Registration Form
- Comprehensive form with validated input fields:
  - Student Name (text validation)
  - Student ID Number (format validation)
  - Email Address (email validation)
  - Course Selection (dropdown)
- Real-time form validation
- Success confirmation dialog with registration summary
- Option to register additional students
- Cancel action with navigation

### 4. Student Roster
- Complete list of registered students in ListView
- Search functionality (by name or ID)
- Student detail modal with comprehensive information
- Edit and close actions
- Empty state for no results
- Responsive list item design

### 5. Settings & Profile
- Profile information display with edit capability
- Notification settings toggle
- Display preferences (dark mode, language)
- Data & Privacy settings with retention policy
- Account management (change password, audit logs, sign out)
- Export data functionality
- Application version information

## Project Structure

```
eduman/
├── lib/
│   ├── main.dart                          # Application entry point & routing
│   ├── models/
│   │   ├── student.dart                   # Student data model
│   │   └── mock_data.dart                 # Mock data repository
│   ├── screens/
│   │   ├── login_screen.dart              # Login screen
│   │   ├── dashboard_screen.dart          # Dashboard screen
│   │   ├── student_registration_screen.dart  # Registration form
│   │   ├── student_roster_screen.dart     # Student list view
│   │   └── settings_profile_screen.dart   # Settings & profile
│   └── utils/
│       ├── validation.dart                # Form validation utilities
│       └── app_routes.dart                # Application route constants
├── pubspec.yaml                           # Project dependencies
└── README.md                              # Project documentation
```

## Design System

### Color Palette
- **Primary**: `#1E3A8A` (Deep Blue) - Primary actions and headers
- **Accent**: `#059669` (Green) - Success states
- **Warning**: `#F59E0B` (Amber) - Caution states
- **Error**: `#DC2626` (Red) - Destructive actions
- **Background**: `#FAFAFA` (Off-white) - Main background
- **Surface**: `#FFFFFF` (White) - Cards and elevated surfaces
- **Text Primary**: `#1F2937` (Dark Gray) - Main text
- **Text Secondary**: `#6B7280` (Medium Gray) - Secondary text
- **Border**: `#E5E7EB` (Light Gray) - Dividers and borders

### Typography
- **Headers**: 28-32px, Weight 700
- **Titles**: 16-20px, Weight 600
- **Body**: 14px, Weight 400
- **Caption**: 12px, Weight 500
- **Font Family**: Segoe UI (default system font)

### Spacing & Layout
- **Padding**: 16-32px (responsive)
- **Gap**: 8-24px (modular)
- **Border Radius**: 6-12px (rounded corners)
- **Elevation**: 2-4px (subtle shadows)

## Getting Started

### Prerequisites
- Flutter SDK 3.0.0 or higher
- Dart 3.0.0 or higher
- Android Studio / VS Code with Flutter extension

### Installation

1. **Navigate to project directory**
   ```bash
   cd eduman
   ```

2. **Get dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

### Running on Specific Device

For Android:
```bash
flutter run -d <device_id>
```

For iOS:
```bash
flutter run -d <device_id>
```

For Web:
```bash
flutter run -d chrome
```

## Usage Guide

### Login Flow
1. Start the app - you'll see the login screen
2. Enter any email and password (6+ characters)
3. Click "Sign In" to proceed to dashboard

### Student Registration
1. From dashboard, click "Register Student" card
2. Complete all form fields (validation provides real-time feedback)
3. Select a course from dropdown
4. Click "Register Student" button
5. Confirm registration in the success dialog
6. Optionally register another student or return to dashboard

### Student Roster
1. From dashboard, click "View Roster" card
2. Browse registered students in the list
3. Use search box to filter by name or ID
4. Click any student card to view detailed information
5. Edit or close student details

### Navigation
- Use dashboard cards for primary navigation
- Use back arrows to return to previous screens
- Use profile icon to access settings
- Sign out from settings to return to login

## Data Management

### Mock Data
The application includes pre-populated student records:
- Alexander James Mitchell - Computer Science
- Jessica Marie Rodriguez - Business Administration
- Christopher David Chen - Engineering
- Emily Grace Williams - Data Science
- Michael Anthony Thompson - Software Development

### Adding New Data
Data persists during the current session. New students registered are stored in the `MockDataRepository` and displayed immediately in the roster.

### Data Reset
The app resets to initial mock data on restart.

## Validation Rules

### Email
- Required field
- Must match email format (user@domain.extension)

### Password
- Required field
- Minimum 6 characters

### Student Name
- Required field
- Minimum 3 characters
- Letters and spaces only

### Student ID
- Required field
- Minimum 4 characters

### Course
- Required field
- Must select from dropdown options

## Browser Compatibility

The application is optimized for:
- Chrome/Chromium
- Firefox
- Safari
- Edge

## Responsiveness

- **Mobile**: Optimized for 360-480px width
- **Tablet**: Enhanced layouts for 600px+ width
- **Desktop**: Full-width with centered content containers

## Development Practices

### Code Organization
- Separation of concerns (screens, models, utilities)
- Reusable widget components
- Centralized validation logic
- Mock data repository pattern

### Best Practices Implemented
- Form validation with user feedback
- Loading states during async operations
- Confirmation dialogs for critical actions
- Empty states for list views
- Responsive design patterns
- Professional color scheme
- Consistent typography scale
- Accessibility considerations

## Troubleshooting

### Build Issues
```bash
flutter clean
flutter pub get
flutter pub upgrade
```

### Hot Reload Not Working
- Stop the app and restart with `flutter run`
- Ensure all files are saved

### Dependencies Issue
```bash
flutter pub cache clean
flutter pub get
```

## Future Enhancements

Potential features for production version:
- Backend API integration
- Database persistence
- User authentication with JWT
- Student performance analytics
- Report generation
- Batch student import
- Student attendance tracking
- Course management
- Grade management
- Email notifications
- Dark mode implementation
- Multi-language support
- Offline functionality

## Security Considerations

For production deployment:
- Implement secure authentication (OAuth2/JWT)
- Add data encryption at rest and in transit
- Implement proper session management
- Add comprehensive error handling
- Implement logging and monitoring
- Comply with GDPR/FERPA regulations

## Performance Optimization

The application includes:
- Efficient ListView rendering
- Form validation without rebuilds
- Optimized image assets
- Minimal widget rebuilds
- Clean async operations

## Testing

To add tests, create a `test/` directory with:
- Unit tests for models and validation
- Widget tests for screens
- Integration tests for navigation flows

## License

This project is provided as an educational prototype.

## Support

For questions or issues:
1. Check the troubleshooting section
2. Review the code comments
3. Consult Flutter documentation
4. Check Material Design guidelines

## Contributing

This is a prototype project. Modifications are welcome for educational purposes.

---

**Created**: June 2024
**Framework**: Flutter 3.0+
**Language**: Dart
**Architecture**: Clean, Modular
**Design System**: Material Design 3 with Custom Extensions
