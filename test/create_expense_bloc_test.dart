import 'package:expense_repositories/src/repository/expense/expense_repo.dart';
import 'package:expense_repositories/src/repository/expense/expense_repository.dart';
import 'package:expense_tracker/screens/add_expense/bloc/create_expensebloc/create_expense_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeExpenseRepository implements ExpenseRepositories {
  _FakeExpenseRepository({this.shouldFail = false});

  final bool shouldFail;
  final calls = <(Expense, String)>[];

  @override
  Future<void> createExpense(Expense expense, String uid) async {
    calls.add((expense, uid));
    if (shouldFail) {
      throw StateError('Simulated persistence failure');
    }
  }

  @override
  Future<void> createCategory(Category category, String uid) =>
      throw UnsupportedError('Not used by CreateExpenseBloc');

  @override
  Future<List<Category>> getCategories(String uid) =>
      throw UnsupportedError('Not used by CreateExpenseBloc');

  @override
  Future<List<Expense>> getExpenses(String uid) =>
      throw UnsupportedError('Not used by CreateExpenseBloc');
}

Expense _expense() => Expense(
      expenseId: 'expense-1',
      category: Category(
        categoryId: 'food',
        name: 'Food',
        totalExpense: '0',
        icon: '',
        color: 0,
      ),
      dateTime: DateTime.utc(2026, 1, 1),
      amount: 500,
    );

void main() {
  group('CreateExpenseBloc', () {
    for (final shouldFail in [false, true]) {
      test(
        shouldFail
            ? 'emits loading then failure and forwards the write once'
            : 'emits loading then success and forwards the write once',
        () async {
          final repository =
              _FakeExpenseRepository(shouldFail: shouldFail);
          final bloc = CreateExpenseBloc(repository);
          addTearDown(() async {
            if (!bloc.isClosed) await bloc.close();
          });

          final expense = _expense();
          const uid = 'test-user-uid';
          expect(bloc.state, isA<CreateExpenseInitial>());

          final states = bloc.stream.toList();
          final terminal = bloc.stream.firstWhere(
            (state) =>
                state is CreateExpenseSuccess ||
                state is CreateExpenseFailure,
          );

          bloc.add(CreateExpenseEvent(expense, uid));
          await terminal;
          await bloc.close();

          expect(
            await states,
            [
              isA<CreateExpenseLoading>(),
              if (shouldFail)
                isA<CreateExpenseFailure>()
              else
                isA<CreateExpenseSuccess>(),
            ],
          );
          expect(repository.calls, hasLength(1));
          expect(repository.calls.single.$1, same(expense));
          expect(repository.calls.single.$2, uid);
        },
      );
    }
  });
}
