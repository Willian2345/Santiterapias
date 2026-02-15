import 'package:url_launcher/url_launcher.dart';

class WhatsAppService {
  // Número fixo para receber os agendamentos
  // Formato: 55 + DDD + número (sem +, sem espaço)
  static const String numero = "5511973635434";

  static Future<void> abrirWhatsApp(String mensagem) async {
    final texto = Uri.encodeComponent(mensagem);

    final url = Uri.parse("https://wa.me/$numero?text=$texto");

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception("Não foi possível abrir o WhatsApp.");
    }
  }
}
