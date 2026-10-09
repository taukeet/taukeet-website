# Website release

Use Dart from Flutter 3.47.1 and Jaspr CLI 0.23.5:

```sh
dart pub get
dart analyze --fatal-infos
npm ci
npm run build
dart pub global activate jaspr_cli 0.23.5
dart pub global run jaspr_cli:jaspr build
```

Publish the static `build/jaspr` output using the configured hosting service.
This repository change does not configure hosting or publish it. Ensure direct
requests to `/privacy`, `/terms` and `/delete-account` return their generated
pages over HTTPS; verify navigation and a narrow/mobile layout.

`/delete-account` supplies in-app deletion instructions and a prefilled support
email request without introducing web login. Before launch, verify that
`support@taukeet.org` can send and receive mail and rehearse the API's documented
fresh registered-email challenge and restricted UUID-confirmed operator deletion.
Deploy the API migration/deletion endpoint before the mobile deletion UI.

Account deletion removes private account/settings data, proposals/notes and
pending contributions. Accepted public mosque facts and timings remain anonymous;
local prayer preferences remain on the device. No retention period or monitoring
promise is made by the updated policy. Hosting, mailbox operations, and legal
review for the actual deployed service remain release prerequisites.
