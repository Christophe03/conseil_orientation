import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';
import '../widgets/custom_app_bar.dart';

class FormationSheetScreen extends StatefulWidget {
  const FormationSheetScreen({Key? key}) : super(key: key);

  @override
  State<FormationSheetScreen> createState() => _FormationSheetScreenState();
}

class _FormationSheetScreenState extends State<FormationSheetScreen> {
  List<Map<String, dynamic>> _series = [];
  List<Map<String, dynamic>> _formations = [];
  List<String> _selectedDebouches = [];
  String? _selectedSerie;
  bool _isLoading = false;
  bool _isGenerating = false;
  final TextEditingController _searchController = TextEditingController();
  List<String> _filteredDebouches = [];
  List<String> _allDebouches = [];

  @override
  void initState() {
    super.initState();
    _loadData();
    _searchController.addListener(_filterDebouches);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterDebouches() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredDebouches = _allDebouches;
      } else {
        _filteredDebouches = _allDebouches
            .where((debouche) => debouche.toLowerCase().contains(query))
            .toList();
      }
    });
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Charger les séries de base
      final String seriesResponse = await rootBundle.loadString(
        'lib/data/series.json',
      );
      final List<dynamic> seriesData = json.decode(seriesResponse);
      _series = List<Map<String, dynamic>>.from(seriesData);

      // Charger les formations du fichier series_mali.json
      final String seriesMaliResponse = await rootBundle.loadString(
        'lib/data/series_mali.json',
      );
      final List<dynamic> seriesMaliData = json.decode(seriesMaliResponse);
      _formations = _extractFormationsFromMali(seriesMaliData);

      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      print('Erreur lors du chargement des données: $e');
    }
  }

  List<Map<String, dynamic>> _extractFormationsFromMali(List<dynamic> data) {
    List<Map<String, dynamic>> formations = [];

    for (var serie in data) {
      String serieNom = serie['nom'];
      List<String> conditionsAcces = _parseSerieConditions(serieNom);

      if (serie['universite'] != null) {
        for (var universite in serie['universite']) {
          if (universite['fac'] != null) {
            for (var faculte in universite['fac']) {
              if (faculte['licence'] != null) {
                for (var licence in faculte['licence']) {
                  List<Map<String, dynamic>> debouches = [];
                  if (licence['debouche'] != null) {
                    for (var debouche in licence['debouche']) {
                      debouches.add({
                        'job': debouche,
                        'detail': 'Débouché professionnel',
                      });
                    }
                  }

                  formations.add({
                    'nom': licence['nom'],
                    'description': 'Formation disponible à ${faculte['nom']}',
                    'debouche': debouches,
                    'condition_acces': conditionsAcces,
                    'etablissement': [faculte['abre'] ?? faculte['nom']],
                    'domaine': 'Formations du Mali',
                    'subdomaine': faculte['nom'],
                    'frais': faculte['frais'],
                    'condition_specifique': faculte['condition'],
                    'universite':
                        universite['nom'] ??
                        'Université des Sciences, des Techniques et des Technologies de Bamako',
                  });
                }
              }
            }
          }
        }
      }
    }

    return formations;
  }

  List<String> _parseSerieConditions(String serieNom) {
    List<String> conditions = [];
    List<String> series = serieNom.split('/').map((s) => s.trim()).toList();

    for (String serie in series) {
      if (serie == 'TSE' || serie == 'TSEXP') {
        if (serie == 'TSE') {
          conditions.add('BAC TSE');
        }
        if (serie == 'TSEXP') {
          conditions.add('BAC TSEXP');
        }
      } else if (serie == 'TLL') {
        conditions.add('BAC TLL');
      } else if (serie == 'TAL') {
        conditions.add('BAC TAL');
      } else if (serie == 'TSS') {
        conditions.add('BAC TSS');
      } else if (serie == 'TSECO') {
        conditions.add('BAC TSECO');
      } else if (serie == 'CF') {
        conditions.add('BAC CF');
      } else if (serie == 'GCO') {
        conditions.add('BAC GCO');
      } else if (serie == 'GC') {
        conditions.add('BAC GC');
      } else if (serie == 'GM') {
        conditions.add('BAC GM');
      } else if (serie == 'GMI') {
        conditions.add('BAC GMI');
      } else if (serie == 'GELN') {
        conditions.add('BAC GELN');
      } else if (serie == 'GEN') {
        conditions.add('BAC GEN');
      }
    }

    return conditions.toSet().toList();
  }

  IconData _getIconFromString(String iconName) {
    switch (iconName.toLowerCase()) {
      case 'book':
        return Icons.book;
      case 'palette':
        return Icons.palette;
      case 'people':
        return Icons.people;
      case 'science':
        return Icons.science;
      case 'biotech':
        return Icons.biotech;
      case 'bar_chart':
        return Icons.bar_chart;
      case 'school':
        return Icons.school;
      case 'apartment':
        return Icons.apartment;
      case 'domain':
        return Icons.domain;
      case 'build':
        return Icons.build;
      case 'precision_manufacturing':
        return Icons.precision_manufacturing;
      case 'memory':
        return Icons.memory;
      case 'bolt':
        return Icons.bolt;
      default:
        return Icons.school;
    }
  }

  List<String> _getDebouchesForSerie(String serieAbre) {
    Set<String> debouches = {};

    for (var formation in _formations) {
      if (formation['condition_acces'] != null) {
        List<String> conditions = List<String>.from(
          formation['condition_acces'],
        );

        bool hasMatchingCondition = conditions.contains('BAC $serieAbre');

        if (hasMatchingCondition) {
          if (formation['debouche'] != null) {
            for (var debouche in formation['debouche']) {
              debouches.add(debouche['job']);
            }
          }
        }
      }
    }

    return debouches.toList()..sort();
  }

  List<Map<String, dynamic>> _getFormationsForSerieAndDebouches(
    String serieAbre,
    List<String>? debouches,
  ) {
    List<Map<String, dynamic>> formations = [];
    Set<String> addedFormations = {};

    for (var formation in _formations) {
      if (formation['condition_acces'] != null) {
        List<String> conditions = List<String>.from(
          formation['condition_acces'],
        );
        bool hasMatchingCondition = conditions.contains('BAC $serieAbre');

        if (hasMatchingCondition) {
          if (debouches != null && debouches.isNotEmpty) {
            if (formation['debouche'] != null) {
              List<String> formationDebouches = [];
              for (var debouche in formation['debouche']) {
                formationDebouches.add(debouche['job']);
              }

              bool hasMatchingDebouche = debouches.any(
                (selected) => formationDebouches.any(
                  (formationDebouche) =>
                      formationDebouche.toLowerCase().contains(
                        selected.toLowerCase(),
                      ) ||
                      selected.toLowerCase().contains(
                        formationDebouche.toLowerCase(),
                      ),
                ),
              );

              if (hasMatchingDebouche) {
                _addFormationIfNotExists(
                  formation,
                  formations,
                  addedFormations,
                  debouches,
                );
              }
            }
          } else {
            _addFormationIfNotExists(
              formation,
              formations,
              addedFormations,
              [],
            );
          }
        }
      }
    }

    return formations;
  }

  void _addFormationIfNotExists(
    Map<String, dynamic> formation,
    List<Map<String, dynamic>> formations,
    Set<String> addedFormations,
    List<String> debouches,
  ) {
    String formationId = '${formation['nom']}_${formation['subdomaine']}';

    if (!addedFormations.contains(formationId)) {
      addedFormations.add(formationId);

      if (debouches.isNotEmpty) {
        formation['debouches_correspondants'] = debouches
            .where(
              (selected) =>
                  formation['debouche'] != null &&
                  formation['debouche'].any((d) => d['job'] == selected),
            )
            .toList();
      } else {
        formation['debouches_correspondants'] = [];
      }
      formations.add(formation);
    }
  }

  void _selectSerie(String serieAbre) {
    setState(() {
      _selectedSerie = serieAbre;
      _selectedDebouches.clear();
      _searchController.clear();
    });

    _allDebouches = _getDebouchesForSerie(serieAbre);
    _filteredDebouches = _allDebouches;
  }

  void _toggleDebouche(String debouche) {
    setState(() {
      if (_selectedDebouches.contains(debouche)) {
        _selectedDebouches.remove(debouche);
      } else {
        if (_selectedDebouches.length < 5) {
          _selectedDebouches.add(debouche);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Vous pouvez sélectionner maximum 5 débouchés'),
              backgroundColor: Colors.orange,
              duration: Duration(seconds: 2),
            ),
          );
        }
      }
    });
  }

  Future<void> _generateFormationSheet() async {
    if (_selectedSerie == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez sélectionner une série'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isGenerating = true;
    });

    try {
      final selectedSerieData = _series.firstWhere(
        (s) => s['abre'] == _selectedSerie,
      );
      final formations = _getFormationsForSerieAndDebouches(
        _selectedSerie!,
        _selectedDebouches.isNotEmpty ? _selectedDebouches : null,
      );

      final pdf = pw.Document();

      // Charger le logo
      final imageBytes = await rootBundle.load('assets/images/app_icon.png');
      final image = pw.MemoryImage(imageBytes.buffer.asUint8List());

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(25),
          build: (pw.Context context) {
            return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // En-tête avec logo et titre
                pw.Container(
                  padding: const pw.EdgeInsets.all(25),
                  decoration: pw.BoxDecoration(
                    gradient: pw.LinearGradient(
                      colors: [PdfColors.blue, PdfColors.blue700],
                      begin: pw.Alignment.topLeft,
                      end: pw.Alignment.bottomRight,
                    ),
                    borderRadius: const pw.BorderRadius.all(
                      pw.Radius.circular(15),
                    ),
                  ),
                  child: pw.Row(
                    children: [
                      pw.Image(image, width: 60, height: 60),
                      pw.SizedBox(width: 20),
                      pw.Expanded(
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              'GUIDE D\'ORIENTATION POST-BAC',
                              style: pw.TextStyle(
                                fontSize: 22,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.white,
                              ),
                            ),
                            pw.Text(
                              'Fiche de formation personnalisée',
                              style: pw.TextStyle(
                                fontSize: 14,
                                color: PdfColors.white,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.end,
                        children: [
                          pw.Text(
                            'Date: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                            style: pw.TextStyle(
                              fontSize: 12,
                              color: PdfColors.white,
                            ),
                          ),
                          pw.Text(
                            'Page 1',
                            style: pw.TextStyle(
                              fontSize: 12,
                              color: PdfColors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(height: 30),

                // Informations de la série sélectionnée
                pw.Container(
                  width: double.infinity,
                  padding: const pw.EdgeInsets.all(25),
                  decoration: pw.BoxDecoration(
                    color: PdfColors.blue50,
                    borderRadius: const pw.BorderRadius.all(
                      pw.Radius.circular(15),
                    ),
                    border: pw.Border.all(color: PdfColors.blue, width: 2),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Row(
                        children: [
                          pw.Container(
                            padding: const pw.EdgeInsets.all(10),
                            decoration: pw.BoxDecoration(
                              color: PdfColors.blue,
                              borderRadius: const pw.BorderRadius.all(
                                pw.Radius.circular(8),
                              ),
                            ),
                            child: pw.Text(
                              'SÉRIE SÉLECTIONNÉE',
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      pw.SizedBox(height: 20),
                      pw.Text(
                        selectedSerieData['nom'],
                        style: pw.TextStyle(
                          fontSize: 20,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.blue,
                        ),
                      ),
                      pw.SizedBox(height: 10),
                      pw.Text(
                        selectedSerieData['description'],
                        style: pw.TextStyle(
                          fontSize: 13,
                          color: PdfColors.black,
                          height: 1.5,
                        ),
                      ),
                      pw.SizedBox(height: 15),
                      pw.Container(
                        padding: const pw.EdgeInsets.all(12),
                        decoration: pw.BoxDecoration(
                          color: PdfColors.blue100,
                          borderRadius: const pw.BorderRadius.all(
                            pw.Radius.circular(8),
                          ),
                        ),
                        child: pw.Text(
                          'Avantages: ${selectedSerieData['avantage']}',
                          style: pw.TextStyle(
                            fontSize: 12,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(height: 30),

                // Débouchés sélectionnés (si applicable)
                if (_selectedDebouches.isNotEmpty) ...[
                  pw.Container(
                    width: double.infinity,
                    padding: const pw.EdgeInsets.all(25),
                    decoration: pw.BoxDecoration(
                      color: PdfColors.green50,
                      borderRadius: const pw.BorderRadius.all(
                        pw.Radius.circular(15),
                      ),
                      border: pw.Border.all(color: PdfColors.green, width: 2),
                    ),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Row(
                          children: [
                            pw.Container(
                              padding: const pw.EdgeInsets.all(10),
                              decoration: pw.BoxDecoration(
                                color: PdfColors.green,
                                borderRadius: const pw.BorderRadius.all(
                                  pw.Radius.circular(8),
                                ),
                              ),
                              child: pw.Text(
                                'DÉBOUCHÉS SÉLECTIONNÉS (${_selectedDebouches.length})',
                                style: pw.TextStyle(
                                  fontSize: 12,
                                  fontWeight: pw.FontWeight.bold,
                                  color: PdfColors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        pw.SizedBox(height: 20),
                        ...(_selectedDebouches.asMap().entries.map(
                          (entry) => pw.Padding(
                            padding: const pw.EdgeInsets.only(bottom: 8),
                            child: pw.Row(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                pw.Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const pw.BoxDecoration(
                                    color: PdfColors.green,
                                    shape: pw.BoxShape.circle,
                                  ),
                                ),
                                pw.SizedBox(width: 12),
                                pw.Expanded(
                                  child: pw.Text(
                                    entry.value,
                                    style: pw.TextStyle(
                                      fontSize: 13,
                                      fontWeight: pw.FontWeight.bold,
                                      color: PdfColors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )),
                      ],
                    ),
                  ),
                  pw.SizedBox(height: 30),
                ],

                // Formations disponibles
                pw.Container(
                  width: double.infinity,
                  padding: const pw.EdgeInsets.all(25),
                  decoration: pw.BoxDecoration(
                    color: PdfColors.orange50,
                    borderRadius: const pw.BorderRadius.all(
                      pw.Radius.circular(15),
                    ),
                    border: pw.Border.all(color: PdfColors.orange, width: 2),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Row(
                        children: [
                          pw.Container(
                            padding: const pw.EdgeInsets.all(10),
                            decoration: pw.BoxDecoration(
                              color: PdfColors.orange,
                              borderRadius: const pw.BorderRadius.all(
                                pw.Radius.circular(8),
                              ),
                            ),
                            child: pw.Text(
                              'FORMATIONS DISPONIBLES (${formations.length})',
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      pw.SizedBox(height: 20),
                      ...(formations.map(
                        (formation) => pw.Container(
                          margin: const pw.EdgeInsets.only(bottom: 15),
                          padding: const pw.EdgeInsets.all(18),
                          decoration: pw.BoxDecoration(
                            color: PdfColors.white,
                            border: pw.Border.all(
                              color: PdfColors.orange,
                              width: 1.5,
                            ),
                            borderRadius: const pw.BorderRadius.all(
                              pw.Radius.circular(10),
                            ),
                          ),
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              // Nom de la formation
                              pw.Text(
                                formation['nom'],
                                style: pw.TextStyle(
                                  fontSize: 16,
                                  fontWeight: pw.FontWeight.bold,
                                  color: PdfColors.orange,
                                ),
                              ),
                              pw.SizedBox(height: 12),

                              // Faculté et établissement
                              pw.Container(
                                padding: const pw.EdgeInsets.all(12),
                                decoration: pw.BoxDecoration(
                                  color: PdfColors.orange100,
                                  borderRadius: const pw.BorderRadius.all(
                                    pw.Radius.circular(8),
                                  ),
                                ),
                                child: pw.Column(
                                  crossAxisAlignment:
                                      pw.CrossAxisAlignment.start,
                                  children: [
                                    pw.Text(
                                      '${formation['subdomaine']} (${formation['etablissement'].first})',
                                      style: pw.TextStyle(
                                        fontSize: 13,
                                        fontWeight: pw.FontWeight.bold,
                                        color: PdfColors.orange,
                                      ),
                                    ),
                                    pw.Text(
                                      formation['universite'] ??
                                          'Université des Sciences, des Techniques et des Technologies de Bamako',
                                      style: pw.TextStyle(
                                        fontSize: 11,
                                        color: PdfColors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              pw.SizedBox(height: 12),

                              // Conditions d'accès
                              pw.Text(
                                'Conditions d\'accès:',
                                style: pw.TextStyle(
                                  fontSize: 12,
                                  fontWeight: pw.FontWeight.bold,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.Text(
                                formation['condition_acces'].join(', '),
                                style: pw.TextStyle(fontSize: 11),
                              ),
                              pw.SizedBox(height: 10),

                              // Frais (si disponible)
                              if (formation['frais'] != null) ...[
                                pw.Text(
                                  'Frais:',
                                  style: pw.TextStyle(
                                    fontSize: 12,
                                    fontWeight: pw.FontWeight.bold,
                                    color: PdfColors.black,
                                  ),
                                ),
                                pw.Text(
                                  formation['frais'],
                                  style: pw.TextStyle(fontSize: 11),
                                ),
                                pw.SizedBox(height: 10),
                              ],

                              // Conditions spécifiques (si disponible)
                              if (formation['condition_specifique'] !=
                                  null) ...[
                                pw.Text(
                                  'Conditions spécifiques:',
                                  style: pw.TextStyle(
                                    fontSize: 12,
                                    fontWeight: pw.FontWeight.bold,
                                    color: PdfColors.black,
                                  ),
                                ),
                                pw.Text(
                                  formation['condition_specifique'],
                                  style: pw.TextStyle(fontSize: 11),
                                ),
                                pw.SizedBox(height: 10),
                              ],

                              // Débouchés correspondants
                              if (formation['debouches_correspondants'] !=
                                      null &&
                                  formation['debouches_correspondants']
                                      .isNotEmpty) ...[
                                pw.Container(
                                  padding: const pw.EdgeInsets.all(12),
                                  decoration: pw.BoxDecoration(
                                    color: PdfColors.green100,
                                    borderRadius: const pw.BorderRadius.all(
                                      pw.Radius.circular(8),
                                    ),
                                  ),
                                  child: pw.Column(
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    children: [
                                      pw.Text(
                                        'Débouchés correspondants:',
                                        style: pw.TextStyle(
                                          fontSize: 12,
                                          fontWeight: pw.FontWeight.bold,
                                          color: PdfColors.green,
                                        ),
                                      ),
                                      pw.SizedBox(height: 6),
                                      ...(formation['debouches_correspondants']
                                          .map(
                                            (debouche) => pw.Padding(
                                              padding: const pw.EdgeInsets.only(
                                                left: 10,
                                                bottom: 3,
                                              ),
                                              child: pw.Text(
                                                '• $debouche',
                                                style: pw.TextStyle(
                                                  fontSize: 11,
                                                  color: PdfColors.green,
                                                  fontWeight:
                                                      pw.FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          )),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      )),
                    ],
                  ),
                ),

                // Pied de page
                pw.SizedBox(height: 30),
                pw.Container(
                  padding: const pw.EdgeInsets.all(20),
                  decoration: pw.BoxDecoration(
                    color: PdfColors.grey100,
                    borderRadius: const pw.BorderRadius.all(
                      pw.Radius.circular(10),
                    ),
                  ),
                  child: pw.Column(
                    children: [
                      pw.Text(
                        'Guide d\'orientation post-bac - Mali',
                        style: pw.TextStyle(
                          fontSize: 14,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.grey,
                        ),
                      ),
                      pw.SizedBox(height: 8),
                      pw.Text(
                        'Généré le ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year} à ${DateTime.now().hour}:${DateTime.now().minute}',
                        style: pw.TextStyle(
                          fontSize: 11,
                          color: PdfColors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      );

      final output = await getApplicationDocumentsDirectory();
      final fileName =
          'guide_orientation_${_selectedSerie}_${DateTime.now().millisecondsSinceEpoch}.pdf';
      final file = File('${output.path}/$fileName');
      await file.writeAsBytes(await pdf.save());

      // Afficher une boîte de dialogue pour choisir l'action
      showDialog(
        context: context,
        builder: (BuildContext context) {
          final dialogColorScheme = Theme.of(context).colorScheme;
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green, size: 28),
                SizedBox(width: 12),
                Text('Guide généré !'),
              ],
            ),
            content: Text(
              'Votre guide d\'orientation a été généré avec succès. Que souhaitez-vous faire ?',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('Annuler'),
              ),
              ElevatedButton.icon(
                onPressed: () async {
                  Navigator.of(context).pop();
                  if (context.mounted) {
                    await Share.shareXFiles(
                      [XFile(file.path)],
                      text:
                          'Mon guide d\'orientation pour la série $_selectedSerie',
                    );
                  }
                },
                icon: Icon(Icons.share),
                label: Text('Partager'),
              ),
              ElevatedButton.icon(
                onPressed: () async {
                  Navigator.of(context).pop();
                  if (context.mounted) {
                    await Share.shareXFiles([
                      XFile(file.path),
                    ], text: 'Ouvrir le guide d\'orientation');
                  }
                },
                icon: Icon(Icons.open_in_new),
                label: Text('Ouvrir'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: dialogColorScheme.primary,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          );
        },
      );

      setState(() {
        _isGenerating = false;
      });
    } catch (e) {
      setState(() {
        _isGenerating = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors de la génération: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 600;

    if (_isLoading) {
      return Scaffold(
        appBar: const CustomAppBar(title: 'Guide d\'Orientation'),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: colorScheme.primary.withOpacity(0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        colorScheme.primary,
                      ),
                      strokeWidth: 3,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Chargement en cours...',
                      style: TextStyle(
                        fontSize: isSmallScreen ? 16 : 18,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Préparation de votre guide d\'orientation',
                      style: TextStyle(
                        fontSize: 14,
                        color: colorScheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: const CustomAppBar(title: 'Guide d\'Orientation'),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête moderne avec animation
            TweenAnimationBuilder<double>(
              duration: Duration(milliseconds: 800),
              tween: Tween(begin: 0.0, end: 1.0),
              builder: (context, value, child) {
                return Transform.translate(
                  offset: Offset(0, 50 * (1 - value)),
                  child: Opacity(
                    opacity: value,
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(isSmallScreen ? 24 : 32),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            colorScheme.primary,
                            colorScheme.primaryContainer,
                            colorScheme.primary.withOpacity(0.8),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: colorScheme.primary.withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          TweenAnimationBuilder<double>(
                            duration: Duration(milliseconds: 600),
                            tween: Tween(begin: 0.0, end: 1.0),
                            builder: (context, iconValue, child) {
                              return Transform.scale(
                                scale: 0.5 + (iconValue * 0.5),
                                child: Container(
                                  padding: EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 10,
                                        offset: const Offset(0, 5),
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    Icons.school_rounded,
                                    size: 48,
                                    color: Colors.white,
                                  ),
                                ),
                              );
                            },
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Guide d\'Orientation Post-Bac',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withOpacity(0.3),
                                  offset: const Offset(0, 2),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Découvrez les formations adaptées à votre profil',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white.withOpacity(0.9),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 32),

            // Étape 1: Sélection de série avec animation
            TweenAnimationBuilder<double>(
              duration: Duration(milliseconds: 600),
              tween: Tween(begin: 0.0, end: 1.0),
              builder: (context, value, child) {
                return Transform.translate(
                  offset: Offset(30 * (1 - value), 0),
                  child: Opacity(
                    opacity: value,
                    child: _buildStepHeader(
                      'Étape 1: Sélectionnez votre série',
                      Icons.school,
                      colorScheme,
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 20),

            // Grille de séries avec animation staggered
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isSmallScreen ? 2 : 3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.1,
              ),
              itemCount: _series.length,
              itemBuilder: (context, index) {
                final serie = _series[index];
                final isSelected = _selectedSerie == serie['abre'];

                return TweenAnimationBuilder<double>(
                  duration: Duration(milliseconds: 400 + (index * 100)),
                  tween: Tween(begin: 0.0, end: 1.0),
                  builder: (context, value, child) {
                    return Transform.scale(
                      scale: 0.8 + (value * 0.2),
                      child: Opacity(
                        opacity: value,
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          child: Card(
                            elevation: isSelected ? 12 : 6,
                            color: isSelected
                                ? colorScheme.primaryContainer
                                : null,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: isSelected
                                  ? BorderSide(
                                      color: colorScheme.primary,
                                      width: 3,
                                    )
                                  : BorderSide.none,
                            ),
                            child: InkWell(
                              onTap: () => _selectSerie(serie['abre']),
                              borderRadius: BorderRadius.circular(20),
                              child: Padding(
                                padding: EdgeInsets.all(16),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    AnimatedContainer(
                                      duration: Duration(milliseconds: 300),
                                      padding: EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? colorScheme.primary
                                            : colorScheme.primaryContainer,
                                        borderRadius: BorderRadius.circular(16),
                                        boxShadow: isSelected
                                            ? [
                                                BoxShadow(
                                                  color: colorScheme.primary
                                                      .withOpacity(0.3),
                                                  blurRadius: 8,
                                                  offset: const Offset(0, 4),
                                                ),
                                              ]
                                            : null,
                                      ),
                                      child: Icon(
                                        _getIconFromString(serie['icon']),
                                        color: isSelected
                                            ? Colors.white
                                            : colorScheme.primary,
                                        size: 28,
                                      ),
                                    ),
                                    SizedBox(height: 16),
                                    Text(
                                      serie['abre'],
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: isSelected
                                            ? colorScheme.primary
                                            : colorScheme.onSurface,
                                      ),
                                    ),
                                    SizedBox(height: 6),
                                    Text(
                                      serie['nom'],
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: colorScheme.onSurface,
                                      ),
                                      textAlign: TextAlign.center,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            SizedBox(height: 32),

            // Étape 2: Sélection de débouchés (optionnel)
            if (_selectedSerie != null) ...[
              TweenAnimationBuilder<double>(
                duration: Duration(milliseconds: 600),
                tween: Tween(begin: 0.0, end: 1.0),
                builder: (context, value, child) {
                  return Transform.translate(
                    offset: Offset(30 * (1 - value), 0),
                    child: Opacity(
                      opacity: value,
                      child: _buildStepHeader(
                        'Étape 2: Sélectionnez vos débouchés (optionnel)',
                        Icons.work,
                        colorScheme,
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 16),

              // Champ de recherche amélioré
              TweenAnimationBuilder<double>(
                duration: Duration(milliseconds: 800),
                tween: Tween(begin: 0.0, end: 1.0),
                builder: (context, value, child) {
                  return Transform.translate(
                    offset: Offset(0, 20 * (1 - value)),
                    child: Opacity(
                      opacity: value,
                      child: Container(
                        decoration: BoxDecoration(
                          color: colorScheme.surface,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: 'Rechercher un débouché...',
                            prefixIcon: Icon(
                              Icons.search,
                              color: colorScheme.primary,
                            ),
                            suffixIcon: _searchController.text.isNotEmpty
                                ? IconButton(
                                    icon: Icon(
                                      Icons.clear,
                                      color: colorScheme.primary,
                                    ),
                                    onPressed: () {
                                      _searchController.clear();
                                      _filterDebouches();
                                    },
                                  )
                                : null,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: Colors.transparent,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 18,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 20),

              // Compteur de sélection amélioré
              Row(
                children: [
                  Text(
                    '${_filteredDebouches.length} débouchés trouvés',
                    style: TextStyle(
                      fontSize: 14,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  Spacer(),
                  AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: _selectedDebouches.length >= 5
                          ? Colors.orange
                          : colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: _selectedDebouches.length >= 5
                            ? Colors.orange
                            : colorScheme.primary,
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color:
                              (_selectedDebouches.length >= 5
                                      ? Colors.orange
                                      : colorScheme.primary)
                                  .withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _selectedDebouches.length >= 5
                              ? Icons.warning
                              : Icons.check_circle,
                          size: 16,
                          color: _selectedDebouches.length >= 5
                              ? Colors.white
                              : colorScheme.primary,
                        ),
                        SizedBox(width: 6),
                        Text(
                          '${_selectedDebouches.length}/5',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: _selectedDebouches.length >= 5
                                ? Colors.white
                                : colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),

              // Liste des débouchés avec animation
              Container(
                constraints: BoxConstraints(maxHeight: 300),
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: _filteredDebouches.length,
                  itemBuilder: (context, index) {
                    final debouche = _filteredDebouches[index];
                    final isSelected = _selectedDebouches.contains(debouche);
                    final isDisabled =
                        !isSelected && _selectedDebouches.length >= 5;

                    return TweenAnimationBuilder<double>(
                      duration: Duration(milliseconds: 300 + (index * 50)),
                      tween: Tween(begin: 0.0, end: 1.0),
                      builder: (context, value, child) {
                        return Transform.translate(
                          offset: Offset(20 * (1 - value), 0),
                          child: Opacity(
                            opacity: value,
                            child: AnimatedContainer(
                              duration: Duration(milliseconds: 200),
                              margin: EdgeInsets.only(bottom: 12),
                              child: Card(
                                color: isSelected
                                    ? colorScheme.primaryContainer
                                    : isDisabled
                                    ? Colors.grey.withOpacity(0.3)
                                    : colorScheme.surface,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  side: BorderSide(
                                    color: isSelected
                                        ? colorScheme.primary
                                        : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                                elevation: isSelected ? 8 : 4,
                                child: ListTile(
                                  onTap: isDisabled
                                      ? null
                                      : () => _toggleDebouche(debouche),
                                  leading: AnimatedContainer(
                                    duration: Duration(milliseconds: 200),
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? colorScheme.primary
                                          : colorScheme.primaryContainer,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: isSelected
                                          ? [
                                              BoxShadow(
                                                color: colorScheme.primary
                                                    .withOpacity(0.3),
                                                blurRadius: 6,
                                                offset: const Offset(0, 3),
                                              ),
                                            ]
                                          : null,
                                    ),
                                    child: Icon(
                                      isSelected
                                          ? Icons.check
                                          : Icons.work_outline,
                                      color: isSelected
                                          ? Colors.white
                                          : colorScheme.primary,
                                      size: 22,
                                    ),
                                  ),
                                  title: Text(
                                    debouche,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: isDisabled
                                          ? Colors.grey
                                          : colorScheme.onSurface,
                                    ),
                                  ),
                                  trailing: isSelected
                                      ? Icon(
                                          Icons.check_circle,
                                          color: colorScheme.primary,
                                        )
                                      : null,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: 24),
            ],

            // Résumé de sélection avec animation
            if (_selectedSerie != null) ...[
              TweenAnimationBuilder<double>(
                duration: Duration(milliseconds: 600),
                tween: Tween(begin: 0.0, end: 1.0),
                builder: (context, value, child) {
                  return Transform.scale(
                    scale: 0.9 + (value * 0.1),
                    child: Opacity(
                      opacity: value,
                      child: Container(
                        padding: EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: colorScheme.primary),
                          boxShadow: [
                            BoxShadow(
                              color: colorScheme.primary.withOpacity(0.2),
                              blurRadius: 15,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: colorScheme.primary,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.summarize,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                                SizedBox(width: 16),
                                Text(
                                  'Résumé de votre sélection',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 20),
                            Text(
                              'Série: ${_series.firstWhere((s) => s['abre'] == _selectedSerie)['nom']}',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (_selectedDebouches.isNotEmpty) ...[
                              SizedBox(height: 12),
                              Text(
                                'Débouchés sélectionnés:',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 12),
                              Wrap(
                                spacing: 12,
                                runSpacing: 12,
                                children: _selectedDebouches
                                    .asMap()
                                    .entries
                                    .map(
                                      (entry) => TweenAnimationBuilder<double>(
                                        duration: Duration(
                                          milliseconds: 300 + (entry.key * 100),
                                        ),
                                        tween: Tween(begin: 0.0, end: 1.0),
                                        builder: (context, value, child) {
                                          return Transform.scale(
                                            scale: value,
                                            child: Opacity(
                                              opacity: value,
                                              child: Chip(
                                                label: Text(entry.value),
                                                backgroundColor: colorScheme
                                                    .primaryContainer,
                                                side: BorderSide(
                                                  color: colorScheme.primary,
                                                ),
                                                elevation: 4,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    )
                                    .toList(),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 32),
            ],

            // Bouton de génération avec animation
            if (_selectedSerie != null) ...[
              TweenAnimationBuilder<double>(
                duration: Duration(milliseconds: 800),
                tween: Tween(begin: 0.0, end: 1.0),
                builder: (context, value, child) {
                  return Transform.translate(
                    offset: Offset(0, 30 * (1 - value)),
                    child: Opacity(
                      opacity: value,
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _isGenerating
                              ? null
                              : _generateFormationSheet,
                          icon: _isGenerating
                              ? SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                              : Icon(Icons.picture_as_pdf_rounded, size: 28),
                          label: Text(
                            _isGenerating
                                ? 'Génération en cours...'
                                : 'Générer mon guide d\'orientation',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 24),
                            backgroundColor: colorScheme.primary,
                            foregroundColor: Colors.white,
                            elevation: 8,
                            shadowColor: colorScheme.primary.withOpacity(0.4),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStepHeader(
    String title,
    IconData icon,
    ColorScheme colorScheme,
  ) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: colorScheme.primary, size: 24),
        ),
        SizedBox(width: 16),
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}
