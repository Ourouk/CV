// Imports
#import "@preview/brilliant-cv:2.0.4": cvSection, cvSkill, hBar
#let metadata = toml("../metadata.toml")
#let cvSection = cvSection.with(metadata: metadata)


#cvSection("Skills")

#cvSkill(
  type: [DevOps],
  info: [Git #hBar() GitHub Actions #hBar() Docker #hBar() Docker Compose #hBar() Kubernetes #hBar() Ansible #hBar() Linux (Debian/RHEL) #hBar() Prometheus],
)

#cvSkill(
  type: [Cloud & Identity],
  info: [OVH #hBar() Scaleway #hBar() AWS Academy (Cloud Foundations / Cloud Architecting) #hBar() Keycloak #hBar() HashiCorp Vault],
)

#cvSkill(
  type: [Languages],
  info: [French (Native) #hBar() #link("https://github.com/Ourouk/CV/blob/main/assets/certification_anglais.jpg")[English (C1 – Certified, Altissia 2025)]],
)

#cvSkill(
  type: [Programming],
  info: [Python #hBar() Rust #hBar() Bash/Shell #hBar() SQL #hBar() Java #hBar() C\# #hBar() C/C++ #hBar() OpenCV #hBar() Flask with OpenAPI],
)

#cvSkill(
  type: [ML Fundamentals],
  info: [Perceptrons (single/multi-layer) #hBar() Genetic Algorithms #hBar() NEAT],
)

#cvSkill(
  type: [IoT & Hardware],
  info: [3D Modeling #hBar() Arduino #hBar() MicroPython #hBar() I2S/UART Protocols #hBar() LoRa #hBar() Raspberry Pi],
)

#cvSkill(
  type: [Networks],
  info: [TCP/IP #hBar() MQTT #hBar() Cisco Routers #hBar() Network Security Management],
)
