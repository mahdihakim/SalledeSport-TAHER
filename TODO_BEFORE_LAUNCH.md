# 📝 TODO Before App Launch

## 🔴 CRITICAL - Must Fix Before Running

### 1. Add Missing `fromJson()` Methods
The following entity files need JSON deserialization methods:

#### `lib/domain/entities/user.dart`
```dart
factory User.fromJson(Map<String, dynamic> json) {
  return User(
    id: json['id']?.toString() ?? '',
    email: json['email'] as String? ?? '',
    name: json['name'] as String? ?? '',
    role: UserRole.fromString(json['role'] as String? ?? 'MEMBER'),
    phoneNumber: json['phone_number'] as String?,
    gender: json['gender'] as String?,
    dateOfBirth: json['date_of_birth'] != null 
        ? DateTime.parse(json['date_of_birth'] as String)
        : null,
    height: (json['height'] as num?)?.toDouble(),
    weight: (json['weight'] as num?)?.toDouble(),
    fitnessGoal: json['fitness_goal'] as String?,
    fitnessLevel: json['fitness_level'] as String?,
    monthlyGoal: json['monthly_goal'] as String?,
    dailyWaterGoal: (json['daily_water_goal'] as num?)?.toDouble(),
    specialProgramType: json['special_program_type'] as String?,
    trainerId: json['trainer_id']?.toString(),
    weeklyWorkoutPlanId: json['weekly_workout_plan_id']?.toString(),
    weeklyNutritionPlanId: json['weekly_nutrition_plan_id']?.toString(),
    membershipType: json['membership_type'] as String?,
    membershipStartDate: json['membership_start_date'] != null
        ? DateTime.parse(json['membership_start_date'] as String)
        : null,
    membershipEndDate: json['membership_end_date'] != null
        ? DateTime.parse(json['membership_end_date'] as String)
        : null,
    createdAt: json['created_at'] != null
        ? DateTime.parse(json['created_at'] as String)
        : DateTime.now(),
    updatedAt: json['updated_at'] != null
        ? DateTime.parse(json['updated_at'] as String)
        : DateTime.now(),
  );
}
```

#### `lib/domain/entities/weekly_workout_plan.dart`
```dart
factory WeeklyWorkoutPlan.fromJson(Map<String, dynamic> json) {
  // Parse workouts array if present
  final workoutsData = json['workouts'] as List<dynamic>? ?? [];
  
  return WeeklyWorkoutPlan(
    id: json['id']?.toString() ?? '',
    name: json['name'] as String? ?? '',
    description: json['description'] as String? ?? '',
    trainerId: json['trainer_id']?.toString(),
    userId: json['user_id']?.toString(),
    durationWeeks: json['duration_weeks'] as int? ?? 4,
    difficulty: json['difficulty'] as String? ?? 'Beginner',
    goal: json['goal'] as String? ?? '',
    workouts: {}, // Parse from workoutsData if needed
    isActive: json['is_active'] as bool? ?? true,
    createdAt: json['created_at'] != null
        ? DateTime.parse(json['created_at'] as String)
        : DateTime.now(),
  );
}
```

#### `lib/domain/entities/nutrition_plan.dart`
```dart
factory NutritionPlan.fromJson(Map<String, dynamic> json) {
  return NutritionPlan(
    id: json['id']?.toString() ?? '',
    userId: json['user_id']?.toString() ?? '',
    trainerId: json['trainer_id']?.toString(),
    name: json['name'] as String? ?? '',
    description: json['description'] as String? ?? '',
    goal: json['goal'] as String? ?? '',
    dailyCalories: (json['daily_calories'] as num?)?.toDouble() ?? 0,
    dailyProtein: (json['daily_protein'] as num?)?.toDouble() ?? 0,
    dailyCarbs: (json['daily_carbs'] as num?)?.toDouble() ?? 0,
    dailyFats: (json['daily_fats'] as num?)?.toDouble() ?? 0,
    startDate: json['start_date'] != null
        ? DateTime.parse(json['start_date'] as String)
        : DateTime.now(),
    endDate: json['end_date'] != null
        ? DateTime.parse(json['end_date'] as String)
        : null,
    durationDays: json['duration_days'] as int? ?? 30,
    isActive: json['is_active'] as bool? ?? true,
    createdAt: json['created_at'] != null
        ? DateTime.parse(json['created_at'] as String)
        : DateTime.now(),
  );
}
```

---

### 2. Add Supabase Anon Key 🔑

**File:** `lib/core/constants/app_constants.dart`

**Current:**
```dart
static const supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY_HERE';
```

**Get Your Key:**
1. Go to https://supabase.com/dashboard/project/vyldqtfehwqzhbjlakdn/settings/api
2. Copy the `anon` `public` key
3. Replace the placeholder

**Update to:**
```dart
static const supabaseAnonKey = 'eyJhbGc...your-actual-key-here';
```

---

### 3. Run Database Schema Script

**File to run:** `supabase_setup.sql`

**How to run:**
1. Open Supabase dashboard: https://vyldqtfehwqzhbjlakdn.supabase.co
2. Go to SQL Editor
3. Click "New query"
4. Copy all contents from `supabase_setup.sql`
5. Click "Run" or press Ctrl+Enter

**What it creates:**
- 17 database tables
- Row Level Security (RLS) policies
- Indexes for performance
- Triggers for updated_at timestamps
- Sample data: 10 sports + 10 foods

---

