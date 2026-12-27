// CV: the curriculum vitae's building blocks: sections over capsule rules,
// entries with a date flush right, labeled links joined by diamonds,
// publications and a blush contact panel.
//
// `cv-kit(style)` returns every block configured by one style dictionary.
// `cv-style(..)` builds that dictionary from the identity's defaults, so a
// document overrides only what differs.

#import "@local/typst-design:0.1.0": palette, ramps, ramp-from, quiet, stops, readable, text-needs, faces, capsule, capsule-rule, diamond as _diamond, fa, span

/// The CV's style. Colors are the identity's ramp samples, and faces default to
/// the CV family (EB Garamond, Libertinus Sans labels).
#let cv-style(
  ramp: ramps.maroon,
  primary: auto,
  secondary: auto,
  link: auto,
  shade: auto,
  shade-line: auto,
  rule: auto,
  body: faces.garamond,
  sans: faces.libertinus-sans,
  icons: faces.icons,
  owner: none,
  rules: "ends",
) = {
  assert(rules in ("ends", "pages"), message: "rules is \"ends\" (a rule where a section starts and ends) or \"pages\" (a rule at every page edge)")
  // Every color is a sample or a quiet tone of one ramp: pass `ramp` (a
  // ramp, or one color to grow it from) to recolor the whole CV, or a
  // single named color to override just that one.
  // `ramp` may also be a single color: the ramp is grown from it.
  let ramp = if type(ramp) == color { ramp-from(ramp) } else { ramp }
  let pick(v, d) = if v == auto { d } else { v }
  let primary = pick(primary, ramp.sample(stops.strong))
  // Subsections, links and the contact lines are set at body size, so they
  // take their samples through `readable`.
  let secondary = pick(secondary, readable(ramp, stops.medium))
  let link = pick(link, readable(ramp, stops.strong))
  let shade-fill = pick(shade, quiet(ramp, stops.fill))
  let shade-line = pick(shade-line, quiet(ramp, stops.line))
  let rule = pick(rule, quiet(ramp, stops.rule))
  let contact = readable(ramp, stops.strong, on: shade-fill)
  (
  colors: (
    primary: primary,
    secondary: secondary,
    link: link,
    shade: shade-fill,
    shade-fg: contact,
    shade-line: shade-line,
    rule: rule,
    quiet: ramp.sample(stops.soft),
  ),
  rules: rules,
  fonts: (body: body, sans: sans, icons: icons),
  spacing: (
    section: 1.2em, // between sections
    element: 1em, // between entries
    paragraph: 0.6em, // between lines in an entry
  ),
  insets: (
    section: (left: 1.2em, top: 1.2em),
    inner: (left: 1em, top: 0.8em),
  ),
  header: (
    name: (font: sans, size: 28pt, weight: "medium"),
    contact: (
      text: (size: 12pt),
      icon: (size: 12pt, width: 1.6em),
      box: (gutter: 0.8em, inset: 12pt, radius: 4pt),
    ),
    vertical_padding: 2em,
  ),
  section: (fill: primary, font: sans, size: 13pt, weight: "bold"),
  subsection: (fill: secondary, font: sans, size: 13pt, weight: "medium"),
  entry: (size: 11pt, heading: (weight: "bold")),
  owner: owner,
  )
}

