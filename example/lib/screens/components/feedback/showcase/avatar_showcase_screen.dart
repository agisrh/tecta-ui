import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../../../utils/showcase_page_layout.dart';
import '../../../../utils/showcase_section.dart';

class AvatarShowcasePage extends StatelessWidget {
  const AvatarShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    const List<String> imageUrls = [
      'https://i.pravatar.cc/150?img=11',
      'https://i.pravatar.cc/150?img=12',
      'https://i.pravatar.cc/150?img=33',
      'https://i.pravatar.cc/150?img=47',
      'https://i.pravatar.cc/150?img=60',
    ];

    return Scaffold(
      appBar: MediaQuery.of(context).size.width >= 1024
          ? null
          : AppBar(
              title: Text(
                'Avatar',
                style: TcTypography.h4.copyWith(
                  color: isDark ? Colors.white : TcColors.grey800,
                ),
              ),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(1.0),
                child: Container(
                  color: theme.dividerColor,
                  height: 1.0,
                ),
              ),
            ),
      body: ShowcasePageLayout(
        sections: [
          ShowcaseSection(
            title: 'Avatar Types',
            note: 'TcAvatar supports three types of content representations: Image (Network/Asset), Icon symbols, and fallback Letters.',
            code: '''// Image Avatar
TcAvatar(image: NetworkImage('url'))

// Icon Avatar
TcAvatar(icon: Icon(Icons.person))

// Text / Letter Avatar
TcAvatar(text: 'JD')''',
            overview: Wrap(
              spacing: 16,
              runSpacing: 16,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                TcAvatar(image: NetworkImage(imageUrls[0])),
                const TcAvatar(icon: Icon(SolarLinearIcons.folder)),
                const TcAvatar(text: 'JD'),
                TcAvatar(
                  backgroundColor: TcColors.successMain.withValues(alpha: 0.2),
                  textColor: TcColors.successDarker,
                  text: 'OK',
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Visual Shapes',
            note: 'Avatars can be rendered in three distinct shape variants: circle, rounded corner box, or absolute square.',
            code: '''TcAvatar(shape: TcAvatarShape.circle)
TcAvatar(shape: TcAvatarShape.rounded)
TcAvatar(shape: TcAvatarShape.square)''',
            overview: Row(
              children: [
                const TcAvatar(
                  shape: TcAvatarShape.circle,
                  backgroundColor: TcColors.successMain,
                  textColor: Colors.white,
                  icon: Icon(SolarLinearIcons.user),
                ),
                const SizedBox(width: 16),
                const TcAvatar(
                  shape: TcAvatarShape.rounded,
                  backgroundColor: TcColors.successMain,
                  textColor: Colors.white,
                  icon: Icon(SolarLinearIcons.user),
                ),
                const SizedBox(width: 16),
                const TcAvatar(
                  shape: TcAvatarShape.square,
                  backgroundColor: TcColors.successMain,
                  textColor: Colors.white,
                  icon: Icon(SolarLinearIcons.user),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Grouped Overlaps',
            note: 'Use TcAvatarGroup to overlap avatars. It includes a built-in max capping counter that groups overflow items automatically.',
            code: '''TcAvatarGroup(
  max: 3,
  children: [
    TcAvatar(text: 'A'),
    TcAvatar(text: 'B'),
    TcAvatar(text: 'C'),
    TcAvatar(text: 'D'),
  ],
)''',
            overview: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TcAvatarGroup(
                  max: 3,
                  placeholderBackgroundColor: TcColors.successLighter,
                  children: const [
                    TcAvatar(text: 'D'),
                    TcAvatar(text: 'H'),
                    TcAvatar(text: 'R'),
                    TcAvatar(text: 'P'),
                    TcAvatar(text: 'S'),
                  ],
                ),
                const SizedBox(height: 20),
                TcAvatarGroup(
                  max: 3,
                  children: imageUrls
                      .map((url) => TcAvatar(image: NetworkImage(url)))
                      .toList(),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'With Status Badges',
            note: 'Attach decorative online, away, busy, offline indicators, or even nested sub-avatars as notification overlay badges.',
            code: '''TcAvatar(
  image: NetworkImage('url'),
  badge: TcAvatarBadge.online(),
)''',
            overview: Wrap(
              spacing: 20,
              runSpacing: 16,
              children: [
                TcAvatar(
                  image: NetworkImage(imageUrls[0]),
                  badge: TcAvatar(size: 16, image: NetworkImage(imageUrls[1])),
                ),
                TcAvatar(
                  image: NetworkImage(imageUrls[1]),
                  badge: TcAvatarBadge.online(),
                ),
                TcAvatar(
                  image: NetworkImage(imageUrls[2]),
                  badge: TcAvatarBadge.away(),
                ),
                TcAvatar(
                  image: NetworkImage(imageUrls[3]),
                  badge: TcAvatarBadge.busy(),
                ),
                TcAvatar(
                  image: NetworkImage(imageUrls[4]),
                  badge: TcAvatarBadge.offline(),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Sizing scale',
            note: 'Freely override the avatar dimension values. Standard sizes scale dynamically while maintaining icon ratio balance.',
            code: '''TcAvatar(
  size: 80,
  image: NetworkImage('url'),
)''',
            overview: Wrap(
              spacing: 16,
              runSpacing: 16,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                TcAvatar(size: 24, image: NetworkImage(imageUrls[0])),
                TcAvatar(size: 32, image: NetworkImage(imageUrls[1])),
                TcAvatar(size: 48, image: NetworkImage(imageUrls[2])),
                TcAvatar(size: 64, image: NetworkImage(imageUrls[3])),
                TcAvatar(size: 80, image: NetworkImage(imageUrls[4])),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
