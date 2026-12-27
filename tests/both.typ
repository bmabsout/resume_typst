// The laws that a kit's readings keep, and every section, in full and in brief,
// read by the kit that `--input kit=` names. A line before each says which it
// is, so that laws.sh can compare the words on paper with the words on a page.
#import "/src/design/cv.typ": cv-style, cv-kit
#import "/src/design/resume.typ": resume-style, resume-kit
#import "/src/design/page.typ": page-style, page-kit
#import "/src/readings.typ": brief, select, only
#import "/src/sections.typ"

#let kits = (
  paper: cv-kit(cv-style(owner: "Mabsout")),
  resume: resume-kit(resume-style(owner: "Mabsout")),
  page: page-kit(page-style(owner: "Mabsout")),
)
#let sections = dictionary(sections)
#for kit in kits.values() { assert.eq(kit.keys(), kits.paper.keys()) }

#let names-in(section, kit) = section(kit + (section: (title, entries, ..rest) => entries.keys()))
#for (name, section) in sections {
  let kit = kits.page
  let names = names-in(section, kit)
  let some = names.rev().slice(calc.quo(names.len(), 2))
  let same(a, b, law) = assert(a == b, message: name + ": " + law)
  same(names, names-in(section, brief(kit)), "both texts have the same names")
  same(only(section, ..names)(kit), section(kit), "to select every name in its order changes nothing")
  same(section(select(brief(kit), some)), section(brief(select(kit, some))), "select and brief commute")
}

// `brief` changes one operation, so what gives no short text reads the same.
#for (name, operation) in kits.page { assert((brief(kits.page).at(name) == operation) == (name != "full-or-short"), message: name) }

#set page(width: 200cm, height: auto)
#set text(hyphenate: false, ligatures: false, spacing: 300%)
#let kit = kits.at(sys.inputs.kit)
#for (reading, kit) in (full: kit, brief: brief(kit)) {
  for (name, section) in sections [
    \@\@#reading/#name

    #section(kit)

  ]
}
