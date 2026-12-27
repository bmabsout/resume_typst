// What the letters and the statements take from the CV's look.
#import "design/cv.typ": cv-style, cv-kit

#let style = cv-style(owner: "Mabsout")
#let kit = cv-kit(style)

#let primary_color = style.colors.primary
#let shade_color = style.colors.shade
#let shade_fg = style.colors.shade-fg
#let fonts = style.fonts
#let diamond = kit.diamond
#let long_line = kit.rule
