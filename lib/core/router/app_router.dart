import 'package:go_router/go_router.dart';
import 'package:gadget_manager/presentation/pages/object_list_page.dart';
import 'package:gadget_manager/presentation/pages/object_detail_page.dart';
import 'package:gadget_manager/presentation/pages/object_create_page.dart';
import 'package:gadget_manager/presentation/pages/object_edit_page.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const ObjectListPage(),
      ),
      GoRoute(
        path: '/objects/create',
        builder: (context, state) => const ObjectCreatePage(),
      ),
      GoRoute(
        path: '/objects/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ObjectDetailPage(id: id);
        },
      ),
      GoRoute(
        path: '/objects/:id/edit',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ObjectEditPage(id: id);
        },
      ),
    ],
  );
}
