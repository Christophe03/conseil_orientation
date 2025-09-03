import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool centerTitle;
  final List<Widget>? actions;
  final PreferredSizeWidget? bottom;
  final Widget? leading;
  final bool automaticallyImplyLeading;
  final bool showTitle;

  const CustomAppBar({
    Key? key,
    this.title,
    this.centerTitle = true,
    this.actions,
    this.bottom,
    this.leading,
    this.automaticallyImplyLeading = true,
    this.showTitle =
        true, // Si false, affiche uniquement le logo (page d'accueil)
    this.showLogo = false, // Si false, n'affiche pas le logo (autres pages)
  }) : super(key: key);

  final bool showLogo; // Nouveau paramètre pour contrôler l'affichage du logo

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: showTitle
          ? title != null
                ? showLogo
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              'assets/logos/logo_appbar_blanc.png',
                              height: AppConstants.appBarIconHeight,
                              width: AppConstants.appBarIconWidth,
                              fit: BoxFit.contain,
                            ),
                            SizedBox(width: AppConstants.appBarIconSpacing),
                            Text(title!),
                          ],
                        )
                      : Text(title!)
                : null
          : Image.asset(
              'assets/logos/logo_appbar_blanc.png',
              height:
                  kToolbarHeight *
                  0.8, // Taille plus grande pour la page d'accueil
              fit: BoxFit.contain,
            ),
      centerTitle: centerTitle,
      actions: actions,
      bottom: bottom,
      leading: leading,
      automaticallyImplyLeading: automaticallyImplyLeading,
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0.0));
}
