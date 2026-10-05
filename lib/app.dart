import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'components/header.dart';
import 'components/hero.dart';
import 'components/features.dart';
import 'components/contribute.dart';
import 'components/footer.dart';

// The main component of your application.
class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'min-h-screen bg-taukeet-light-bg flex flex-col font-sans', [
      const Header(),
      div(classes: 'flex-grow', [
        const HeroSection(),
        const FeaturesSection(),
        const ContributeSection(),
      ]),
      const Footer(),
    ]);
  }
}
