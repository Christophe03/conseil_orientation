import 'package:flutter/material.dart';

/// Exemple de carte de bourse moderne pour l'application Conseil d'Orientation
///
/// Cet exemple montre comment créer une carte de bourse attrayante avec :
/// - Design moderne avec gradients
/// - Animations d'interaction
/// - Indicateurs visuels
/// - Actions utilisateur
/// - Responsive design
class ExampleScholarshipCard extends StatefulWidget {
  final Map<String, dynamic> scholarship;
  final VoidCallback? onTap;
  final VoidCallback? onApply;
  final VoidCallback? onFavorite;

  const ExampleScholarshipCard({
    Key? key,
    required this.scholarship,
    this.onTap,
    this.onApply,
    this.onFavorite,
  }) : super(key: key);

  @override
  State<ExampleScholarshipCard> createState() => _ExampleScholarshipCardState();
}

class _ExampleScholarshipCardState extends State<ExampleScholarshipCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  bool _isFavorite = false;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.8).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Opacity(
            opacity: _fadeAnimation.value,
            child: GestureDetector(
              onTapDown: (_) => _animationController.forward(),
              onTapUp: (_) => _animationController.reverse(),
              onTapCancel: () => _animationController.reverse(),
              onTap: widget.onTap,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: _buildCardContent(),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCardContent() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.white, Colors.grey.shade50],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          _buildContent(),
          if (_isExpanded) _buildExpandedContent(),
          _buildActions(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.blue.shade600, Colors.blue.shade800],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.scholarship['title'] ?? 'Bourse d\'études',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.scholarship['institution'] ?? 'Institution',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          _buildFavoriteButton(),
        ],
      ),
    );
  }

  Widget _buildFavoriteButton() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isFavorite = !_isFavorite;
        });
        widget.onFavorite?.call();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: _isFavorite
              ? Colors.red.shade100
              : Colors.white.withOpacity(0.2),
          shape: BoxShape.circle,
        ),
        child: Icon(
          _isFavorite ? Icons.favorite : Icons.favorite_border,
          color: _isFavorite ? Colors.red : Colors.white,
          size: 20,
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAmountSection(),
          const SizedBox(height: 16),
          _buildDetailsSection(),
          const SizedBox(height: 16),
          _buildTagsSection(),
        ],
      ),
    );
  }

  Widget _buildAmountSection() {
    final amount = widget.scholarship['amount'] ?? 0;
    final currency = widget.scholarship['currency'] ?? '€';

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.green.shade100,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.euro, color: Colors.green.shade700, size: 16),
              const SizedBox(width: 4),
              Text(
                '$amount $currency',
                style: TextStyle(
                  color: Colors.green.shade700,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.orange.shade100,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.schedule, color: Colors.orange.shade700, size: 16),
              const SizedBox(width: 4),
              Text(
                widget.scholarship['duration'] ?? '1 an',
                style: TextStyle(
                  color: Colors.orange.shade700,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailRow(
          icon: Icons.location_on,
          label: 'Localisation',
          value: widget.scholarship['location'] ?? 'France',
        ),
        const SizedBox(height: 8),
        _buildDetailRow(
          icon: Icons.school,
          label: 'Niveau',
          value: widget.scholarship['level'] ?? 'Licence',
        ),
        const SizedBox(height: 8),
        _buildDetailRow(
          icon: Icons.calendar_today,
          label: 'Date limite',
          value: widget.scholarship['deadline'] ?? '31/12/2024',
        ),
      ],
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey.shade600),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildTagsSection() {
    final tags = widget.scholarship['tags'] as List<String>? ?? [];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: tags.map((tag) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.blue.shade200),
          ),
          child: Text(
            tag,
            style: TextStyle(
              color: Colors.blue.shade700,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildExpandedContent() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Description',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            widget.scholarship['description'] ??
                'Cette bourse offre un soutien financier aux étudiants méritants pour poursuivre leurs études dans le domaine choisi.',
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 14,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Critères d\'éligibilité',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildEligibilityList(),
        ],
      ),
    );
  }

  Widget _buildEligibilityList() {
    final criteria =
        widget.scholarship['criteria'] as List<String>? ??
        [
          'Être inscrit dans un établissement d\'enseignement supérieur',
          'Avoir un bon dossier académique',
          'Justifier de ressources limitées',
          'Être de nationalité française ou résident en France',
        ];

    return Column(
      children: criteria.map((criterion) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.check_circle, size: 16, color: Colors.green.shade600),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  criterion,
                  style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildActions() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextButton.icon(
              onPressed: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              },
              icon: Icon(
                _isExpanded ? Icons.expand_less : Icons.expand_more,
                color: Colors.blue.shade600,
              ),
              label: Text(
                _isExpanded ? 'Réduire' : 'En savoir plus',
                style: TextStyle(
                  color: Colors.blue.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: widget.onApply,
              icon: const Icon(Icons.send, size: 16),
              label: const Text('Postuler'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade600,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Exemple d'utilisation de la carte de bourse
class ExampleScholarshipList extends StatelessWidget {
  const ExampleScholarshipList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final scholarships = [
      {
        'title': 'Bourse d\'Excellence',
        'institution': 'Université de Paris',
        'amount': 5000,
        'currency': '€',
        'duration': '1 an',
        'location': 'Paris, France',
        'level': 'Master',
        'deadline': '15/03/2024',
        'tags': ['Excellence', 'Master', 'Sciences'],
        'description':
            'Bourse d\'excellence destinée aux étudiants brillants souhaitant poursuivre un master en sciences.',
        'criteria': [
          'Avoir une moyenne supérieure à 16/20',
          'Être inscrit en master',
          'Avoir un projet de recherche',
          'Justifier de ressources limitées',
        ],
      },
      {
        'title': 'Bourse Internationale',
        'institution': 'École Polytechnique',
        'amount': 8000,
        'currency': '€',
        'duration': '2 ans',
        'location': 'Palaiseau, France',
        'level': 'Ingénieur',
        'deadline': '30/04/2024',
        'tags': ['International', 'Ingénieur', 'Excellence'],
        'description':
            'Bourse internationale pour étudiants étrangers souhaitant intégrer l\'École Polytechnique.',
        'criteria': [
          'Être de nationalité étrangère',
          'Avoir un excellent niveau en mathématiques',
          'Maîtriser le français',
          'Avoir un projet professionnel clair',
        ],
      },
      {
        'title': 'Bourse Sociale',
        'institution': 'CROUS',
        'amount': 3000,
        'currency': '€',
        'duration': '1 an',
        'location': 'France',
        'level': 'Licence',
        'deadline': '31/05/2024',
        'tags': ['Sociale', 'Licence', 'CROUS'],
        'description':
            'Bourse sociale du CROUS pour les étudiants en difficulté financière.',
        'criteria': [
          'Être inscrit en licence',
          'Justifier de ressources limitées',
          'Être de nationalité française',
          'Avoir moins de 28 ans',
        ],
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bourses Disponibles'),
        backgroundColor: Colors.blue.shade600,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: scholarships.length,
        itemBuilder: (context, index) {
          return ExampleScholarshipCard(
            scholarship: scholarships[index],
            onTap: () {
              // Navigation vers le détail de la bourse
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Ouverture de ${scholarships[index]['title']}'),
                ),
              );
            },
            onApply: () {
              // Action de candidature
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Candidature envoyée !'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            onFavorite: () {
              // Action favori
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Ajouté aux favoris'),
                  backgroundColor: Colors.blue,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
