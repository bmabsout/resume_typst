#import "../lists.typ": skills

#let technical_skills_section((section, labeled-rows)) = section("Technical skills",
  (
    languages: labeled-rows([Programming Languages], skills.languages.pairs()),
    frameworks: labeled-rows([Frameworks & Libraries], skills.frameworks.pairs()),
    tools: labeled-rows([Tools], skills.tools.pairs()),
  )
)
