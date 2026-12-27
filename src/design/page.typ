// PAGE: the CV's building blocks as elements of a web page.
//
// `page-kit(style)` has the operations of `cv-kit(style)`, so a section that is
// written against the one can be read by the other. An operation here says what
// a thing is (an article, a heading, a list of links); how that looks is in
// page.css, which names every color and never holds one.

#import "@local/typst-design:0.1.0": palette, palette-of, ramps, quiet, shade

/// The page's colors, each a sample or a quiet tone of a ramp, and its owner.
#let page-style(ramp: ramps.maroon, ground: quiet(ramps.gold, 98%).desaturate(50%), owner: none) = {
  let p = palette-of(ramp, paper: ground)
  (
    owner: owner,
    colors: (
      primary: p.primary,
      secondary: p.secondary,
      link: p.link,
      ink: p.ink,
      note: p.ink-muted,
      ground: ground,
      card: palette.paper.transparentize(25%),
      fill: p.mark-fill,
      rule: p.rule,
      line: p.mark-line,
      bird-1: shade(ramp, 66%, chroma: 50%).transparentize(40%),
      bird-2: shade(ramp, 72%, chroma: 80%).transparentize(40%),
      bird-3: shade(ramps.rust, 74%, chroma: 35%).transparentize(40%),
    ),
  )
}

#let page-kit(style) = {
  let given(content) = content not in (none, [])

  /// Between two names in a line: a comma, drawn as a diamond.
  let mark = html.span(class: "diamond")[,]
  let diamond() = mark + " "
  let rule = html.hr()

  let joined(items) = items.join(diamond())
  let spread = joined
  let labeled(label, content) = [*#label:* #content]
  let links(..items, last) = html.div(class: "links", items.pos().map(item => html.span(item + mark) + " ").join() + html.span(last))
  let emphasis = emph
  let prose(body) = html.p(class: "prose", body)
  let under(body) = html.div(class: "under", body)
  let remark(mark, body) = html.p(class: "remark")[#mark #body]
  let symbol(letter) = letter
  let cited(ref) = quote(ref)
  let review-venue-entry(name, papers) = name

  // A heading is one deeper than the heading of what holds it.
  let deeper(level, body) = { set heading(offset: level); body }

  let section(title, entries, note: none) = html.section(class: "card", id: lower(title).replace(" ", "-"), {
    heading(title)
    deeper(1, entries.values().join() + note)
  })
  let sections(..sections) = sections.pos().join()
  let subsection((title, body)) = html.section({ heading(title); deeper(2, body) })
  let subsections-list(title, items) = subsection((title: title, body: items.join()))

  /// What, then where it was, then when.
  let entry-heading(l: none, m: none, r: none) = html.header({
    heading(l)
    if given(m) { html.div(class: "where", m) }
    if given(r) { html.div(class: "when", r) }
  })
  let entry(heading, body) = html.article({ heading; if given(body) { html.div(class: "said", body) } })
  let entries(entries) = entries.join()
  let heading-rows(rows) = rows.map(row => entry(entry-heading(..row), none)).join()

  let labeled-rows(title, pairs) = {
    let rows = html.dl(pairs.map(((name, items)) => html.dt(name) + html.dd(joined(items))).join())
    if title == none { rows } else { subsection((title: title, body: rows)) }
  }

  let full-or-short(full, short) = full

  let whole(name) = name.replace(" ", "\u{a0}")
  let authors(names) = names.split(" and ").map(name => if style.owner != none and name.contains(style.owner) [*#whole(name)*] else { whole(name) }).join[, ]

  let publication-entry(publication, label) = html.article(class: "publication", {
    let (doi, note, citations, extra_links) = (doi: none, note: none, citations: 0, extra_links: ()) + publication
    html.header({
      html.div(class: "by")[#if label != none [#html.span(class: "number", label) ]#authors(publication.authors)]
      html.div(class: "when")[#if citations != 0 [(citations: #citations) ]#publication.year]
    })
    heading(publication.title)
    if note != none { html.p(note) }
    links(
      if doi == none { strong(publication.venue) } else { labeled(publication.venue, doi) },
      ..extra_links.map(x => labeled(..x)),
    )
  })

  let contact-box(items) = html.nav(joined(items.map(item => item.text)))
  let header(name, contact-info, photo: none, tagline: none) = html.header(class: "card", {
    html.div(class: "who", {
      if photo != none { html.img(src: photo, alt: name) }
      html.div({ html.h1(name); if tagline != none { html.div(class: "tagline", tagline) } })
    })
    contact-info
  })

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

/// Runs of cards: one under the other on a phone, side by side where there is room.
#let columns(..runs) = html.div(class: "columns", runs.pos().map(run => html.div(run)).join())

/// The document: one file, its style in it. `head` is what the site adds.
#let web-page(body, style: page-style(), title: none, description: none, head: none) = html.html(lang: "en", {
  let variables = style.colors.pairs().map(((name, color)) => "--" + name + ": " + rgb(color).to-hex() + ";").join(" ")
  html.head({
    html.meta(charset: "utf-8")
    html.meta(name: "viewport", content: "width=device-width, initial-scale=1")
    html.title(title)
    html.meta(name: "description", content: description)
    html.meta(name: "theme-color", content: rgb(style.colors.primary).to-hex())
    head
    html.style(":root { " + variables + " }\n" + read("page.css"))
  })
  html.body(body + html.script(type: "module", read("birds.js")))
})
