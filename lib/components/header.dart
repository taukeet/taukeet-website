import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class Header extends StatelessComponent {
  const Header({super.key});

  @override
  Component build(BuildContext context) {
    return header(classes: 'bg-taukeet-light-surface border-b border-gray-200 sticky top-0 z-50', [
      // Hidden checkbox that controls the mobile menu state
      input(type: InputType.checkbox, id: 'mobile-menu-toggle', classes: 'hidden peer'),
      
      div(classes: 'max-w-7xl mx-auto px-4 sm:px-6 lg:px-8', [
        div(classes: 'flex justify-between h-20 items-center', [
          // Logo Area
          div(classes: 'flex-shrink-0 flex items-center gap-3', [
            a(href: '/', classes: 'flex items-center gap-3 hover:opacity-90 transition', [
              img(src: '/images/logo.png', classes: 'h-8 w-8 sm:h-10 sm:w-10 object-contain', alt: 'Taukeet Logo'),
              h1(classes: 'text-lg sm:text-2xl font-bold text-taukeet-primary tracking-tight', [Component.text('Taukeet')])
            ])
          ]),
          
          // Desktop Navigation (hidden on mobile)
          div(classes: 'hidden sm:flex items-center space-x-6', [
            a(href: '/#mission', classes: 'text-gray-600 hover:text-taukeet-primary font-medium transition-colors', [Component.text('Our Mission')]),
            // TODO: Uncomment when app is published
            // a(href: '#', classes: 'bg-taukeet-primary text-white px-6 py-2.5 rounded-lg font-medium hover:opacity-90 transition-opacity shadow-sm', [Component.text('Get the App')]),
          ]),
          
          // Hamburger Icon (Mobile only)
          label(
            htmlFor: 'mobile-menu-toggle', 
            classes: 'sm:hidden cursor-pointer p-2 flex flex-col space-y-1.5', 
            [
              span(classes: 'block w-6 h-0.5 bg-gray-600 rounded', []),
              span(classes: 'block w-6 h-0.5 bg-gray-600 rounded', []),
              span(classes: 'block w-6 h-0.5 bg-gray-600 rounded', []),
            ]
          ),
        ])
      ]),
      
      // Mobile Menu Dropdown (controlled by the peer checkbox above)
      // Uses Tailwind's 'peer-checked' to show/hide without JavaScript
      div(
        classes: 'hidden peer-checked:block sm:hidden bg-taukeet-light-surface border-t border-gray-100 absolute w-full left-0 shadow-lg', 
        [
          div(classes: 'px-4 pt-2 pb-4 space-y-2', [
            a(href: '/#mission', classes: 'block px-3 py-3 rounded-md text-base font-medium text-gray-700 hover:text-taukeet-primary hover:bg-taukeet-secondary', [Component.text('Our Mission')]),
            // TODO: Uncomment when app is published
            // a(href: '#', classes: 'block px-3 py-3 rounded-md text-base font-bold text-taukeet-primary hover:bg-taukeet-secondary', [Component.text('Get the App')]),
          ])
        ]
      )
    ]);
  }
}
