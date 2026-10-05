import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

// The main component of your application.
class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'min-h-screen bg-taukeet-secondary flex items-center justify-center p-4', [
      div(classes: 'bg-taukeet-light-surface p-8 rounded-2xl shadow-xl max-w-md w-full border border-slate-200', [
        h1(classes: 'text-4xl font-extrabold text-taukeet-primary mb-2 text-center tracking-tight', [
          text('Taukeet')
        ]),
        p(classes: 'text-slate-600 text-center mb-8 text-sm', [
          text('A simple test page using Tailwind CSS v4 & Jaspr.'),
        ]),
        button(
          classes: 'w-full bg-taukeet-primary hover:opacity-90 text-white font-semibold py-3 px-4 rounded-xl transition-opacity duration-200 shadow-sm', 
          [text('Test Button')]
        )
      ])
    ]);
  }
}
