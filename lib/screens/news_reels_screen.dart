import 'package:flutter/material.dart';

class NewsReelsScreen extends StatefulWidget {
  final List<Map<String, dynamic>> news;
  final int initialIndex;
  const NewsReelsScreen({Key? key, required this.news, this.initialIndex = 0})
    : super(key: key);

  @override
  State<NewsReelsScreen> createState() => _NewsReelsScreenState();
}

class _NewsReelsScreenState extends State<NewsReelsScreen> {
  late PageController _pageController;
  late int currentIndex;
  List<List<Map<String, String>>> commentsList = [];
  List<int> likesList = [];
  List<bool> likedList = [];
  final TextEditingController _commentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: currentIndex);
    // Initialiser likes et commentaires pour chaque actu
    likesList = widget.news.map((n) => n['likes'] as int? ?? 0).toList();
    likedList = List.generate(widget.news.length, (_) => false);
    commentsList = List.generate(
      widget.news.length,
      (i) => [
        {'auteur': 'Sarah', 'texte': 'Super événement !'},
        {'auteur': 'Ali', 'texte': 'Bravo à toute l’équipe.'},
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: widget.news.length,
        onPageChanged: (i) => setState(() => currentIndex = i),
        itemBuilder: (context, i) {
          final actu = widget.news[i];
          return Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (actu['image'] != null)
                    Expanded(
                      child: Image.network(
                        actu['image'],
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  Container(
                    color: Colors.black.withOpacity(0.7),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          actu['titre'] ?? '',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          actu['etablissement'] ?? '',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        SizedBox(height: 8),
                        Text(
                          actu['contenu'] ?? '',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                likedList[i]
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: Colors.red,
                              ),
                              onPressed: () {
                                setState(() {
                                  likedList[i] = !likedList[i];
                                  likesList[i] += likedList[i] ? 1 : -1;
                                });
                              },
                            ),
                            Text(
                              '${likesList[i]} likes',
                              style: TextStyle(color: Colors.white),
                            ),
                            SizedBox(width: 16),
                            Icon(Icons.comment, color: Colors.blue),
                            Text(
                              ' ${commentsList[i].length} commentaires',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Container(
                      color: Colors.black.withOpacity(0.8),
                      child: ListView.builder(
                        itemCount: commentsList[i].length,
                        itemBuilder: (context, j) {
                          final c = commentsList[i][j];
                          return ListTile(
                            leading: CircleAvatar(child: Text(c['auteur']![0])),
                            title: Text(
                              c['auteur'] ?? '',
                              style: TextStyle(color: Colors.white),
                            ),
                            subtitle: Text(
                              c['texte'] ?? '',
                              style: TextStyle(color: Colors.white70),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Container(
                    color: Colors.black.withOpacity(0.9),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _commentController,
                            style: TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              hintText: 'Ajouter un commentaire...',
                              hintStyle: TextStyle(color: Colors.white54),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.send, color: Colors.white),
                          onPressed: () {
                            if (_commentController.text.trim().isNotEmpty) {
                              setState(() {
                                commentsList[i].add({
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
              Positioned(
                top: 40,
                left: 8,
                child: IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
