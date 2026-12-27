#import "../lists.typ": skills

#let technical_skills_section((section, labeled-rows)) = section("Technical skills",
  (
    labeled-rows([Programming Languages], skills.languages.pairs()),
    labeled-rows([Frameworks & Libraries], skills.frameworks.pairs()),
    labeled-rows([Tools], skills.tools.pairs()),
  )
)
