// The web page: the CV's sections in their short text, read by the page's kit.
#import "src/design/page.typ": page-style, page-kit, web-page, columns
#import "src/person.typ": name, topics, contacts, named
#import "src/readings.typ": brief, only
#import "src/sections.typ": *

#let style = page-style(owner: "Mabsout")
#let kit = brief(page-kit(style))
#let run(..sections) = (kit.sections)(..sections.pos().map(section => section(kit)))

// The photo and the icons are the site's: whoever builds the page says where they are.
#let photo = sys.inputs.at("photo", default: none)
#let favicons = sys.inputs.at("favicons", default: none)

#show: web-page.with(
  style: style,
  title: name,
  description: {
    let said = lower(topics.page.join(", ", last: " and "))
    name + ", Ph.D. " + upper(said.first()) + said.slice(1) + "."
  },
  head: {
    html.link(rel: "stylesheet", href: "fonts/fonts.css")
    if favicons != none {
      html.link(rel: "icon", type: "image/png", sizes: ((32, 32),), href: favicons + "/favicon-32x32.png")
      html.elem("link", attrs: (rel: "apple-touch-icon", href: favicons + "/apple-touch-icon.png"))
    }
  },
)

#(kit.header)(
  name,
  (kit.contact-box)((
    (icon: "email", text: named(contacts.email)),
    (icon: "cv", text: link("/cv")[CV]),
    (icon: "github", text: named(contacts.github)),
    (icon: "scholar", text: named(contacts.scholar)),
    (icon: "blog", text: named(contacts.blog)),
    (icon: "twitter", text: named(contacts.twitter)),
  )),
  photo: photo,
  tagline: [Ph.D. #html.span(class: "bar") #(kit.joined)(topics.page)],
)

#run(only(research_interests, "statement"))
#columns(
  run(
    publications_section,
    proposal_writing,
    ongoing_research,
    only(selected_projects, "survey", "stochastic", "honda", "seizure", "blog"),
  ),
  run(
    education,
    work_experience,
    only(mentorship, "f1tenth", "unilcd", "rise", "spark"),
    technical_skills_section,
    only(honors, "genzero", "f1tenth", "lcpc"),
    academic_services,
    personal_info,
  ),
)
