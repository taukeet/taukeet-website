import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class Header extends StatelessComponent {
  const Header({super.key});

  @override
  Component build(BuildContext context) {
    return header(classes: 'bg-taukeet-light-surface border-b border-gray-200 sticky top-0 z-50', [
      div(classes: 'max-w-7xl mx-auto px-4 sm:px-6 lg:px-8', [
        div(classes: 'flex justify-between h-20 items-center', [
          // Logo Area
          div(classes: 'flex-shrink-0 flex items-center gap-2', [
            // We can add an actual SVG logo later, using text for now
            h1(classes: 'text-3xl font-bold text-taukeet-primary tracking-tight', [text('Taukeet')])
          ]),
          // Navigation / CTA
          div(classes: 'flex items-center space-x-6', [
            a(href: '#mission', classes: 'text-gray-600 hover:text-taukeet-primary font-medium transition-colors hidden sm:block', [text('Our Mission')]),
            a(href: '#', classes: 'bg-taukeet-primary text-white px-6 py-2.5 rounded-lg font-medium hover:opacity-90 transition-opacity shadow-sm', [text('Get the App')]),
          ])
        ])
      ])
    ]);
  }
}
