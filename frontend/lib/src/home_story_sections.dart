import 'package:flutter/material.dart';
import 'public_shell.dart';

class HomeStorySections extends StatelessWidget {
  const HomeStorySections({super.key, this.storyKey, this.practiceKey});
  final Key? storyKey, practiceKey;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      _Section(
        eyebrow: 'NINJA SOCIETY PRODUCT',
        title: 'Cybersecurity learning\nfor colleges.',
        intro:
            'CYBER LMS is a college-focused learning platform in development. Its goal is to help colleges organize cybersecurity learning, course delivery and learner progress.',
        child: _Columns(
          children: const [
            _Pillar(
              number: '01',
              accent: Color(0xFF235B79),
              title: 'Organized learning',
              icon: Icons.auto_stories_outlined,
              text:
                  'The current application includes general course, lesson and learning-progress foundations. College-specific academic structures are planned.',
            ),
            _Pillar(
              number: '02',
              accent: Color(0xFF24705D),
              title: 'Practical cybersecurity',
              icon: Icons.security_outlined,
              text:
                  'Cybersecurity-specific courses, labs and practice environments are planned. They are not described as completed capabilities.',
            ),
            _Pillar(
              number: '03',
              accent: Color(0xFF88600D),
              title: 'College operations',
              icon: Icons.account_tree_outlined,
              text:
                  'The target model supports multiple college tenants and campus scope. College-only tenancy and campus isolation require further implementation.',
            ),
          ],
        ),
      ),
      _Section(
        key: storyKey,
        color: Colors.white,
        eyebrow: 'PRODUCT DIRECTION',
        title: 'A focused platform\nfor college learning.',
        intro:
            'Ninja Society is developing CYBER LMS as a multi-college SaaS product. Each college is intended to have its own tenant context and campus structure, enforced by the server.',
        child: _Columns(
          children: const [
            _StoryStep(
              year: 'CURRENT FOUNDATION',
              title: 'Review the platform core',
              text:
                  'The codebase contains authentication, organizational, learning, reporting and administration modules. Their scope and security need validation for college use.',
            ),
            _StoryStep(
              year: 'PLANNED',
              title: 'Define college and campus scope',
              text:
                  'The College-only Organization model, campus assignments and centralized tenant authorization are planned engineering work.',
            ),
            _StoryStep(
              year: 'PLANNED',
              title: 'Build cybersecurity learning workflows',
              text:
                  'Cybersecurity-specific curriculum and practical learning workflows will require approved domain models, APIs, interfaces and automated tests.',
            ),
          ],
        ),
      ),
      _Section(
        key: practiceKey,
        eyebrow: 'IMPLEMENTATION STATUS',
        title: 'Clear status for\nevery capability.',
        intro:
            'Existing generic learning foundations are documented separately from planned college and cybersecurity capabilities. A roadmap item does not mean that implementation is complete.',
        child: _Columns(
          children: const [
            _Pillar(
              number: 'EXISTS',
              accent: Color(0xFF235B79),
              title: 'General learning foundations',
              icon: Icons.menu_book_outlined,
              text:
                  'Current source includes users, classes, courses, lessons, attendance, assessments and reporting foundations.',
            ),
            _Pillar(
              number: 'PLANNED',
              accent: Color(0xFF24705D),
              title: 'College domain model',
              icon: Icons.school_outlined,
              text:
                  'College programs, terms, course offerings, lecturer assignments and campus-scoped access need product and technical design.',
            ),
            _Pillar(
              number: 'PLANNED',
              accent: Color(0xFF88600D),
              title: 'Cybersecurity practice',
              icon: Icons.shield_outlined,
              text:
                  'Purpose-built cybersecurity content, practical labs and practice environments are future work.',
            ),
          ],
        ),
      ),
    ],
  );
}

class HomeTeamSection extends StatelessWidget {
  const HomeTeamSection({super.key});

  @override
  Widget build(BuildContext context) => _Section(
    color: Colors.white,
    eyebrow: 'ORGANIZATION',
    title: 'Ninja Society',
    intro:
        'Ninja Society is the organization behind CYBER LMS. Contact the project maintainers through the official GitHub repository.',
    child: Align(
      alignment: Alignment.centerLeft,
      child: OutlinedButton.icon(
        icon: const Icon(Icons.open_in_new),
        label: const Text('Open the official GitHub repository'),
        onPressed: openCyberLmsRepository,
      ),
    ),
  );
}

