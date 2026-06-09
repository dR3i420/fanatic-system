# Visual Guide & Component Relationships

## Application Flow Diagram

```
                        ┌─────────────────────────┐
                        │  Student Management App │
                        │    (main.dart)          │
                        └────────────┬────────────┘
                                     │
                        ┌────────────▼────────────┐
                        │   MaterialApp Setup     │
                        │  - Theme Configuration  │
                        │  - Route Management     │
                        │  - Global Styling       │
                        └────────────┬────────────┘
                                     │
                        ┌────────────▼────────────┐
                        │   LOGIN SCREEN          │
                        │                         │
                        │  ┌──────────────────┐   │
                        │  │ Email Input      │   │
                        │  ├──────────────────┤   │
                        │  │ Password Input   │   │
                        │  ├──────────────────┤   │
                        │  │ [Sign In Button] │   │
                        │  └──────────────────┘   │
                        │                         │
                        │  Validation via         │
                        │  FormValidator.validate*│
                        └────────────┬────────────┘
                                     │
                                     ▼ Success
                        ┌────────────────────────┐
                        │   DASHBOARD SCREEN     │
                        │                        │
                        │  ┌──────────────────┐  │
                        │  │  Statistics      │  │
                        │  │  - Total: 5      │  │
                        │  │  - Courses: 5    │  │
                        │  │  - Completion: 92%│  │
                        │  └──────────────────┘  │
                        │  ┌──────────────────┐  │
                        │  │  Quick Actions   │  │
                        │  │  [Register]      │  │
                        │  │  [Roster]        │  │
                        │  │  [Settings]      │  │
                        │  │  [Reports]       │  │
                        │  └──────────────────┘  │
                        └────┬───────┬───────┬───┘
                             │       │       │
                    ┌────────┘       │       └─────────┐
                    │                │                 │
                    ▼                ▼                 ▼
         ┌─────────────────┐ ┌──────────────┐ ┌───────────────┐
         │  REGISTRATION   │ │ ROSTER       │ │ SETTINGS      │
         │  FORM SCREEN    │ │ (List View)  │ │ & PROFILE     │
         │                 │ │              │ │               │
         │ • Name (Text)   │ │ • Search Box │ │ • Profile     │
         │ • ID (Text)     │ │ • ListView   │ │ • Notifications│
         │ • Email (Text)  │ │ • Detail     │ │ • Display     │
         │ • Course (DD)   │ │   Modal      │ │ • Privacy     │
         │ [Register]      │ │              │ │ • Account     │
         │                 │ │              │ │ [Sign Out]    │
         │ ↓ Success       │ │              │ │               │
         │ Dialog Summary  │ │              │ │               │
         └─────────────────┘ └──────────────┘ └───────────────┘
                    │                │                 │
                    │                │                 │
                    └────────┬───────┴─────────┬───────┘
                             │                 │
                    ┌────────┴─────────────────┴───┐
                    │                              │
                    │   Back to Dashboard          │
                    │   or Logout to Login         │
                    │                              │
                    └──────────────────────────────┘
```

## Component Architecture Diagram

