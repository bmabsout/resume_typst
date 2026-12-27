// The CV on paper: every section, read by the paper's kit.
#import "src/design/cv.typ": cv-style, cv-kit, cv-page
#import "src/person.typ": name, contacts-on-paper
#import "src/sections.typ": *

#let style = cv-style(owner: "Mabsout")
#let kit = cv-kit(style)

#show: cv-page.with(style: style, title: name + " - Curriculum Vitae")

#v(-2em)
#(kit.header)(name, (kit.contact-box)(contacts-on-paper))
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