class HomeSchoolSection extends StatelessWidget {
  const HomeSchoolSection({super.key, required this.onNavigate});
  final PublicNavigate onNavigate;
  @override
  Widget build(BuildContext context) => _Section(
    color: const Color(0xFFEAF0F5),
    eyebrow: 'FOR COLLEGES',
    title: 'A college-first\nlearning platform.',
    intro:
        'CYBER LMS is designed for colleges that need a shared platform for cybersecurity learning. College and campus workflows remain planned work.',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Columns(
          children: [
            _Pillar(
              number: 'PLAN',
              accent: Color(0xFF235B79),
              title: 'Define academic structure',
              icon: Icons.route_outlined,
              text:
                  'Programs, terms, course offerings and lecturer assignments are planned college-domain models.',
            ),
            _Pillar(
              number: 'LEARN',
              accent: Color(0xFF24705D),
              title: 'Develop practical learning',
              icon: Icons.science_outlined,
              text:
                  'Cybersecurity lessons and lab workflows are planned and require implementation and validation.',
            ),
            _Pillar(
              number: 'GOVERN',
              accent: Color(0xFF88600D),
              title: 'Enforce tenant scope',
              icon: Icons.admin_panel_settings_outlined,
              text:
                  'Server-side college and campus authorization is a prerequisite for production college data.',
            ),
          ],
        ),
        const SizedBox(height: 28),
        OutlinedButton.icon(
          onPressed: () => openCyberLmsRepository(),
          icon: const Icon(Icons.open_in_new),
          label: const Text('View the project on GitHub'),
        ),
      ],
    ),
  );
}

class HomePartnershipSection extends StatelessWidget {
  const HomePartnershipSection({
    super.key,
    required this.onNavigate,
    this.faqKey,
  });
  final PublicNavigate onNavigate;
  final Key? faqKey;
  @override
  Widget build(BuildContext context) => _Section(
    key: faqKey,
    color: Colors.white,
    eyebrow: 'PROJECT INFORMATION',
    maxWidth: 1160,
    title: 'What is CYBER LMS?',
    intro:
        'CYBER LMS is a Ninja Society product in development for college cybersecurity learning.',
    child: Column(
      children: [
        for (final item in const [
          (
            'What is available today?',
            'The current source includes general authentication, administration, learning and reporting foundations. See the README for the documented status and limitations.',
          ),
          (
            'Are cybersecurity labs implemented?',
            'No completed cybersecurity lab workflow is verified in the current codebase. Cybersecurity-specific courses, labs and practice environments are planned.',
          ),
          (
            'How will colleges be isolated?',
            'The target architecture uses College as the only Organization type, with campus scope under each tenant. The schema and server enforcement still require implementation and testing.',
          ),
          (
            'How can I contact the project maintainers?',
            'Use the official CYBER LMS GitHub repository to contact the project maintainers.',
          ),
        ])
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 0,
            color: Colors.white,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Color(0xFFDED5C5)),
            ),
            child: ExpansionTile(
              key: PageStorageKey(item.$1),
              tilePadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              iconColor: publicGold,
              collapsedIconColor: publicInk,
              backgroundColor: const Color(0xFFF5F8FA),
              shape: const Border(),
              collapsedShape: const Border(),
              title: Text(
                item.$1,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  height: 1.4,
                ),
              ),
              childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    item.$2,
                    style: const TextStyle(
                      height: 1.7,
                      color: publicMuted,
                      fontSize: 17,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 24),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: publicInk,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Follow CYBER LMS development',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Review current project documentation and contact maintainers through the official repository.',
                style: TextStyle(
                  color: Color(0xFFD8E2EC),
                  fontSize: 16,
                  height: 1.7,
                ),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                key: const ValueKey('home-contact-next-step'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFF0D899),
                  foregroundColor: publicInk,
                ),
                onPressed: () => openCyberLmsRepository(),
                icon: const Icon(Icons.open_in_new),
                label: const Text('Open the official repository'),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _Section extends StatelessWidget {
  const _Section({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.child,
    this.intro,
    this.color = publicCream,
    this.maxWidth = 1480,
  });
  final String eyebrow, title;
  final String? intro;
  final Widget child;
  final Color color;
  final double maxWidth;
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    color: color,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 56),
    child: Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              eyebrow,
              style: const TextStyle(
                color: publicGold,
                fontSize: 13,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 14),
            Semantics(
              header: true,
              child: Text(
                title,
                style: TextStyle(
                  fontFamily: 'NotoSerifDisplay',
                  fontSize: MediaQuery.sizeOf(context).width >= 1000 ? 42 : 32,
                  height: 1.25,
                  fontWeight: FontWeight.w700,
                  color: publicInk,
                ),
              ),
            ),
            if (intro != null) ...[
              const SizedBox(height: 18),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final (index, paragraph)
                        in intro!.split('\n\n').indexed) ...[
                      if (index > 0) const SizedBox(height: 14),
                      Text(
                        paragraph,
                        style: const TextStyle(
                          color: publicMuted,
                          fontSize: 18,
                          height: 1.75,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
            const SizedBox(height: 32),
            Theme(
              data: Theme.of(context).copyWith(
                filledButtonTheme: FilledButtonThemeData(
                  style:
                      Theme.of(
                        context,
                      ).filledButtonTheme.style?.merge(_sectionActionStyle) ??
                      _sectionActionStyle,
                ),
                outlinedButtonTheme: OutlinedButtonThemeData(
                  style:
                      Theme.of(
                        context,
                      ).outlinedButtonTheme.style?.merge(_sectionActionStyle) ??
                      _sectionActionStyle,
                ),
                textButtonTheme: TextButtonThemeData(
                  style:
                      Theme.of(
                        context,
                      ).textButtonTheme.style?.merge(_sectionActionStyle) ??
                      _sectionActionStyle,
                ),
              ),
              child: child,
            ),
          ],
        ),
      ),
    ),
  );
}

