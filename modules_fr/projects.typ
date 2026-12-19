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


#cvSection("Projets")

#cvEntry(
  title: [Projets d’ingénierie],
  society: [#entry-tags(("Cloud hybride", "Rust", "MQTT"))],
  date: [Depuis 2024],
  location: [],
  description: list(
    [*Cloud hybride :* Conception et gestion d’une infrastructure à domicile et dans le cloud : stockage, messagerie et DNS sur logiciels libres.],
    [*EcoArbiter (Rust/MQTT) :* Refonte d’un algorithme de l’ULiège pour répartir les surplus électriques entre foyers voisins et limiter le transport à longue distance. Développement et tests de performance sur trois scénarios.],
  ),
)
