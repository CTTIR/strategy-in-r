# Introduction: Why Strategy in R? {#sec-introduction}

<!-- page-provenance:start -->
::: {.page-provenance}
*R. Heller · Date: 2026-05-08 · Last changed: 2026-12-18*
:::
<!-- page-provenance:end -->

> Why study strategic interaction computationally, and why R is the right tool for the job.

## The computational turn in game theory

Game theory began as a branch of mathematics. Von Neumann and Morgenstern [-@von-neumann1944] laid the foundations; Nash [-@nash1950] proved that every finite game has an equilibrium. For decades, the field advanced primarily through theorems and proofs.

But the questions that matter most — *Which equilibrium will players actually reach? How do strategies evolve in populations? Can machines learn to play well?* — are fundamentally computational questions. They require simulation, numerical methods, and algorithm design. This book is about answering those questions with working code.

## Why R?

R is the lingua franca of statistical computing and data science. It has mature ecosystems for visualization (`ggplot2`), data manipulation (`dplyr`), differential equations (`deSolve`), network analysis (`igraph`), and interactive graphics (`plotly`). For researchers who already think in R, there is no reason to context-switch to another language for game-theoretic computation.

Where R falls short — deep learning, counterfactual regret minimization — we use Python via `reticulate`, keeping the analysis pipeline in R while calling specialized Python libraries.

## The structure of this book

The six parts of this book form a progression:

1. **Foundations** build the conceptual vocabulary: what games are, how to solve them, what equilibrium means.
2. **The R Toolkit** introduces the packages and utilities we use throughout.
3. **Simulation** moves from analytical solutions to computational experiments: Monte Carlo, agent-based models, evolutionary dynamics.
4. **AI and Machine Learning** explores how learning agents interact strategically: reinforcement learning, self-play, and frontier methods.
5. **Applications** grounds the theory in real domains: auctions, matching markets, bargaining, and empirical case studies.
6. **Ethics and the Future** asks what happens when strategic AI systems interact with humans and each other.

Each chapter is self-contained enough to read independently, but the parts are designed to be read in order for a coherent narrative.

## How to use this book

**Linear reading** is best for graduate courses or self-study in game theory with a computational focus. Start at Part I, Chapter 1.

**Reference reading** works well for practitioners who need a specific tool. Jump to the relevant chapter, follow cross-references backward for prerequisites.

**Project-based reading** pairs well with the exercises. Each chapter ends with problems that can serve as starting points for course projects or research extensions.

Let's begin.

## A prediction you can check by hand

Two friends agree to meet after a seminar. They can go to the library or to the café. Each receives two points if both arrive at the library, one point if both arrive at the café and zero if they miss each other. Suppose you believe that your friend will choose the library with probability one quarter. Going there is worth half a point on average. The café is worth three quarters of a point. Both people prefer a successful meeting at the library, yet you have a reason to walk to the café.

Change the probability in small steps and ask when your decision reverses. Each increase benefits the library twice as much as it costs the café. The two expected payoffs coincide when the chance of a library visit reaches one third. This is a useful first test for a program that computes a best reply. Check both endpoints of the probability scale, then the point of indifference. At the boundary the result should include both actions. A routine that always returns the first maximum can hide a perfectly good answer.

The calculation also shows what the computer needs from you. The scores encode preferences. The probability expresses a belief about another person. A simulation of a thousand meetings can tell you how an action performs under that belief. To predict which meeting place the friends actually select, you still need an account of where their beliefs come from. Ask what would happen if yesterday’s meeting had been at the café, or if both friends could read the same message before leaving.
