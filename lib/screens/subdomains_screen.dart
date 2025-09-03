import 'package:flutter/material.dart';

class SubdomainsScreen extends StatelessWidget {
  final String domaine;
  final List<dynamic> subdomains;
  const SubdomainsScreen({
    Key? key,
    required this.domaine,
    required this.subdomains,
  }) : super(key: key);

  IconData _getIconFromString(String? iconName) {
    switch (iconName) {
      case 'computer':
        return Icons.computer;
      case 'biotech':
        return Icons.biotech;
      case 'engineering':
        return Icons.engineering;
      case 'account_balance':
        return Icons.account_balance;
      case 'architecture':
        return Icons.architecture;
      case 'build':
        return Icons.build;
      case 'router':
        return Icons.router;
      case 'code':
        return Icons.code;
      case 'security':
        return Icons.security;
      case 'business':
        return Icons.business;
      case 'euro':
        return Icons.euro;
      case 'terrain':
        return Icons.terrain;
      case 'local_hospital':
        return Icons.local_hospital;
      case 'medical_services':
        return Icons.medical_services;
      case 'science':
        return Icons.science;
      case 'healing':
        return Icons.healing;
      case 'electrical_services':
        return Icons.electrical_services;
      case 'functions':
        return Icons.functions;
      case 'math':
        return Icons.calculate;
      case 'physics':
        return Icons.auto_awesome;
      case 'book':
        return Icons.menu_book;
      case 'gavel':
        return Icons.gavel;
      case 'money':
        return Icons.attach_money;
      case 'art':
        return Icons.palette;
      case 'sports':
        return Icons.sports_soccer;
      case 'agriculture':
        return Icons.agriculture;
      case 'health_and_safety':
        return Icons.health_and_safety;
      case 'lock':
        return Icons.lock;
      case 'marketing':
        return Icons.campaign;
      case 'economy':
        return Icons.trending_up;
      case 'animation':
        return Icons.animation;
      default:
        return Icons.school;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text('Sous-domaines'), centerTitle: true),
      body: subdomains.isEmpty
          ? Center(child: Text('Aucun sous-domaine disponible'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              separatorBuilder: (_, __) => Divider(),
              itemCount: subdomains.length,
              itemBuilder: (context, i) {
                final sub = subdomains[i];
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: ListTile(
                    leading: Icon(
                      _getIconFromString(sub['icon']),
                      color: theme.colorScheme.primary,
                    ),
                    title: Text(
                      sub['nom'],
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: 18),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => LicenceListScreen(subdomain: sub),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}

class LicenceListScreen extends StatelessWidget {
  final Map subdomain;
  const LicenceListScreen({Key? key, required this.subdomain})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final licences = subdomain['licences'] as List<dynamic>? ?? [];
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(subdomain['nom']), centerTitle: true),
      body: licences.isEmpty
          ? Center(child: Text('Aucune licence disponible'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemCount: licences.length,
              itemBuilder: (context, i) {
                final licence = licences[i];
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    leading: Icon(
                      Icons.school,
                      color: theme.colorScheme.primary,
                    ),
                    title: Text(
                      licence['nom'],
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: 18),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => LicenceDetailScreen(licence: licence),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}

class LicenceDetailScreen extends StatelessWidget {
  final Map licence;
  const LicenceDetailScreen({Key? key, required this.licence})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(licence['nom']), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (licence['description'] != null) ...[
            Text(licence['description'], style: theme.textTheme.bodyLarge),
            const SizedBox(height: 16),
          ],
          Row(
            children: [
              Icon(
                Icons.check_circle_outline,
                color: theme.colorScheme.secondary,
              ),
              const SizedBox(width: 8),
              Text(
                'Conditions d’accès :',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            children: (licence['condition_acces'] as List<dynamic>? ?? [])
                .map((c) => Chip(label: Text(c)))
                .toList(),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(Icons.location_city, color: theme.colorScheme.secondary),
              const SizedBox(width: 8),
              Text(
                'Établissements :',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            children: (licence['etablissement'] as List<dynamic>? ?? [])
                .map((e) => Chip(label: Text(e)))
                .toList(),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(Icons.work_outline, color: theme.colorScheme.secondary),
              const SizedBox(width: 8),
              Text(
                'Débouchés professionnels :',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          ...((licence['debouche'] as List<dynamic>? ?? []).map(
            (deb) => Container(
              margin: const EdgeInsets.only(bottom: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 2),
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.secondary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          deb['job'] ?? '',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                          softWrap: true,
                          overflow: TextOverflow.visible,
                        ),
                        if (deb['detail'] != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            deb['detail'],
                            style: theme.textTheme.bodyMedium?.copyWith(
                              height: 1.3,
                              color: theme.colorScheme.onSurface.withOpacity(
                                0.7,
                              ),
                            ),
                            softWrap: true,
                            overflow: TextOverflow.visible,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}
