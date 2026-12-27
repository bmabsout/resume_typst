#let work_experience((section, entry, entry-heading, links, labeled, full-or-short)) = section("Work experience",
  (
    eka: entry(
      entry-heading(
        l:[*Research Engineer*],
        m:[Eka Robotics],
        r:[2025 -- present]
      ),
      full-or-short(
        [Working on reinforcement learning for dexterous manipulation tasks: applying research ideas to real robotic arms, developing simulation infrastructure, and bridging the sim-to-real gap for deployment. Contributed heavily to one of the main demos central to the company's massively successful Series A round],
        [RL for dexterous manipulation, simulation infrastructure, and sim-to-real transfer.],
      ) + links(labeled("website", link("https://ekarobotics.com")[ekarobotics.com]), labeled("wired article", link("https://www.wired.com/story/when-robots-have-their-chatgpt-moment-remember-these-pincers/")[wired.com/...]))
    ),
    neobotics: entry(
      entry-heading(
        l:[*Cofounder/CSO*],
        m:[Neobotics Foundation Inc.],
        r:[2025 -- present]
      ),
      full-or-short(
        [Leading the development of an open-source platform democratizing autonomous systems education through affordable racing kits and comprehensive learning materials. Building a community-driven ecosystem that makes robotics education more accessible while advancing the field of autonomous racing],
        [Open-source platform for autonomous systems education.],
      ) + links(labeled("website", link("https://neobotics.org")[neobotics.org]))
    ),
    scanman: entry(
      entry-heading(
        l:[*Founder*],
        m:[Scanman],
        r:[2020 -- present]
      ),
      full-or-short(
        [Developed a full-stack inventory management system combining React Native barcode scanning and real-time web dashboard for inventory tracking. System acquired by Meathouse for supply chain management.],
        [Full-stack inventory management system. Acquired by Meathouse.],
      )
    ),
    zahera: entry(
      entry-heading(
        l:[*Cofounder/CTO*],
        m:[Zahera],
        r:[2018 -- 2022]
      ),
      full-or-short(
        [Led development of an app-based photo printing service reaching over 15,000 installations. Managed product design, technology stack, and 3 developers #links(labeled("instagram", link("https://www.instagram.com/zahera_me_/")[\@zahera_me]))],
        [App-based photo printing service with over 15,000 installations. Managed product design and 3 developers.],
      )
    ),
    aub: entry(
      entry-heading(
        l:[*Researcher*],
        m:[American University of Beirut],
        r:[2016 -- 2018]
      ),
      full-or-short(
        [Developed _neural-swarm_, a collection of experimental optimization algorithms for learning decentralized swarm control systems using neural networks, implemented in Haskell #links(labeled("github", link("https://github.com/bmabsout/neural-swarm")[neural-swarm]))],
        [Developed neural-swarm, experimental optimization algorithms for decentralized swarm control in Haskell.],
      )
    ),
    ccc: entry(
      entry-heading(
        l:[*Software Developer*],
        m:[CCC],
        r:[2015 -- 2017]
      ),
      full-or-short(
        [Core team member of C3D, a leading 3D construction project control application designed for energy projects. I performed optimizations that improved performance by 2000%, refactored main architectural components of the huge codebase increasing maintainability and type-safety, and implemented bug fixes in Java. I also contributed to #link("https://github.com/sshahine/JFoenix")[JFoenix] #links(labeled("website", link("http://www.cctintl.com/solutions/c3d-project-control.html")[cctintl.com/solutions/c3d-project-control.html]))],
        [Core team of C3D, a 3D construction project control application. Achieved 2000% performance improvement.],
      )
    )
  )
)
