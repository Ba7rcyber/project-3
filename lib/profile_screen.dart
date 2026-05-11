import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // ── Brand colours ──────────────────────────────────────────────
  static const _teal = Color(0xFF1D9E75);
  static const _tealLight = Color(0xFFE1F5EE);
  static const _tealDark = Color(0xFF0F6E56);

  static const _purple = Color(0xFF534AB7);
  static const _purpleLight = Color(0xFFEEEDFE);

  static const _amber = Color(0xFFBA7517);
  static const _amberLight = Color(0xFFFAEEDA);

  static const _coral = Color(0xFF993C1D);
  static const _coralLight = Color(0xFFFAECE7);

  static const _blue = Color(0xFF185FA5);
  static const _blueLight = Color(0xFFE6F1FB);

  // ── Work thumbnails ────────────────────────────────────────────
  static const _gallery = [
    _GalleryItem(bg: Color(0xFF9FE1CB), label: '🌿'),
    _GalleryItem(bg: Color(0xFFAFA9EC), label: '✦'),
    _GalleryItem(bg: Color(0xFFFAC775), label: '◎'),
    _GalleryItem(bg: Color(0xFFF4C0D1), label: '❋'),
    _GalleryItem(bg: Color(0xFFB5D4F4), label: '⬡'),
    _GalleryItem(bg: Color(0xFFC0DD97), label: '△'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // ── Hero app-bar ───────────────────────────────────────
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            backgroundColor: _teal,
            surfaceTintColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              background: _HeroHeader(),
            ),
            // Minimal collapsed bar – just the name
            title: const Text(
              'Layla Hassan',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w500,
              ),
            ),
            titleTextStyle: const TextStyle(color: Colors.white),
          ),

          // ── Body ───────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Stats row
                  _StatsRow(),
                  const SizedBox(height: 14),

                  // About card
                  _SectionCard(
                    title: 'ABOUT',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Crafting intuitive digital experiences with a focus on '
                          'accessibility and visual storytelling. 5 years in fintech '
                          'and e-commerce.',
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.6,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: const [
                            _Tag('Figma', _tealLight, _tealDark),
                            _Tag('UX Research', _purpleLight, _purple),
                            _Tag('Motion', _amberLight, _amber),
                            _Tag('Branding', _coralLight, _coral),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Contact card
                  _SectionCard(
                    title: 'CONTACT',
                    child: Column(
                      children: const [
                        _ContactRow(
                          icon: Icons.mail_outline_rounded,
                          iconBg: _tealLight,
                          iconColor: _tealDark,
                          label: 'Email',
                          value: 'layla@studio.design',
                        ),
                        _Divider(),
                        _ContactRow(
                          icon: Icons.language_rounded,
                          iconBg: _blueLight,
                          iconColor: _blue,
                          label: 'Website',
                          value: 'laylahassan.design',
                        ),
                        _Divider(),
                        _ContactRow(
                          icon: Icons.palette_outlined,
                          iconBg: _purpleLight,
                          iconColor: _purple,
                          label: 'Portfolio',
                          value: 'dribbble.com/layladesigns',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Gallery card
                  _SectionCard(
                    title: 'RECENT WORK',
                    child: GridView.count(
                      crossAxisCount: 3,
                      crossAxisSpacing: 6,
                      mainAxisSpacing: 6,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: _gallery
                          .map((item) => _GalleryThumb(item: item))
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Hero header widget ───────────────────────────────────────────

class _HeroHeader extends StatelessWidget {
  static const _teal = ProfileScreen._teal;
  static const _tealLight = ProfileScreen._tealLight;
  static const _tealDark = ProfileScreen._tealDark;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Solid teal background
        Container(color: _teal),

        // Content centred in the upper portion
        Positioned.fill(
          bottom: 28,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 24),
              // Avatar circle
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: _tealLight,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withOpacity(0.4),
                    width: 3,
                  ),
                ),
                child: Center(
                  child: Text(
                    'LH',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      color: _tealDark,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Layla Hassan',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Product Designer · Cairo, EG',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white.withOpacity(0.75),
                ),
              ),
            ],
          ),
        ),

        // Wave clip at the bottom
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: ClipPath(
            clipper: _WaveClipper(),
            child: Container(
              height: 36,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}

class _WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, size.height * 0.5);
    path.cubicTo(
      size.width * 0.25, size.height,
      size.width * 0.75, 0,
      size.width, size.height * 0.6,
    );
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(_WaveClipper old) => false;
}

// ── Stats row ────────────────────────────────────────────────────

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(child: _StatCard(number: '142', label: 'Projects')),
        SizedBox(width: 8),
        Expanded(child: _StatCard(number: '8.3k', label: 'Followers')),
        SizedBox(width: 8),
        Expanded(child: _StatCard(number: '97%', label: 'Rating')),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String number;
  final String label;
  const _StatCard({required this.number, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(
            number,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF9CA3AF),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Section card ─────────────────────────────────────────────────

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;
  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.9,
              color: Color(0xFF9CA3AF),
            ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

// ── Skill tag ────────────────────────────────────────────────────

class _Tag extends StatelessWidget {
  final String text;
  final Color bg;
  final Color fg;
  const _Tag(this.text, this.bg, this.fg);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: fg,
        ),
      ),
    );
  }
}

// ── Contact row ──────────────────────────────────────────────────

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final String value;
  const _ContactRow({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 17, color: iconColor),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF9CA3AF),
                ),
              ),
              const SizedBox(height: 1),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF111827),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return const Divider(height: 1, thickness: 0.5, color: Color(0xFFE5E7EB));
  }
}

// ── Gallery ──────────────────────────────────────────────────────

class _GalleryItem {
  final Color bg;
  final String label;
  const _GalleryItem({required this.bg, required this.label});
}

class _GalleryThumb extends StatelessWidget {
  final _GalleryItem item;
  const _GalleryThumb({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: item.bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(
          item.label,
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