```
┌────────────────────────────────────────────────────────────┐
│                  PRESENTATION LAYER                        │
│  (UI Screens - lib/screens/)                               │
├────────────────────────────────────────────────────────────┤
│                                                            │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐   │
│  │ LoginScreen  │  │ DashboardScr │  │ RegistrScr   │   │
│  │              │  │              │  │              │   │
│  │ • Form       │  │ • Cards      │  │ • Form       │   │
│  │ • Validation │  │ • Navigation │  │ • Dialog     │   │
│  └──────────────┘  └──────────────┘  └──────────────┘   │
│                                                            │
│  ┌──────────────┐  ┌──────────────┐                       │
│  │ RosterScr    │  │ SettingsScr  │                       │
│  │              │  │              │                       │
│  │ • ListView   │  │ • Toggles    │                       │
│  │ • Search     │  │ • Dropdowns  │                       │
│  └──────────────┘  └──────────────┘                       │
│                                                            │
└────────────────────────────────────────────────────────────┘
                             │
                             │ Uses
                             ▼
┌────────────────────────────────────────────────────────────┐
│              SHARED COMPONENTS                             │
│  (Reusable Widgets)                                        │
├────────────────────────────────────────────────────────────┤
│                                                            │
│  _StatisticCard     _ActionCard        _StudentListItem  │
│  _ProfileCard       _SettingToggle     _DetailRow        │
│  _ActionButton      _SettingDropdown   _FormField        │
│  _Section           _EmptyState        _RegSummaryField  │
│                                                            │
└────────────────────────────────────────────────────────────┘
                             │
                             │ Uses
                             ▼
┌────────────────────────────────────────────────────────────┐
│              DOMAIN LAYER                                  │
│  (Business Logic - lib/models/ & lib/utils/)              │
├────────────────────────────────────────────────────────────┤
│                                                            │
│  ┌──────────────────────────────────────┐                 │
│  │ Student (Data Model)                 │                 │
│  │ - id: String                         │                 │
│  │ - name: String                       │                 │
│  │ - course: String                     │                 │
│  │ - enrollmentDate: DateTime           │                 │
│  └──────────────────────────────────────┘                 │
│                                                            │
│  ┌──────────────────────────────────────┐                 │
│  │ FormValidator (Validation Utilities) │                 │
│  │ - validateEmail()                    │                 │
│  │ - validatePassword()                 │                 │
│  │ - validateStudentName()              │                 │
│  │ - validateStudentId()                │                 │
│  │ - validateCourse()                   │                 │
│  └──────────────────────────────────────┘                 │
│                                                            │
│  ┌──────────────────────────────────────┐                 │
│  │ AppRoutes (Navigation Constants)     │                 │
│  │ - login: '/'                         │                 │
│  │ - dashboard: '/dashboard'            │                 │
│  │ - studentRegistration                │                 │
│  │ - studentRoster                      │                 │
│  │ - settingsProfile                    │                 │
│  └──────────────────────────────────────┘                 │
│                                                            │
└────────────────────────────────────────────────────────────┘
                             │
                             │ Uses
                             ▼
┌────────────────────────────────────────────────────────────┐
│              DATA LAYER                                    │
│  (Repository - lib/models/)                                │
├────────────────────────────────────────────────────────────┤
│                                                            │
│  MockDataRepository                                        │
│  ┌──────────────────────────────────────┐                 │
│  │ In-Memory Student Database           │                 │
│  │ List<Student> _students = [...]      │                 │
│  │                                      │                 │
│  │ Public Methods:                      │                 │
│  │ • getStudents() → List<Student>      │                 │
│  │ • getTotalStudents() → int           │                 │
│  │ • getActiveCourses() → List<String>  │                 │
│  │ • addStudent(Student)                │                 │
│  │ • getStudentById(String) → Student?  │                 │
│  └──────────────────────────────────────┘                 │
│                                                            │
└────────────────────────────────────────────────────────────┘
```

## Data Flow Diagrams

### Registration Flow
```
┌──────────────────┐
│  User Input      │
│  (Form Fields)   │
└────────┬─────────┘
         │
         ▼
┌──────────────────────────────────┐
│  Form Validation                 │
│  - Name: 3+ chars, letters       │
│  - ID: 4+ chars                  │
│  - Email: valid format           │
│  - Course: selected              │
└────────┬──────────┬──────────────┘
         │          │
      ✓  │          │ ✗
         ▼          ▼
    ┌────────┐  ┌─────────────────┐
    │ Valid  │  │ Show Errors in  │
    └───┬────┘  │ Field           │
        │       └─────────────────┘
        │                 │
        ▼                 │
┌────────────────────┐    │
│ Create Student     │    │
│ obj.id = input     │    │
│ obj.name = input   │    │
│ obj.course = input │    │
│ obj.date = now()   │    │
└────────┬───────────┘    │
         │                │
         ▼                │
┌────────────────────┐    │
│ Add to Repository  │    │
│ MockDataRepository │    │
│   .addStudent(obj) │    │
└────────┬───────────┘    │
         │                │
         ▼                │
┌────────────────────┐    │
│ Show Success       │    │
│ Dialog with        │    │
│ Summary            │    │
└────────┬───────────┘    │
         │                │
         ▼                │
    ┌────────────────┐    │
    │ Two Options:   │    │
    │ • Dashboard    │    │
    │ • Register More├────┘
    └────────────────┘
```

