import 'package:ch14_mvvm_riverpod/main.dart';
import 'package:ch14_mvvm_riverpod/model/post_model.dart';
import 'package:ch14_mvvm_riverpod/view_model/post_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeAsyncPostsGenNotifier extends AsyncPostsGenNotifier {
  @override
  Future<List<PostModel>> build() async {
    return const [
      PostModel(userId: 1, id: 1, title: 'Test Post', body: 'Test Body'),
    ];
  }
}

void main() {
  testWidgets('MainApp renders posts from provider', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          asyncPostsGenProvider.overrideWith(_FakeAsyncPostsGenNotifier.new),
        ],
        child: const MainApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('1'), findsOneWidget);
    expect(find.text('Test Post'), findsOneWidget);
  });
}
