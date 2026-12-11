<div align="center">

<img src="assets/images/icon.png" alt="Qinghuan Box" width="96">

# Qinghuan Box

**Une boîte à outils de proxy locale open source conçue pour les jeunes**
Routage par règles · Abonnements · Proxy par application · Inspecteur de requêtes
Tout fonctionne sur l'appareil. Sans publicité ni collecte de données.

[简体中文](README_zh_CN.md) · [English](README.md) · [Español](README_es.md) · [Русский](README_ru.md) · [العربية](README_ar.md) · **Français** · [日本語](README_ja.md) · [한국어](README_ko.md)

[![Release](https://img.shields.io/github/v/release/Xihuan520/Qinghuan-Box?style=flat-square&label=release)](https://github.com/Xihuan520/Qinghuan-Box/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/Xihuan520/Qinghuan-Box/total?style=flat-square&logo=github)](https://github.com/Xihuan520/Qinghuan-Box/releases)
[![License](https://img.shields.io/github/license/Xihuan520/Qinghuan-Box?style=flat-square)](LICENSE)

[Télécharger](#télécharger) · [Installation](#installation) · [Utilisation](#utilisation) · [Compiler depuis les sources](#compiler-depuis-les-sources) · [Avertissement](#avertissement)

</div>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="snapshots/preview-dark.png">
  <img alt="Interface réelle de Qinghuan Box : tableau de bord, proxys et outils" src="snapshots/preview.png" width="100%">
</picture>

## Introduction

Qinghuan Box est une boîte à outils de proxy locale open source publiée sous la licence GPL-3.0 et maintenue par **Feng Qinghuan**.

Elle propose le routage par règles, la gestion des abonnements, le proxy par application et l'inspection des requêtes. Toute la configuration et les données restent sur l'appareil. Il n'y a ni publicité, ni collecte de données personnelles, ni module de suivi ou d'analyse.

> Ce logiciel ne fournit **aucun nœud proxy, lien d'abonnement ou service d'accès réseau**. Les abonnements et les nœuds doivent être achetés séparément auprès d'un fournisseur.

## Fonctionnalités

- **Routage par règles** : par domaine, IP, GeoIP et GeoSite, avec les modes Règles / Global / Direct.
- **Abonnements** : import, mise à jour et bascule entre plusieurs profils, avec éditeur intégré et scripts de remplacement.
- **Proxy par application** : politiques de proxy individuelles pour chaque application (per-app proxy sur Android).
- **Inspecteur de requêtes** : connexions, requêtes, requêtes DNS et journaux en temps réel.
- **Plusieurs protocoles** : basé sur le noyau mihomo (Clash.Meta), avec les protocoles courants et le transfert UDP/QUIC.
- **Sauvegarde et restauration** : fichiers locaux et WebDAV.
- **Multilingue** : chinois simplifié, anglais, espagnol, russe, arabe, français, japonais et coréen ; l'arabe prend pleinement en charge la mise en page RTL.
- **Local d'abord** : les données sont stockées sur l'appareil ; rien n'est envoyé, suivi ou annoncé.

## Télécharger

Obtenez la dernière version sur [GitHub Releases](https://github.com/Xihuan520/Qinghuan-Box/releases).

| Plateforme | Version actuelle | Remarques |
| --- | --- | --- |
| Android | `Qinghuan-Box-0.9.5-arm64-ar.apk` (arm64-v8a) | La plupart des téléphones utilisent arm64 |
| Windows / macOS / Linux | Compiler depuis les sources | Voir les instructions de compilation |

> Ce paquet est signé avec une clé de débogage. Si un autre Qinghuan Box / FlClash signé différemment est déjà installé, désinstallez-le d'abord (des signatures différentes ne peuvent pas se remplacer).

## Installation

1. Téléchargez l'APK correspondant à votre architecture et installez-le ; autorisez « Installer des applications inconnues » si demandé.
2. Au premier lancement, lisez et acceptez l'**avertissement** ; certaines versions demandent de saisir une phrase de confirmation.
3. Importez votre abonnement ou vos nœuds dans « Profils », puis activez le proxy depuis le tableau de bord.
4. L'installation, la mise à niveau sur place et le changement de langue ont été vérifiés sur un vivo iQOO 7 (Android 12).

- Paquet : `com.follow.clash.dev`
- versionName : `0.9.5`
- versionCode : `2026121202`

## Utilisation

**Importer un profil via un lien.** Les schémas tels que `clash://install-config?url=<lien d'abonnement encodé en URL>` sont pris en charge.

```text
clash://install-config?url=<lien d'abonnement encodé en URL>
```

**Automatisation sur Android.** Des applications comme Tasker ou MacroDroid peuvent envoyer ces actions :

```text
com.follow.clash.action.START
com.follow.clash.action.STOP
com.follow.clash.action.TOGGLE
```

Vous pouvez aussi les déclencher via adb :

```bash
adb shell am start -a com.follow.clash.action.TOGGLE
```

## Compiler depuis les sources

Vous avez besoin de [Flutter](https://docs.flutter.dev/get-started/install) 3.50, [Go](https://go.dev/dl/) 1.27 et [Rust](https://www.rust-lang.org/) (via rustup). Android peut être compilé sur n'importe quel système ; les versions bureau doivent être compilées sur le système d'exploitation correspondant.

```bash
git clone --recursive https://github.com/Xihuan520/Qinghuan-Box.git
cd Qinghuan-Box
flutter pub get
dart run tool/package.dart android   # ou windows, macos, linux
```

L'APK Android est généré dans `build/app/outputs/flutter-apk/`. Le noyau Go et les bibliothèques Rust sont compilés pendant la construction Flutter.

## Avertissement

1. Qinghuan Box est une boîte à outils de proxy locale open source construite sur des noyaux open source, sous licence GPL-3.0 et maintenue par Feng Qinghuan.
2. Ce logiciel ne fournit aucun nœud proxy, lien d'abonnement ou service d'accès réseau ; ceux-ci doivent être achetés séparément auprès d'un fournisseur.
3. Les utilisateurs doivent respecter les lois et réglementations de leur région et utiliser le logiciel légalement ; il ne doit pas être utilisé à des fins illégales.
4. Les abonnements, informations sur les nœuds, règles, icônes, thèmes et autres contenus tiers sont fournis par des tiers ; le logiciel ne garantit pas leur légalité, leur exactitude, leur sécurité ou leur intégrité.
5. Le logiciel est fourni « tel quel », sans garantie expresse ou implicite. Dans toute la mesure permise par la loi, l'auteur n'est pas responsable des dommages directs ou indirects liés à son utilisation.
6. Toutes les configurations, abonnements et règles sont stockés localement sur l'appareil et gérés par l'utilisateur ; les politiques de confidentialité des fournisseurs de proxy tiers relèvent de leur responsabilité.

> L'avertissement complet affiché au premier lancement fait foi.

## Confidentialité et données

Le logiciel n'envoie aucune donnée privée. Toutes les configurations, abonnements et règles sont stockés sur l'appareil. Il ne contient aucun module de suivi ou d'analyse.

## Retours et support

En cas de problème, ouvrez une issue sur [GitHub Issues](https://github.com/Xihuan520/Qinghuan-Box/issues) (les Issues doivent être activées) ou laissez un commentaire sur la page de publication. Lors du signalement, indiquez le modèle de l'appareil, la version d'Android, la version de l'application, les étapes de reproduction et les journaux pertinents (masquez les liens d'abonnement et les détails des nœuds).

## Licence open source et remerciements

Ce projet est sous [licence GPL-3.0](LICENSE).

- Il est construit sur des logiciels open source GPL-3.0 ; les mentions de droit d'auteur sont conservées dans les en-têtes des fichiers source et dans le fichier `LICENSE`.
- Le noyau mihomo (Clash.Meta) intégré et les autres composants open source appartiennent à leurs auteurs respectifs.
- Les ressources tierces, telles que les icônes de l'application, appartiennent à leurs propriétaires.

## Auteur

Feng Qinghuan (GitHub : [Xihuan520](https://github.com/Xihuan520))

---

Si ce projet vous est utile, pensez à lui donner une étoile ⭐.
