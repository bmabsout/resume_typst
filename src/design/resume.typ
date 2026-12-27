// RESUME: the CV's kit, set dense: a name beside a contact panel, two columns,
// section titles over a hairline, and a publication in one run of text.
//
// `resume-kit(style)` is `cv-kit(style)` with the operations that look
// different here, so every section reads as a resume too.

#import "cv.typ": cv-style, cv-kit
#import "@local/typst-design:0.1.0": palette, faces, fa

#let size = 10pt

#let resume-style(owner: none) = {
  let cv = cv-style(owner: owner)
  cv + (
    spacing: (section: 1.35em, element: 0.85em, paragraph: 0.5em),
    insets: cv.insets + (inner: (left: 0.6em, top: 0.5em)),
    subsection: cv.subsection + (font: faces.libertinus-sans, size: size),
    entry: cv.entry + (size: size),
  )
}

/// Two runs beside each other, the first a little wider.
#let columns(..runs) = grid(columns: (52fr, 48fr), gutter: 1.6em, ..runs)

#let resume-kit(style) = {
  let cv = cv-kit(style)
  let sans = text.with(font: style.fonts.sans)

  let sections(..sections) = sections.pos().join(v(style.spacing.section))
  let section(title, entries, note: none) = {
    let heading = {
      sans(fill: style.colors.primary, upper(title))
      v(0.3em)
      line(length: 100%, stroke: 0.7pt)
      v(0.6em)
    }
    // The title stays with the first entry.
    let (first, ..rest) = entries.values()
    (block(breakable: false, heading + first), ..rest).join(v(style.spacing.element))
    note
  }

  let header(name, contact-info) = columns(align(bottom, sans(size: 24pt, name)), contact-info)
  let contact-box(items) = block(
    width: 100%, fill: style.colors.shade, radius: 2pt, inset: 8pt,
    grid(
      columns: (auto, 1fr, auto, auto), column-gutter: 0.6em, row-gutter: 0.6em, align: (center, left),
      ..items.chunks(calc.quo(items.len(), 2)).map(half => half.map(item => (
        text(font: style.fonts.icons, size: 9pt, weight: "bold", fill: style.colors.shade-fg, fa.at(item.icon)),
        text(fill: style.colors.shade-fg, item.text),
      ))).reduce((left, right) => left.zip(right)).flatten(),
    ),
  )

  let entry-heading(l: none, m: none, r: none) = {
    set par(leading: style.spacing.paragraph)
    grid(columns: (1fr, auto), column-gutter: 0.8em, [*#l*#h(0.5em)#emph(m)], smallcaps(lower(r)))
  }
  let remark(mark, body) = v(style.spacing.element) + text(size: 0.8em, fill: palette.ink-muted)[#mark #body]
  let links(..items) = [\ #text(size: 0.9em, items.pos().join((cv.diamond)()))]

  /// Who, what, where and when, one after the other. The venue is the link.
  let publication-entry(publication, label) = block({
    let who = publication.authors.split(" and ").map(name => if name.contains(style.owner) [*#name*] else { name }).join(", ")
    [#label #who #emph(publication.title). #link(publication.doi.dest, publication.venue), #publication.year]
  })

  let labeled-rows(title, pairs) = {
    let rows = grid(
      columns: (5.4em, 1fr), column-gutter: 0.8em, row-gutter: style.spacing.element,
      ..pairs.map(((name, items)) => (align(right, text(size: 0.8em, smallcaps(lower(name)))), items.join([ • ]))).flatten(),
    )
    if title == none { rows } else { (cv.subsection)((title: title, body: rows)) }
  }

  cv + (
    sections: sections,
    section: section,
    header: header,
    contact-box: contact-box,
    entry-heading: entry-heading,
    remark: remark,
    links: links,
    publication-entry: publication-entry,
    labeled-rows: labeled-rows,
  )
}

/// The resume page: US letter, tight margins, body text in near-black.
#let resume-page(body, style: resume-style(), title: none) = {
  set document(title: title)
  set page(margin: (x: 1.15cm, y: 0.9cm), paper: "us-letter")
  set text(font: style.fonts.body, size: size, fill: palette.ink)
  set par(leading: style.spacing.paragraph)
  set block(spacing: 0em)
  show link: it => text(fill: style.colors.link, it)
  body
}
