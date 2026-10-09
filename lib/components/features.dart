import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class FeaturesSection extends StatelessComponent {
  const FeaturesSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'mission', classes: 'py-20 bg-white', [
      div(classes: 'max-w-7xl mx-auto px-4 sm:px-6 lg:px-8', [
        div(classes: 'text-center max-w-3xl mx-auto', [
          h2(classes: 'text-base text-taukeet-primary font-semibold tracking-wide uppercase', [Component.text('Our Mission')]),
          p(classes: 'mt-2 text-3xl leading-8 font-extrabold tracking-tight text-gray-900 sm:text-4xl', [
            Component.text('Built by the Ummah, for the Ummah')
          ]),
          p(classes: 'mt-4 max-w-2xl text-xl text-gray-500 mx-auto', [
            Component.text('We are building the first independent, crowdsourced platform focused exclusively on accurate mosque locations and prayer times.')
          ])
        ]),
        
        div(classes: 'mt-16', [
          div(classes: 'grid grid-cols-1 md:grid-cols-3 gap-10', [
            // Feature 1
            _FeatureCard(
              title: 'Community Verified',
              description: 'While we seed our database with open data, true accuracy comes from you. Locals can update and verify real-time Jamaat timings for their neighborhood mosque.',
              icon: '👥',
            ),
            // Feature 2
            _FeatureCard(
              title: 'Truly Independent',
              description: 'Commercial maps treat mosques like businesses and restrict how we use the data. Taukeet is built from the ground up to be a dedicated, ad-free space.',
              icon: '🕌',
            ),
            // Feature 3
            _FeatureCard(
              title: 'Open Source Software',
              description: 'The app and infrastructure powering Taukeet are 100% open-source, ensuring transparency and inviting developers to help build the future.',
              icon: '💻',
            ),
          ])
        ])
      ])
    ]);
  }
}

class _FeatureCard extends StatelessComponent {
  final String title;
  final String description;
  final String icon;

  const _FeatureCard({
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Component build(BuildContext context) {
    return div(classes: 'flex flex-col items-center text-center p-6 bg-taukeet-light-bg rounded-2xl border border-gray-100 shadow-sm hover:shadow-md transition-shadow', [
      div(classes: 'flex items-center justify-center h-16 w-16 rounded-full bg-taukeet-secondary text-3xl mb-6 shadow-sm', [
        Component.text(icon)
      ]),
      h3(classes: 'text-xl font-bold text-gray-900 mb-3', [Component.text(title)]),
      p(classes: 'text-gray-600 leading-relaxed', [Component.text(description)])
    ]);
  }
}
