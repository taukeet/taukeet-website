import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../components/header.dart';
import '../components/footer.dart';

class Privacy extends StatelessComponent {
  const Privacy({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'min-h-screen bg-taukeet-light-bg flex flex-col font-sans', [
      const Header(),
      div(classes: 'flex-grow py-16', [
        div(classes: 'max-w-4xl mx-auto px-4 sm:px-6 lg:px-8', [
          div(classes: 'bg-white rounded-3xl shadow-sm border border-gray-100 p-8 sm:p-12', [
            h1(classes: 'text-4xl font-extrabold text-gray-900 mb-4 tracking-tight', [text('Privacy Policy')]),
            p(classes: 'text-gray-500 mb-10 text-sm', [text('Last Updated: October 5, 2026')]),

            div(classes: 'prose prose-lg text-gray-700 max-w-none space-y-8', [
              _section(
                title: '1. Introduction',
                content: [
                  p([text('Welcome to Taukeet. We respect your privacy and are committed to protecting your personal data. This Privacy Policy outlines how we collect, use, and safeguard your information when you use the Taukeet mobile application, website, and related services (collectively, the "Service"). By using the Service, you agree to the collection and use of information in accordance with this policy.')])
                ]
              ),
              _section(
                title: '2. Information We Collect',
                content: [
                  p([text('We collect several different types of information to provide and improve our Service to you:')]),
                  ul(classes: 'list-disc pl-5 space-y-2', [
                    li([b([text('Personal Information: ')]), text('When you create an account to contribute data, we may ask you to provide certain personally identifiable information, including but not limited to your Email address, First name, and Last name.')]),
                    li([b([text('Location Data: ')]), text('We request and collect precise location data (GPS coordinates) from your device to provide core functionality. You can enable or disable location services at any time via your device settings.')]),
                    li([b([text('Device Sensor Data: ')]), text('We access your device\'s compass (magnetometer) exclusively for calculating the Qibla direction.')]),
                    li([b([text('Usage Data: ')]), text('We may automatically collect information on how the Service is accessed and used, such as your device\'s Internet Protocol address (e.g., IP address), browser type, device identifiers, and diagnostic data.')]),
                  ])
                ]
              ),
              _section(
                title: '3. How We Use Your Information',
                content: [
                  p([text('Taukeet uses the collected data for various strictly functional purposes:')]),
                  ul(classes: 'list-disc pl-5 space-y-2', [
                    li([b([text('Location-Based Features: ')]), text('To display nearby mosques, accurately calculate local prayer times, and provide Qibla direction.')]),
                    li([b([text('Geofencing & Data Integrity: ')]), text('To maintain the high quality of our crowdsourced database, we use your precise GPS location to verify that you are physically present (within 100 meters) at a mosque before allowing you to verify Jamaat timings.')]),
                    li([b([text('Account Management: ')]), text('To manage your registration, prevent spam, and attribute your contributions to the database.')]),
                    li([b([text('Service Maintenance: ')]), text('To provide, maintain, and monitor the usage of our Service, and to detect, prevent, and address technical issues.')]),
                  ])
                ]
              ),
              _section(
                title: '4. Public User-Generated Content',
                content: [
                  p([text('Taukeet is a community-driven database. Any information you voluntarily submit regarding mosques—such as adding a new mosque, proposing edits to an address or phone number, or verifying Jamaat timings—is intended to be public, open data. Please do not submit personal information in fields meant for public mosque details.')])
                ]
              ),
              _section(
                title: '5. Data Sharing and Disclosure',
                content: [
                  p([text('We are committed to building an independent alternative to commercial maps. '), b([text('We do not sell your personal data.')]), text(' We may share your information only in the following situations:')]),
                  ul(classes: 'list-disc pl-5 space-y-2', [
                    li([b([text('With Service Providers: ')]), text('We may share your information with third-party vendors (such as cloud hosting or authentication providers) who perform services on our behalf.')]),
                    li([b([text('For Legal Reasons: ')]), text('We may disclose your information if required to do so by law or in response to valid requests by public authorities (e.g., a court or a government agency).')]),
                    li([b([text('Open Source Database: ')]), text('The non-personal mosque data you contribute will be publicly accessible as part of our open dataset.')]),
                  ])
                ]
              ),
              _section(
                title: '6. Data Retention and Deletion',
                content: [
                  p([text('We will retain your Personal Information only for as long as is necessary for the purposes set out in this Privacy Policy. You have the right to request the deletion of your account and personal data at any time. Upon your request, we will delete or anonymize your personal data, except where we are required to retain it to comply with our legal obligations.')])
                ]
              ),
              _section(
                title: '7. Your Data Protection Rights (GDPR & CCPA)',
                content: [
                  p([text('Depending on your location, you may have certain data protection rights, including:')]),
                  ul(classes: 'list-disc pl-5 space-y-2', [
                    li([text('The right to access, update, or delete the information we have on you.')]),
                    li([text('The right of rectification if your information is inaccurate or incomplete.')]),
                    li([text('The right to object to our processing of your Personal Data.')]),
                    li([text('The right to request that we restrict the processing of your personal information.')]),
                    li([text('The right to data portability.')]),
                  ]),
                  p([text('To exercise any of these rights, please contact us.')])
                ]
              ),
              _section(
                title: '8. Children\'s Privacy',
                content: [
                  p([text('Our Service does not address anyone under the age of 13. We do not knowingly collect personally identifiable information from anyone under the age of 13. If you are a parent or guardian and you are aware that your child has provided us with Personal Data, please contact us so we can take steps to remove that information from our servers.')])
                ]
              ),
              _section(
                title: '9. Changes to This Privacy Policy',
                content: [
                  p([text('We may update our Privacy Policy from time to time. We will notify you of any changes by posting the new Privacy Policy on this page and updating the "Last Updated" date at the top of this Privacy Policy. You are advised to review this Privacy Policy periodically for any changes.')])
                ]
              ),
              _section(
                title: '10. Contact Us',
                content: [
                  p([text('If you have any questions about this Privacy Policy, your data rights, or our practices, please contact us at ')]),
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
