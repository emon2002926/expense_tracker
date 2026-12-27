# Expense Tracker

A Flutter personal-finance sample focused on managing expenses and categories with BLoC and a separate data package.

## Start here: follow an expense write

1. [Create-expense BLoC](lib/screens/add_expense/bloc/create_expensebloc/create_expense_bloc.dart) handles a create-expense event, emits a loading state, delegates the write to the data layer and emits success or failure.
2. [Expense repository package](packages/expense_repositories) keeps business and persistence code separate from screens.
3. [Firestore expense repository](packages/expense_repositories/lib/src/repository/expense/firebase_expense_repo.dart) converts expense and category models to documents and reads or writes records in user-specific collections.
4. [Authentication BLoC](lib/screens/authentication/bloc/auth_bloc.dart) provides another entry point for reviewing state transitions around the authentication flow.

## Technical stack

- Flutter and Dart
- BLoC, flutter_bloc and Equatable
- Firebase Authentication and Cloud Firestore
- Local `expense_repositories` package
- fl_chart for charting (declared dependency)

See [pubspec.yaml](pubspec.yaml) for the dependency versions. This is a code sample, not a claim of a published or production-tested financial product. Review the source directly; app execution and Firebase configuration require their own verification.
