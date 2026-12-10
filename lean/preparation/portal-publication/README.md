# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Limits of Mutual Abelian-Border Densities for Binary Words (Maity–Krishna, Question 1)

## Original statement

    For each positive integer $n$, let $\mathcal{M}(n)$ count the ordered pairs of length-$n$ binary words with both an internal and an external abelian border. Let $\overline{\mathcal{M}}(n)$ count the ordered pairs of length-$n$ binary words with neither border. Do both real limits
    $$\lim_{n\to\infty}\frac{\mathcal{M}(n)}{2^{2n}} \qquad \text{and} \qquad \lim_{n\to\infty}\frac{\overline{\mathcal{M}}(n)}{2^{2n}}$$
    exist?

## Source or original work

    Anuran Maity and K. V. Krishna, “Mutually Abelian-Bordered Binary Words,” arXiv:2509.20773v1, 25 September 2025. §4 (Conclusion), question (1), printed p. 29 (PDF p. 29).

## Definitions and assumptions

    Fix the two-letter alphabet $\{a,b\}$. Two words are abelian equivalent when each letter occurs equally often in both. An ordered pair $(u,v)$ of words in $\{a,b\}^n$ has an internal abelian border if, for some $1\le r<n$, the length-$r$ suffix of $u$ and prefix of $v$ are abelian equivalent. It has an external abelian border if, for some $1\le s<n$, the length-$s$ prefix of $u$ and suffix of $v$ are abelian equivalent. The lengths $r$ and $s$ are chosen independently, and the factors for the two borders may overlap.
