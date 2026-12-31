import 'package:url_launcher/url_launcher.dart';

class ContactLauncher {
  const ContactLauncher._();

  static String normalizeWhatsAppNumber(String phone) {
    var number = phone.replaceAll(RegExp(r'\D'), '');
    if (number.startsWith('00')) {
      number = number.substring(2);
    }
    if (number.startsWith('0')) {
      return '92${number.substring(1)}';
    }
    if (number.length == 10 && number.startsWith('3')) {
      return '92$number';
    }
    return number;
  }

  static Future<bool> call(String phone) {
    final sanitized = phone.replaceAll(RegExp(r'[^0-9+]'), '');
    if (sanitized.isEmpty) return Future.value(false);
    return launchUrl(
      Uri(scheme: 'tel', path: sanitized),
      mode: LaunchMode.externalApplication,
    );
  }

  static Future<bool> openWhatsApp(String phone, {String message = ''}) {
    final number = normalizeWhatsAppNumber(phone);
    if (number.isEmpty) return Future.value(false);
    return launchUrl(
      Uri.https('wa.me', '/$number', {'text': message}),
      mode: LaunchMode.externalApplication,
    );
  }
}
