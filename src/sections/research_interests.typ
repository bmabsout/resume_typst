#import "../person.typ": topics

#let research_interests((section, subsections-list, prose, spread, full-or-short)) = section(full-or-short("Research interests", "About"),
  (
    statement: prose[My research focuses on enabling roboticists to *faithfully* translate high-level objectives into *robust* learned behaviors, particularly for _resource-constrained_ robotic systems. By combining programming languages and machine learning techniques, I develop methods to synthesize controllers that perform *reliably* in real-world environments. My work emphasizes principled _adaptation_ and _sim-to-real_ transfer approaches to ensure learned controllers maintain their intended behavior when deployed.],
    topics: subsections-list(
      [My topics of interest include:],
      (spread(topics.paper),)
    )
  )
)
