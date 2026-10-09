import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class ContributeSection extends StatelessComponent {
  const ContributeSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'contribute', classes: 'py-20 bg-taukeet-light-bg', [
      div(classes: 'max-w-7xl mx-auto px-4 sm:px-6 lg:px-8', [
        div(classes: 'text-center max-w-3xl mx-auto mb-16', [
          h2(classes: 'text-base text-taukeet-primary font-semibold tracking-wide uppercase', [Component.text('How to Contribute')]),
          p(classes: 'mt-2 text-3xl leading-8 font-extrabold tracking-tight text-gray-900 sm:text-4xl', [
            Component.text('Help us fill in the gaps')
          ]),
          p(classes: 'mt-4 max-w-2xl text-xl text-gray-500 mx-auto', [
            Component.text('Our initial data from public sources is just a starting point. We need locals to verify details and add real-time Jamaat schedules.')
          ])
        ]),

        div(classes: 'grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-8', [
          // Step 1
          _StepCard(
            number: '1',
            title: 'Find Nearby Mosques',
            description: 'Taukeet uses your location to automatically show you a list of mosques in your immediate area. No need to scroll around a clunky map.',
          ),
          // Step 2
          _StepCard(
            number: '2',
            title: 'Add What\'s Missing',
            description: 'If your local mosque doesn\'t appear in the nearby list, you can add it to the database with a single tap to help seed our directory.',
          ),
          // Step 3
          _StepCard(
            number: '3',
            title: 'Suggest Corrections',
            description: 'Notice a wrong address, phone number, or spelling? Submit a proposal to update the mosque\'s details and keep the community informed.',
          ),
          // Step 4
          _StepCard(
            number: '4',
            title: 'Verify On-Site',
            description: 'To ensure 100% trust, Jamaat timings can only be verified if your GPS confirms you are physically within 100 meters of the mosque!',
          ),
        ])
      ])
    ]);
  }
}

class _StepCard extends StatelessComponent {
  final String number;
  final String title;
  final String description;

  const _StepCard({
    required this.number,
    required this.title,
    required this.description,
  });

  @override
  Component build(BuildContext context) {
    return div(classes: 'relative p-6 bg-white rounded-2xl shadow-sm border border-gray-100 hover:shadow-md transition-shadow', [
      div(classes: 'absolute -top-5 left-6 bg-taukeet-primary text-white w-10 h-10 rounded-full flex items-center justify-center text-xl font-bold border-4 border-taukeet-light-bg', [
        Component.text(number)
      ]),
      h3(classes: 'mt-6 text-xl font-bold text-gray-900 mb-3', [Component.text(title)]),
      p(classes: 'text-gray-600 leading-relaxed text-sm sm:text-base', [Component.text(description)])
    ]);
  }
}
