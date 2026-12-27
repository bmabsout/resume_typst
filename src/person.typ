// Who this is about, each fact once.
#let name = "Bassel El Mabsout"
#let location = "Boston, MA, USA"
#let phone = "+1 (857) 939-8769"

// OPEN FACTS. Four facts where the texts do not agree, as each has them today.
// To settle one, change its line here: no other file repeats it.
#let email = (paper: "bmabsout@bu.edu", page: "contact@bmabsout.com")
#let topics = (
  paper: ("Reinforcement Learning", "Embedded Systems", "Type Theory", "Metaheuristics", "Control Systems"),
  page: ("Reinforcement Learning", "Embedded Systems", "Programming Languages", "Control Systems"),
)
#let genzero-award = (honors: [Best Demonstration Award], proposals: [Best Presentation Award])
#let f1tenth-team = (
  size: 11,
  names: ("Koneshka Bandyopadhyay", "Muhammad Aseef Imran", "Shahnawaz Fakir", "Georgina Focia", "Ruihang Liu", "Hyunjin Jung", "Jiawei Sun", "Patrick Kuzdzal", "Yann Arif", "Jiyayi Shen"),
)

// A contact has a name for a page, where it can be tapped, and is written out
// for paper, where it is read and typed.
#let mail(address) = (name: address, written: address, address: "mailto:" + address)
#let contacts = (
  website: (name: [Website], written: [bmabsout.com], address: "https://bmabsout.com"),
  github: (name: [GitHub], written: [github.com/bmabsout], address: "https://github.com/bmabsout"),
  scholar: (name: [Scholar], written: [Google Scholar (Rxv9W98)], address: "https://scholar.google.com/citations?user=Rxv9W98AAAAJ"),
  blog: (name: [Blog], written: [blog.bmabsout.com/blog], address: "https://blog.bmabsout.com/blog"),
  twitter: (name: [\@bmabsout], written: [\@bmabsout], address: "https://twitter.com/bmabsout"),
)
#let named(contact) = link(contact.address, contact.name)
#let written(contact) = link(contact.address, contact.written)

/// The six lines of the contact panel on paper.
#let contacts-on-paper = (
  (icon: "phone", text: phone),
  (icon: "location", text: location),
  (icon: "email", text: written(mail(email.paper))),
  (icon: "globe", text: written(contacts.website)),
  (icon: "github", text: written(contacts.github)),
  (icon: "scholar", text: written(contacts.scholar)),
)
