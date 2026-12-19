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


// Thesis repository: same Nerd Fonts "external link" icon as the diploma (U+F08E).
#let thesis-link = link(
  "https://github.com/Ourouk/master-thesis-optimce",
  text(size: 1em, "\u{f08e}"),
)


#cvSection("Professional Experience")

#cvEntry(
  title: [Master's Thesis – Software Engineering & DevOps #thesis-link],
  society: [CeCoTePe (Research Centre) #h(8pt) #entry-tags(("CI/CD", "Docker", "Kubernetes"))],
  date: [2025 – 2026],
  location: [Seraing, BE],
  description: list(
    [Took over maintenance of an open-source platform for managing energy communities, refactored legacy code and helped shape its architecture.],
    [Built a CI/CD pipeline with GitHub Actions and Docker to automate tests, CodeQL security scans and artifact signing with Cosign.],
    [Wrote scripts to deploy or update all servers with one command. Configured Keycloak and compared Docker Compose with Kubernetes for deployment.],
  ),
)

#cvEntry(
  title: [Infrastructure Automation Intern],
  society: [Nodeum #h(8pt) #entry-tags(("Ansible", "HashiCorp Vault", "Prometheus"))],
  date: [2022 – 2023],
  location: [Liège, BE],
  description: list(
    [Used Ansible to automate SSH certificate authentication across roughly 10 test nodes, with HashiCorp Vault as the certificate authority.],
    [Refactored a legacy Ruby on Rails administration interface and integrated Prometheus for time-series monitoring.],
  ),
)

#cvEntry(
  title: [IT Support & Cloud Administration],
  society: [Student jobs with various employers #h(8pt) #entry-tags(("OVH", "DNS", "WordPress"))],
  date: [2014 – 2026],
  location: [Liège, BE],
  description: list(
    [Took over a small business’s OVH infrastructure after about five years without maintenance. Replaced the legacy site with a static website, set up open-source tools for DNS and email, and established maintenance procedures.],
    [Managed WordPress hosting and built and repaired PCs.],
  ),
)
