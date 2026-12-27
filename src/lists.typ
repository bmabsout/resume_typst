#let skills = (
  languages: (
    imperative: (
      "C",
      "C++",
      "Go",
      "Java",
    ),
    functional: (
      "Haskell",
      "F#",
      "Clojure"
    ),
    scripting: (
      "Python",
      "Bash",
      "Fish",
    ),
    "theorem provers": (
      "Rocq",
      "Lean",
      "ATS"
    ),
    web: (
      "JavaScript",
      "TypeScript",
      "Elm",
    ),
    "build systems": (
      "Nix",
      "Make",
    ),
    graphics: (
      "GLSL",
      "WGSL"
    ),
    markup: (
      "LaTeX",
      "Typst",
      "HTML",
      "CSS",
      "XML",
      "Markdown"
    )
  ),
  
  frameworks: (
    ml: (
      "NumPy",
      "JAX",
      "TensorFlow",
      "SciPy",
      "Keras",
      "PyTorch",
    ),
    robotics: (
      "Stable Baselines",
      "Spinning Up",
      "PyBullet",
      "Gurobi"
    ),
    databases: (
      "PostgreSQL",
      "Firebase",
      "Pandas"
    ),
    cross-platform: (
      "React Native",
    ),
    haskell: (
      "Megaparsec",
      "Recursion-Schemes",
      "Polysemy",
      "ImplicitCAD"
    )
  ),
  
  tools: (
    development: (
      "Git",
      "Nix",
      "GNU Utils",
      "Make",
      "Docker",
    ),
    software: (
      "AutoCAD",
      "GIMP",
      "Photoshop",
      "Jupyter Notebook"
    ),
    hardware: (
      "Soldering",
      "Electrical Tools",
      "Development Boards"
    )
  )
)

// The skills that the short text names, under the same three groups.
#let skills-in-short = (
  languages: (
    languages: ("Haskell", "Python", "Nix", "C", "Java", "TypeScript", "Rocq", "Lean"),
  ),
  frameworks: (
    "ML/Robotics": ("NumPy", "JAX", "TensorFlow", "SciPy", "PyTorch", "PyBullet", "Gurobi"),
    "Web/Mobile": ("React Native", "Firebase", "PostgreSQL"),
  ),
  tools: (
    tools: ("Git", "Nix", "Docker", "GNU Utils", "Soldering"),
  ),
)
