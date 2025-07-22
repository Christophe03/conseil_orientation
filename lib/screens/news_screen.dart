import 'package:flutter/material.dart';
import 'news_detail_screen.dart';

class NewsScreen extends StatelessWidget {
  NewsScreen({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> news = [
    {
      'id': 1,
      'image':
          'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=400&q=80',
      'titre': 'Journée portes ouvertes',
      'etablissement': 'Université Alpha',
      'date': '2024-06-10',
      'contenu':
          'Venez découvrir nos formations et nos locaux lors de la journée portes ouvertes !',
      'likes': 12,
      'commentaires': 3,
      'posts': [
        {
          'image':
              'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=400&q=80',
          'texte': 'Bienvenue à la journée portes ouvertes !',
          'date': '2024-06-10',
        },
        {
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
          'texte': 'Présentation de la nouvelle bibliothèque.',
          'date': '2024-06-10',
        },
      ],
    },
    {
      'id': 2,
      'image':
          'https://images.unsplash.com/photo-1464983953574-0892a716854b?auto=format&fit=crop&w=400&q=80',
      'titre': 'Forum des métiers',
      'etablissement': 'Lycée Moderne',
      'date': '2024-06-08',
      'contenu':
          'Rencontrez des professionnels et découvrez de nouveaux métiers.',
      'likes': 7,
      'commentaires': 1,
      'posts': [
        {
          'image':
              'https://images.unsplash.com/photo-1464983953574-0892a716854b?auto=format&fit=crop&w=400&q=80',
          'texte': 'Forum des métiers : ouverture !',
          'date': '2024-06-08',
        },
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Actualités')),
      body: ListView.builder(
        itemCount: news.length,
        itemBuilder: (context, i) {
          final actu = news[i];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ListTile(
              leading: actu['image'] != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        actu['image'],
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                      ),
                    )
                  : null,
              title: Text(actu['titre']),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Établissement : ${actu['etablissement']}'),
                  Text('Date : ${actu['date']}'),
                  Text(
                    actu['contenu'],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    children: [
                      Icon(Icons.favorite, size: 16, color: Colors.red),
                      SizedBox(width: 4),
                      Text('${actu['likes']}'),
                      SizedBox(width: 12),
                      Icon(Icons.comment, size: 16, color: Colors.blue),
                      SizedBox(width: 4),
                      Text('${actu['commentaires']}'),
                    ],
                  ),
                ],
              ),
              isThreeLine: true,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => NewsDetailScreen(news: actu),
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
