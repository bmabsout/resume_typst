#import "../publications.typ": publications, labels_n_refs

#let publications_section((section, publication-entry, remark)) = section("Publications",
  publications.pairs().map(((name, publication)) => (name, publication-entry(publication, labels_n_refs.at(name).label))).to-dict(),
  note: remark("*")[Authors contributed equally],
)
