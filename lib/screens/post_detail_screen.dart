import 'package:flutter/material.dart';

class PostDetailScreen extends StatefulWidget {
  final Map<String, dynamic> post;
  const PostDetailScreen({Key? key, required this.post}) : super(key: key);

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  bool liked = false;
  int likes = 0;
  List<Map<String, String>> comments = [];
  final TextEditingController _commentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    likes = widget.post['likes'] ?? 0;
    // Simuler quelques commentaires
    comments = [
      {'auteur': 'Sarah', 'texte': 'Information très utile, merci !'},
      {'auteur': 'Ali', 'texte': 'Est-ce que quelquun sait quand les inscriptions commencent ?'},
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.post['author'] ?? ''),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image principale
            if (widget.post['image'] != null)
              Image.network(
                widget.post['image'],
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              
            // Titre et contenu
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.post['title'] ?? '',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    widget.post['date'] ?? '',
                    style: TextStyle(color: Colors.grey),
                  ),
                  SizedBox(height: 16),
                  Text(
                    widget.post['content'] ?? '',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
            
            // Likes et commentaires
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(
                      liked ? Icons.favorite : Icons.favorite_border,
                      color: Colors.red,
                    ),
                    onPressed: () {
                      setState(() {
                        liked = !liked;
                        likes += liked ? 1 : -1;
                      });
                    },
                  ),
                  Text('$likes likes'),
                  SizedBox(width: 16),
                  Icon(Icons.comment, color: Colors.blue),
                  Text(' ${comments.length} commentaires'),
                ],
              ),
            ),
            
            Divider(),
            
            // Section commentaires
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Commentaires',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            
            // Liste des commentaires
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: comments.length,
              itemBuilder: (context, i) {
                final c = comments[i];
                return ListTile(
                  leading: CircleAvatar(child: Text(c['auteur']![0])),
                  title: Text(c['auteur'] ?? ''),
                  subtitle: Text(c['texte'] ?? ''),
                );
              },
            ),
            
            // Champ pour ajouter un commentaire
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _commentController,
                      decoration: InputDecoration(
                        hintText: 'Ajouter un commentaire...',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  IconButton(
                    icon: Icon(Icons.send, color: Theme.of(context).primaryColor),
                    onPressed: () {
                      if (_commentController.text.trim().isNotEmpty) {
                        setState(() {
                          comments.add({
                            'auteur': 'Moi',
                            'texte': _commentController.text.trim(),
                          });
                          _commentController.clear();
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}