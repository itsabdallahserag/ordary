# Ordary Flutter Project - Cursor Rules (Optimized for Low Usage)

## Project Overview

Ordary is a Flutter Customer Mobile Application for a multi-service delivery platform.

The application provides customers with access to:
- Restaurants
- Pharmacies
- Supermarkets

Customers can browse stores, explore products, add items to their cart, and place orders.

**Important Project Rules:**
- This project is currently in the UI Development Phase.
- Follow a UI-First Development Approach.
- Implement screens based on the provided Figma designs.
- Use Mock Data when real backend data is unavailable.
- Do not invent business logic or backend behavior.
- Business requirements will be clarified with the client before implementation.
- This project is the Customer App only.

---

## Quick Command Reference (Use These Instead of Explaining)

### Create New Feature Screen
1. Add route in `lib/core/routing/routes.dart`
2. Add route handler in `lib/core/routing/route_helper.dart`
3. Create screen in `lib/features/[feature]/ui/screens/`
4. Use existing patterns: Scaffold + AppBar + Body.
5. Follow the Figma design accurately.
6. Ensure responsive layout.

### Implement New UI Component
1. Check whether a reusable widget already exists.
2. Create reusable widgets in the appropriate feature or shared widgets directory.
3. Follow existing colors, text styles, spacing, and border radius.
4. Avoid duplicating UI code.
5. Do not introduce unnecessary abstractions.

### Add New API Endpoint (Future Phase)
1. Create model in `lib/features/[feature]/data/models/`
2. Add method to existing API service in `lib/features/[feature]/data/api/`
3. Add method to repository in `lib/features/[feature]/data/repositories/`
4. Use: `Either<Failure, Success>` return type with `dartz`.
5. Use Retrofit for API definitions.

**Note:** Do not implement API integration until backend requirements and API documentation are available.

### Add New Cubit State
1. Create Cubit in `lib/features/[feature]/logic/`
2. States: initial, loading, success(data), error(message).
3. Use Cubit for UI state management.
4. Keep business logic out of UI widgets.
5. Use Mock Data for temporary UI demonstrations when needed.

### Add New Model
```dart
@JsonSerializable()
class MyModel {
  final String id;
  final String name;

  factory MyModel.fromJson(Map<String, dynamic> json) =>
      _$MyModelFromJson(json);

  Map<String, dynamic> toJson() => _$MyModelToJson(this);
}
```

Then run:
`dart run build_runner build -d`

---

## Code Templates

### Screen Template
```dart
class MyScreen extends StatelessWidget {
  const MyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Title'.tr())),
      body: Center(child: Text('Content'.tr())),
    );
  }
}
```

### Cubit Template
```dart
// state
abstract class MyState extends Equatable {}

class MyInitial extends MyState {
  @override
  List<Object?> get props => [];
}

class MyLoading extends MyState {
  @override
  List<Object?> get props => [];
}

class MySuccess extends MyState {
  final MyData data;

  MySuccess(this.data);

  @override
  List<Object?> get props => [data];
}

class MyError extends MyState {
  final String message;

  MyError(this.message);

  @override
  List<Object?> get props => [message];
}

// cubit
class MyCubit extends Cubit<MyState> {
  final MyRepo repo;

  MyCubit(this.repo) : super(MyInitial());

  Future<void> fetchData() async {
    emit(MyLoading());

    final result = await repo.getData();

    result.fold(
      (failure) => emit(MyError(failure.message)),
      (data) => emit(MySuccess(data)),
    );
  }
}
```

**UI Phase Note:** Cubit can use Mock Data or local temporary data until backend integration starts.

### Repository Template
```dart
class MyRepo {
  final Dio dio;

  MyRepo(this.dio);

  Future<Either<Failure, MyData>> getData() async {
    try {
      final response = await dio.get(ApiConstants.myEndpoint);
      return Right(MyData.fromJson(response.data));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
```

### API Service Template
```dart
@RestApi()
abstract class MyApiService {
  @GET(ApiConstants.myEndpoint)
  Future<MyResponse> getData();
}
```

**Note:** API and Repository templates are for the future integration phase. Do not create unnecessary API files during UI-only implementation.

---

## All Features List

