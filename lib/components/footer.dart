import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class Footer extends StatelessComponent {
  const Footer({super.key});

  @override
  Component build(BuildContext context) {
    final currentYear = DateTime.now().year;
    
    return footer(classes: 'bg-taukeet-dark-bg py-12', [
      div(classes: 'max-w-7xl mx-auto px-4 sm:px-6 lg:px-8', [
        div(classes: 'flex flex-col md:flex-row justify-between items-center', [
          div(classes: 'mb-6 md:mb-0 text-center md:text-left flex flex-col items-center md:items-start', [
            div(classes: 'flex items-center gap-3', [
              img(src: 'images/logo.png', classes: 'h-8 w-8 object-contain', alt: 'Taukeet Logo'),
              h2(classes: 'text-2xl font-bold text-taukeet-primary tracking-tight', [text('Taukeet')]),
            ]),
            p(classes: 'mt-3 text-sm text-gray-400 max-w-xs', [
              text('Connecting communities through accurate mosque locations and Jamaat timings.')
            ])
          ]),
          
          div(classes: 'flex flex-wrap justify-center gap-6', [
            // TODO: Uncomment when app is published
            // a(href: '#', classes: 'text-gray-400 hover:text-white transition-colors', [text('Get the App')]),
            a(href: 'https://github.com/taukeet', target: Target.blank, classes: 'text-gray-400 hover:text-white transition-colors', [text('GitHub')]),
            a(href: 'mailto:support@taukeet.org', classes: 'text-gray-400 hover:text-white transition-colors', [text('Support')]),
            a(href: '/terms', classes: 'text-gray-400 hover:text-white transition-colors', [text('Terms & Conditions')]),
            a(href: '/privacy', classes: 'text-gray-400 hover:text-white transition-colors', [text('Privacy Policy')]),
          ])
        ]),
        
        div(classes: 'mt-8 border-t border-gray-800 pt-8 flex flex-col md:flex-row justify-between items-center', [
          p(classes: 'text-base text-gray-500', [
            text('© $currentYear Taukeet. All rights reserved.')
          ]),
          p(classes: 'text-sm text-gray-600 mt-2 md:mt-0', [
            text('Built with Jaspr & Tailwind CSS')
          ])
        ])
      ])
    ]);
  }
}
