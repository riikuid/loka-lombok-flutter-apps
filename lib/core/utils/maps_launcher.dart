import 'package:url_launcher/url_launcher.dart';

Future<void> openGoogleMaps(String placeName) async {
  final query = Uri.encodeComponent(placeName);
  final url = Uri.parse(
    'https://www.google.com/maps/search/?api=1&query=$query',
  );
  if (await canLaunchUrl(url)) {
    await launchUrl(url, mode: LaunchMode.externalApplication);
  } else {
    throw 'Could not launch $url';
  }
}
