#import "publications.typ": labels_n_refs

#let press_releases((section, subsections-list, entry, entry-heading, heading-rows, cited, diamond, full-or-short)) = section("Media",
  (
    presentations: subsections-list(
      "Presentations",
      (
        entry(
          entry-heading(
            l: [MIT Beaver Works Summer Institute],
            r: [2026]
          ),
          [Lectured on "Reinforcement Learning on Real Robots" for MIT Lincoln Laboratory's summer institute, covering what changes when RL policies leave simulation and run on physical hardware]
        ),
        entry(
          entry-heading(
            l: [Minimizing the Intent-To-Reality Gap],
            r: [2025]
          ),
          [Defended my doctoral dissertation]
        ),
        entry(
          entry-heading(
            l: [Guest Lecture Embedded Systems 454/654],
            r: [2025]
          ),
          [Gave two guest lectures on control theory for the embedded systems course in Boston University]
        ),
        entry(
          entry-heading(
            l: [Indiana University Bloomington],
            r: [2025]
          ),
          [Presented my job talk titled "Minimizing the Intent-to-Reality Gap", for a tenure-track position in ISE]
        ),
        entry(
          entry-heading(
            l: [Ph.D. Prospectus],
            m: link("https://github.com/bmabsout/prospectus/blob/main/prospectus.pdf")["Document"]+diamond()+link("https://tinyurl.com/bm-prospectus")["Slides"],
            r: [2025]
          ),
          [Presented my thesis proposal on bridging the gap between high-level objectives and real-world performance in robotic systems, focusing on expressive policy specification and robust deployment.]
        ),
        entry(
          entry-heading(
            l: [WASP],
            m: link("https://wasp-sweden.org/")["wasp-sweden.org"],
            r: [2023]
          ),
          [Presented my research to the Wallenberg AI, Autonomous Systems and Software Program group on increasing controller robustness and reducing power consumption on complex robots]
        ),
        entry(
          entry-heading(
            l: [Galois Inc.],
            m: link("https://galois.com/blog/2023/07/achieving-robustness-in-learned-control/")["Achieving Robustness in Learned Control"],
            r: [2023]
          ),
          [Presented work on combining formal verification with reinforcement learning for control, exploring the challenges of defining and proving specifications for learned controllers while maintaining performance and robustness.]
        ),
        entry(
          entry-heading(
            l: [M.S. Thesis Defense],
            m: [#link("https://docs.google.com/presentation/d/1nAhiJ1f3A77JOs03040rvroKHV6kOKEJo21WW8JTO5E/edit?usp=sharing")["Slides"]],
            r: [2023]
          ),
          [Presented novel compiler design techniques using Tree Shaping to address the expression problem, demonstrating how it enables more maintainable and extensible language implementations.]
        ),
        entry(
          entry-heading(
            l: [Depth Oral Exam],
            m: [#link("https://1drv.ms/p/c/1e19bc03a94d15e2/EeIVTakDvBkggB4iIwAAAAABI5_bv0CQV9bIB_OipNKDZQ?e=Grif8V&nav=eyJzSWQiOjI5MSwiY0lkIjozNzExNjgzNzc4fQ")["Slides"]],
            r: [2022]
          ),
          [Presented comprehensive analysis of control methodologies spanning classical control theory to modern learning-based approaches, with emphasis on safety properties and real-world deployment challenges.]
        ),
        entry(
          entry-heading(
            l: [BU Systems Seminar],
            m: [#link("https://1drv.ms/p/c/1e19bc03a94d15e2/EeIVTakDvBkggB4AJAAAAAAB2JhH2_pZhoUl-iOFumdGZA?e=6Bdiaj&nav=eyJzSWQiOjI1NiwiY0lkIjoxOTYzNDc0MzF9")["Slides"]],
            r: [2022]
          ),
          [Presented my PhD journey around efficient reinforcement learning and embedded systems]
        ),
        entry(
          entry-heading(
            l: [AI4ALL],
            m: [#link("https://1drv.ms/p/c/1e19bc03a94d15e2/EeIVTakDvBkggB7PIwAAAAABEzbRs_N29zRVvmCRfw3bVw?e=ZAE0ez")["Slides"]],
            r: [2022]
          ),
          [Presented an introduction to robotics and reinforcement learning to high school students, focusing on making complex concepts accessible and inspiring the next generation of researchers.]
        ),
        entry(
          entry-heading(
            l: [BU AIR],
            m: link("https://www.bu.edu/hic/centers-initiatives-labs/air/")["bu.edu/hic/centers-initiatives-labs/air"],
            r: [2021]
          ),
          full-or-short(
            [Presented findings on reward design #labels_n_refs.quadrotor.ref and minimizing actuation #labels_n_refs.caps.ref for real world RL-based control],
            [Presented findings on reward design and minimizing actuation for real world RL-based control],
          )
        ),
        entry(
          entry-heading(
            l: [ICRA],
            m: full-or-short(cited(labels_n_refs.caps.ref), none),
            r: [2021]
          ),
          [Presented my paper on regularizing action policies for smooth control]
        ),
        entry(
          entry-heading(
            l: [CoG],
            m: full-or-short(cited(labels_n_refs.honey.ref), none),
            r: [2021]
          ),
          [Presented work on minimizing actor sizes for real-time control in actor-critic RL]
        ),
        entry(
          entry-heading(
            l: [Honda Research Institute],
            m: link("https://honda-ri.de/institute")["honda-ri.de/institute"],
            r: [2019]
          ),
          [Presented work on privacy-preserving ridesharing using secure multi-party computation (MPC), focusing on optimization constraints for pooling users with similar preferences, and presented methodology for n-dimensional similarity matching using the Hilbert space-filling curve]
        ),
      )
    ),
    news: subsections-list(
      "News Articles",
      (heading-rows((
        (l: [Haskell Weekly], m: [_#link("https://haskellweekly.news/issue/82.html")["Issue 82"]_], r: [2017]),
        (l: [BU Hub Innovation Center], m: [_#link("https://www.bu.edu/hic/2021/03/17/simplifying-machine-learning-for-drone-flight-control/")["Simplifying Machine Learning for Drone Flight Control"]_], r: [2021]),
      )),)
    ),
  )
)
