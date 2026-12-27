#let personal_info((section, entry, entry-heading, diamond)) = section("Personal information",
  (
    nationalities: entry(
      entry-heading(
        l:[*Nationalities*],
        m:[],
        r:[]
      ),
      [Lebanese#diamond()Portuguese]
    ),
    languages: entry(
      entry-heading(
        l:[*Languages*],
        m:[],
        r:[]
      ),
      [English (Fluent)#diamond()Arabic (Native)#diamond()French (Intermediate)]
    ),
  )
)
