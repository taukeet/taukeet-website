import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../components/header.dart';
import '../components/footer.dart';

class Terms extends StatelessComponent {
  const Terms({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'min-h-screen bg-taukeet-light-bg flex flex-col font-sans', [
      const Header(),
      div(classes: 'flex-grow py-16', [
        div(classes: 'max-w-4xl mx-auto px-4 sm:px-6 lg:px-8', [
          div(classes: 'bg-white rounded-3xl shadow-sm border border-gray-100 p-8 sm:p-12', [
            h1(classes: 'text-4xl font-extrabold text-gray-900 mb-4 tracking-tight', [text('Terms & Conditions')]),
            p(classes: 'text-gray-500 mb-10 text-sm', [text('Last Updated: October 5, 2026')]),

            div(classes: 'prose prose-lg text-gray-700 max-w-none space-y-8', [
              _section(
                title: '1. Acceptance of Terms',
                content: [
                  p([text('By accessing or using the Taukeet mobile application, website, and related services (collectively, the "Service"), you agree to be bound by these Terms and Conditions. If you disagree with any part of the terms, then you may not access the Service.')])
                ]
              ),
              _section(
                title: '2. User Accounts & Responsibilities',
                content: [
                  p([text('When you create an account with us, you must provide information that is accurate, complete, and current at all times. Failure to do so constitutes a breach of the Terms, which may result in immediate termination of your account.')]),
                  ul(classes: 'list-disc pl-5 space-y-2', [
                    li([text('You are responsible for safeguarding the password that you use to access the Service.')]),
                    li([text('You agree not to use the Service for any unlawful purpose or in any way that interrupts, damages, or impairs the Service.')]),
                    li([text('You agree not to bypass or attempt to bypass the GPS geofencing verification mechanisms in place.')]),
                  ])
                ]
              ),
              _section(
                title: '3. User-Generated Content & Open Data',
                content: [
                  p([text('Our Service allows you to post, link, store, share, and otherwise make available certain information regarding mosques, locations, and timings ("Content"). You are responsible for the Content that you post to the Service, including its legality, reliability, and appropriateness.')]),
                  p([text('By submitting Content to Taukeet, you agree that:')]),
                  ul(classes: 'list-disc pl-5 space-y-2', [
                    li([text('The Content is accurate to the best of your knowledge.')]),
                    li([text('The Content does not contain offensive, malicious, or copyrighted material without permission.')]),
                    li([text('You grant Taukeet a perpetual, worldwide, royalty-free license to use, modify, publicly perform, publicly display, reproduce, and distribute such Content on and through the Service, and to share this data as part of an open-source dataset.')]),
                  ])
                ]
              ),
              _section(
                title: '4. Accuracy Disclaimer ("As-Is")',
                content: [
                  p([text('Taukeet provides tools for calculating prayer timings and Qibla direction based on your location and standard astronomical algorithms. However, these calculations are provided on an "AS-IS" and "AS-AVAILABLE" basis.')]),
                  p([text('While we strive for the highest degree of accuracy, we do not warrant that the Service will be completely error-free. You acknowledge that slight variances can occur in geographical calculations and you agree that Taukeet and its maintainers shall not be held liable for any inaccuracies in prayer timings, Qibla directions, or user-submitted Jamaat timings.')])
                ]
              ),
              _section(
                title: '5. Intellectual Property',
                content: [
                  p([text('The Service and its original content (excluding User-Generated Content), features, and functionality are and will remain the exclusive property of Taukeet and its licensors. Our source code may be available under an open-source license, which governs the use of that specific code.')])
                ]
              ),
              _section(
                title: '6. Termination & Right to Ban',
                content: [
                  p([text('We may terminate or suspend your account immediately, without prior notice or liability, for any reason whatsoever, including without limitation if you breach the Terms. This includes deliberately submitting false mosque data or attempting to spoof location data to bypass verification. Upon termination, your right to use the Service will immediately cease.')])
                ]
              ),
              _section(
                title: '7. Changes to Terms',
                content: [
                  p([text('We reserve the right, at our sole discretion, to modify or replace these Terms at any time. By continuing to access or use our Service after those revisions become effective, you agree to be bound by the revised terms.')])
                ]
              ),
              _section(
                title: '8. Contact Us',
                content: [
                  p([text('If you have any questions about these Terms, please contact us at ')]),
                  a(href: 'mailto:support@taukeet.org', classes: 'text-taukeet-primary hover:underline', [text('support@taukeet.org')]),
                  text('.'),
                ]
              ),
            ])
          ])
        ])
      ]),
      const Footer(),
    ]);
  }

  Component _section({required String title, required List<Component> content}) {
    return div(classes: 'mb-8', [
      h2(classes: 'text-2xl font-bold text-gray-900 mb-4', [text(title)]),
      div(classes: 'leading-relaxed space-y-4', content),
    ]);
  }
}
