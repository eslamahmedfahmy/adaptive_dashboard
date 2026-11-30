import 'package:adaptive_dashboard/features/dashboard/cubits/all_expenses_cubit/expenses_cubit.dart';
import 'package:adaptive_dashboard/features/dashboard/cubits/drawer_cubit/drawer_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ExpensesCubit', () {
    test('starts on the first expense', () {
      final cubit = ExpensesCubit();
      expect(cubit.selectedExpenseIndex, 0);
      expect(cubit.isSelectedExpense(0), isTrue);
      expect(cubit.isSelectedExpense(1), isFalse);
      cubit.close();
    });

    test('selectExpense changes the selection', () {
      final cubit = ExpensesCubit();
      cubit.selectExpense(expenseIndex: 2);
      expect(cubit.selectedExpenseIndex, 2);
      expect(cubit.isSelectedExpense(2), isTrue);
      cubit.close();
    });

    test('isLastExpense is true only for the last item', () {
      final cubit = ExpensesCubit();
      final last = cubit.expenses.length - 1;
      expect(cubit.isLastExpense(last), isTrue);
      expect(cubit.isLastExpense(0), isFalse);
      cubit.close();
    });
  });

  group('DrawerCubit', () {
    test('has main and account options', () {
      final cubit = DrawerCubit();
      expect(cubit.mainOptions, isNotEmpty);
      expect(cubit.accountOptions, isNotEmpty);
      cubit.close();
    });

    test('selecting a main option clears the account option', () {
      final cubit = DrawerCubit();
      cubit.selectAccountOption(currentOptionIndex: 1);
      expect(cubit.isSelectedAccountOption(1), isTrue);
      cubit.selectMainOption(currentOptionIndex: 2);
      expect(cubit.isSelectedMainOption(2), isTrue);
      expect(cubit.isSelectedAccountOption(1), isFalse);
      cubit.close();
    });

    test('selecting an account option clears the main option', () {
      final cubit = DrawerCubit();
      cubit.selectMainOption(currentOptionIndex: 0);
      cubit.selectAccountOption(currentOptionIndex: 0);
      expect(cubit.isSelectedMainOption(0), isFalse);
      expect(cubit.isSelectedAccountOption(0), isTrue);
      cubit.close();
    });
  });
}
