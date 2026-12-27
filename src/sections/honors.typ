#import "../person.typ": genzero-award

#let honors((section, entry, entry-heading, full-or-short)) = section("Honors",
  (
    genzero: entry(
      entry-heading(
        l:strong(genzero-award.honors),
        m:[GenZero Workshop - UAE],
        r:[2024]
      ),
      full-or-short(
        [Awarded for outstanding presentation and demonstration of novel computation frameworks for data ownership and processing.],
        [],
      )
    ),
    f1tenth: entry(
      entry-heading(
        l:[*Second Place*],
        m:[F1Tenth Autonomous Racing Competition - Boston University],
        r:[2024]
      ),
      full-or-short(
        [Led the team to a second place finish, developing innovative approaches to autonomous racing including obstacle avoidance and Gaussian-based control methods.],
        [],
      )
    ),
    lcpc: entry(
      entry-heading(
        l:[*Fourth Place*],
        m:[ACM LCPC],
        r:[2014]
      ),
      full-or-short(
        [Achieved fourth place in the ACM Languages and Compilers for Parallel Computing competition.],
        [Languages and Compilers for Parallel Computing],
      )
    ),
    aub-fair: entry(
      entry-heading(
        l:[*First Place*],
        m:[AUB Science, Mathematics and Technology Fair],
        r:[2011]
      ),
      [Won first place in the Annual Science, Mathematics and Technology fair.]
    ),
    mun: entry(
      entry-heading(
        l:[*Model United Nations*],
        m:[MUN],
        r:[2010]
      ),
      [Participated in the Model United Nations conference.]
    ),
  )
)
