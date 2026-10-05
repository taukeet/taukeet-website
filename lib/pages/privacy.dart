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
                content: 'Welcome to Taukeet. We respect your privacy and are committed to protecting your personal data. This privacy policy will inform you about how we look after your data when you use the Taukeet mobile application and website, and tell you about your privacy rights. Taukeet is designed to be a transparent, community-driven database for mosques and Jamaat timings.'
              ),
              _section(
                title: '2. Location Data & Geofencing (Critical)',
                content: 'Taukeet relies heavily on Location Services (GPS) to function properly. We request location access to:\n\n'
                '• Show you mosques in your immediate vicinity.\n'
                '• Calculate highly accurate local prayer times based on your coordinates.\n'
                '• Calculate the Qibla direction.\n'
                '• **Geofencing Verification:** To ensure the integrity of our crowdsourced database, we use your location to verify you are physically present (within 100 meters) at a mosque before you can submit or verify Jamaat timings. This precise location data is verified locally or during the submission request and is not continuously tracked or sold to third parties.'
              ),
              _section(
                title: '3. Device Sensors (Compass)',
                content: 'The app uses your device\'s magnetometer/compass to provide the Qibla direction. This sensor data is processed entirely locally on your device and is never transmitted to our servers.'
              ),
              _section(
                title: '4. Account Information',
                content: 'While browsing the app is completely free and open, contributing to the database (adding a mosque, proposing an edit, verifying timings) requires an account. When you register, we collect basic information such as your email address and name. This is strictly to prevent spam and maintain a trustworthy community.'
              ),
              _section(
                title: '5. User-Generated Content & Open Data',
                content: 'The core mission of Taukeet is to build an independent mosque database. Any mosque details, timings, or proposals you submit to the platform are intended to be public information for the benefit of the community. Do not submit personal information in fields meant for mosque details.'
              ),
              _section(
                title: '6. Data Sharing',
                content: 'We do not sell your personal data. We are building this platform as an independent alternative to commercial maps that monetize user data. Your account information is kept secure. Mosque data (which you help crowdsource) is made available to the public.'
              ),
              _section(
                title: '7. Contact Us',
                content: 'If you have any questions about this privacy policy or our privacy practices, please contact us.'
              ),
            ])
          ])
        ])
      ]),
      const Footer(),
    ]);
  }

  Component _section({required String title, required String content}) {
    return div(classes: 'mb-8', [
      h2(classes: 'text-2xl font-bold text-gray-900 mb-4', [text(title)]),
      p(classes: 'leading-relaxed whitespace-pre-wrap', [text(content)]),
    ]);
  }
}
