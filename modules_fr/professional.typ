// Imports
#import "@preview/brilliant-cv:2.0.4": cvSection, cvEntry
#let metadata = toml("../metadata.toml")
#let cvSection = cvSection.with(metadata: metadata)
#let cvEntry = cvEntry.with(metadata: metadata)

// Tags en pastilles à côté de la société (le template affiche `tags:` sous la description).
#let entry-tags(tags) = text(
  weight: "regular",
  fill: rgb("#212529"),
  {
    for tag in tags {
      box(
        inset: (x: 0.25em),
        outset: (y: 0.25em),
        fill: rgb("#ededee"),
        radius: 3pt,
        align(center, tag),
      )
      h(5pt)
    }
  },
)


// Dépôt du mémoire : même icône "external link" Nerd Fonts que pour le diplôme (U+F08E).
#let thesis-link = link(
  "https://github.com/Ourouk/master-thesis-optimce",
  text(size: 1em, "\u{f08e}"),
)


#cvSection("Expérience professionnelle")

#cvEntry(
  title: [Travail de fin d’études – Génie logiciel et DevOps #thesis-link],
  society: [CeCoTePe (centre de recherche) #h(8pt) #entry-tags(("CI/CD", "Docker", "Kubernetes"))],
  date: [2025 – 2026],
  location: [Seraing, BE],
  description: list(
    [Reprise d’une plateforme open source de gestion de communautés d’énergie : maintenance, refactorisation et choix d’architecture.],
    [Création d’une chaîne CI/CD avec GitHub Actions et Docker : tests automatisés, analyse de sécurité (CodeQL) et signature des artefacts (Cosign).],
    [Scripts de déploiement et de mise à jour de tous les serveurs en une commande. Configuration de Keycloak et comparaison de Docker Compose et Kubernetes.],
  ),
)

#cvEntry(
  title: [Stage – Automatisation des infrastructures],
  society: [Nodeum #h(8pt) #entry-tags(("Ansible", "HashiCorp Vault", "Prometheus"))],
  date: [2022 – 2023],
  location: [Liège, BE],
  description: list(
    [Déploiement automatisé de l’authentification SSH par certificat avec Ansible sur une dizaine de machines de test, avec HashiCorp Vault comme autorité de certification.],
    [Refonte d’une interface d’administration Ruby on Rails et intégration de Prometheus pour le suivi des métriques.],
  ),
)

#cvEntry(
  title: [Support informatique et administration cloud],
  society: [Jobs étudiants auprès de plusieurs employeurs #h(8pt) #entry-tags(("OVH", "DNS", "WordPress"))],
  date: [2014 – 2026],
  location: [Liège, BE],
  description: list(
    [Reprise de l’infrastructure OVH d’une PME après environ cinq ans sans maintenance. Remplacement du site existant par un site statique, déploiement d’outils open source pour le DNS et la messagerie et mise en place de procédures de maintenance.],
    [Gestion de l’hébergement de sites WordPress, montage et réparation de PC.],
  ),
)
