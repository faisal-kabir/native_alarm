import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/app_color.dart';

import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:eala/core/widgets/cached_svg_icon.dart';
import 'package:flutter/widgets.dart';

const _artBreathe = Duration(milliseconds: 1800);
const _artBreatheScale = 1.035;
const _artBreatheCurve = Cubic(0.45, 0, 0.55, 1);

/// `kit.jsx` `PlayArt`: a row's picture, a 44 pt photo ([round] for a face)
/// or an icon. While [playing] it breathes, barely: it swells to 1.035 and
/// settles every 1.8 s.
class PlayArt extends StatefulWidget {
  const PlayArt({
    required this.playing,
    super.key,
    this.asset,
    this.file,
    this.round = false,
    this.child,
  });

  /// The picture's URL: a photo, or a single-colour SVG icon.
  final String? asset;

  /// The same picture already downloaded by the app, used first (offline).
  final String? file;
  final bool round;
  final bool playing;

  /// An icon instead of a photo (`.x-art.ic`).
  final Widget? child;

  @override
  State<PlayArt> createState() => _PlayArtState();
}

class _PlayArtState extends State<PlayArt> with SingleTickerProviderStateMixin {
  late final AnimationController _breath = AnimationController(
    vsync: this,
    duration: _artBreathe,
  );

  static final _scale = TweenSequence<double>([
    TweenSequenceItem(
      tween: Tween<double>(
        begin: 1,
        end: _artBreatheScale,
      ).chain(CurveTween(curve: _artBreatheCurve)),
      weight: 1,
    ),
    TweenSequenceItem(
      tween: Tween<double>(
        begin: _artBreatheScale,
        end: 1,
      ).chain(CurveTween(curve: _artBreatheCurve)),
      weight: 1,
    ),
  ]);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(PlayArt old) {
    super.didUpdateWidget(old);
    _sync();
  }

  /// Breathes only while playing, and never under reduced motion; a stopped
  /// animation drops straight back to rest, as removing the CSS one does.
  void _sync() {
    final breathe = widget.playing && !MediaQuery.disableAnimationsOf(context);
    if (breathe && !_breath.isAnimating) {
      _breath.repeat();
    } else if (!breathe && _breath.isAnimating) {
      _breath
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _breath.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shape = widget.round
        ? BorderRadius.all(Radius.circular(22.r))
        : BorderRadius.all(Radius.circular(12.r));
    final asset = widget.asset;
    final file = widget.file;
    final svg = asset != null && asset.toLowerCase().endsWith('.svg');
    return ExcludeSemantics(
      child: ScaleTransition(
        scale: _scale.animate(_breath),
        child: ClipRRect(
          borderRadius: shape,
          child: Container(
            width: 44.w,
            height: 44.h,
            alignment: Alignment.center,
            color: asset == null || svg ? AppColor.surfaceSecondary : null,
            child: switch (asset) {
              null => widget.child,
              _ when svg => CachedSvgIcon(
                path: asset,
                file: file,
                size: 22.r,
                color: AppColor.white,
                fallback: const SizedBox.shrink(),
              ),
              _ when file != null => Image.file(
                File(file),
                width: 44.r,
                height: 44.r,
                cacheWidth: 132,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
              _ => CachedNetworkImage(
                imageUrl: asset,
                width: 44.r,
                height: 44.r,
                memCacheWidth: 132,
                fit: BoxFit.cover,
                errorWidget: (_, _, _) => const SizedBox.shrink(),
              ),
            },
          ),
        ),
      ),
    );
  }
}
