// The resume: the CV's entries by name, in their short text, in two dense columns.
#import "src/design/resume.typ": resume-style, resume-kit, resume-page, columns
#import "src/person.typ": name, contacts-on-paper
#import "src/readings.typ": brief, only
#import "src/sections.typ": *

#let style = resume-style(owner: "Mabsout")
#let kit = brief(resume-kit(style))
#let run(..sections) = (kit.sections)(..sections.pos().map(section => section(kit)))

#show: resume-page.with(style: style, title: name + " - Resume")

#(kit.header)(name, (kit.contact-box)(contacts-on-paper))
#v(1.2em)
#columns(
  run(
    only(work_experience, "eka", "neobotics", "scanman", "zahera", "aub", "ccc"),
    only(publications_section, "neoracer", "lyapunov_fpl", "fpl", "caps", "quadrotor", "honey"),
    only(ongoing_research, "anchored", "popdescent"),
  ),
  run(
    only(education, "phd", "ms", "bs"),
    only(technical_skills_section, "languages", "frameworks", "tools"),
    only(mentorship, "f1tenth", "unilcd", "rise", "spark"),
    only(selected_projects, "seizure", "stochastic", "honda"),
    only(honors, "genzero", "f1tenth", "lcpc"),
  ),
)
