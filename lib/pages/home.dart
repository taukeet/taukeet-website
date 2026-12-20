import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../components/header.dart';
import '../components/hero.dart';
import '../components/features.dart';
import '../components/contribute.dart';
import '../components/footer.dart';

class Home extends StatelessComponent {
  const Home({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'min-h-screen bg-taukeet-light-bg flex flex-col font-sans', [
      const Header(),
      div(classes: 'flex-grow', [
        div(
          classes: 'bg-amber-50 border-b border-amber-200 px-4 py-3 text-center text-sm text-amber-950',
          [
            p([
              strong([Component.text('Taukeet is in alpha. ')]),
              Component.text(
                'You may encounter bugs or incomplete mosque information as we improve the app.',
              ),
            ]),
          ],
        ),
        const HeroSection(),
        const FeaturesSection(),
        const ContributeSection(),
      ]),
      const Footer(),
    ]);
  }
}
