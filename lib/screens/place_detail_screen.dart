import 'package:flutter/material.dart';
import '../models/place.dart';
import '../theme/app_theme.dart';

class PlaceDetailScreen extends StatelessWidget {
  final Place place;

  const PlaceDetailScreen({super.key, required this.place});

  Color get _color {
    switch (place.category) {
      case 'cuisine':
        return AppTheme.cuisineColor;
      case 'scenic':
        return AppTheme.scenicColor;
      case 'lifestyle':
        return AppTheme.lifestyleColor;
      default:
        return AppTheme.natureColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          // Header image with back button
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: _color,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    place.headerImage,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      color: _color.withValues(alpha: 0.3),
                      child: Icon(Icons.image, color: _color, size: 60),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.5),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name + badges
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          place.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textDark,
                          ),
                        ),
                      ),
                      if (!place.isHalal) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.red.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'Non-Halal',
                            style: TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                                fontSize: 12),
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (place.type.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _color.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        place.type,
                        style: TextStyle(
                          color: _color,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  // Description
                  Text(
                    place.description,
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppTheme.textDark,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Info cards
                  _InfoGrid(place: place),
                  const SizedBox(height: 24),
                  // Where to Park
                  if (place.hasParkingInfo) ...[
                    _SectionHeader(
                      icon: Icons.local_parking,
                      title: 'Where to Park?',
                      color: _color,
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        place.parkingImage!,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => _ImageError(
                          color: _color,
                          label: 'Parking image unavailable',
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                  // Gallery
                  if (place.hasGallery) ...[
                    _SectionHeader(
                      icon: Icons.photo_library_outlined,
                      title: 'Gallery',
                      color: _color,
                    ),
                    const SizedBox(height: 12),
                    _GalleryGrid(images: place.galleryImages),
                    const SizedBox(height: 24),
                  ],
                  // How to Pose (scenic/nature)
                  if (place.hasPoseInfo) ...[
                    _SectionHeader(
                      icon: Icons.emoji_people_rounded,
                      title: 'How to Pose?',
                      color: _color,
                      subtitle: "Don't worry, we got you!",
                    ),
                    const SizedBox(height: 12),
                    _GalleryGrid(images: place.poseImages),
                    const SizedBox(height: 24),
                  ],
                  // How to Mix and Match (lifestyle)
                  if (place.hasMixInfo) ...[
                    _SectionHeader(
                      icon: Icons.style_outlined,
                      title: 'How to Mix and Match?',
                      color: _color,
                      subtitle: "Don't worry, we got you!",
                    ),
                    const SizedBox(height: 12),
                    _GalleryGrid(images: place.mixImages),
                    const SizedBox(height: 24),
                  ],
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Info Grid ──────────────────────────────────────────────
class _InfoGrid extends StatelessWidget {
  final Place place;
  const _InfoGrid({required this.place});

  @override
  Widget build(BuildContext context) {
    final items = <_InfoItem>[];
    if (place.address.isNotEmpty) {
      items.add(_InfoItem(
        icon: Icons.location_on_outlined,
        label: 'Location',
        value: place.address,
      ));
    }
    if (place.hours.isNotEmpty) {
      items.add(_InfoItem(
        icon: Icons.access_time,
        label: 'Hours',
        value: place.hours,
      ));
    }
    if (place.closedDay.isNotEmpty) {
      items.add(_InfoItem(
        icon: Icons.event_busy_outlined,
        label: 'Closed',
        value: place.closedDay,
      ));
    }
    if (place.contact.isNotEmpty && place.contact != '-') {
      items.add(_InfoItem(
        icon: Icons.phone_outlined,
        label: 'Contact',
        value: place.contact,
      ));
    }

    if (items.isEmpty) return const SizedBox.shrink();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: items
            .map(
              (item) => Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(item.icon,
                            size: 20, color: AppTheme.primary),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.label,
                                style: const TextStyle(
                                  color: AppTheme.textGrey,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.value,
                                style: const TextStyle(
                                  color: AppTheme.textDark,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (item != items.last)
                    const Divider(height: 1, indent: 48),
                ],
              ),
            )
            .toList(),
      ),
    );
  }
}

class _InfoItem {
  final IconData icon;
  final String label;
  final String value;
  const _InfoItem(
      {required this.icon, required this.label, required this.value});
}

// ── Section Header ──────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final String? subtitle;

  const _SectionHeader({
    required this.icon,
    required this.title,
    required this.color,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark,
              ),
            ),
            if (subtitle != null)
              Text(
                subtitle!,
                style: const TextStyle(
                  color: AppTheme.textGrey,
                  fontSize: 12,
                ),
              ),
          ],
        ),
      ],
    );
  }
}

// ── Gallery Grid ─────────────────────────────────────────────
class _GalleryGrid extends StatelessWidget {
  final List<String> images;
  const _GalleryGrid({required this.images});

  @override
  Widget build(BuildContext context) {
    if (images.length == 1) {
      return GestureDetector(
        onTap: () => _openFullscreen(context, 0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            images[0],
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                _ImageError(color: AppTheme.primary),
          ),
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: images.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1,
      ),
      itemBuilder: (ctx, i) => GestureDetector(
        onTap: () => _openFullscreen(context, i),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            images[i],
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                _ImageError(color: AppTheme.primary),
          ),
        ),
      ),
    );
  }

  void _openFullscreen(BuildContext context, int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _FullscreenGallery(images: images, initialIndex: index),
      ),
    );
  }
}

// ── Fullscreen Gallery ───────────────────────────────────────
class _FullscreenGallery extends StatefulWidget {
  final List<String> images;
  final int initialIndex;
  const _FullscreenGallery(
      {required this.images, required this.initialIndex});

  @override
  State<_FullscreenGallery> createState() => _FullscreenGalleryState();
}

class _FullscreenGalleryState extends State<_FullscreenGallery> {
  late final PageController _ctrl;
  late int _current;

  @override
  void initState() {
    super.initState();
    _current = widget.initialIndex;
    _ctrl = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text('${_current + 1} / ${widget.images.length}'),
      ),
      body: PageView.builder(
        controller: _ctrl,
        itemCount: widget.images.length,
        onPageChanged: (i) => setState(() => _current = i),
        itemBuilder: (ctx, i) => InteractiveViewer(
          child: Center(
            child: Image.asset(
              widget.images[i],
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => const Center(
                child: Icon(Icons.broken_image, color: Colors.white, size: 80),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Image Error ──────────────────────────────────────────────
class _ImageError extends StatelessWidget {
  final Color color;
  final String? label;
  const _ImageError({required this.color, this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      color: color.withValues(alpha: 0.1),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.image_not_supported, color: color, size: 40),
            if (label != null)
              Text(label!, style: TextStyle(color: color, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
