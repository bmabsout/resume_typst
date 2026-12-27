#let education((section, entry, entry-heading, under, links, labeled, diamond, full-or-short)) = section("Education",
  (
    phd: entry(
      entry-heading(
        l: [Ph.D. in Computer Science],
        m: [Boston University],
        r: [2018 -- 2025]
      ),
      [Advisor: Renato Mancuso \
      Dissertation: _Minimizing the Intent-to-Reality Gap in Robot Learning: A Fulfillment-Centric Perspective_ #full-or-short(under[_Committee: \[Renato Mancuso#diamond()Kate Saenko#diamond()Sabrina Neuman#diamond()Bingzhuo Zhong\]_], [])
      #links(labeled("dissertation", link("https://github.com/bmabsout/Thesis/blob/main/thesis.pdf")[github.com/bmabsout/Thesis]), labeled("ProQuest", link("https://proquest.com/docview/3368660213")[32164868]), labeled("qualifiers survey paper", link("https://arxiv.org/abs/2501.01432")[2501.01432]))]
    ),
    ms: entry(
      entry-heading(
        l: [M.S. in Computer Science],
        m: [Boston University],
        r: [2023]
      ),
      [Thesis: _Tree Shaping, a solution to the expression problem_ #full-or-short(
        under[_Committee: \[Marco Gaboardi#diamond()Renato Mancuso\]_]
          + links(labeled("thesis", link("https://hdl.handle.net/2144/49330")[hdl.handle.net/2144/49330])),
        [],
      )]
    ),
    bs: entry(
      entry-heading(
        l: [B.S. in Computer Science],
        m: [American University of Beirut],
        r: [2012 -- 2015]
      ),
      []
    )
  )
)