### Search & Filter Flow
```
┌──────────────────┐
│ Search TextField │
│ User Types Query │
└────────┬─────────┘
         │
         ▼
┌──────────────────────┐
│ setState() called    │
│ _searchQuery = input │
└────────┬─────────────┘
         │
         ▼
┌──────────────────────────────────┐
│ _getFilteredStudents() called     │
│ Iterate _students                │
│ Filter by:                       │
│  - name.contains(query)          │
│  - id.contains(query)            │
└────────┬─────────────────────────┘
         │
         ▼
┌──────────────────────────┐
│ Return Filtered List     │
│ filteredStudents         │
└────────┬─────────────────┘
         │
         ▼
┌──────────────────────────────────┐
│ ListView Rebuilds                │
│ Display filtered results         │
│ Show result count                │
│ Show empty state if needed       │
└──────────────────────────────────┘
```

## Widget Tree Structure

### LoginScreen Widget Tree
```
LoginScreen (StatefulWidget)
├── Scaffold
│   ├── backgroundColor
│   └── body: SafeArea
│       └── SingleChildScrollView
│           └── Center
│               └── SizedBox
│                   └── Column
│                       ├── SizedBox (spacing)
│                       ├── Column (header)
│                       │   ├── Container (logo)
│                       │   ├── Text ("Student Management")
│                       │   └── Text ("Enterprise Platform")
│                       ├── SizedBox (spacing)
│                       ├── Form
│                       │   └── Column
│                       │       ├── TextFormField (email)
│                       │       ├── SizedBox
│                       │       ├── TextFormField (password)
│                       │       ├── SizedBox
│                       │       └── ElevatedButton
│                       ├── SizedBox
│                       └── Text (footer)
```

### DashboardScreen Widget Tree
```
DashboardScreen (Stateless)
├── Scaffold
│   ├── AppBar
│   │   ├── title: Text
│   │   └── actions: [IconButton]
│   └── body: SingleChildScrollView
│       └── Padding
│           └── Column
│               ├── Column (greeting)
│               │   ├── Text ("Welcome Back")
│               │   └── Text (subtitle)
│               ├── SizedBox
│               ├── GridView
│               │   └── [_StatisticCard×3]
│               │       └── Container
│               │           └── Column
│               │               ├── Icon
│               │               ├── Text (value)
│               │               └── Text (title)
│               ├── SizedBox
│               ├── Text ("Quick Actions")
│               ├── SizedBox
│               └── GridView
│                   └── [_ActionCard×4]
│                       └── Material > InkWell > Container
│                           └── Column
│                               ├── Icon
│                               ├── Text (title)
│                               └── Text (description)
```

### StudentRosterScreen Widget Tree
```
StudentRosterScreen (Stateful)
├── Scaffold
│   ├── AppBar
│   │   └── title, leading
│   └── body: Column
│       ├── Container (header)
│       │   └── Column
│       │       ├── Text (title)
│       │       ├── Text (count)
│       │       └── TextField (search)
│       └── Expanded
│           └── filteredStudents.isEmpty
│               ? _EmptyState
│               : ListView.builder
│                   └── _StudentListItem×n
│                       └── Container
│                           └── Row
│                               ├── Container (avatar)
│                               ├── Expanded Column (info)
│                               └── Icon (action)
```

## State Management Flow

```
┌─────────────────────────────────────────┐
│  StatefulWidget (e.g., LoginScreen)    │
├─────────────────────────────────────────┤
│                                         │
│  State (_LoginScreenState)              │
│  ┌───────────────────────────────────┐ │
│  │ Properties:                       │ │
│  │ • _emailController                │ │
│  │ • _passwordController             │ │
│  │ • _isPasswordVisible              │ │
│  │ • _isLoading                      │ │
│  └───────────────────────────────────┘ │
│                                         │
│  ┌───────────────────────────────────┐ │
│  │ Methods:                          │ │
│  │ • _handleLogin()                  │ │
│  │ • setState(() { ... })            │ │
│  │ • dispose()                       │ │
│  └───────────────────────────────────┘ │
│                                         │
│  ┌───────────────────────────────────┐ │
│  │ build(BuildContext context) {     │ │
│  │   return Scaffold(                │ │
│  │     ... build UI ...              │ │
│  │   );                              │ │
│  │ }                                 │ │
│  └───────────────────────────────────┘ │
│                                         │
└─────────────────────────────────────────┘
         │
         │ onChange
         ▼
   UI Updates
   (rebuilds)
```