1. **splash** - Splash screen and initial app screen.
2. **auth** - Login, create account, phone verification, OTP, forgot password, and new password.
3. **onboarding** - Language selection, payment onboarding, delivery onboarding, and food onboarding.
4. **location** - Location permission and Cairo location picker.
5. **home** - Main home screen and service discovery.
6. **items** - Items listing and product browsing.
7. **restaurants** - Restaurants listing and restaurant details.
8. **product_details** - Product details screens. Both `KOTTY_product_details` and `KOTTY_product_details_CORRECT_THEME` are separate screens.
9. **pharmacy** - Pharmacy listing and pharmacy details.
10. **supermarket** - Supermarket listing and supermarket store details (`KOTTY_metro_store_details_CORRECT_THEME`).
11. **cart** - Cart items and empty cart.
12. **checkout** - Checkout summary and payment screens.
13. **favorites** - Favorites login, favorite products, and favorite stores.
14. **orders** - Current, completed, and cancelled orders.
15. **profile** - Profile menu and profile settings.
16. **merchant_registration** - Merchant registration steps 1 and 2.
17. **points** - Customer points.
18. **wallet** - Wallet screen.
19. **coupons** - Coupons screen.
20. **language** - Language selection sheet.
21. **referral** - Referral screen.
22. **addresses** - Addresses empty screen.
23. **conversations** - Conversations screen.
24. **custom_order** - Custom order sender information and receiver selection (person or store).

### Important Screen Naming Notes

- Keep original Figma screen names as references when implementing screens.
- Do not merge screens just because they have similar names.
- `KOTTY_product_details` and `KOTTY_product_details_CORRECT_THEME` are separate screens.
- `KOTTY_metro_store_details_CORRECT_THEME` represents supermarket store details.
- `KOTTY_custom_order_sender`, `KOTTY_custom_order_receiver_person`, and `KOTTY_custom_order_receiver_store` belong to the Custom Order feature.

---

## Key File Locations

| Need | Path |
|------|------|
| Routes | `lib/core/routing/routes.dart` |
| Route Handler | `lib/core/routing/route_helper.dart` |
| DI Setup | `lib/core/di/dependency_injection.dart` |
| Theme | `lib/core/theme/app_theme.dart` |
| Colors | `lib/core/theme/app_colors.dart` |
| API Constants | `lib/core/networking/api_constants.dart` |
| Translations EN | `assets/translations/en.json` |
| Translations AR | `assets/translations/ar.json` |
| Failures | `lib/core/error/failures.dart` |
| AppCubit | `lib/core/logic/app_cubit/` |
| Network Dio | `lib/core/networking/dio_factory.dart` |

**Note:** These are the planned project conventions. Follow the actual project structure if it has already been created, and do not duplicate existing files.

---

## Common Implementation Patterns

### Navigation
```dart
context.pushNamed(Routes.myRoute);
context.pop();
context.pushReplacementNamed(Routes.myRoute);
```

### Bloc Consumer
```dart
BlocProvider(
  create: (context) => getIt<MyCubit>()..fetchData(),
  child: BlocBuilder<MyCubit, MyState>(
    builder: (context, state) {
      if (state is MyLoading) {
        return CircularProgressIndicator();
      }

      if (state is MyError) {
        return Text(state.message);
      }

      if (state is MySuccess) {
        return MyWidget(state.data);
      }

      return SizedBox();
    },
  ),
)
```

### GetIt Injection
```dart
// in dependency_injection.dart
getIt.registerFactory<MyCubit>(() => MyCubit(getIt()));

// in widget
final cubit = getIt<MyCubit>();
```

### Translation
```dart
Text('hello'.tr()); // in widgets
context.tr('hello'); // in cubits/logic
```

### Shimmer Loading
```dart
Shimmer.fromColors(
  baseColor: Colors.grey[300]!,
  highlightColor: Colors.grey[100]!,
  child: Container(height: 100),
)
```

### Responsive UI
- All screens must support different mobile screen sizes.
- Support tablet layouts where applicable.
- Avoid fixed dimensions when they can cause overflow.
- Use `flutter_screenutil` for dimensions and typography when configured in the project.
- Use `Expanded`, `Flexible`, `LayoutBuilder`, and other responsive widgets when appropriate.
- Test layouts on different screen sizes.
- Do not sacrifice Figma design accuracy for unnecessary responsiveness.

---

## Error Handling Rules

- API errors → `ServerFailure(e.toString())` (Future API Phase).
- Network errors → Handle through the networking layer.
- Show errors with `AppToasts.showError(context, message)` when appropriate.
- Use `NetworkWrapper` widget for connectivity handling when needed.
- UI validation errors should be handled clearly.
- Do not invent backend error responses.
- During UI development, use temporary UI states instead of fake backend behavior.

---

## Build Commands

```bash
flutter pub get              # Install dependencies
dart run build_runner build  # Generate code
flutter analyze              # Check errors
flutter build apk --debug    # Build debug APK
```

---

## Important Notes

