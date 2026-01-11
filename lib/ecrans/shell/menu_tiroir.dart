import 'package:flutter/material.dart';

class MenuTiroir extends StatelessWidget {
  final void Function(int indexOnglet) allerOnglet;

  const MenuTiroir({
    super.key,
    required this.allerOnglet,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 8),
          children: [
            // Petit en-tête (logo + titre)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
              child: Row(
                children: const [
                  Icon(Icons.shield_outlined, size: 28),
                  SizedBox(width: 10),
                  Text(
                    "Olympique de Marseille",
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 6),

            // ======= SECTION : Saison =======
            const _TitreSection("Saison"),
            _ItemMenu(
              icone: Icons.bar_chart_outlined,
              titre: "Classement",
              onTap: () {
                Navigator.pop(context);
                // placeholder
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Classement (à faire)")),
                );
              },
            ),
            _ItemMenu(
              icone: Icons.calendar_month_outlined,
              titre: "Calendrier et résultats",
              onTap: () {
                Navigator.pop(context);
                allerOnglet(1); // Saison
              },
            ),
            _ItemMenu(
              icone: Icons.groups_outlined,
              titre: "Équipes",
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Équipes (à faire)")),
                );
              },
            ),

            const SizedBox(height: 8),

            // ======= SECTION : Communauté =======
            const _TitreSection("Communauté"),
            _ItemMenu(
              icone: Icons.public,
              titre: "Actualités",
              estActif: true,
              onTap: () {
                Navigator.pop(context);
                allerOnglet(3); // Actualités
              },
            ),
            _ItemMenu(
              icone: Icons.play_circle_outline,
              titre: "Vidéos",
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Vidéos (déjà sur Accueil)")),
                );
              },
            ),
            _ItemMenu(
              icone: Icons.share_outlined,
              titre: "Réseaux sociaux",
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Réseaux sociaux (à faire)")),
                );
              },
            ),
            _ItemMenu(
              icone: Icons.smart_toy_outlined,
              titre: "OM Chatbot",
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("OM Chatbot (à faire)")),
                );
              },
            ),
            _ItemMenu(
              icone: Icons.campaign_outlined,
              titre: "Fanzone",
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Fanzone (à faire)")),
                );
              },
            ),
            _ItemMenu(
              icone: Icons.star_border,
              titre: "Devenir Membre",
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Devenir Membre (à faire)")),
                );
              },
            ),

            const SizedBox(height: 8),

            // ======= SECTION : Le Club =======
            const _TitreSection("Le Club"),
            _ItemMenu(
              icone: Icons.confirmation_number_outlined,
              titre: "Billetterie",
              onTap: () {
                Navigator.pop(context);
                allerOnglet(2); // Mes billets
              },
            ),
            _ItemMenu(
              icone: Icons.shopping_cart_outlined,
              titre: "Boutique",
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Boutique (à faire)")),
                );
              },
            ),
            _ItemMenu(
              icone: Icons.business_center_outlined,
              titre: "Entreprise",
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Entreprise (à faire)")),
                );
              },
            ),
            _ItemMenu(
              icone: Icons.handshake_outlined,
              titre: "Partenaires",
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Partenaires (à faire)")),
                );
              },
            ),
            _ItemMenu(
              icone: Icons.stadium_outlined,
              titre: "Plan du Stade",
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Plan du Stade (à faire)")),
                );
              },
            ),

            const SizedBox(height: 8),

            // ======= SECTION : Paramètres =======
            const _TitreSection("Paramètres"),
            _ItemMenu(
              icone: Icons.help_outline,
              titre: "FAQ",
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("FAQ (à faire)")),
                );
              },
            ),
          ],
        ),
      ),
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
          const Expanded(
            child: Divider(height: 1, thickness: 1),
          ),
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