## Responsive Design Breakpoint Logic

```
┌────────────────────────────────────────┐
│ Widget Build                           │
└────────┬─────────────────────────────┘
         │
         ▼
┌────────────────────────────────────────┐
│ Get Screen Size                        │
│ final size = MediaQuery.of(context)    │
│ final width = size.size.width          │
└────────┬─────────────────────────────┘
         │
         ▼
┌────────────────────────────────────────┐
│ Check Breakpoint                       │
│ final isTablet = width > 600           │
└────────┬──────────────┬────────────────┘
         │              │
      Mobile        Tablet
    (< 600px)     (≥ 600px)
         │              │
         ▼              ▼
    ┌─────────┐    ┌─────────┐
    │ Mobile  │    │ Tablet  │
    │ Layout  │    │ Layout  │
    │ 16-20px │    │ 24-32px │
    │ Padding │    │ Padding │
    │         │    │         │
    │ 2-col   │    │ 3-col   │
    │ grid    │    │ grid    │
    └─────────┘    └─────────┘
```

## Form Validation Pipeline

```
┌──────────────────┐
│ TextFormField    │
│ (Email Input)    │
└────────┬─────────┘
         │
         ▼
    User Types
         │
         ▼
┌───────────────────────────────┐
│ OnFieldSubmitted OR            │
│ Form.validate() called         │
└────────┬──────────────────────┘
         │
         ▼
┌───────────────────────────────┐
│ validator: (value) {           │
│   FormValidator.validateEmail()│
│ }                              │
└────────┬──────────┬────────────┘
         │          │
      null        error
    (valid)      (string)
         │          │
         ▼          ▼
    ┌──────┐   ┌──────────────┐
    │ OK   │   │ Show Error   │
    │ Pass │   │ Below Field  │
    └──────┘   └──────────────┘
```

## Dialog/Modal Flow

```
┌─────────────────────────┐
│ User Action             │
│ (e.g., Register Click)  │
└────────┬────────────────┘
         │
         ▼
┌─────────────────────────┐
│ showDialog() called      │
│ or                      │
│ showModalBottomSheet()   │
└────────┬────────────────┘
         │
         ▼
┌─────────────────────────┐
│ Dialog displays over    │
│ current screen          │
│ with backdrop           │
└────────┬────────────────┘
         │
         ▼
┌────────┬────────────────┐
│ User   │                │
│ Action │                │
└───┬────┘                │
    │              ┌──────┴────────────┐
    ▼              ▼                   ▼
 Confirm        Cancel            (No action)
    │              │                   │
    │              └───────┬───────────┘
    │                      │
    ▼                      ▼
 Process            Navigator.pop()
 Action             Dialog closes
 & Close            Screen returns
```

## Color System Usage

```
┌──────────────────────────┐
│ Color System             │
├──────────────────────────┤
│ Primary #1E3A8A          │
│ ├─ AppBar                │
│ ├─ ElevatedButtons       │
│ ├─ Focused Fields        │
│ └─ Icons                 │
│                          │
│ Success #059669          │
│ ├─ Positive Messages     │
│ └─ Checkmarks            │
│                          │
│ Warning #F59E0B          │
│ └─ Caution States        │
│                          │
│ Error #DC2626            │
│ ├─ Error Messages        │
│ └─ Destructive Actions   │
│                          │
│ Background #FAFAFA       │
│ └─ Main Background       │
│                          │
│ Text #1F2937             │
│ └─ Primary Text          │
│                          │
│ Border #E5E7EB           │
│ └─ Dividers              │
└──────────────────────────┘
```

---

This visual guide provides a comprehensive overview of how all components, screens, and data flows work together in the Student Management Application.
