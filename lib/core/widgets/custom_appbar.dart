import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../config/theme/theme.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? elevation;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final String? backIconPath;
  final Widget? leading;
  final bool centerTitle;

  const CustomAppBar({
    super.key,
    this.title,
    this.actions,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation,
    this.showBackButton = true,
    this.onBackPressed,
    this.backIconPath = 'assets/svg/on_back.svg',
    this.leading,
    this.centerTitle = true
  });

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: Size.fromHeight(kToolbarHeight),
      child: AnimatedSwitcher(
        duration: Duration(milliseconds: 600),
        child: AppBar(
          title: title != null
              ? Text(
            title!,
            style: TextStyles.poppins(size: 15,color: Colors.white,fontWeight: AppFonts.medium),
          )
              : null,
          backgroundColor: backgroundColor ?? AppColors.bluePrimary,
          foregroundColor: foregroundColor ?? AppColors.backGround,
          elevation: elevation ?? 0,
          centerTitle: centerTitle,
          actions: actions,
          actionsPadding: EdgeInsets.only(right: 16),
          leading: leading ?? (showBackButton ? _buildLeading(context) : null),
          automaticallyImplyLeading: showBackButton && leading == null,
        ),
      ),
    ) ;
  }

  Widget? _buildLeading(BuildContext context) {
    if (!showBackButton) return null;

    return IconButton(
      icon: SvgPicture.asset(
        backIconPath!,
        colorFilter: foregroundColor != null
            ? ColorFilter.mode(foregroundColor!, BlendMode.srcIn)
            : null,
      ),
      onPressed: onBackPressed ?? () => context.pop(),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
