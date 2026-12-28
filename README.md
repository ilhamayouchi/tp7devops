# TP 7 DevOps — Mon Application Qualité

[![SonarQube Analysis](https://github.com/ilhamayouchi/tp7devops/actions/workflows/sonarqube.yml/badge.svg)](https://github.com/ilhamayouchi/tp7devops/actions/workflows/sonarqube.yml)

Ce TP compare deux versions d’une application Java 17 avec JUnit 5, JaCoCo et SonarQube.

## Résultats mesurés

| Indicateur | [Avant](avant/mesures.json) | [Intermédiaire](apres/mesures.json) |
|---|---:|---:|
| Couverture | 12,5 % | 100 % |
| Bugs | 1 | 0 |
| Défauts de maintenabilité | 7 | 1 |
| Vulnérabilités | 0 | 0 |
| Points de sécurité à examiner | 1 | 0 |
| Duplication | 0 % | 0 % |
| Dette technique | 37 min | 5 min |

La [première analyse](https://github.com/ilhamayouchi/tp7devops/actions/runs/52300795392) signale une division par zéro (règle S3518). La chaîne fictive déclenche une revue de sécurité. La version corrigée vérifie le diviseur, supprime les variables inutilisées et utilise un journal. Quatre tests couvrent le message, la division entière, le refus du zéro et le lancement.

![Analyse initiale](avant/tableau.png)

La [deuxième analyse](https://github.com/ilhamayouchi/tp7devops/actions/runs/52301402909) conserve un avertissement S2629. La dernière modification diffère la construction du message de bienvenue jusqu’à son affichage. La [dernière analyse](https://github.com/ilhamayouchi/tp7devops/actions/runs/52301920835) confirme 100 % de couverture, zéro problème ouvert et zéro minute de dette technique. [Mesures finales](final/mesures.json)

![Résultat final](final/tableau.png)

## Exécution locale

Avec Java 17 et Maven, lancer à la racine du dépôt :

```bash
mvn clean verify
java -cp target/classes com.example.App
```

Ouvrir `target/site/jacoco/index.html` pour consulter le détail de la couverture. Pour une analyse locale avec SonarScanner CLI, créer le projet `mon-app-qualite` sur le serveur local, définir `SONAR_TOKEN` dans l’environnement puis lancer `sonar-scanner -Dsonar.host.url=http://localhost:9000`.

## GitHub Actions

Le [workflow](.github/workflows/sonarqube.yml) analyse les push sur `main` et `develop` et les pull requests vers `main`. Il démarre un serveur SonarQube 10.6 isolé pour le TP, change le mot de passe initial, crée le projet et génère un jeton d’analyse temporaire. Le serveur est supprimé après chaque exécution. Cette version ancienne est réservée à la démonstration. Les rapports et captures sont dans l’artefact **qualite**.

Le [Quality Gate initial](avant/gate.json) indique OK sans condition évaluée sur le nouveau code. Le workflow vérifie donc aussi le code global après correction. Il exige au moins 80 % de couverture, moins de 3 % de duplication, aucun bug et aucune vulnérabilité.

Pour conserver un historique sur un serveur permanent accessible depuis GitHub, créer le projet et configurer la variable Actions `SONAR_HOST_URL` et le secret `SONAR_TOKEN`. Ce mode facultatif est désactivé par défaut.

