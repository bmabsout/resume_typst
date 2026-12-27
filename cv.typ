// The CV on paper: every section, read by the paper's kit.
#import "src/design/cv.typ": cv-style, cv-kit, cv-page
#import "src/person.typ": name, location, contacts, written
#import "src/sections.typ": *

#let style = cv-style(owner: "Mabsout")
#let kit = cv-kit(style)

#show: cv-page.with(style: style, title: name + " - Curriculum Vitae")

#v(-2em)
#(kit.header)(name, (kit.contact-box)((
  (icon: "phone", text: "+1 (857) 939-8769"),
  (icon: "location", text: location),
  (icon: "email", text: written(contacts.university-email)),
  (icon: "globe", text: written(contacts.website)),
  (icon: "github", text: written(contacts.github)),
  (icon: "scholar", text: written(contacts.scholar)),
)))
#v(1em)

#(kit.sections)(..(
  education,
  research_interests,
  publications_section,
  work_experience,
  ongoing_research,
  proposal_writing,
  selected_projects,
  press_releases,
  mentorship,
  academic_services,
  honors,
  technical_skills_section,
  personal_info,
).map(section => section(kit)))
