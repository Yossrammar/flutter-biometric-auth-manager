# Flutter Biometric Authentication (Prototype SSO)

Ce projet est un **prototype d’authentification par reconnaissance faciale (SSO)** développé avec **Flutter**.  
Il utilise le package [Dio](https://pub.dev/packages/dio) pour la communication HTTP avec un backend Node.js déployé sur Vercel.  

L’objectif est de gérer :
- L’enregistrement des données biométriques (visages)
- La comparaison de visages pour l’authentification
- La vérification de la disponibilité des emails

---

##  Structure du projet

- `biometric_data_manage.dart` → gestion des appels API pour :
  - Ajouter des données biométriques
  - Comparer des visages
  - Vérifier l’existence d’un email
- `response_faceid.dart` → intégration côté Flutter pour :
  - Vérifier l’email avant enregistrement
  - Ajouter un visage
  - Comparer des visages depuis l’interface utilisateur

---

## 🔑 Fonctionnalités

### Enregistrement des données biométriques
1. **Initialisation** : après saisie de l’email, l’interface FaceGO ouvre la caméra frontale et active un détecteur de visages.
2. **Capture d’images** : l’utilisateur capture jusqu’à trois photos de son visage sous différents angles.
3. **Analyse des images** : les données faciales (bounding box, angles de la tête, landmarks) sont extraites.
4. **Enregistrement** : après trois captures valides, les données biométriques sont sauvegardées.
5. **Fin du processus** : l’utilisateur est redirigé vers la page principale de l’application B2B.

### Authentification par comparaison
1. **Initialisation** : ouverture de l’interface FaceGO avec la caméra frontale et le détecteur.
2. **Capture d’image** : l’utilisateur capture une photo.
3. **Détection** : la zone du visage et les angles de la tête sont extraits.
4. **Comparaison** : les données capturées sont comparées aux profils enregistrés.
5. **Résultat** : 
   -  Authentification réussie si correspondance trouvée.  
   -  Échec sinon, l’utilisateur est notifié.


## Exemple d’utilisation

```dart
final responseFaceID = ResponseFaceID();

// Vérifier si un email existe
bool exists = await responseFaceID.checkEmail("test@example.com");

// Ajouter un visage (simplifié)
String? result = await responseFaceID.addFace(
  boundingBox,
  headEulerAngleX,
  headEulerAngleY,
  headEulerAngleZ,
  landmarks,
  trackingId,
  "test@example.com",
);

// Comparer un visage
Map<String, dynamic>? comparison = await responseFaceID.compareFaces(
  boundingBox,
  headEulerAngleX,
  headEulerAngleY,
  headEulerAngleZ,
  landmarks,
  trackingId,
);
