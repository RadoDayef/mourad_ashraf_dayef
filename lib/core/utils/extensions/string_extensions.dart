import 'package:url_launcher/url_launcher.dart';

extension StringExtensions on String {
  void get launch async {
    final Uri uri = Uri.parse(this);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication, webOnlyWindowName: '_blank')) {
      throw 'Could not launch $this';
    }
  }
}