const _sectionActionStyle = ButtonStyle(
  minimumSize: WidgetStatePropertyAll(Size(0, 56)),
  padding: WidgetStatePropertyAll(
    EdgeInsets.symmetric(horizontal: 20, vertical: 14),
  ),
  textStyle: WidgetStatePropertyAll(
    TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
  ),
  iconSize: WidgetStatePropertyAll(26),
);

class _Columns extends StatelessWidget {
  const _Columns({required this.children});
  final List<Widget> children;
  static const double spacing = 32;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, size) {
      final largeText = MediaQuery.textScalerOf(context).scale(16) >= 25;
      if (children.every((child) => child is _Pillar)) {
        final columns = largeText || size.maxWidth < 640
            ? 1
            : size.maxWidth < 1050
            ? 2
            : 3;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var start = 0; start < children.length; start += columns) ...[
              if (start > 0) SizedBox(height: spacing),
              if (columns == 1)
                children[start]
              else
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (
                        var i = start;
                        i < start + columns && i < children.length;
                        i++
                      ) ...[
                        if (i > start) SizedBox(width: spacing),
                        Expanded(child: children[i]),
                      ],
                    ],
                  ),
                ),
            ],
          ],
        );
      }
      final wide = size.maxWidth >= 800 && !largeText;
      return wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < children.length; i++) ...[
                  if (i > 0) SizedBox(width: spacing),
                  Expanded(child: children[i]),
                ],
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < children.length; i++) ...[
                  if (i > 0) SizedBox(height: spacing),
                  children[i],
                ],
              ],
            );
    },
  );
}

class _Pillar extends StatelessWidget {
  const _Pillar({
    required this.number,
    required this.title,
    required this.text,
    required this.icon,
    required this.accent,
  });
  final String number, title, text;
  final IconData icon;
  final Color accent;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color.lerp(Colors.white, accent, 0.10)!, Colors.white],
      ),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Color.lerp(Colors.white, accent, 0.25)!),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: accent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: Colors.white, size: 36),
        ),
        const SizedBox(height: 20),
        Text(
          number,
          style: TextStyle(
            color: accent,
            fontSize: 13,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        Semantics(
          header: true,
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: publicInk,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          text,
          style: const TextStyle(color: publicMuted, height: 1.7, fontSize: 17),
        ),
      ],
    ),
  );
}

class _StoryStep extends StatelessWidget {
  const _StoryStep({
    required this.year,
    required this.title,
    required this.text,
  });
  final String year, title, text;
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    margin: const EdgeInsets.only(bottom: 16),
    padding: EdgeInsets.all(MediaQuery.sizeOf(context).width < 600 ? 18 : 24),
    decoration: const BoxDecoration(
      color: Color(0xFFFAF8F3),
      borderRadius: BorderRadius.all(Radius.circular(16)),
      border: Border.fromBorderSide(BorderSide(color: Color(0xFFE5DDCF))),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: const BoxDecoration(
            color: Color(0xFFF2E8D2),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          child: Text(
            year,
            style: const TextStyle(
              color: Color(0xFF805A14),
              fontSize: 13,
              height: 1.4,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Semantics(
          header: true,
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              height: 1.35,
              color: publicInk,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          text,
          style: const TextStyle(height: 1.7, color: publicMuted, fontSize: 17),
        ),
      ],
    ),
  );
}
