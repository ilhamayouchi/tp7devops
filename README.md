# TP 7 DevOps : Analyse de la qualité du code avec SonarQube dans une chaîne CI/CD

Ce TP compare deux versions d’une application Java 17 avec JUnit 5, JaCoCo et SonarQube.

## Screnshots : 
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



