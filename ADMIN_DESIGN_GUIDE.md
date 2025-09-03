# Guide de Design des Écrans d'Administration

## 🎨 **Design Uniforme**

Tous les écrans d'administration suivent maintenant le même design pour une expérience utilisateur cohérente.

## 📋 **Structure Commune**

### 1. **AppBar**
- **Couleur de fond** : Spécifique à chaque module
- **Titre** : "Gestion des [Module]"
- **Bouton d'action** : Icône + (ajouter) / × (fermer) dans les actions

### 2. **Formulaire Expansible**
- **Affichage** : Conditionnel avec `_showAddForm`
- **Couleur de fond** : Couleur du module avec opacité 0.1
- **Bordure** : Couleur du module avec opacité 0.2
- **Champs** : OutlineInputBorder avec icônes
- **Validation** : Messages d'erreur en français
- **Boutons** : Enregistrer (couleur du module) + Annuler

### 3. **Liste des Éléments**
- **StreamBuilder** : Temps réel avec Firestore
- **États** : Loading, Error, Empty, Success
- **Cards** : Avec ListTile et PopupMenuButton
- **Actions** : Modifier, Supprimer

## 🎯 **Couleurs par Module**

| Module | Couleur | Code |
|--------|---------|------|
| **Stories** | Purple | `Colors.purple` |
| **Posts** | Blue | `Colors.blue` |
| **Stages** | Orange | `Colors.orange` |
| **Bourses** | Green | `Colors.green` |

## 📱 **Composants Réutilisables**

### Formulaire Standard
```dart
Container(
  padding: EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: [MODULE_COLOR].withOpacity(0.1),
    border: Border(
      bottom: BorderSide(color: [MODULE_COLOR].withOpacity(0.2)),
    ),
  ),
  child: SingleChildScrollView(
    child: Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ajouter un nouveau [ITEM]',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: [MODULE_COLOR],
            ),
          ),
          // Champs du formulaire...
        ],
      ),
    ),
  ),
)
```

### Champ de Formulaire Standard
```dart
TextFormField(
  controller: _controller,
  decoration: InputDecoration(
    labelText: 'Label *',
    border: OutlineInputBorder(),
    prefixIcon: Icon(Icons.icon_name),
  ),
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Le champ est requis';
    }
    return null;
  },
)
```

### Bouton d'Action Standard
```dart
ElevatedButton(
  onPressed: _isLoading ? null : _saveFunction,
  child: _isLoading
      ? CircularProgressIndicator(color: Colors.white)
      : Text('Enregistrer'),
  style: ElevatedButton.styleFrom(
    backgroundColor: [MODULE_COLOR],
    foregroundColor: Colors.white,
    padding: EdgeInsets.symmetric(vertical: 16),
  ),
)
```

### Card d'Élément Standard
```dart
Card(
  margin: EdgeInsets.only(bottom: 16),
  child: ListTile(
    leading: ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        item['image'] ?? 'default_image_url',
        width: 60,
        height: 60,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: 60,
            height: 60,
            color: Colors.grey[300],
            child: Icon(Icons.default_icon, color: Colors.grey),
          );
        },
      ),
    ),
    title: Text(
      item['title'] ?? 'Sans titre',
      style: TextStyle(fontWeight: FontWeight.bold),
    ),
    subtitle: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item['description'] ?? '',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        // Métadonnées spécifiques...
      ],
    ),
    trailing: PopupMenuButton(
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'edit',
          child: Row(
            children: [
              Icon(Icons.edit, color: Colors.blue),
              SizedBox(width: 8),
              Text('Modifier'),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              Icon(Icons.delete, color: Colors.red),
              SizedBox(width: 8),
              Text('Supprimer'),
            ],
          ),
        ),
      ],
      onSelected: (value) {
        if (value == 'edit') {
          // Fonctionnalité à venir
        } else if (value == 'delete') {
          _deleteFunction(item['id']);
        }
      },
    ),
  ),
)
```

## 🔧 **Fonctionnalités Communes**

### 1. **Gestion des Images**
- Sélection depuis la galerie
- Prévisualisation
- Suppression
- Upload vers ImgBB

### 2. **Validation des Données**
- Champs requis
- Format de date (YYYY-MM-DD)
- Messages d'erreur en français

### 3. **Gestion d'État**
- Loading pendant les opérations
- Messages de succès/erreur
- Réinitialisation automatique

### 4. **Suppression avec Confirmation**
- Dialog de confirmation
- Gestion des erreurs
- Feedback utilisateur

## 📊 **États de l'Interface**

### Loading
```dart
Center(child: CircularProgressIndicator())
```

### Error
```dart
Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(Icons.error, size: 64, color: Colors.red),
      SizedBox(height: 16),
      Text('Erreur: ${error}'),
      SizedBox(height: 16),
      ElevatedButton(
        onPressed: () => setState(() {}),
        child: Text('Réessayer'),
      ),
    ],
  ),
)
```

### Empty
```dart
Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(Icons.module_icon, size: 64, color: Colors.grey),
      SizedBox(height: 16),
      Text(
        'Aucun [item] disponible',
        style: TextStyle(fontSize: 18, color: Colors.grey),
      ),
      SizedBox(height: 8),
      Text(
        'Ajoutez votre premier [item] !',
        style: TextStyle(color: Colors.grey),
      ),
    ],
  ),
)
```

## 🎨 **Messages Utilisateur**

### SnackBar de Succès
```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Row(
      children: [
        Icon(Icons.check_circle, color: Colors.white),
        SizedBox(width: 12),
        Text('[Item] ajouté avec succès !'),
      ],
    ),
    backgroundColor: Colors.green,
    behavior: SnackBarBehavior.floating,
  ),
)
```

### SnackBar d'Erreur
```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('Erreur: $error'),
    backgroundColor: Colors.red,
    behavior: SnackBarBehavior.floating,
  ),
)
```

## ✅ **Checklist d'Uniformisation**

- [ ] AppBar avec couleur du module
- [ ] Bouton d'action dans l'AppBar
- [ ] Formulaire expansible
- [ ] Champs avec validation
- [ ] Gestion des images
- [ ] Boutons d'action standardisés
- [ ] Liste avec StreamBuilder
- [ ] Cards avec ListTile
- [ ] PopupMenuButton pour actions
- [ ] États Loading/Error/Empty
- [ ] Messages utilisateur cohérents
- [ ] Suppression avec confirmation

## 🔄 **Modules à Uniformiser**

- [x] **Stories** - ✅ Complété
- [x] **Bourses** - ✅ Complété
- [ ] **Posts** - À faire
- [ ] **Stages** - À faire

## 📝 **Notes d'Implémentation**

1. **Couleurs** : Utiliser les couleurs spécifiques à chaque module
2. **Icônes** : Choisir des icônes appropriées pour chaque type de contenu
3. **Validation** : Adapter les règles de validation selon les besoins
4. **Métadonnées** : Afficher les informations pertinentes dans les cards
5. **Performance** : Utiliser StreamBuilder pour les mises à jour en temps réel 