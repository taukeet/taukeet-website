import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';
import 'pages/home.dart';
import 'pages/data_sources.dart';
import 'pages/privacy.dart';
import 'pages/terms.dart';
import 'pages/delete_account.dart';

// The main component of your application.
class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return Router(
      routes: [
        Route(
          path: '/delete-account',
          title: 'Delete account - Taukeet',
          builder: (context, state) => const DeleteAccount(),
        ),
        Route(
          path: '/',
          title: 'Taukeet - Global Mosque Database',
          builder: (context, state) => const Home(),
        ),
        Route(
          path: '/privacy',
          title: 'Privacy Policy - Taukeet',
          builder: (context, state) => const Privacy(),
        ),
        Route(
          path: '/data-sources',
          title: 'Data Sources - Taukeet',
          builder: (context, state) => const DataSources(),
        ),
        Route(
          path: '/terms',
          title: 'Terms & Conditions - Taukeet',
          builder: (context, state) => const Terms(),
        ),
      ],
    );
  }
}