### 4. Create Admin User

**File to run:** `create_admin_user.sql`

**How to run:**
1. In Supabase SQL Editor, run the script first to create the function
2. Then run this command to create your admin:
```sql
SELECT create_admin_user(
    'admin@gym.com',
    'admin123',
    'Admin User',
    '+1234567890'
);
```

**Or follow the guide:** See `CREATE_ADMIN_GUIDE.md` for detailed steps.

---

## 🟡 IMPORTANT - Should Fix Soon

### 5. Verify Database Tables Exist

Check if these tables exist in your Supabase database:

**May be missing:**
- `user_activities` - For tracking daily workouts
- `daily_progress` - For tracking steps, water intake
- `training_sessions` - For trainer-client sessions

**If missing, add them to `supabase_setup.sql`:**

```sql
-- User Activities (daily workout logs)
CREATE TABLE user_activities (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    sport_id UUID REFERENCES sports(id) ON DELETE SET NULL,
    activity_date TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    duration_minutes INTEGER NOT NULL,
    calories_burned DECIMAL(10,2),
    notes TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_user_activities_user_date ON user_activities(user_id, activity_date);

-- Daily Progress (steps, water, etc.)
CREATE TABLE daily_progress (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    date DATE NOT NULL,
    steps INTEGER DEFAULT 0,
    water_liters DECIMAL(5,2) DEFAULT 0,
    weight DECIMAL(5,2),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(user_id, date)
);

CREATE INDEX idx_daily_progress_user_date ON daily_progress(user_id, date);

-- Training Sessions
CREATE TABLE training_sessions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    trainer_id UUID NOT NULL REFERENCES trainers(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    session_time TIMESTAMPTZ NOT NULL,
    duration_minutes INTEGER DEFAULT 60,
    session_type VARCHAR(100),
    notes TEXT,
    status VARCHAR(20) DEFAULT 'scheduled', -- scheduled, completed, cancelled
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_training_sessions_trainer ON training_sessions(trainer_id, session_time);
CREATE INDEX idx_training_sessions_user ON training_sessions(user_id, session_time);
```

---

### 6. Update UserRole Helper

Ensure `UserRole.fromString()` exists in your enum:

**File:** Check where `UserRole` enum is defined (likely in `app_constants.dart` or `user.dart`)

```dart
enum UserRole {
  member('MEMBER'),
  trainer('TRAINER'),
  admin('ADMIN');

  final String value;
  const UserRole(this.value);

  static UserRole fromString(String role) {
    switch (role.toUpperCase()) {
      case 'ADMIN':
        return UserRole.admin;
      case 'TRAINER':
        return UserRole.trainer;
      case 'MEMBER':
      default:
        return UserRole.member;
    }
  }

  @override
  String toString() => value;
}
```

---

## 🟢 OPTIONAL - Nice to Have

### 7. Remove Unused Imports

Clean up these files that have unused import warnings:
- `lib/presentation/controllers/trainer_controller.dart` - Remove `app_constants.dart` import

### 8. Add Loading States to UI

Update UI pages to show loading indicators when `isLoading.value == true`:
- Member Dashboard
- Trainer Dashboard  
- Admin Dashboard

### 9. Add Error Boundaries

Wrap main screens in try-catch or use GetX error handling:
```dart
Get.snackbar(
  'Error',
  'Failed to load data',
  snackPosition: SnackPosition.BOTTOM,
  backgroundColor: Colors.red,
  colorText: Colors.white,
);
```

### 10. Add Data Refresh

Add pull-to-refresh functionality:
```dart
RefreshIndicator(
  onRefresh: () async {
    await controller.loadData();
  },
  child: ListView(...),
)
```

---

## 🧪 Testing Checklist

Once above fixes are complete, test these flows:

### Authentication ✅
- [ ] Register new member account
- [ ] Login with member credentials
- [ ] Logout
- [ ] Register trainer account
- [ ] Login as trainer
- [ ] Login as admin (created via SQL script)

### Member Dashboard ✅
- [ ] View sports list (should show 10 items from database)
- [ ] View foods list (should show 10 items from database)
- [ ] Log a meal
- [ ] View today's meals
- [ ] Log water intake
- [ ] View today's stats

### Trainer Dashboard ✅
- [ ] View assigned members list
- [ ] View workout plans
- [ ] View nutrition plans
- [ ] View today's sessions
- [ ] Update member data
- [ ] Assign workout plan to member

### Admin Dashboard ✅
- [ ] View all users
- [ ] View all sports
- [ ] View all foods
- [ ] View statistics

---

## 📦 Build & Deploy

### Run in Debug Mode
```powershell
flutter pub get
flutter run
```

### Build for Release
```powershell
# Android
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web
```

---

## 🆘 Troubleshooting

### "LateInitializationError: Supabase not initialized"
**Fix:** Ensure `await Supabase.initialize()` is called in `main()` before `runApp()`

### "No rows returned" / Empty lists
**Fix:** Run `supabase_setup.sql` to add sample data (10 sports, 10 foods)

### "Invalid API key" error
**Fix:** Add your actual Supabase anon key to `app_constants.dart`

### "Row Level Security Policy violation"
**Fix:** RLS policies in `supabase_setup.sql` need to be created. Check if script ran successfully.

### Build errors about missing `fromJson`
**Fix:** Add the factory methods shown in sections 1 above

---

**Next Action:** Start with Section 1 (Critical fixes) in order from top to bottom. ⬆️
