#set page(margin: 2.2cm)
#set text(font: "DejaVu Serif", size: 10.5pt)
#set par(justify: true, leading: 0.85em)
#set heading(numbering: none)

#align(center)[
  #text(size: 19pt, weight: "bold")[The Spiral That Arises the Same]
  #v(0.3em)
  #text(size: 12pt)[A position paper on the logarithmic spiral, its honest wonders, and its impostors]
  #v(0.5em)
  #text(size: 10pt)[Robert Humphrey Tilford — Hays, Kansas]
  #text(size: 10pt)[8 December 2026]
]

#v(0.6em)

*Position.* The spiral is not a decoration nature happens to like. It is the shape that three very ordinary ingredients — growth, rotation, and indifference to scale — cannot help drawing, and it turns up in a hurricane, a pine cone, a fossil shell, a galaxy, the inner ear, and the deepest pictures of the Mandelbrot set for one and the same mathematical reason. This paper states that reason precisely, follows the curve into some strange territory, and then does the less glamorous work: separating the wonders that survive measurement from the ones that do not. Both halves matter. A wonder that cannot survive a measurement was never a wonder; it was a rumour.

= 1. One curve, many worlds

The logarithmic spiral is the curve whose polar equation is

$ r = a e^(b theta), $

with $a > 0$ and $b$ a constant. Walk along it and two things stay fixed. The angle between the curve and the radius drawn to any point of it is the same everywhere — Descartes noticed this in 1638 — and the radius grows by the same factor for every equal turn of angle. Double the angle and you have not a new curve but the old one, enlarged. The spiral is *self-similar*: it has no natural size, and any piece of it, magnified, is the whole of it.

