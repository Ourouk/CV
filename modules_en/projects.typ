// Imports
#import "@preview/brilliant-cv:2.0.4": cvSection, cvEntry
#let metadata = toml("../metadata.toml")
#let cvSection = cvSection.with(metadata: metadata)
#let cvEntry = cvEntry.with(metadata: metadata)

// Tags as pill boxes next to the society (the template renders `tags:` below the description).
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


#cvSection("Projects")

#cvEntry(
  title: [Selected Engineering Projects],
  society: [#entry-tags(("Hybrid Cloud", "Rust", "MQTT"))],
  date: [2024 – Present],
  location: [],
  description: list(
    [*Hybrid cloud infrastructure:* Built and operate a network of cloud and home servers hosting file storage, email and DNS services with open-source software.],
    [*EcoArbiter (Rust/MQTT):* Redesigned a ULiège algorithm to share surplus electricity among nearby households and reduce long-distance power transfers. Implemented and benchmarked three allocation scenarios.],
  ),
)
