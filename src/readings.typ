// Readings of a kit. A section is a function of a kit, so to change what a kit
// does is to change how every section reads.

/// The kit that reads the short text wherever a section gives a full one and a
/// short one. A thing with one text reads the same.
#let brief(kit) = kit + (full-or-short: (full, short) => short)

/// The kit whose sections keep the named entries, in the order of the names.
/// A name that a section does not have stops the compile.
#let select(kit, names) = kit + (
  section: (title, entries, ..rest) => (kit.section)(title, names.map(name => (name, entries.at(name))).to-dict(), ..rest),
)

/// The section with only the named entries, itself a section.
#let only(section, ..names) = kit => section(select(kit, names.pos()))
