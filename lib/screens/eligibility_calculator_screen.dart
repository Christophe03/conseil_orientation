import 'package:flutter/material.dart';

class EligibilityCalculatorScreen extends StatefulWidget {
  const EligibilityCalculatorScreen({Key? key}) : super(key: key);

  @override
  State<EligibilityCalculatorScreen> createState() =>
      _EligibilityCalculatorScreenState();
}

class _EligibilityCalculatorScreenState
    extends State<EligibilityCalculatorScreen> {
  String filiere = 'Selectionnez votre serie';
  String genre = 'Selectionnez votre genre';
  String scolarite = 'Selectionnez votre scolarité';
  String moyenne = 'Selectionnez votre tranche de moyenne';
  bool orphelin = false;

  final List<String> series = [
    "TSE",
    "TSEXP",
    "TSECO",
    "TLL",
    "TAL",
    "TSS",
    "MTI",
    "MTE",
    "MTGC",
    "GMI",
    "GCO",
    "GEN",
    "GM",
    "GEL",
    "GELN",
    "CF",
    "GC",
  ];

  final bonusSeries = [
    "TSE",
    "TSEXP",
    "TSECO",
    "MTI",
    "MTE",
    "MTGC",
    "GMI",
    "GCO",
    "GEN",
    "GM",
    "GEL",
    "GELN",
    "CF",
    "GC",
  ];

  final List<Map<String, dynamic>> tranches = [
    {"note": "10.00 à 10.50", "point": 0},
    {"note": "10.51 à 11.50", "point": 2},
    {"note": "11.51 à 13.50", "point": 3},
    {"note": "13.51 et plus", "point": 5},
  ];

  final List<Map<String, dynamic>> scolarites = [
    {"annee": "3 ans", "point": 5},
    {"annee": "4 ans", "point": 3},
    {"annee": "5 ans", "point": 0},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calcul d’éligibilité bourse'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Simulateur de Bourse",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(height: 12),
                    _buildDropdown('Série', filiere, [
                      'Selectionnez votre serie',
                      ...series,
                    ], (val) => setState(() => filiere = val!)),
                    SizedBox(height: 10),
                    _buildDropdown(
                      'Tranche de moyenne',
                      moyenne,
                      [
                        'Selectionnez votre tranche de moyenne',
                        ...tranches.map((e) => e['note']),
                      ],
                      (val) => setState(() => moyenne = val!),
                    ),
                    SizedBox(height: 10),
                    _buildDropdown(
                      'Scolarité',
                      scolarite,
                      [
                        'Selectionnez votre scolarité',
                        ...scolarites.map((e) => e['annee']),
                      ],
                      (val) => setState(() => scolarite = val!),
                    ),
                    SizedBox(height: 10),
                    _buildDropdown('Genre', genre, [
                      'Selectionnez votre genre',
                      'Homme',
                      'Femme',
                    ], (val) => setState(() => genre = val!)),
                    SizedBox(height: 10),
                    // Remplacement du Switch par le sélecteur stylé
                    OrphelinSelector(
                      orphelin: orphelin,
                      onChanged: (v) => setState(() => orphelin = v),
                    ),
                    SizedBox(height: 18),
                    Center(
                      child: ElevatedButton.icon(
                        onPressed: calculer,
                        icon: Icon(Icons.calculate),
                        label: Text("Calculer"),
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(160, 44),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown(
    String label,
    String value,
    List items,
    ValueChanged<String?> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.w500)),
        SizedBox(height: 4),
        DropdownButton<String>(
          value: value,
          isExpanded: true,
          items: items
              .map<DropdownMenuItem<String>>(
                (e) => DropdownMenuItem<String>(value: e, child: Text(e)),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  void calculer() {
    if (filiere.startsWith("Selectionnez") ||
        moyenne.startsWith("Selectionnez") ||
        scolarite.startsWith("Selectionnez") ||
        genre.startsWith("Selectionnez")) {
      _showResultDialog(
        isEligible: false,
        points: 0,
        message: "Veuillez renseigner toutes les informations",
        title: "Informations manquantes",
      );
      return;
    }

    int value = 0;
    if (bonusSeries.contains(filiere)) value += 2;
    value += (tranches.firstWhere((e) => e['note'] == moyenne)['point'] as num)
        .toInt();
    value +=
        (scolarites.firstWhere((e) => e['annee'] == scolarite)['point'] as num)
            .toInt();
    if (genre == 'Femme') value += 1;
    if (orphelin) value += 2;

    if (value < 6) {
      _showResultDialog(
        isEligible: false,
        points: value,
        message:
            "Malheureusement, vous n'êtes pas éligible à la bourse avec $value points.",
        title: "Non éligible",
      );
    } else if (value == 6) {
      _showResultDialog(
        isEligible: true,
        points: value,
        message:
            "Félicitations ! Vous êtes éligible à une demi-bourse avec $value points.",
        title: "Demi-bourse possible",
      );
    } else {
      _showResultDialog(
        isEligible: true,
        points: value,
        message:
            "Félicitations ! Vous êtes éligible à une bourse entière avec $value points.",
        title: "Bourse entière acquise",
      );
    }
  }

  void _showResultDialog({
    required bool isEligible,
    required int points,
    required String message,
    required String title,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return ResultDialog(
          isEligible: isEligible,
          points: points,
          message: message,
          title: title,
        );
      },
    );
  }
}

class OrphelinSelector extends StatelessWidget {
  final bool orphelin;
  final ValueChanged<bool> onChanged;

  const OrphelinSelector({
    Key? key,
    required this.orphelin,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white.withOpacity(0.7),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(color: Colors.blue.withOpacity(0.18), width: 1.2),
        // Effet glass
        backgroundBlendMode: BlendMode.luminosity,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.family_restroom, color: Colors.blue[700], size: 22),
                const SizedBox(width: 8),
                const Flexible(
                  child: Text(
                    "Êtes-vous orphelin de père ou de mère ?",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      letterSpacing: 0.1,
                    ),
                    softWrap: true,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: _ChoixButton(
                    label: "NON",
                    selected: !orphelin,
                    icon: Icons.close_rounded,
                    color: Colors.redAccent,
                    onTap: () => onChanged(false),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ChoixButton(
                    label: "OUI",
                    selected: orphelin,
                    icon: Icons.check_rounded,
                    color: Colors.blue,
                    onTap: () => onChanged(true),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ChoixButton extends StatelessWidget {
  final String label;
  final bool selected;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ChoixButton({
    required this.label,
    required this.selected,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        color: selected ? color : Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: color.withOpacity(0.18),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : [],
        border: Border.all(
          color: selected ? color : Colors.grey[300]!,
          width: selected ? 2.2 : 1.2,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: selected ? Colors.white : color, size: 22),
                const SizedBox(width: 8),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: selected ? Colors.white : color,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    letterSpacing: 0.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ResultDialog extends StatefulWidget {
  final bool isEligible;
  final int points;
  final String message;
  final String title;

  const ResultDialog({
    Key? key,
    required this.isEligible,
    required this.points,
    required this.message,
    required this.title,
  }) : super(key: key);

  @override
  State<ResultDialog> createState() => _ResultDialogState();
}

class _ResultDialogState extends State<ResultDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Dialog(
              backgroundColor: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: isDark ? colorScheme.surface : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Icône animée
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: widget.isEligible
                            ? Colors.green.withOpacity(0.1)
                            : Colors.red.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        widget.isEligible
                            ? Icons.celebration
                            : Icons.sentiment_dissatisfied,
                        size: 48,
                        color: widget.isEligible ? Colors.green : Colors.red,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Titre
                    Text(
                      widget.title,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: widget.isEligible ? Colors.green : Colors.red,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),

                    // Points
                    if (widget.points > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${widget.points} points',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: colorScheme.primary,
                          ),
                        ),
                      ),
                    const SizedBox(height: 16),

                    // Message
                    Text(
                      widget.message,
                      style: TextStyle(
                        fontSize: 16,
                        color: colorScheme.onSurface,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),

                    // Bouton fermer
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: widget.isEligible
                              ? Colors.green
                              : Colors.red,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Fermer',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
