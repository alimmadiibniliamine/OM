import 'package:flutter/material.dart';

class PageMenu extends StatelessWidget {
  const PageMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          // En-tête (comme dans l'app)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            child: Row(
              children: const [
                Icon(Icons.shield_outlined, size: 28),
                SizedBox(width: 10),
                Text(
                  "Menu",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                ),
              ],
            ),
          ),

          const _TitreSection("Saison"),
          _ItemMenu(
            icone: Icons.bar_chart_outlined,
            titre: "Classement",
            onTap: () => _toast(context, "Classement (à faire)"),
          ),
          _ItemMenu(
            icone: Icons.calendar_month_outlined,
            titre: "Calendrier et résultats",
            onTap: () => _toast(context, "Calendrier et résultats (déjà sur Saison)"),
          ),
          _ItemMenu(
            icone: Icons.groups_outlined,
            titre: "Équipes",
            onTap: () => _toast(context, "Équipes (à faire)"),
          ),

          const SizedBox(height: 8),

          const _TitreSection("Communauté"),
          _ItemMenu(
            icone: Icons.public,
            titre: "Actualités",
            onTap: () => _toast(context, "Actualités (déjà sur l’onglet Actualités)"),
            estActif: true,
          ),
          _ItemMenu(
            icone: Icons.play_circle_outline,
            titre: "Vidéos",
            onTap: () => _toast(context, "Vidéos (déjà sur Accueil)"),
          ),
          _ItemMenu(
            icone: Icons.share_outlined,
            titre: "Réseaux sociaux",
            onTap: () => _toast(context, "Réseaux sociaux (à faire)"),
          ),
          _ItemMenu(
            icone: Icons.smart_toy_outlined,
            titre: "OM Chatbot",
            onTap: () => _toast(context, "OM Chatbot (à faire)"),
          ),
          _ItemMenu(
            icone: Icons.campaign_outlined,
            titre: "Fanzone",
            onTap: () => _toast(context, "Fanzone (à faire)"),
          ),
          _ItemMenu(
            icone: Icons.star_border,
            titre: "Devenir Membre",
            onTap: () => _toast(context, "Devenir Membre (à faire)"),
          ),

          const SizedBox(height: 8),

          const _TitreSection("Le Club"),
          _ItemMenu(
            icone: Icons.confirmation_number_outlined,
            titre: "Billetterie",
            onTap: () => _toast(context, "Billetterie (à faire)"),
          ),
          _ItemMenu(
            icone: Icons.shopping_cart_outlined,
            titre: "Boutique",
            onTap: () => _toast(context, "Boutique (à faire)"),
          ),
          _ItemMenu(
            icone: Icons.business_center_outlined,
            titre: "Entreprise",
            onTap: () => _toast(context, "Entreprise (à faire)"),
          ),
          _ItemMenu(
            icone: Icons.handshake_outlined,
            titre: "Partenaires",
            onTap: () => _toast(context, "Partenaires (à faire)"),
          ),
          _ItemMenu(
            icone: Icons.stadium_outlined,
            titre: "Plan du Stade",
            onTap: () => _toast(context, "Plan du Stade (à faire)"),
          ),

          const SizedBox(height: 8),

          const _TitreSection("Paramètres"),
          _ItemMenu(
            icone: Icons.help_outline,
            titre: "FAQ",
            onTap: () => _toast(context, "FAQ (à faire)"),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  static void _toast(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }
}

class _TitreSection extends StatelessWidget {
  final String titre;
  const _TitreSection(this.titre);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        children: [
          Text(
            titre,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              color: Colors.black54,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(child: Divider(height: 1, thickness: 1)),
        ],
      ),
    );
  }
}

class _ItemMenu extends StatelessWidget {
  final IconData icone;
  final String titre;
  final VoidCallback onTap;
  final bool estActif;

  const _ItemMenu({
    required this.icone,
    required this.titre,
    required this.onTap,
    this.estActif = false,
  });

  @override
  Widget build(BuildContext context) {
    final couleur = estActif ? Colors.blue : Colors.black87;

    return ListTile(
      leading: Icon(icone, color: couleur),
      title: Text(
        titre,
        style: TextStyle(
          fontWeight: FontWeight.w800,
          color: couleur,
        ),
      ),
      onTap: onTap,
    );
  }
}
