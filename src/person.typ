// Who this is about. A contact has a name for a page, where it can be tapped,
// and is written out for paper, where it is read and typed.
#let name = "Bassel El Mabsout"
#let location = "Boston, MA, USA"

#let contacts = (
  university-email: (name: [Email], written: [bmabsout\@bu.edu], address: "mailto:bmabsout@bu.edu"),
  email: (name: [contact\@bmabsout.com], written: [contact\@bmabsout.com], address: "mailto:contact@bmabsout.com"),
  website: (name: [Website], written: [bmabsout.com], address: "https://bmabsout.com"),
  github: (name: [GitHub], written: [github.com/bmabsout], address: "https://github.com/bmabsout"),
  scholar: (name: [Scholar], written: [Google Scholar (Rxv9W98)], address: "https://scholar.google.com/citations?user=Rxv9W98AAAAJ"),
  blog: (name: [Blog], written: [blog.bmabsout.com/blog], address: "https://blog.bmabsout.com/blog"),
  twitter: (name: [\@bmabsout], written: [\@bmabsout], address: "https://twitter.com/bmabsout"),
)
#let named(contact) = link(contact.address, contact.name)
#let written(contact) = link(contact.address, contact.written)
