import 'package:flutter/material.dart';
import 'package:price_sorter/constants/app_colors.dart';

import '../routes/app_routes.dart';
import '../constants/app_const.dart';

class AppHeader extends StatelessWidget
    implements PreferredSizeWidget {

  final String title;

  const AppHeader({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQuery.of(context).size.width;

    // Responsive values
    final bool isMobile = screenWidth < 600;
    final double iconSize = isMobile ? 22 : 28;
    final double appNameSize = isMobile ? 22 : 30;
    final double titleSize = isMobile ? 14 : 18;


    return AppBar(
      toolbarHeight: 70,

      titleSpacing: 12,
      title: 
      Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

      Text(
            AppConst.appName,

            style: TextStyle(
              fontSize: appNameSize,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(
            title,

            style: TextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.normal,
            ),
          ),
        ],
      ),

      actions: [

        _headerIcon(
                context,
                Icons.home,
                iconSize,
                AppRoutes.main,
                AppColors.primary,
              ),

        _headerIcon(
                context,
                Icons.description_outlined,
                iconSize,
                AppRoutes.about,
                AppColors.primary,
              ),
      ],

      
    
    );
  }

  @override
  Size get preferredSize =>
      const Size.fromHeight(kToolbarHeight);

  Widget _headerIcon(
    BuildContext context,
    IconData icon,
    double size,
    String route,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(left: 6),
      decoration: BoxDecoration(
        color: AppColors.lightBlue,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        iconSize: size,
        icon: Icon(icon),
        color: color,
        onPressed: () {
          if(route == AppRoutes.main) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              route,
              (route) => false,
            );
          } else {
            Navigator.pushNamed(context, route);
          }
        }
      ),
    );
  }
}