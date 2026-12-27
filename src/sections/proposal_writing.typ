#import "../person.typ": genzero-award

#let proposal_writing((section, entry, entry-heading, emphasis, diamond, full-or-short)) = section("Proposal writing",
  (
    neoracer: entry(
      entry-heading(
        l: [NSF-TTP Proposal],
        m: [#emphasis[Co-PI]#diamond()PI: \[Renato Mancuso\]],
        r: [2026#diamond()#emphasis[Pending]]
      ),
      [#emphasis[Co-PI] representing Neobotics on a proposal to the NSF Translation to Practice program (NSF 25-540). The project, NeoRacer, turns NSF-catalyzed lab research into mass-produced, turnkey kits for autonomous-vehicle research and education, manufactured by Neobotics. Submitted May 2026, under review.]
    ),
    genzero: entry(
      entry-heading(
        l:[GenZero Proposal],
        m:[PIs: \[Benjamin Lubin#diamond()Marco Caccamo#diamond()Sandro Pinto#diamond()Renato Mancuso\]],
        r: [2024]
      ),
      full-or-short(
        [#emphasis[Selected proposal] and #emphasis(genzero-award.proposals) winner at the GenZero Workshop. I contributed to the development of the proposal and led the successful prototype demonstration, coordinating efforts between Ph.D. students at Boston University, Technical University of Munich, and University of Minho. The project proposes a framework that separates data ownership, processing, and usage concerns, demonstrated through ML workloads. We advanced to the final phase following the competitive selection process.],
        [#emphasis[Selected proposal] and #emphasis(genzero-award.proposals) winner at the GenZero Workshop. Contributed to the proposal and led the prototype demonstration across Boston University, TU Munich, and University of Minho, for a framework separating data ownership, processing, and usage concerns.],
      )
    ),
    ignition: entry(
      entry-heading(l:[BU Technology Development Ignition Award], m: [PI: \[Renato Mancuso\]], r: [2024]),
      full-or-short(
        [#emphasis[Accepted] Letter of Interest for a proposed plug-and-play solution for confidential computing. Allowing secure application execution on traditional server hardware without requiring costly upgrades, and maintaining security even when the server is compromised.],
        [#emphasis[Accepted] Letter of Interest for a plug-and-play confidential computing solution: secure application execution on traditional server hardware, maintaining security even when the server is compromised.],
      )
    ),
    limbed: entry(
      entry-heading(
        l: [Efficient Control for Small-Scale Limbed Robots],
        m: [PIs: \[Renato Mancuso#diamond()Sabrina Neuman\]],
        r: [2024]
      ),
      full-or-short(
        [NSF-medium proposal focused on three research thrusts: improving neural network control for under-instrumented limbed robots, exploring HW/SW architectures for energy-efficient control, and designing efficient learned runtime adaptation techniques on constrained platforms. Aims to enable a new class of cost- and power-efficient robots],
        [NSF-medium proposal on neural network control for under-instrumented limbed robots, HW/SW architectures for energy-efficient control, and learned runtime adaptation on constrained platforms.],
      )
    ),
    solar: entry(
      entry-heading(
        l: [Solar-Powered UAV for Sustainable Agriculture],
        m: [PIs: \[Renato Mancuso#diamond()Marco Caccamo\]],
        r: [2023]
      ),
      full-or-short(
        [NSF-medium Research proposal on eco-friendly UAV design for agriculture through solar power and energy-efficient computing. We propose a novel architecture that enables sustainable long-endurance missions by designing neural networks that maximize power-efficient control and  formal safety bounds.],
        [NSF-medium proposal on eco-friendly UAV design for agriculture: solar power with neural networks maximizing power-efficient control under formal safety bounds.],
      )
    ),
    survivability: entry(
      entry-heading(
        l: [Certified Survivability],
        m: [PIs: \[Renato Mancuso#diamond()Chuchu Fan\]],
        r: [2022]
      ),
      full-or-short(
        [Joint proposal with MIT focused on developing certifiably safe and robust neural network-based controllers for robots that can adapt to substantial system damages while maintaining provable safety guarantees. The project builds on my work on neural network-based control and transfer learning.],
        [Joint proposal with MIT on certifiably safe neural network controllers that adapt to substantial system damage while maintaining provable safety guarantees.],
      )
    ),
  ))
