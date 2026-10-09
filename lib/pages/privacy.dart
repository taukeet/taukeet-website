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
            h1(classes: 'text-4xl font-extrabold text-gray-900 mb-4 tracking-tight', [Component.text('Privacy Policy')]),
            p(classes: 'text-gray-500 mb-10 text-sm', [Component.text('Last Updated: October 9, 2026')]),

            div(classes: 'prose prose-lg text-gray-700 max-w-none space-y-8', [
              _section(
                title: '1. Introduction',
                content: [
                  p([
                    Component.text(
                      'Welcome to Taukeet. We respect your privacy and are committed to protecting your personal data. This Privacy Policy outlines how we collect, use, and safeguard your information when you use the Taukeet mobile application, website, and related services (collectively, the "Service"). By using the Service, you agree to the collection and use of information in accordance with this policy.',
                    ),
                  ]),
                ],
              ),
              _section(
                title: '2. Information We Collect',
                content: [
                  p([
                    Component.text(
                      'We collect several different types of information to provide and improve our Service to you:',
                    ),
                  ]),
                  ul(classes: 'list-disc pl-5 space-y-2', [
                    li([
                      b([Component.text('Personal Information: ')]),
                      Component.text(
                        'When you sign in with Google, the API stores your Google account subject identifier, verified email address, display name, profile picture URL and account/login timestamps. Signed-in users can sync prayer calculation preferences and contribute mosque information.',
                      ),
                    ]),
                    li([
                      b([Component.text('Location Data: ')]),
                      Component.text(
                        'With foreground permission, the app uses location to calculate local prayer times and find nearby mosques. Coordinates are sent to the API for nearby mosque searches and included when you submit a mosque location. Reverse geocoding uses the device platform service. You can deny permission or change it in device settings.',
                      ),
                    ]),
                    li([
                      b([Component.text('Device Sensor Data: ')]),
                      Component.text(
                        'We access your device\'s compass (magnetometer) exclusively for calculating the Qibla direction.',
                      ),
                    ]),
                    li([
                      b([Component.text('Usage Data: ')]),
                      Component.text(
                        'Network requests expose your IP address to hosting providers. The API uses client IP addresses for request limits and logs request identifiers, methods, paths and response status.',
                      ),
                    ]),
                  ]),
                ],
              ),
              _section(
                title: '3. How We Use Your Information',
                content: [
                  p([Component.text('Taukeet uses the collected data for various strictly functional purposes:')]),
                  ul(classes: 'list-disc pl-5 space-y-2', [
                    li([
                      b([Component.text('Location-Based Features: ')]),
                      Component.text(
                        'To display nearby mosques, accurately calculate local prayer times, and provide Qibla direction.',
                      ),
                    ]),
                    li([
                      b([Component.text('Location Contributions: ')]),
                      Component.text(
                        'The app can use foreground location for mosque features. Public mosque coordinates submitted by contributors become part of the mosque dataset.',
                      ),
                    ]),
                    li([
                      b([Component.text('Account Management: ')]),
                      Component.text(
                        'To manage your registration, prevent spam, and attribute your contributions to the database.',
                      ),
                    ]),
                    li([
                      b([Component.text('Service Maintenance: ')]),
                      Component.text(
                        'To operate the API, authenticate requests and apply request limits. API access logs record request identifiers, method, path and response status.',
                      ),
                    ]),
                  ]),
                ],
              ),
              _section(
                title: '4. Public User-Generated Content',
                content: [
                  p([
                    Component.text(
                      'Taukeet is a community-driven database. Any information you voluntarily submit regarding mosques—such as adding a new mosque, proposing edits to an address or phone number, or verifying Jamaat timings—is intended to be public, open data. Please do not submit personal information in fields meant for public mosque details.',
                    ),
                  ]),
                ],
              ),
              _section(
                title: '5. Data Sharing and Disclosure',
                content: [
                  p([
                    Component.text('We are committed to building an independent alternative to commercial maps. '),
                    b([Component.text('We do not sell your personal data.')]),
                    Component.text(' We may share your information only in the following situations:'),
                  ]),
                  ul(classes: 'list-disc pl-5 space-y-2', [
                    li([
                      b([Component.text('With Service Providers: ')]),
                      Component.text(
                        'We may share your information with third-party vendors (such as cloud hosting or authentication providers) who perform services on our behalf.',
                      ),
                    ]),
                    li([
                      b([Component.text('For Legal Reasons: ')]),
                      Component.text(
                        'We may disclose your information if required to do so by law or in response to valid requests by public authorities (e.g., a court or a government agency).',
                      ),
                    ]),
                    li([
                      b([Component.text('Open Source Database: ')]),
                      Component.text(
                        'The non-personal mosque data you contribute will be publicly accessible as part of our open dataset.',
                      ),
                    ]),
                  ]),
                ],
              ),
              _section(
                title: '6. Data Retention and Deletion',
                content: [
                  p([
                    Component.text(
                      'Delete your account in Settings or request deletion at taukeet.org/delete-account. Deletion removes the account profile and sign-in identifiers, synced settings, proposal records including free-text notes, and pending contributions. Accepted public mosque facts and timings remain without contributor identity. Local prayer preferences remain on your device for offline use. Support requests require a fresh verification challenge to the registered email before operator deletion. Deleted personal data cannot be recovered by rolling back a schema migration.',
                    ),
                  ]),
                ],
              ),
              _section(
                title: '7. Your Data Protection Rights (GDPR & CCPA)',
                content: [
                  p([Component.text('Depending on your location, you may have certain data protection rights, including:')]),
                  ul(classes: 'list-disc pl-5 space-y-2', [
                    li([Component.text('The right to access, update, or delete the information we have on you.')]),
                    li([Component.text('The right of rectification if your information is inaccurate or incomplete.')]),
                    li([Component.text('The right to object to our processing of your Personal Data.')]),
                    li([Component.text('The right to request that we restrict the processing of your personal information.')]),
                    li([Component.text('The right to data portability.')]),
                  ]),
                  p([Component.text('To exercise any of these rights, please contact us.')]),
                ],
              ),
              _section(
                title: '8. Children\'s Privacy',
                content: [
                  p([
                    Component.text(
                      'Our Service does not address anyone under the age of 13. We do not knowingly collect personally identifiable information from anyone under the age of 13. If you are a parent or guardian and you are aware that your child has provided us with Personal Data, please contact us so we can take steps to remove that information from our servers.',
                    ),
                  ]),
                ],
              ),
              _section(
                title: '9. Changes to This Privacy Policy',
                content: [
                  p([
                    Component.text(
                      'We may update our Privacy Policy from time to time. We will notify you of any changes by posting the new Privacy Policy on this page and updating the "Last Updated" date at the top of this Privacy Policy. You are advised to review this Privacy Policy periodically for any changes.',
                    ),
                  ]),
                ],
              ),
              _section(
                title: '10. Contact Us',
                content: [
                  p([
                    Component.text(
                      'If you have any questions about this Privacy Policy, your data rights, or our practices, please contact us at ',
                    ),
                  ]),
                  a(href: 'mailto:support@taukeet.org', classes: 'text-taukeet-primary hover:underline', [
                    Component.text('support@taukeet.org'),
                  ]),
                  Component.text('.'),
                ],
              ),
            ]),
          ]),
        ]),
      ]),
      const Footer(),
    ]);
  }

  Component _section({required String title, required List<Component> content}) {
    return div(classes: 'mb-8', [
      h2(classes: 'text-2xl font-bold text-gray-900 mb-4', [Component.text(title)]),
      div(classes: 'leading-relaxed space-y-4', content),
    ]);
  }
}
