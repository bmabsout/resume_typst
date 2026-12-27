// The web page: the CV's sections, read by the page's kit.
#import "src/design/page.typ": page-style, page-kit, web-page, columns
#import "src/person.typ": name, contacts, named
#import "src/sections.typ": *
#import "src/lists.typ": research

#let style = page-style(owner: "Mabsout")
#let kit = page-kit(style)
#let run(..sections) = (kit.sections)(..sections.pos().map(section => section(kit)))

#show: web-page.with(
  style: style,
  title: name,
  description: name + ": " + research.interests.join(", ") + ".",
  head: {
    html.link(rel: "icon", type: "image/png", sizes: ((32, 32),), href: "favicons/favicon-32x32.png")
    html.link(rel: "stylesheet", href: "https://fonts.googleapis.com/css2?family=Source+Serif+4:ital,opsz,wght@0,8..60,400..700;1,8..60,400..700&family=Crimson+Pro:wght@600&family=Source+Sans+3:wght@600&display=swap")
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
  photo: "Bassel Mabsout.jpg",
  tagline: [Ph.D. #html.span(class: "bar") #(kit.joined)(research.interests)],
)

#run(research_interests)
#columns(
  run(publications_section, proposal_writing, ongoing_research, selected_projects, press_releases, honors),
  run(education, work_experience, mentorship, technical_skills_section, academic_services, personal_info),
)
