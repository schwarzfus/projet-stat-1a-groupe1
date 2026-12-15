---
bibliography: refs.bib
citeproc: false
nocite: "@*"
format:
  html:
    code-tools: true
  typst:
    papersize: a4
    margin:
      x: 1.5cm
      y: 2.0cm
    section-numbering: 1.1.a
    mainfont: "Libertinus Serif"
    fontsize: 11pt
---

```{r}
#| label: libraries-list
#| echo: false

library(ggplot2)
```

```{=typst}
#import "model.typ": project_template

#show: body => project_template(
  title: [Créer un rapport de projet\ avec Quarto et Typst],
  team: [Équipe 8],
  authors: ([Jean-Guy Badiane], [Serena Williams], [François Pignon], [Anne Hathaway]),
  tutor: [Philippe Lucas],
  project: [Projet Statistique de 1ère année - Année 2025-2026],
  body
)
```

## Introduction {.unnumbered}

Je commence toujours par une introduction que je ne numérote pas avec la propriété `unumbered`. Dans l'idéal, je trouve une phrase d'accroche en citant par exemple une actualité ou un fait marquant en rapport avec le sujet. Je présente le contexte, puis j'expose la problématique et le plan.

Ce rapport est rédigé en utilisant Quarto et Typst.


{{< pagebreak >}}

## Quarto et Typst

### Typst

