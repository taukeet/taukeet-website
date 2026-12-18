import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/footer.dart';
import '../components/header.dart';

class DataSources extends StatelessComponent {
  const DataSources({super.key});

  @override
  Component build(BuildContext context) {
    return div(
      classes: 'min-h-screen bg-taukeet-light-bg flex flex-col font-sans',
      [
        const Header(),
        div(classes: 'flex-grow py-16', [
          div(classes: 'max-w-4xl mx-auto px-4 sm:px-6 lg:px-8', [
            div(
              classes: 'bg-white rounded-3xl shadow-sm border border-gray-100 p-8 sm:p-12',
              [
                h1(
                  classes: 'text-4xl font-extrabold text-gray-900 mb-4 tracking-tight',
                  [Component.text('Data Sources')],
                ),
                div(classes: 'prose prose-lg text-gray-700 max-w-none space-y-8', [
                  p([
                    Component.text(
                      'Mosque locations in Taukeet come from OpenStreetMap and Overture Maps Places, supplemented by community contributions.',
                    ),
                  ]),
                  section(classes: 'space-y-2', [
                    h2(classes: 'text-2xl font-bold text-gray-900', [
                      Component.text('OpenStreetMap'),
                    ]),
                    p([
                      Component.text(
                        '© OpenStreetMap contributors. Data is available under the Open Database License (ODbL) 1.0.',
                      ),
                    ]),
                    a(
                      href: 'https://www.openstreetmap.org/copyright',
                      classes: 'text-taukeet-primary underline',
                      [Component.text('OpenStreetMap copyright and licence')],
                    ),
                  ]),
                  section(classes: 'space-y-2', [
                    h2(classes: 'text-2xl font-bold text-gray-900', [
                      Component.text('Overture Maps Foundation Places'),
                    ]),
                    ul(classes: 'list-disc pl-5 space-y-2', [
                      li([
                        Component.text(
                          'Meta, Microsoft, PinMeTo, Krick, RenderSEO, DAC, and BrightQuery use CDLA Permissive 2.0.',
                        ),
                      ]),
                      li([Component.text('Foursquare uses Apache 2.0.')]),
                      li([Component.text('AllThePlaces uses CC0.')]),
                    ]),
                    ul(classes: 'space-y-2', [
                      li([
                        a(
                          href: 'https://docs.overturemaps.org/attribution/#places',
                          classes: 'text-taukeet-primary underline',
                          [Component.text('Overture Maps Places attribution')],
                        ),
                      ]),
                      li([
                        a(
                          href: 'https://opensource.foursquare.com/places-notice-txt/',
                          classes: 'text-taukeet-primary underline',
                          [Component.text('Foursquare copyright and source notice')],
                        ),
                      ]),
                    ]),
                  ]),
                ]),
              ],
            ),
          ]),
        ]),
        const Footer(),
      ],
    );
  }
}