- Always use `getIt<T>()` for dependencies.
- Models need `@JsonSerializable()` + build_runner when JSON serialization is required.
- Routes in `routes.dart` must match `route_helper.dart`.
- Translation keys must exist in both en.json and ar.json.
- Use `Equatable` for all state classes.
- Dark mode via `AppCubit.themeMode` if required by the design.
- Use MVVM architecture.
- Use Cubit for state management.
- Use Dio + Retrofit for future API integration.
- Use GetIt for dependency injection.
- Use GoRouter for navigation.
- Use Easy Localization for localization.
- Use Either + Dartz for repository results.
- Use Figma as the primary UI reference.
- Do not add screens or UI elements that are not part of the approved design.
- Do not assume missing business requirements.
- Keep UI components reusable when appropriate.
- Keep code simple and understandable.
- Ask for approval before making major structural changes.

### Development Phase Rules

**Current Phase: UI First**

1. Focus on UI implementation before backend integration.
2. Use Mock Data only when needed to display the design.
3. Implement navigation between the provided screens.
4. Implement basic UI interactions without inventing business rules.
5. Do not implement real authentication, payments, order processing, or API integration until requirements are confirmed.
6. Keep future backend integration in mind without overengineering the current UI.

---

## Pre-Defined Tasks (Just Tell Cursor the Number)

1. "Add new screen X in feature Y" → Creates screen + route + DI if required.
2. "Add new API endpoint to feature X" → Model + API + Repo + Cubit (Future API Phase).
3. "Fix bug in feature X screen" → Find and fix issue.
4. "Update model X" → Edit model + regenerate.
5. "Add translation key 'new_key'" → Add to both en.json and ar.json.
6. "Create new cubit for feature X" → Full Cubit + states.
7. "Update theme" → Edit app_theme.dart or app_colors.dart.
8. "Implement Figma screen X" → Analyze design, identify required widgets and assets, then implement the screen.
9. "Make screen X responsive" → Review and fix layout for different screen sizes.
10. "Review screen X" → Check UI accuracy, responsiveness, code quality, and navigation.

### AI Working Rules

- Read this guide before starting any task.
- Analyze existing code before modifying files.
- Explain new concepts when they are introduced.
- Work in small, clear steps.
- Do not implement the entire application in one operation.
- Do not write code before understanding the requested screen or feature.
- Ask for approval before major changes.
- Preserve existing working code.
- Never invent missing requirements or business logic.
- The developer must understand the implementation, not just receive generated code.

When you need help, reference this file first. Most tasks follow these patterns exactly.
## Git & GitHub Workflow

### Main Branches

The project must maintain exactly two permanent main branches:

1. `main` - Production branch.
   - Contains stable and approved production-ready code.
   - Never develop features directly on this branch.

2. `develop` - Development branch.
   - Main integration branch for all new features.
   - All feature branches must be created from this branch.
   - Receives completed features after review and approval.

### Feature Branch Workflow

Every new feature must follow this workflow:

1. Switch to the `develop` branch.
2. Pull the latest changes from `origin/develop`.
3. Create a new feature branch from `develop`.
4. Implement the feature.
5. Run `flutter analyze` and test the implementation.
6. Commit the changes using clear commit messages.
7. Push the feature branch to GitHub.
8. Create a Pull Request from the feature branch into `develop`.
9. Merge only after developer review and approval.

### Branch Naming Convention

- `feature/login`
- `feature/home`
- `feature/cart`
- `feature/profile`
- `feature/checkout`
- `fix/login-layout`
- `refactor/shared-widgets`

### Production Release Workflow

1. Make sure all intended features are merged into `develop`.
2. Test the integrated application.
3. Create a Pull Request from `develop` into `main`.
4. Merge only after production approval.
5. Keep `main` stable and production-ready.

### Commit Message Convention

- `feat: implement login screen UI`
- `feat: add home screen`
- `fix: correct responsive layout`
- `refactor: extract reusable widgets`
- `style: update app theme`

### Common Git Commands

```bash
# Update develop
git switch develop
git pull origin develop

# Create a feature branch
git switch -c feature/feature-name

# Commit changes
git add .
git commit -m "feat: implement feature-name"

# Push feature branch
git push -u origin feature/feature-name

# Return to develop
git switch develop
git pull origin develop
```

### Git Safety Rules

- Never commit features directly to `main`.
- Never create feature branches from `main`.
- Always create feature branches from the latest `develop`.
- Never merge into `develop` or `main` without developer approval.
- Never force push.
- Never delete permanent branches.
- Never commit secrets, API keys, passwords, or tokens.
- Never overwrite or discard uncommitted developer changes.
- Always inspect `git status` before committing.

### AI GitHub Rules

- Always identify the current branch before starting work.
- Always create feature branches from `develop`.
- Work on one feature branch at a time.
- Explain Git commands when necessary.
- Show changed files and commit summary before pushing.
- Ask for approval before committing, pushing, or merging.
- Never modify `main` directly.