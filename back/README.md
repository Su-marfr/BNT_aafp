# BNT — Backend API (Vapor & MySQL)

API REST développée avec **Vapor 4**, **Fluent** et **MySQL** pour l'application mobile iOS **BNT** (Suivi de la Nutrition et de l'Activité Physique).

## Fonctionnalités
- **Base de données** : MySQL avec Fluent ORM et migrations automatisées (dont `SeedData` pour les aliments de base).
- **Authentification** : Hashage des mots de passe avec `Bcrypt` et sécurisation des routes par **JWT**.
- **CORS** : Configuré pour autoriser les requêtes depuis l'application mobile.

## Lancer le projet
```bash
swift build
swift run App migrate
swift run
```

## Endpoints de l'API

Toutes les routes marquées **JWT** nécessitent l'en-tête :
`Authorization: Bearer <token>`

| Méthode | Endpoint | Auth | Description |
| :--- | :--- | :--- | :--- |
| `POST` | `/auth/register` | Public | Créer un compte et obtenir un token JWT |
| `POST` | `/auth/login` | Public | Se connecter et obtenir un token JWT |
| `GET` | `/users/me` | JWT | Récupérer le profil de l'utilisateur connecté |
| `PUT` | `/users/me` | JWT | Modifier le profil, le poids, la taille ou le mot de passe |
| `GET` | `/goals/me` | JWT | Récupérer les objectifs nutritionnels et sportifs |
| `PUT` | `/goals/me` | JWT | Mettre à jour les objectifs (`Auto (BMR)` ou `Custom`) |
| `GET` | `/foods?search=` | JWT | Lister ou rechercher des aliments |
| `POST` | `/foods` | JWT | Créer un aliment personnalisé |
| `GET` | `/meals?date=YYYY-MM-DD` | JWT | Lister les repas (filtrables par date) |
| `POST` | `/meals` | JWT | Ajouter un repas (calcul automatique des calories et macros) |
| `DELETE` | `/meals/:id` | JWT | Supprimer un repas |
| `GET` | `/summary/daily?date=YYYY-MM-DD` | JWT | Bilan journalier complet pour le tableau de bord |
| `GET` | `/activities?type=&minDuration=&date=` | JWT | Lister les activités physiques avec filtres |
| `POST` | `/activities` | JWT | Ajouter une activité (calcul auto des calories si omises) |
| `DELETE` | `/activities/:id` | JWT | Supprimer une activité |
| `GET` | `/notifications` | JWT | Lister les notifications de l'utilisateur |
| `PATCH` | `/notifications/:id/read` | JWT | Marquer une notification comme lue |

### Exemples de requêtes JSON (Body)

**Inscription (`POST /auth/register`)**
```json
{
  "firstName": "Ophelia",
  "lastName": "Pasquette",
  "email": "ophelia@test.com",
  "password": "Password123",
  "confirmPassword": "Password123"
}
```

**Ajout d'un repas (`POST /meals`)**
```json
{
  "mealType": "Lunch",
  "mealDate": "2026-12-11T12:30:00Z",
  "notes": "Déjeuner",
  "items": [
    {
      "foodID": "UUID-DE-L-ALIMENT",
      "quantityGrams": 150.0
    }
  ]
}
```

**Ajout d'une activité (`POST /activities`)**
```json
{
  "activityType": "Cardio",
  "title": "Course à pied",
  "durationMinutes": 30,
  "caloriesBurned": null,
  "activityDate": "2026-12-11T08:00:00Z",
  "notes": "5 km"
}
```

**Mise à jour des objectifs (`PUT /goals/me`)**
```json
{
  "calculationMethod": "Custom",
  "dailyCalorieTarget": 1900,
  "dailyProteinTargetG": 140,
  "dailyCarbohydrateTargetG": 210,
  "dailyFatTargetG": 55,
  "weeklySessionsTarget": 4,
  "weeklyDurationMinutesTarget": 180,
  "weeklyCaloriesBurnedTarget": 1500
}
```