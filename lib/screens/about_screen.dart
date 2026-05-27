import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';

import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';

class AboutScreen extends StatefulWidget {

  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() =>
      _AboutScreenState();
}

class _AboutScreenState
    extends State<AboutScreen> {

  String htmlData = '';

  @override
  void initState() {
    super.initState();

    loadHtml();
  }

  Future<void> loadHtml() async {

    final data = await rootBundle.loadString(
      'assets/html/about.html',
    );

    setState(() {
      htmlData = data;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: const AppHeader(
        title: 'About',
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Html(
          data: htmlData,
        ),
      ),

      bottomNavigationBar:
          const AppFooter(),
    );
  }
}