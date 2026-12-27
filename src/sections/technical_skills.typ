#import "../lists.typ": skills, skills-in-short

#let technical_skills_section((section, labeled-rows, full-or-short)) = {
  let group(name, title) = labeled-rows(full-or-short(title, none), full-or-short(skills, skills-in-short).at(name).pairs())
  section("Technical skills", (
    languages: group("languages")[Programming Languages],
    frameworks: group("frameworks")[Frameworks & Libraries],
    tools: group("tools")[Tools],
  ))
}
