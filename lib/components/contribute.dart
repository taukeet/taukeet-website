import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class ContributeSection extends StatelessComponent {
  const ContributeSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'contribute', classes: 'py-20 bg-taukeet-light-bg', [
      div(classes: 'max-w-7xl mx-auto px-4 sm:px-6 lg:px-8', [
        div(classes: 'text-center max-w-3xl mx-auto mb-16', [
          h2(classes: 'text-base text-taukeet-primary font-semibold tracking-wide uppercase', [text('How to Contribute')]),
          p(classes: 'mt-2 text-3xl leading-8 font-extrabold tracking-tight text-gray-900 sm:text-4xl', [
            text('Help us fill in the gaps')
          ]),
          p(classes: 'mt-4 max-w-2xl text-xl text-gray-500 mx-auto', [
            text('Our initial data from public maps is just a starting point. We need locals like you to verify details and add real-time Jamaat schedules.')
          ])
        ]),

        div(classes: 'grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-8', [
          // Step 1
          _StepCard(
            number: '1',
            title: 'Create an Account',
            description: 'Browsing the map is free and open to everyone! But to ensure data quality and prevent spam, we ask contributors to create a quick account.',
          ),
          // Step 2
          _StepCard(
            number: '2',
            title: 'Find or Add a Mosque',
            description: 'Search the map for your local mosque. If our initial data missed it completely, you can drop a pin and add a brand new one to the database!',
          ),
          // Step 3
          _StepCard(
            number: '3',
            title: 'Correct the Details',
            description: 'Help us fix incomplete data. You can correct the mosque\'s name, update its exact address, and fine-tune its location on the map.',
          ),
          // Step 4
          _StepCard(
            number: '4',
            title: 'Update Jamaat Timings',
            description: 'Add the 5 daily prayer timings and Jummah schedules so the entire neighborhood knows exactly when the congregation starts.',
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
        text(number)
      ]),
      h3(classes: 'mt-6 text-xl font-bold text-gray-900 mb-3', [text(title)]),
      p(classes: 'text-gray-600 leading-relaxed text-sm sm:text-base', [text(description)])
    ]);
  }
}
