import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:productiv_mobile/theme/appcolors.dart';

class StatusCountTile extends ConsumerStatefulWidget {
  final int count;
  final String status;
  final Color color;
  final double? width;
  final double? height;
  const StatusCountTile(
      {super.key,
      required this.count,
      this.width,
      this.height,
      required this.color,
      required this.status});

  @override
  ConsumerState<StatusCountTile> createState() => _StatusCountTileState();
}

class _StatusCountTileState extends ConsumerState<StatusCountTile> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width ?? 80.w,
      height: widget.height?? 80.h,
      decoration: BoxDecoration(
          color: (widget.color == AppColors.warmRed ||
                  widget.color == AppColors.backgroundDark ||
                  widget.color == AppColors.backgroundLight)
              ? widget.color.withValues(alpha: 0.05)
              : widget.color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20.r)),
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 8.h),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              '${widget.count}',
              style: Theme.of(context)
                  .primaryTextTheme
                  .titleLarge
                  ?.copyWith(color: widget.color, fontWeight: FontWeight.w500),
            ),
            AutoSizeText(
              widget.status,
              maxLines: 1,
              minFontSize: 10,
              style: Theme.of(context)
                  .primaryTextTheme
                  .bodyMedium
                  ?.copyWith(color: widget.color),
            )
          ],
        ),
      ),
    );
  }
}