Jacob Bernoulli (1654–1705) studied the curve so devotedly that he named it the *spira mirabilis*, the marvellous spiral, and asked that it be carved on his tombstone with the motto *Eadem mutata resurgo* — "though changed, I shall arise the same." Section 2 shows why he chose those words: they are not poetry pasted onto mathematics, they are a theorem. (The stonemason, in one of the great small tragedies of mathematics, carved an Archimedean spiral instead — the curve of a vinyl record, whose turns are evenly spaced. Bernoulli's spiral has never been on his tomb. The motto was right; the picture was wrong. This paper exists in the space between those two facts.)

Two other spirals must not be confused with it. The *Archimedean* spiral, $r = a + b theta$, grows by equal steps: a coiled rope, a rolled scroll, the millipede's defensive posture in the photograph that prompted this paper. The *hyperbolic* spiral, $r = a \/ theta$, winds ever tighter toward a limit it never reaches. Only the logarithmic spiral is self-similar, and self-similarity is the whole story.

= 2. The spiral that survives every operation

Here is the strangeness Bernoulli saw. Take the logarithmic spiral and apply to it the standard operations of geometry. Its *evolute* — the curve traced by its centres of curvature, the spine of its bending — is another logarithmic spiral, congruent to the first. Its *involute* — the curve traced by unwinding a taut string from it — is another. Its *pedal curve* against its own pole is another. The curve of its reflected light, the caustic, is another. Shrink it, rotate it, bend it, mirror it: the operation returns the same curve, changed in size and place and arising the same in form. Among all curves, this family is the fixed point of geometry's machinery. Bernoulli's motto is simply this fact, stated in Latin.

There is a second, deeper way to see the same thing. In the complex plane, multiplication by a fixed complex number is a rotation combined with a dilation. The orbit of a point under repeated multiplication by $e^(b + i)$ is exactly a logarithmic spiral. So the spiral is what a complex number *does* when it acts again and again: turn a little, grow a little, turn a little, grow a little. This is why the curve keeps reappearing wherever nature or mathematics couples rotation to growth — and why it will reappear, uninvited and unmistakable, inside the Mandelbrot set in Section 6.

= 3. The most irrational angle

A pine cone does not consult a textbook, and yet its scales sit at an angle any number theorist would choose: about $137.508^degree$, the *golden angle*, $360^degree \/ phi^2$, where $phi = (1 + sqrt(5)) \/ 2$. Count the spirals of scales running one way and the other and the counts are neighbouring Fibonacci numbers — 8 and 13 on a typical cone.

The reason is a theorem-shaped piece of good sense. A plant lays each new leaf or scale at a fixed angle from the last. If that angle were a simple fraction of a full turn — a third, a quarter, two fifths — the leaves would line up in spokes, shading each other and leaving gaps. To avoid alignment forever, the angle must be as *badly approximable* by fractions as possible. Hurwitz's theorem in number theory says every irrational number admits approximations of a certain quality — and the golden ratio is the unique number, up to equivalence, that resists approximation the hardest: its continued fraction is $phi = [1; 1, 1, 1, dots]$, all ones, the slowest-converging continued fraction there is. The golden angle is therefore the angle of *maximum avoidance*: no leaf ever quite stands in another's light. The Fibonacci numbers appear because they are the denominators of the best rational approximations to $phi$ — the plant is not counting in Fibonacci numbers; it is fleeing fractions, and the Fibonacci numbers are the footprints of the escape.

= 4. The myth audit

Honesty requires a section the gift-shop books omit.

The nautilus shell *is* a logarithmic spiral — but it is not the *golden* spiral. The golden spiral grows by a factor of $phi^4 approx 6.85$ per full turn. A nautilus grows by a factor of about 3 per full turn. Both are logarithmic; they are different members of the family, and only one of them is carved in the gift-shop literature. Likewise the claims that the golden ratio governs the Parthenon, the pyramids, and the proportions of the ideal human face do not survive measurement: the ratios found depend on where the measurer chooses to start and stop the ruler, and with enough freedom of choice some ratio near 1.6 can be found in almost any rectangle. The truth is stranger than the myth and does not need its help: nature uses the golden angle where a hard theorem says it is optimal (Section 3), and uses plain logarithmic spirals of many different growth factors everywhere else. A factor of 3 is not a failed $phi$. It is a different solution to a different problem.

= 5. Arms that are not things

The two galaxies in the photograph fit logarithmic spirals with pitch angles typically between $10^degree$ and $30^degree$. But a spiral galaxy hides a paradox, the *winding problem*: the galaxy rotates differentially, its inner stars circling faster than its outer ones, so if the arms were fixed ropes of stars they would wind tighter and tighter and smear away within a few rotations — a blink of the galaxy's life. The arms persist, so they cannot be things. The accepted resolution (Lin and Shu, 1964) is that the arms are *density waves*: patterns, not objects — a traffic jam of stars. Stars and gas enter the wave, slow, brighten, and leave it, as cars pass through a jam that itself endures. The spiral of a galaxy is a verb pretending to be a noun.

Our own galaxy is one of these: a barred spiral, the Milky Way. The Sun sits not in a grand arm but in a minor spur, the Orion Arm, roughly 26,000 light-years from the centre, circling it at about 220 kilometres per second. One full circuit — a galactic year — takes about 230 million years. The Sun has made about twenty circuits since it formed. The dinosaurs appeared a little over one circuit ago and vanished about a quarter of a circuit ago, so the whole reign of the dinosaurs occupies a single turn of the spiral, and we are living a quarter-turn past their end. And one more honesty: no photograph of the Milky Way exists or can exist, because no camera has ever left it. Every portrait of "our galaxy" is another galaxy standing in, or a rendering built from survey data — a picture of home drawn from the inside, by measuring.

= 6. Into the Mandelbrot set

The Mandelbrot set — the set of complex numbers $c$ for which the iteration $z mapsto z^2 + c$ stays bounded — is the most famous picture in modern mathematics, and its coastline is full of spirals. In the so-called seahorse valley, between the main cardioid and its largest bulb, the filaments curl into spiral pairs that mirror each other like the tails of seahorses. Zoom toward a Misiurewicz point — a special point where the dynamics is exactly self-similar — and spirals appear with more and more arms, and the zoom reveals near-copies of the whole set nestling in the spiral's heart.

Section 2 explains why this had to happen. Near such a point the dynamics is governed, to first order, by multiplication by a complex number — a rotation married to a dilation — and the orbit structure of rotation-with-dilation is a logarithmic spiral. The Mandelbrot spirals are not decorations on the set; they are the signature of complex multiplication, written at every scale, in a picture that is itself the emblem of scale without end. Bernoulli's curve is the orbit of the very operation the Mandelbrot set is made of. The marvellous spiral was a fractal two and a half centuries before the word existed.

= 7. The spiral you hear with

The human cochlea, the hearing organ of the inner ear, is a tube of about 35 millimetres coiled into roughly two and a half turns of a spiral. Along its basilar membrane, position maps to frequency *logarithmically*: each equal step along the coil is an equal musical interval, an octave per fixed length. This is why human pitch perception is logarithmic — why the step from 100 to 200 hertz sounds the same size as the step from 1,000 to 2,000 — and why musical scales everywhere are built from ratios, not differences. We do not merely see spirals in the world. We hear the world through one.

= 8. Winding: the counting that closes the circle

There is a last appearance of the spiral's family in the author's own recent work. The verification project recorded in *The Detector and the Rogue Pairs* counts the zeros of certain Dirichlet series by the argument principle: walk a closed path around a region and count how many times the function's values wind around the origin. A zero is a place where the winding traps a turn. The spiral is the visible form of winding married to growth; the winding number is its discrete shadow — the same mathematics, once as a curve in a shell and once as an integer that certifies a count. The curve that Bernoulli loved and the count that a referee can check are one idea at two temperatures.

= 9. Position restated

The claim of this paper is modest and, the author holds, provable in the only sense that matters here: wherever rotation is coupled to steady growth — in a storm's inflow, a shell's accretion, a plant's avoidance of its own shadow, a galaxy's traffic jam of stars, the ear's uncoiling of sound, and the iteration of a complex map — the logarithmic spiral is the necessary shape, and its self-similarity is the reason it survives every operation performed upon it, including measurement. The myths audited in Section 4 are not needed. *Eadem mutata resurgo* is not an epitaph. It is a description.

#v(1em)
#align(center)[#text(size: 9pt)[DRAFT — prepared for the author's research shelf. Sources consulted in the open literature: Descartes (1638) on the equiangular property; Bernoulli, *Opera* (1744); Lin & Shu (1964) on density waves; Hurwitz (1891) on Diophantine approximation; standard references on phyllotaxis, cochlear tonotopy, and the local dynamics of the Mandelbrot set at Misiurewicz points. The companion verification record is *The Detector and the Rogue Pairs* (author's shelf).]]
