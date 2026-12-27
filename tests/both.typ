// Every section, read by the kit that `--input kit=` names, with a line before
// each that says which it is. laws.sh compares the words of the two readings.
#import "/src/design/cv.typ": cv-style, cv-kit
#import "/src/design/page.typ": page-style, page-kit
#import "/src/sections.typ"

#let kits = (paper: cv-kit(cv-style(owner: "Mabsout")), page: page-kit(page-style(owner: "Mabsout")))
#assert.eq(kits.paper.keys(), kits.page.keys())

#set page(width: 200cm, height: auto)
#set text(hyphenate: false, ligatures: false, spacing: 300%)
#for (name, section) in dictionary(sections) [
  \@\@#name

  #section(kits.at(sys.inputs.kit))

]