#let cv-kit(style) = {
  let diamond = _diamond.with(fill: style.colors.shade, stroke: 0.1em + style.colors.shade-line)
  let rule = capsule-rule(paint: style.colors.rule)

  /// "label: content", the label semibold.
  let labeled(label, content) = [#text(weight: 600)[#label:] #content]
  let emphasis(content) = text(style: "italic", weight: "medium")[#content]
  /// A line of labeled links under an entry, joined by diamonds, aligned
  /// with the entry's text.
  let links(..items) = [\ #items.pos().join([#diamond()])]

  /// Items one after another, each kept whole, the list free to break
  /// between them. (A `stack` never breaks, so a long one leaves a page
  /// empty and starts on the next.)
  let flow(spacing, items) = items.map(item => block(breakable: false, spacing: 0em, item)).join(v(spacing))

  /// A title kept with its first item. The rest may break between items.
  let titled-list(title, items, inset, spacing) = {
    set block(spacing: 0em)
    block(breakable: false)[
      #title
      #if items != () {
        pad(..inset)[#items.at(0)]
      }
    ]
    if items.len() > 1 {
      v(spacing)
      pad(left: inset.left, flow(spacing, items.slice(1)))
    }
  }

  /// A title kept with the start of its content, which may break.
  let titled-block(title, content, inset: none) = {
    set block(spacing: 0em)
    set par(leading: 0em)
    block(sticky: true, breakable: false, title)
    block(inset: inset, breakable: true, content)
  }

  /// A section: the UPPERCASE title over the entries, a dictionary by name,
  /// between capsule rules, as a `span`. The title stays with the first
  /// entry, and each entry may break between its own items. A `note` is kept
  /// with the last. Where the rules fall is the style's `rules`:
  ///
  /// - `"ends"`: a rule where the section really starts and ends. A page
  ///   break inside the section draws none, and two sections on one page
  ///   share one.
  /// - `"pages"`: the rules are the section's top and bottom edges on every
  ///   page, so a page always starts and ends on a rule, and sections set
  ///   edge to edge share one.
  let section(title, entries, note: none) = {
    let children = entries.values()
    children.last() += note
    let body = {
      block(inset: style.insets.section)[#children.first()]
      for child in children.slice(1) {
        v(style.spacing.section, weak: true)
        block(inset: (left: style.insets.section.left))[#child]
      }
    }
    let heading = text(..style.section, upper(title))
    if style.at("rules", default: "ends") == "pages" {
      span(
        width: 100%,
        spacing: 0pt,
        inset: (y: style.spacing.section),
        edge: capsule(style.colors.rule),
        open: heading,
        body,
      )
    } else {
      span(
        merge: "typst-design-cv-section",
        open: {
          rule
          v(style.spacing.section)
          heading
        },
        close: rule,
        close-at: (dy: style.spacing.section),
        body,
      )
      v(style.spacing.section)
    }
  }

  let sections(..sections) = {
    (..sections.pos()).reduce((x, y) => x + y)
    v(100fr)
  }

  let subsection(subsection) = titled-block(
    text(font: style.subsection.font, size: style.subsection.size, weight: style.subsection.weight, fill: style.subsection.fill)[#subsection.title],
    block(breakable: true)[
      #subsection.body
    ],
    inset: style.insets.inner,
  )

  let subsections-list(title, subsections) = titled-list(text(..style.subsection, title), subsections, style.insets.inner, style.spacing.element)

  /// An entry's heading row: bold title, italic organization, the date flush
  /// right in small caps.
  let entry-heading(l: none, m: none, r: none) = {
    text(weight: style.entry.heading.weight, l)
    h(0.5em)
    text(style: "italic", m)
    h(1fr)
    smallcaps(lower(r))
  }

  /// One entry, kept whole on a page.
  let entry(heading, body) = block(breakable: false, {
    set text(size: style.entry.size, font: style.fonts.body)
    titled-block(
      heading,
      par(leading: style.spacing.paragraph)[
        #body
      ],
      inset: if body != [] { style.insets.inner } else { (left: 0em, top: 0em) },
    )
  })

  let entries(entries) = flow(style.spacing.element, entries)

  /// A venue, and the papers reviewed for it, which a reader is not shown.
  let review-venue-entry(name, papers) = {
    name
    metadata(papers)
  }

  /// Items joined by diamonds. `spread` fills the line with them.
  let joined(items) = items.join([#diamond()])
  let spread(items) = [#items.join([#h(1fr)#diamond()#h(1fr)])]

  /// Running text.
  let prose(body) = par(leading: style.spacing.paragraph, body)

  /// A line that hangs under the line before it.
  let under(body) = [\ #h(style.insets.inner.left)#body]

  /// A quiet line under the last item of a list, saying what `mark` meant in it.
  let remark(mark, body) = {
    v(0.5em)
    text(size: 8pt, fill: style.colors.quiet)[#text(size: 12pt, mark) #body]
    v(-0.5em)
  }

  /// A letter of mathematics in a line of text, set larger to match it.
  let symbol(letter) = text(size: 14pt, letter)

  /// A publication of this document, by its reference, as what an entry is about.
  let cited(ref) = text(fill: style.colors.primary)[#quote(ref)]

  /// Authors joined by diamonds, the owner in bold. `names` is an array,
  /// or a string joined by " and ". `owner` is matched exactly when given
  /// here, and by substring when it comes from the style.
  let authors(names, owner: auto) = {
    let names = if type(names) == str { names.split(" and ") } else { names }
    let bold(name) = if owner != auto { name == owner } else { style.owner != none and name.contains(style.owner) }
    names.map(name => if bold(name) [*#name*] else { name }).join([#diamond()])
  }

  /// A publication: its number, the authors with the year (and citations)
  /// flush right, then the italic title, an optional note, and labeled
  /// links. `publication` is a dictionary with `authors` (array or string),
  /// `title`, `venue` and `year`, and optionally `doi` (none for a venue with
  /// no link), `citations`, `note` and `extra_links`.
  let publication-entry(publication, label) = {
    set par(leading: style.spacing.paragraph)
    let doi = publication.at("doi", default: none)
    let note = publication.at("note", default: none)
    let citations = publication.at("citations", default: 0)
    let numbered(body) = if label == none { body } else { grid(columns: (auto, 1fr), gutter: 1em, [#label], body) }
    numbered(
      block(breakable: false, stack(
        spacing: style.spacing.paragraph,
        [
          #authors(publication.authors)
          #h(1fr)
          #smallcaps([#(if citations != 0 [#smallcaps[(citations: #citations) ]])#publication.year])
        ],
        [
          #block(inset: (left: style.insets.inner.left))[#emph[#publication.title]#if note != none [ \ #note]
            #links(
              if doi == none { text(weight: 600, publication.venue) } else { labeled(publication.venue, doi) },
              ..publication.at("extra_links", default: ()).map(x => labeled(..x)),
            )
          ]
        ],
      )),
    )
  }

  /// A contact icon: a key of `fa`, or ready-made content (another glyph).
  let icon(name, color: style.colors.shade-fg) = if type(name) != str { name } else {
    text(
      font: style.fonts.icons,
      size: style.header.contact.icon.size,
      weight: "bold",
      fill: color,
      fa.at(name),
    )
  }

  let contact-column(items) = grid(
    columns: (style.header.contact.icon.width, auto),
    gutter: style.header.contact.box.gutter,
    ..items.map(item => (
      align(center)[#icon(item.icon)],
      align(left)[#text(fill: style.colors.shade-fg, size: style.header.contact.text.size)[#item.text]],
    )).flatten()
  )

  /// The blush contact panel of `(icon:, text:)` items. Six items sit in
  /// three columns of two. Any other number sits one item per column.
  let contact-box(items) = block(
    width: 100%,
    fill: style.colors.shade,
    radius: style.header.contact.box.radius,
    inset: style.header.contact.box.inset,
    if items.len() == 6 {
      grid(
        columns: (auto, auto, auto),
        gutter: 1fr,
        contact-column(items.slice(0, 2)),
        contact-column(items.slice(2, 4)),
        contact-column(items.slice(4, 6)),
      )
    } else {
      grid(
        columns: items.len() * (auto,),
        column-gutter: 1fr,
        ..items.map(item => contact-column((item,))),
      )
    },
  )

  /// The name, a "Last updated" date flush right, and the contact panel.
  /// `updated` is a datetime, or content such as a source document's date.
  let header(name, contact-info, updated: datetime.today()) = {
    let date = if type(updated) == datetime { updated.display("[month repr:long] [day], [year]") } else { updated }
    [
      #stack(
        align(left, text(..style.header.name, name)),
        align(bottom + right, text(size: 15pt, [Last updated: #date], style: "italic", font: style.fonts.body)),
        dir: ltr,
      )
      #v(style.header.vertical_padding)
      #contact-info
    ]
  }

  /// Headings with nothing under them, set in columns.
  let heading-rows(rows) = grid(
    columns: (auto, 1fr, auto),
    gutter: 1em,
    row-gutter: 0.5em,
    ..rows.map(((l, m, r)) => ([*#l*], align(left, m), smallcaps(r))).flatten()
  )

  /// Rows of a label and its items, joined by diamonds: a subsection when
  /// they have a title.
  let labeled-rows(title, pairs) = {
    let rows = grid(
      columns: (auto, 1fr),
      gutter: 1em,
      row-gutter: 0.5em,
      ..pairs.map(((name, items)) => (text(weight: "bold", smallcaps(name)), joined(items))).flatten()
    )
    if title == none { rows } else { subsection((title: title, body: rows)) }
  }

  /// What a section says at length, and what it says in a few words.
  let full-or-short(full, short) = full

  // The operations that a section is written against. `page-kit` has the same ones.
  (
    header: header,
    contact-box: contact-box,
    sections: sections,
    section: section,
    subsection: subsection,
    subsections-list: subsections-list,
    entry: entry,
    entry-heading: entry-heading,
    entries: entries,
    heading-rows: heading-rows,
    labeled-rows: labeled-rows,
    publication-entry: publication-entry,
    review-venue-entry: review-venue-entry,
    prose: prose,
    under: under,
    remark: remark,
    links: links,
    labeled: labeled,
    emphasis: emphasis,
    symbol: symbol,
    cited: cited,
    joined: joined,
    spread: spread,
    diamond: diamond,
    rule: rule,
    full-or-short: full-or-short,
  )
}

/// The CV page: US letter, the page number in the primary at the foot,
/// links underlined in the link color.
#let cv-page(body, style: cv-style(), title: none) = {
  set document(title: title) if title != none
  set page(
    margin: (x: 2.5cm, y: 2cm),
    paper: "us-letter",
    footer: context [
      #set align(center)
      #counter(page).display(n => text(font: style.fonts.body, fill: style.colors.primary, size: 14pt)[#n])
    ],
  )
  set text(font: style.fonts.body)
  set par(leading: 1em)
  set block(spacing: 0em)
  show link: it => text(fill: style.colors.link, underline(it))
  body
}
