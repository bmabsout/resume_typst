#import "publications.typ": labels_n_refs

#let f1tenth-team = (
  size: 11,
  names: ("Koneshka Bandyopadhyay", "Muhammad Aseef Imran", "Shahnawaz Fakir", "Georgina Focia", "Ruihang Liu", "Hyunjin Jung", "Jiawei Sun", "Patrick Kuzdzal", "Yann Arif", "Jiayi Shen"),
)

#let mentorship((section, entry, entry-heading, links, labeled, full-or-short)) = section("Mentorship",
  (
    f1tenth: entry(
      entry-heading(
        l:[*F1Tenth Racing Team*],
        m:[Boston University],
        r:[2024]
      ),
      full-or-short(
        [Mentored a team of #f1tenth-team.size students (#f1tenth-team.names.join(", ")) in developing an autonomous racing platform. Led the development of simulation environments, classic control algorithms, computer vision systems, and hardware integration. The team successfully competed and won second place in an official F1Tenth competition. We developed novel approaches to autonomous racing including obstacle avoidance and path planning algorithms, as well as Gaussian-mixture-based control methods, and explored Gaussian-splatting-based localization.],
        [Mentored #f1tenth-team.size students in autonomous racing. Won second place in F1Tenth competition.],
      )
    ),
    unilcd: entry(
      entry-heading(
        l:[*Unified Local-Cloud Decision-Making via Reinforcement Learning*],
        m:[Boston University],
        r:[2023]
      ),
      full-or-short(
        [Mentored Kathakoli Sengupta and Sandesh Bharadwaj in developing UniLCD, a hybrid inference framework for local-cloud collaboration in mobile robotics. Guided the implementation of the complete control pipeline in CARLA simulator and guided the design of the reward structure for the reinforcement learning system following #labels_n_refs.quadrotor.ref, contributing to a 35% performance improvement over baselines. Their work was accepted at ECCV 2024. #links(
        labeled("paper", link("https://unilcd.github.io/")[UniLCD]),
        labeled("Kathakoli (web)", link("https://diasengupta.github.io/")[diasengupta.github.io]),
        labeled("Sandesh (linkedin)", link("https://www.linkedin.com/in/sandeshbharadwaj97/")[bharadwaj97])
      )],
        [Mentored graduate students on hybrid local-cloud inference. Work accepted at ECCV 2024.],
      )
    ),
    rise: entry(
      entry-heading(
        l:[*RISE Program*],
        m:[Boston University],
        r:[2022]
      ),
      full-or-short(
        [Mentored Abhinav Pomalapally in gradient-based optimization research, this work led to the population-based optimization paper. Provided recommendation letter leading to his admission to UC Berkeley. Led weekly reading groups on advanced topics in control theory and optimization. #links(labeled("linkedin", link("https://www.linkedin.com/in/apomalapally/")[apomalapally]))],
        [Mentored undergraduate in gradient-based optimization research, leading to UC Berkeley admission.],
      )
    ),
    keystone: entry(
      entry-heading(
        l:[*Kilachand Honors College Keystone Project*],
        m:[Boston University],
        r:[2024]
      ),
      [Advised Rithvik Doshi on embedded systems localization project. Implemented pedestrian detection system using ESP32 Bluetooth modules and integrated RTK-GPS for precise positioning. This project was part of the explorations that evolved into building SafeSteps, a startup focused on pedestrian safety. #links(labeled("website", link("https://doshir.dev/about/")[doshir.dev/about]))]
    ),
    spark: entry(
      entry-heading(
        l:[*BU Spark*],
        m:[Boston University],
        r:[2023]
      ),
      full-or-short(
        [Supervised a team of 5 students in building a 3d printed quadrotor which uses a jetson for onboard processing for research purposes. The quadrotor successfully completed flight tests.],
        [Supervised 5 students building a 3D printed quadrotor with Jetson onboard processing.],
      )
    ),
    zahera: entry(
      entry-heading(
        l:[*Zahera*],
        r:[2021]
      ),
      [Mentored Shadi Shahin, Marwa Karaki, and Pierre Kamel in building an application with heavy image processing components. Guiding them on modern development practices, code quality, and system architecture. I led technical training sessions and provided guidance on best practices in software development.]
    ),
    scanman: entry(
      entry-heading(
        l:[*Scanman*],
        r:[2022]
      ),
      [Mentored two developers in development on live real-time data processing, database design, and program architecture. Provided guidance on algorithm implementations, code optimization, and full-stack development.]
    ),
  )
)
