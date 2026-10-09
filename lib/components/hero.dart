import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class HeroSection extends StatelessComponent {
  const HeroSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(classes: 'bg-taukeet-secondary py-12 sm:py-20 lg:py-32 relative overflow-hidden', [
      div(classes: 'max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center relative z-10', [
        h1(classes: 'text-4xl tracking-tight font-extrabold text-taukeet-dark-bg sm:text-5xl md:text-6xl leading-tight', [
          Component.text('The Global Database for'),
          br(),
          span(classes: 'text-taukeet-primary', [Component.text('Mosques & Jamaat Timings')])
        ]),
        p(classes: 'mt-6 max-w-2xl mx-auto text-base text-gray-800 sm:text-lg md:mt-8 md:text-xl', [
          Component.text('An independent, crowdsourced platform dedicated to mapping mosques and tracking real-time Jamaat timings around the world.')
        ]),
        div(classes: 'mt-10 flex flex-col sm:flex-row justify-center gap-4 sm:gap-6', [
          // TODO: Uncomment when app is published to the stores
          // a(href: '#', classes: 'px-6 py-3 sm:px-8 sm:py-4 border border-transparent text-base sm:text-lg font-medium rounded-xl text-white bg-taukeet-primary hover:opacity-90 shadow-md transition-all', [
          //   Component.text('Download the App')
          // ]),
          a(href: '#contribute', classes: 'px-6 py-3 sm:px-8 sm:py-4 border-2 border-taukeet-primary text-base sm:text-lg font-medium rounded-xl text-taukeet-primary bg-transparent hover:bg-taukeet-primary hover:text-white shadow-sm transition-all', [
            Component.text('How to Contribute')
          ])
        ])
      ])
    ]);
  }
}
