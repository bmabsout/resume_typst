#let ongoing_research((section, entry, entry-heading, links, labeled, full-or-short)) = section("Ongoing research",
  (
    anchored: entry(
      entry-heading( l: [Anchored Learning for On-the-Fly Adaptation], r: [submitted to RA-L] ),
      full-or-short(
        [A novel strategy for enhancing the robustness of reinforcement learning agents in crossing the sim-to-real gap. Our method maximizes multiple Q-values across domains, ensuring high performance in both simulation and reality, achieving a near-50% reduction in power consumption while maintaining controllable, stable flight],
        [A novel strategy for enhancing the robustness of reinforcement learning agents in crossing the sim-to-real gap, achieving near-50% reduction in power consumption while maintaining controllable, stable flight.],
      ) + links(labeled("arXiv", link("https://arxiv.org/abs/2301.06987")[2301.06987]), labeled("github", link("https://github.com/bmabsout/AnchoredActorCritic")[bmabsout/AnchoredActorCritic]))
    ),
    popdescent: entry(
      entry-heading( l: [Scrap Your Schedules with PopDescent], r: [ONGOING] ),
      full-or-short(
        [A population-based hyperparameter optimization method which adaptively controls hyperparameter selection via a normalized fitness function. The method combines the exploration benefits of evolutionary algorithms with the exploitation of gradient descent, outperforming the use of schedules by up to 18%],
        [A population-based hyperparameter optimization method that adaptively controls hyperparameter selection via a normalized fitness function, outperforming schedules by up to 18%.],
      ) + links(labeled("arXiv", link("https://arxiv.org/abs/2310.14671")[2310.14671]))
    ),
    boolean: entry(
      entry-heading( l: [Boolean Function Differentiation for Efficient Backpropagation], r: [ongoing] ),
      full-or-short(
        [We propose a method for efficiently computing the gradient of Boolean functions. Our method avoids the standard pitfalls of lack of gradient information by constructing computational graphs effectively.],
        [A method for efficiently computing the gradient of Boolean functions by constructing computational graphs effectively.],
      ) + links(labeled("github", link("https://github.com/bmabsout/discrete_learning")[bmabsout/discrete_learning]))
    ),
    lyapunov: entry(
      entry-heading( l: [Adaptive Lyapunov-based controller learning], r: [ongoing] ),
      full-or-short(
        [We construct learned controllers using quickly converging learned bounded Lyapunov functions for maintaining stability under multiple complex dynamical systems at the same time. This technique is then used to take advantage of learned dynamics as well as idealized models, improving the probability of stable and high-performance control when deployed in the real world],
        [Learned controllers using bounded Lyapunov functions for maintaining stability under multiple complex dynamical systems.],
      ) + links(labeled("github", link("https://github.com/bmabsout/SystemDescent")[bmabsout/SystemDescent]))
    ),
    risk: entry(
      entry-heading( l: [Risk-aware path planning using 2D-Gaussian mixtures], r: [ongoing] ),
      full-or-short(
        [In order to maximize the safety and performance of autonomous vehicles, we propose a risk-aware path planning framework that uses 2D-Gaussian mixtures. We propose an efficient method for computing the risk of trajectories allowing for real-time sampling and optimization on computationally constrained F1tenth vehicles],
        [A risk-aware path planning framework using 2D-Gaussian mixtures for real-time sampling and optimization on F1tenth vehicles.],
      ) + links(labeled("github", link("https://github.com/bmabsout/gaussian_racer_jax/tree/webgpu")[bmabsout/gaussian_racer_jax]))
    ),
  ))
