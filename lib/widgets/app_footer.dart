import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../constants/app_const.dart';

class AppFooter extends StatelessWidget {

  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.all(12),

      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

        children: [

          const Text(
            'PriceSorter © 2026',
          ),

          IconButton(
            icon: const Icon(Icons.share),

            onPressed: () {

              Share.share(
                'Try ${AppConst.appName}\n\n'
                '${AppConst.appUrl}',
              );
            },
          ),
        ],
      ),
    );
  }
}