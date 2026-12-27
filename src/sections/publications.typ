#import "../publications.typ": publications, labels_n_refs

// The numbers and the citations are for a reader of the full text.
#let publications_section((section, publication-entry, remark, full-or-short)) = section("Publications",
  publications.pairs().map(((name, publication)) => (name, publication-entry(
    publication + full-or-short((:), (citations: 0)),
    full-or-short(labels_n_refs.at(name).label, none),
  ))).to-dict(),
  note: remark("*")[Authors contributed equally],
)