[Typst](https://typst.app/){target="_blank"} est un nouveau système de composition de documents conçu pour remplacer LaTeX. Il se distingue par une syntaxe moderne, intuitive et une compilation quasi instantanée. Il offre une gestion fluide des polices et une mise en page élégante, tout en permettant de créer des templates personnalisés avec une logique de programmation simplifiée.

### Quarto

[Quarto](https://quarto.org/){target="_blank"} est un système de publication scientifique multi-langage qui permet de mélanger texte (Markdown) et code exécutable (Python, R, Julia). Il agit comme un orchestrateur capable de transformer un document unique en formats variés (HTML, diapo, PDF...). Sa force réside dans la reproductibilité totale des analyses et des graphiques.

### Typst inclus dans Quarto

Typst est désormais intégré nativement dans Quarto, offrant une flexibilité d'utilisation à trois niveaux : 

- un moteur de rendu automatique pour vos fichiers *.qmd*
- la possibilité d'injecter directement du code Typst dans votre texte
- via des fichiers `.typ` pour créer des templates

<https://quarto.org/docs/output-formats/typst.html>{target="_blank"}


::: {.callout-important}
Je n'oublie pas de faire une petite phrase de transition.
:::

Après avoir typst et Quarto, nous allons utiliser ces outils pour créer un rapport de projet.

{{< pagebreak >}}

## Créer un rapport de projet

La majorité de ce rapport est rédigée en utilisant le *markdown*. Cependant il arrive que cela ne soit pas suffisant pour avoir une gestion fine du rendu.

Par exemple pour obtenir une page de garde propre, nous allons utiliser directement du code *typst*

### La page de garde

Ce code est placé au début de ce document et permet de créer la page de garde et la table des matières.

````
```{=typst}
#import "model.typ": project_template

#show: body => project_template(
  title: [Créer un rapport de projet\ avec Quarto et Typst],
  team: [Équipe 8],
  authors: ([Jean-Guy Badiane], [Serena Williams], [François Pignon], [Anne Hathaway]),
  tutor: [Philippe Lucas],
  project: [Projet Statistique de 1ère année - Année 2025-2026],
  body
)
```
````

### Comment ça fonctionne

Nous commençons par importer le fichier [model.typ](./model.typ){target="_blank"} et sa fonction nommée *project_template*. Celle-ci contient le code typst pour créer une belle page de garde.

Ensuite nous appelons cette fonction avec les paramètres adéquats pour générer la page de garde.

::: {.callout-tip}
Vous noterez que cela permet de gérer également la numérotation des pages à partir de l'introduction.
:::

[Remarque :]{.underline} le code a été déplacé dans le fichier *model.typ* pour alléger ce document et séparer le fond et la forme. Mais le résultat serait le même si vous remplaciez l'import par tout le contenu du fichier *model.typ*.



## Quelques exemples de mise en forme

### Police

`quarto typst fonts` pour afficher la liste des polices disponibles sur votre machine.


### Code

```{.sql}
SELECT *
  FROM user
 WHERE 1 = 1
```

#### Code R exécuté

Nous pouvons exécuter du code R et en afficher le résultat

```{r}
#| label: fig-maze
#| fig-align: center
#| fig-cap: Un labyrinthe
#| echo: false

n <- 2000
theta <- seq(1, 8 * pi, length.out = n)

r <- 0.5 * theta
x1 <- r * cos(theta)
y1 <- r * sin(theta)
x2 <- r * cos(theta + pi)
y2 <- r * sin(theta + pi)

data_maze <- rbind(data.frame(x = x1, y = y1, id = 1),
                   data.frame(x = x2, y = y2, id = 2))

ggplot(data_maze, aes(x, y, group = id)) +
  geom_path(color = "darkcyan", linewidth = 1.5) +
  theme_void()
```

Je cite la @fig-maze.

### Liste

- Paper-based exam
- Duration: 1h30
- 1 handwritten A4 sheet (front and back) allowed
- No calculator

### Tableau

| Modifier                | Same Class | Same Package | Subclasses  |  Everywhere   |
|-------------------------|------------|--------------|-------------|---------------|
| public                  | ✅         | ✅          | ✅          | ✅           |
| protected               | ✅         | ✅          | ✅          | ❌           |
| *default* (no modifier) | ✅         | ✅          | ❌          | ❌           |
| private                 | ✅         | ❌          | ❌          | ❌           |

: Java méthods visibility {#tbl-java-visibility .bordered}

---

Comme indiqué ici @tbl-java-visibility, c'est facile de citer un tableau.

### Images

Normalement vous n'avez pas besoin d'intégrer souvent des images, car vos figures peuvent être générées directement par du code R ou Python.

![](./img/ensai_logo.png){fig-align="center" width="50%"}


### Callout blocks


::: {.callout-note}
Les callout blocks servent à casser la monotonie visuelle et à hiérarchiser l'information.

Leurs intérêts principaux sont :

- Attirer l'attention sur des points cruciaux (avertissements, notes, astuces).
- Structurer la lecture en isolant des éléments spécifiques (définitions, conseils, exemples).
- Améliorer la lisibilité en créant des zones de respiration visuelle dans un texte dense.
:::

### Formules

- with one `$` : inline $\overline{X}_n = \frac{1}{n} \sum_{i=1}^{n}X_{i}$
- with two `$$`: $$\tilde{S}^2 = \frac{1}{n} \sum_{i=1}^{n}(X_{i} - \overline{X}_n)^{2}$$

{{< pagebreak >}}

## Bonnes pratiques

### Rédaction

- Evitez la forme passive
- On a ➡️ Nous avons

::: {.callout-warning}
RELISEZ-VOUS !!!
:::




### Figures

- Titre, Numéro, Source, Champ, Note de lecture
- Elle doit être citée dans le texte
- Elle doit pourvoir être comprise seule sans lire le texte

### Graphique

- Je choisis le type le mieux adapté
- J'utilise une palette de couleurs harmonisées

### Références bibliographique

::: {.callout-important}
Citer des références bibliographiques permet de situer notre projet dans un cadre plus large. Cela montre que nous maîtrisons le sujet et que nous avons pris connaissance des travaux de nos pairs. Une bibliographie riche et pertinente démontre la profondeur de notre recherche documentaire.
:::

Comme le spécifie cet article [@prospect_theory], la Prospect Theory c'est cool.



{{< pagebreak >}}

## Conclusion {.unnumbered}

Je ne rappelle pas un à un tous les résultats obtenus.

Je fais un bilan, est-ce que ça répond à mes questions, est-ce que ça confirme.

Quelles sont les limites ? Comment faire pour aller plus loin ?



{{< pagebreak >}}

## Annexes {.unnumbered}

J'ajoute ici les éléments utiles pour la compréhension mais trop lourds pour la lecture fluide.

{{< pagebreak >}}
