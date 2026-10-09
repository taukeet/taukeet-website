import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../components/header.dart';
import '../components/footer.dart';

class DeleteAccount extends StatelessComponent {
  const DeleteAccount({super.key});
  @override
  Component build(BuildContext context) => div(classes: 'min-h-screen bg-taukeet-light-bg flex flex-col font-sans', [
    const Header(),
    main_(classes: 'flex-grow max-w-4xl mx-auto px-4 py-16 space-y-6 text-gray-700', [
      h1(classes: 'text-4xl font-bold text-gray-900', [Component.text('Delete your Taukeet account')]),
      p([
        Component.text(
          'In the Taukeet app, open Settings, choose Delete account, read the confirmation and confirm deletion. If the request fails, your session stays available so you can retry.',
        ),
      ]),
      h2(classes: 'text-2xl font-bold', [Component.text('Request deletion without the app')]),
      p([
        Component.text(
          'Email support from the address registered with your account. Include your account email and say that you want permanent account deletion. Support will send a fresh verification challenge to the registered email before an operator deletes the account. An unverified email request alone cannot authorize deletion. Do not send passwords, access tokens or identity documents.',
        ),
      ]),
      a(
        href:
            'mailto:support@taukeet.org?subject=Taukeet%20account%20deletion%20request&body=Please%20delete%20my%20Taukeet%20account.%0ARegistered%20email%3A%20%0AI%20understand%20that%20accepted%20public%20mosque%20facts%20and%20timings%20remain%20without%20my%20contributor%20identity.',
        classes: 'text-taukeet-primary underline',
        [Component.text('Request account deletion: support@taukeet.org')],
      ),
      h2(classes: 'text-2xl font-bold', [Component.text('What is deleted and what remains')]),
      p([
        Component.text(
          'Deletion removes your account profile and sign-in identifiers, synced prayer settings, proposal records and pending mosque contributions. Accepted public mosque facts and timings remain without your contributor identity. Free-text proposal notes are deleted. Existing access tokens can no longer access protected account features.',
        ),
      ]),
      p([
        Component.text(
          'Local prayer preferences remain on your device for offline use. Remove the app or reset its local settings to remove them. Account deletion is permanent; restoring an earlier database schema does not recover deleted personal data.',
        ),
      ]),
      a(href: '/privacy', classes: 'text-taukeet-primary underline', [Component.text('Privacy Policy')]),
    ]),
    const Footer(),
  ]);
}
