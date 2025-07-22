import 'package:flutter/material.dart';

class NewsDetailScreen extends StatefulWidget {
  final Map<String, dynamic> news;
  const NewsDetailScreen({Key? key, required this.news}) : super(key: key);

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
  int currentIndex = 0;
  int likes = 0;
  bool liked = false;
  List<Map<String, String>> comments = [];
  final TextEditingController _commentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    likes = widget.news['likes'] ?? 0;
    comments = [
      {'auteur': 'Sarah', 'texte': 'Super événement !'},
      {'auteur': 'Ali', 'texte': 'Bravo à toute l’équipe.'},
    ];
  }

  @override
  Widget build(BuildContext context) {
    final posts = widget.news['posts'] as List;
    final post = posts[currentIndex];
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.news['etablissement'] ?? ''),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              itemCount: posts.length,
              controller: PageController(initialPage: currentIndex),
              onPageChanged: (i) => setState(() => currentIndex = i),
              itemBuilder: (context, i) {
                final p = posts[i];
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (p['image'] != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          p['image'],
                          height: 260,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        p['texte'] ?? '',
                        style: TextStyle(fontSize: 18),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(p['date'] ?? '', style: TextStyle(color: Colors.grey)),
                  ],
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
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
              SizedBox(width: 24),
              Icon(Icons.comment, color: Colors.blue),
              Text(' ${comments.length} commentaires'),
            ],
          ),
          Divider(),
          Expanded(
            child: ListView.builder(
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
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    decoration: InputDecoration(
                      hintText: 'Ajouter un commentaire...',
                    ),
                  ),
                ),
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
        ],
      ),
    );
  }
}
