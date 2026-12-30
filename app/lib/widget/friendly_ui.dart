import 'package:flutter/material.dart';

const friendlyTeal = Color(0xFF00897B);
const _ink = Color(0xFF0B2538);

class FriendlyHeader extends StatelessWidget {
  final String subtitle;
  final IconData icon;
  const FriendlyHeader({required this.subtitle, required this.icon});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _Wave(),
      child: Container(
        padding: EdgeInsets.fromLTRB(20, MediaQuery.paddingOf(context).top + 40, 20, 44),
        decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF00796B), Color(0xFF26A69A)])),
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('LocalSend', style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold)),
              Text(subtitle, style: const TextStyle(color: Colors.white, fontSize: 15)),
            ]),
          ),
          Icon(icon, color: Colors.white, size: 56),
        ]),
      ),
    );
  }
}

class _Wave extends CustomClipper<Path> {
  @override
  Path getClip(Size s) => Path()
    ..lineTo(0, s.height - 20)
    ..quadraticBezierTo(s.width * 0.25, s.height + 8, s.width * 0.55, s.height - 16)
    ..quadraticBezierTo(s.width * 0.8, s.height - 36, s.width, s.height - 12)
    ..lineTo(s.width, 0)
    ..close();

  @override
  bool shouldReclip(_Wave oldClipper) => false;
}

/// Rounded card with fixed light colors, readable in light and dark mode.
class FriendlyCard extends StatelessWidget {
  final Color color;
  final Color accent;
  final IconData icon;
  final String title;
  final String subtitle;
  final bool vertical;
  final VoidCallback? onTap;

  const FriendlyCard({required this.color, required this.accent, required this.icon, required this.title, required this.subtitle, this.vertical = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    final texts = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: vertical ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: _ink, fontSize: 18, fontWeight: FontWeight.bold)),
        Text(subtitle, maxLines: 2, textAlign: vertical ? TextAlign.center : TextAlign.start, style: const TextStyle(color: _ink, fontSize: 13)),
      ],
    );
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: vertical
              ? Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, size: 42, color: accent), const SizedBox(height: 6), texts])
              : Row(children: [Icon(icon, size: 40, color: accent), const SizedBox(width: 16), Expanded(child: texts)]),
        ),
      ),
    );
  }
}
