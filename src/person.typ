// Who this is about, each fact once.
#let name = "Bassel El Mabsout"
#let location = "Boston, MA, USA"
#let phone = "+1 (857) 939-8769"
#let email = "contact@bmabsout.com"
#let genzero-award = [Best Demonstration Award]

// STILL OPEN: the CV and the page name different topics. No other file repeats them.
#let topics = (
  paper: ("Reinforcement Learning", "Embedded Systems", "Type Theory", "Metaheuristics", "Control Systems"),
  page: ("Reinforcement Learning", "Embedded Systems", "Programming Languages", "Control Systems"),
)

// A contact has a name for a page, where it can be tapped, and is written out
// for paper, where it is read and typed.
#let contacts = (
  email: (name: email, written: email, address: "mailto:" + email),
  website: (name: [Website], written: [bmabsout.com], address: "https://bmabsout.com"),
  github: (name: [GitHub], written: [github.com/bmabsout], address: "https://github.com/bmabsout"),
  scholar: (name: [Scholar], written: [Google Scholar (Rxv9W98)], address: "https://scholar.google.com/citations?user=Rxv9W98AAAAJ"),
  blog: (name: [Blog], written: [blog.bmabsout.com], address: "https://blog.bmabsout.com/blog"),
  twitter: (name: [\@bmabsout], written: [\@bmabsout], address: "https://twitter.com/bmabsout"),
)
#let named(contact) = link(contact.address, contact.name)
#let written(contact) = link(contact.address, contact.written)

/// The six lines of the contact panel on paper.
#let contacts-on-paper = (
  (icon: "phone", text: phone),
  (icon: "location", text: location),
  (icon: "email", text: written(contacts.email)),
  (icon: "globe", text: written(contacts.website)),
  (icon: "github", text: written(contacts.github)),
  (icon: "scholar", text: written(contacts.scholar)),
)
