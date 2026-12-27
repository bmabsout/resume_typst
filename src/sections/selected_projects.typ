#import "../person.typ": contacts, written

#let selected_projects((section, entry, entry-heading, symbol, links, labeled, full-or-short)) = section("Selected projects",
  (
    survey: entry(
      entry-heading(l:[Control Theory Survey], r:[depth exam -- bu]),
      full-or-short(
        [This survey explores the landscape of safe robot learning, investigating methods that balance high-performance control with rigorous safety constraints. By examining classical control techniques, learning-based approaches, and embedded system design, the research seeks to understand how robotic systems can be developed to prevent hazardous states while maintaining optimal performance.],
        [Survey exploring safe robot learning, investigating methods that balance high-performance control with rigorous safety constraints.],
      ) + links(labeled("arxiv", link("https://arxiv.org/abs/2501.01432")[2501.01432]))
    ),
    stochastic: entry(
      entry-heading(l:[Stochastic dynamics learning], r:[bu/mit]),
      full-or-short(
        [Achieving safer learned model-based control requires accurate models, given most real-world systems are stochastic, I built Generative Adversarial Networks modeling the distribution of a system's trajectories.],
        [Built Generative Adversarial Networks modeling the distribution of stochastic system trajectories for safer learned model-based control.],
      ) + links(labeled("github", link("https://github.com/bmabsout/swirls/blob/96a0e53925c371faa41f20f24e1f882317c4889e/Swirls.ipynb")[bmabsout/swirls]), labeled("github", link("https://github.com/bmabsout/SystemDescent")[bmabsout/SystemDescent]))
    ),
    honda: entry(
      entry-heading(l:[Honda Ridesharing], r:[sail]),
      full-or-short(
        [In collaboration with BU's SAIL and Honda, we worked on privacy preserving (using #link("https://en.wikipedia.org/wiki/Secure_multi-party_computation")[MPC]) preferential ride-sharing. My responsibilities included defining optimization constraints so users with similar preferences get pooled together],
        [Worked on privacy-preserving preferential ride-sharing using secure multi-party computation with BU's SAIL and Honda.],
      )
    ),
    seizure: entry(
      entry-heading(l:[Seizure Prediction], r:[machine learning -- cs542]),
      full-or-short(
        [A #link("https://www.kaggle.com/c/melbourne-university-seizure-prediction")[Kaggle competition] project which accurately predicted seizure activity in epileptic patients. Utilizing machine learning techniques, we achieved the highest score with a significant margin (AUC score of 0.92), our model was tested by the competition's organizers and was found to be the best performing model.
      #links(labeled("preprint", link("https://docs.google.com/document/d/1HKi8kLao7C9xCpgz8D72Tq4v4K4DaJnUqhu_5EK97O0/edit?usp=sharing")[tinyurl.com/seizure-prediction]))],
        [Kaggle competition project achieving highest score (AUC 0.92) for predicting seizure activity in epileptic patients.],
      )
    ),
    nash: entry(
      entry-heading(l:[Simplifying Nash-#symbol(sym.epsilon) equilibrium complexity], r:[complexity theory -- cs535]),
      [We simplify an existing proof of the complexity class specifying the run-time of finding Nash-#symbol(sym.epsilon) equilibria
      #links(labeled("preprint", link("https://github.com/bmabsout/Nash-complexity/blob/main/NashComplexity.pdf")[tinyurl.com/nash-complexity]))]
    ),
    blog: entry(
      entry-heading(l:[Haskell Blog], r:[personal blog]),
      full-or-short(
        [I created a programming languages focused blog exploring geometry, automatic differentiation, and dependently typed vector construction. The blog garnered #link("https://news.ycombinator.com/item?id=15769035")[interest] and was featured on #link("https://haskellweekly.news/issue/82.html")[Haskell Weekly]],
        [Programming languages blog exploring geometry, automatic differentiation, and dependently typed vector construction. Featured on Haskell Weekly.],
      ) + links(labeled("blog", written(contacts.blog)))
    )
  )
)
