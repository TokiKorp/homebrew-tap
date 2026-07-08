# TokiKorp Homebrew Tap

Cask Homebrew pour installer [Tokidachi](https://github.com/TokiKorp/tokidashi), le compagnon de bureau, sur macOS sans compiler les sources.

## Installation

```bash
brew tap tokikorp/tap
brew install --cask tokidachi
```

L'app n'est pas notarisée par Apple ; le cask retire automatiquement l'attribut de quarantaine à l'installation, donc aucune manipulation `xattr` n'est nécessaire.

## Mise à jour

```bash
brew update
brew upgrade --cask tokidachi
```

Si `brew update` échoue sur ce tap ou que le cask semble introuvable après un premier `brew tap`, la copie locale est probablement corrompue : `brew untap tokikorp/tap` puis `brew tap tokikorp/tap` pour la retélécharger proprement.

## Cask

Le fichier `Casks/tokidachi.rb` est régénéré automatiquement par la CI de [tokidachi](https://github.com/TokiKorp/tokidashi/blob/main/.github/workflows/release.yml) à chaque nouvelle release publiée.
