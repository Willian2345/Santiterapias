import 'package:flutter/material.dart';
import 'whatsapp_service.dart';

class TerapiasPage extends StatelessWidget {
  const TerapiasPage({super.key});

  static const corPrimaria = Color(0xFF6A1B9A);
  static const corFundo = Color(0xFFF7F2FA);

  @override
  Widget build(BuildContext context) {
    final terapias = _terapias;

    return Scaffold(
      backgroundColor: corFundo,
      appBar: AppBar(
        backgroundColor: corPrimaria,
        foregroundColor: Colors.white,
        title: const Text("Terapias"),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(18),
        itemCount: terapias.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final t = terapias[index];

          return _CardTerapia(
            emoji: t.emoji,
            titulo: t.titulo,
            descricaoCurta: t.descricaoCurta,
            duracao: t.duracao,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetalheTerapiaPage(terapia: t),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class Terapia {
  final String emoji;
  final String titulo;
  final String oQueE;
  final String comoFunciona;
  final String duracao;
  final List<String> beneficios;

  const Terapia({
    required this.emoji,
    required this.titulo,
    required this.oQueE,
    required this.comoFunciona,
    required this.duracao,
    required this.beneficios,
  });

  String get descricaoCurta => oQueE;
}

const _terapias = <Terapia>[
  Terapia(
    emoji: "✨",
    titulo: "Reiki",
    oQueE: "Terapia energética feita com a imposição das mãos.",
    comoFunciona:
        "Durante a sessão, a cliente fica deitada e relaxada, enquanto aplico as mãos suavemente sobre o corpo (ou próximo dele). "
        "A energia ajuda a equilibrar emoções, aliviar tensões e promover relaxamento profundo.",
    duracao: "40 a 60 minutos",
    beneficios: [
      "Reduz ansiedade e estresse",
      "Melhora o sono",
      "Traz sensação de paz e leveza",
      "Auxilia no equilíbrio emocional",
    ],
  ),
  Terapia(
    emoji: "👂",
    titulo: "Auriculoterapia",
    oQueE:
        "Técnica que estimula pontos específicos na orelha que representam órgãos e emoções.",
    comoFunciona:
        "São colocadas pequenas sementes ou esferas adesivas em pontos estratégicos da orelha. "
        "Esses pontos ajudam a aliviar dores, ansiedade, compulsão alimentar, insônia, entre outros.",
    duracao: "30 a 40 minutos",
    beneficios: [
      "Auxilia no emagrecimento",
      "Reduz ansiedade",
      "Ajuda no controle do estresse",
      "Alivia dores",
    ],
  ),
  Terapia(
    emoji: "🌈",
    titulo: "Cromoterapia",
    oQueE: "Uso das cores para equilibrar emoções e energias.",
    comoFunciona:
        "Utilizo luzes ou técnicas com cores específicas aplicadas nos chakras (centros de energia do corpo). "
        "Cada cor tem uma função: algumas acalmam, outras dão energia ou ajudam na clareza mental.",
    duracao: "30 a 40 minutos",
    beneficios: [
      "Equilibra emoções",
      "Aumenta disposição",
      "Reduz irritabilidade",
      "Melhora concentração",
    ],
  ),
  Terapia(
    emoji: "🔮",
    titulo: "Alinhamento de Chakras",
    oQueE: "Equilíbrio dos centros energéticos do corpo.",
    comoFunciona:
        "Durante a sessão, trabalho os chakras com Reiki, cristais e técnicas energéticas para desbloquear e harmonizar a energia.",
    duracao: "40 a 60 minutos",
    beneficios: [
      "Sensação de leveza",
      "Mais clareza mental",
      "Equilíbrio emocional",
      "Melhora da energia vital",
    ],
  ),
  Terapia(
    emoji: "📿",
    titulo: "Radiestesia",
    oQueE:
        "Técnica que identifica desequilíbrios energéticos no corpo, emoções ou ambientes.",
    comoFunciona:
        "Utilizo instrumentos como o pêndulo para avaliar o campo energético da pessoa. "
        "Através dos movimentos do pêndulo, é possível identificar onde há bloqueios, excesso ou falta de energia. "
        "Depois da avaliação, direciono a harmonização energética.",
    duracao: "40 a 60 minutos",
    beneficios: [
      "Identifica bloqueios emocionais",
      "Ajuda na clareza mental",
      "Auxilia na tomada de decisões",
      "Equilibra energia física e emocional",
      "Harmoniza ambientes",
    ],
  ),
  Terapia(
    emoji: "✨",
    titulo: "Radiônica",
    oQueE: "Técnica complementar à radiestesia, que harmoniza e reequilibra.",
    comoFunciona:
        "Após a avaliação, utilizo gráficos, símbolos e frequências energéticas específicas para enviar equilíbrio ao campo energético da pessoa. "
        "Pode ser feita presencialmente ou à distância, pois trabalha no campo vibracional.",
    duracao: "30 a 60 minutos",
    beneficios: [
      "Harmonização energética profunda",
      "Auxilia na ansiedade e estresse",
      "Proteção energética",
      "Equilíbrio emocional",
      "Melhora do padrão vibracional",
    ],
  ),
];

class _CardTerapia extends StatelessWidget {
  final String emoji;
  final String titulo;
  final String descricaoCurta;
  final String duracao;
  final VoidCallback onTap;

  const _CardTerapia({
    required this.emoji,
    required this.titulo,
    required this.descricaoCurta,
    required this.duracao,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const corPrimaria = Color(0xFF6A1B9A);

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 54,
              width: 54,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: corPrimaria.withOpacity(0.10),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                emoji,
                style: const TextStyle(fontSize: 26),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    descricaoCurta,
                    style: const TextStyle(
                      color: Colors.black54,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.schedule, size: 18, color: corPrimaria),
                      const SizedBox(width: 6),
                      Text(
                        duracao,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: corPrimaria,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            const Icon(Icons.arrow_forward_ios,
                size: 16, color: Colors.black45),
          ],
        ),
      ),
    );
  }
}

class DetalheTerapiaPage extends StatelessWidget {
  final Terapia terapia;

  const DetalheTerapiaPage({super.key, required this.terapia});

  @override
  Widget build(BuildContext context) {
    const corPrimaria = Color(0xFF6A1B9A);
    const corFundo = Color(0xFFF7F2FA);

    return Scaffold(
      backgroundColor: corFundo,
      appBar: AppBar(
        backgroundColor: corPrimaria,
        foregroundColor: Colors.white,
        title: Text("${terapia.emoji} ${terapia.titulo}"),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SessaoTexto(
              titulo: "🔹 O que é?",
              texto: terapia.oQueE,
            ),
            const SizedBox(height: 14),
            _SessaoTexto(
              titulo: "🔹 Como funciona?",
              texto: terapia.comoFunciona,
            ),
            const SizedBox(height: 14),
            _SessaoTexto(
              titulo: "⏳ Duração",
              texto: terapia.duracao,
            ),
            const SizedBox(height: 14),
            const Text(
              "💛 Benefícios",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            ...terapia.beneficios.map(
              (b) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("•  "),
                    Expanded(
                      child: Text(
                        b,
                        style: const TextStyle(height: 1.25),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () async {
                  try {
                    await WhatsAppService.abrirWhatsApp(
                      "Olá! 😊\n\nQuero agendar a terapia: ${terapia.titulo} ${terapia.emoji}\n\nPode me passar os horários disponíveis?",
                    );
                  } catch (e) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Não foi possível abrir o WhatsApp. Verifique se está instalado.",
                        ),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: corPrimaria,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: const Icon(Icons.chat),
                label: const Text(
                  "AGENDAR PELO WHATSAPP",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SessaoTexto extends StatelessWidget {
  final String titulo;
  final String texto;

  const _SessaoTexto({
    required this.titulo,
    required this.texto,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            texto,
            style: const TextStyle(color: Colors.black54, height: 1.35),
          ),
        ],
      ),
    );
  }
}
