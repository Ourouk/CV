// Imports
#import "@preview/brilliant-cv:2.0.4": cvSection, cvSkill, hBar
#let metadata = toml("../metadata.toml")
#let cvSection = cvSection.with(metadata: metadata)


#cvSection("Compétences")

#cvSkill(
  type: [DevOps],
  info: [Git #hBar() GitHub Actions #hBar() Docker #hBar() Docker Compose #hBar() Kubernetes #hBar() Ansible #hBar() Linux (Debian/RHEL) #hBar() Prometheus],
)

#cvSkill(
  type: [Cloud et identités],
  info: [OVH #hBar() Scaleway #hBar() AWS Academy (Cloud Foundations / Cloud Architecting) #hBar() Keycloak #hBar() HashiCorp Vault],
)

#cvSkill(
  type: [Langues],
  info: [Français (langue maternelle) #hBar() #link("https://github.com/Ourouk/CV/blob/main/assets/certification_anglais.jpg")[Anglais (C1 certifié par Altissia en 2025)]],
)

#cvSkill(
  type: [Programmation],
  info: [Python #hBar() Rust #hBar() Bash/Shell #hBar() SQL #hBar() Java #hBar() C\# #hBar() C/C++ #hBar() OpenCV #hBar() Flask avec OpenAPI],
)

#cvSkill(
  type: [Bases du ML],
  info: [Perceptrons monocouches et multicouches #hBar() Algorithmes génétiques #hBar() NEAT],
)

#cvSkill(
  type: [IoT et matériel],
  info: [Modélisation 3D #hBar() Arduino #hBar() MicroPython #hBar() Protocoles I2S/UART #hBar() LoRa #hBar() Raspberry Pi],
)

#cvSkill(
  type: [Réseaux],
  info: [TCP/IP #hBar() MQTT #hBar() Routeurs Cisco #hBar() Gestion de la sécurité réseau],
)
