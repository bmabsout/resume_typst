#import "../publications.typ": publications, labels_n_refs

#let publications_section((section, publication-entry, remark)) = {
  let entries = publications.pairs().map(((key, publication)) => publication-entry(publication, labels_n_refs.at(key).label))
  section("Publications", (
    ..entries.slice(0, -1),
    entries.last() + remark("*")[Authors contributed equally],
  ))
}
