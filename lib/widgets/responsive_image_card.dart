import 'package:flutter/material.dart';
import 'adaptive_image.dart';

/// Widget de carte responsive pour afficher les images sans overflow
class ResponsiveImageCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String description;
  final VoidCallback? onTap;
  final double? maxHeight;
  final double? maxWidth;
  final EdgeInsets? margin;
  final double elevation;
  final BorderRadius? borderRadius;

  const ResponsiveImageCard({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.description,
    this.onTap,
    this.maxHeight,
    this.maxWidth,
    this.margin,
    this.elevation = 4.0,
    this.borderRadius,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final cardWidth = maxWidth ?? screenSize.width * 0.9;
    final cardHeight = maxHeight ?? 300.0;

    return Container(
      width: cardWidth,
      height: cardHeight,
      margin: margin ?? EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Card(
        elevation: elevation,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius ?? BorderRadius.circular(12.0),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius ?? BorderRadius.circular(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image avec hauteur fixe pour éviter l'overflow
              ClipRRect(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(borderRadius?.topLeft.x ?? 12.0),
                ),
                child: SizedBox(
                  height: cardHeight * 0.6, // 60% de la hauteur pour l'image
                  width: double.infinity,
                  child: ImgBBImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    placeholder: Container(
                      color: Colors.grey[200],
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(),
                            SizedBox(height: 8),
                            Text(
                              'Chargement...',
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                    ),
                    errorWidget: Container(
                      color: Colors.grey[200],
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.broken_image,
                              size: 48,
                              color: Colors.grey[400],
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Image non disponible',
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Contenu textuel avec hauteur fixe
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Titre avec limite de lignes
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 8),

                      // Description avec limite de lignes
                      Expanded(
                        child: Text(
                          description,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),

                      // Indicateur ImgBB
                      Row(
                        children: [
                          Icon(Icons.storage, size: 14, color: Colors.blue),
                          SizedBox(width: 4),
                          Text(
                            'ImgBB',
                            style: TextStyle(
                              color: Colors.blue,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Widget de liste responsive pour éviter les overflows
class ResponsiveImageList extends StatelessWidget {
  final List<Map<String, dynamic>> items;
  final String title;
  final Function(Map<String, dynamic>)? onItemTap;
  final bool showTitle;

  const ResponsiveImageList({
    Key? key,
    required this.items,
    required this.title,
    this.onItemTap,
    this.showTitle = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTitle) ...[
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue[800],
              ),
            ),
          ),
          SizedBox(height: 8),
        ],

        // Liste avec hauteur fixe pour éviter l'overflow
        Container(
          height: 320, // Hauteur fixe pour la liste
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 8.0),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return ResponsiveImageCard(
                imageUrl: item['image'] ?? '',
                title: item['title'] ?? '',
                description: item['description'] ?? '',
                maxWidth: 280,
                maxHeight: 300,
                onTap: onItemTap != null ? () => onItemTap!(item) : null,
              );
            },
          ),
        ),
      ],
    );
  }
}

/// Widget de grille responsive
class ResponsiveImageGrid extends StatelessWidget {
  final List<Map<String, dynamic>> items;
  final String title;
  final Function(Map<String, dynamic>)? onItemTap;
  final int crossAxisCount;
  final double childAspectRatio;

  const ResponsiveImageGrid({
    Key? key,
    required this.items,
    required this.title,
    this.onItemTap,
    this.crossAxisCount = 2,
    this.childAspectRatio = 0.8,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.blue[800],
            ),
          ),
        ),

        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: childAspectRatio,
            crossAxisSpacing: 12.0,
            mainAxisSpacing: 12.0,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return ResponsiveImageCard(
              imageUrl: item['image'] ?? '',
              title: item['title'] ?? '',
              description: item['description'] ?? '',
              onTap: onItemTap != null ? () => onItemTap!(item) : null,
              maxHeight: 200,
            );
          },
        ),
      ],
    );
  }
}
