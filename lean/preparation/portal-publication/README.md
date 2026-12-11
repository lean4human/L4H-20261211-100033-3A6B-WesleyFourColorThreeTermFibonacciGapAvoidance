# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wesley’s conjecture on four-color avoidance of three-term Fibonacci-gap sequences

## Original statement

    Wesley conjectures that $\Delta(F,3;4)=\infty$. For every positive integer $N$, there is a coloring $c:[N]\to\{1,2,3,4\}$ such that every triple $1\le x<y<z\le N$ with $y-x\in F$ and $z-y\in F$ satisfies $c(x)\ne c(y)$ or $c(y)\ne c(z)$. The two gaps may coincide or differ.

## Source or original work

    William J. Wesley, Improved Ramsey-Type Theorems for Fibonacci Numbers and Other Sequences, INTEGERS, volume twenty-five, 2025, article A29. Section Four, subsection Three, page sixteen, Conjecture One, first conjunct. The definitions are in Section One, pages one and two, and Section Two, page three.

## Definitions and assumptions

    Write $[N]=\{1,2,\ldots,N\}$. Let $F=\{f_m:m\ge 1\}$, where $f_1=f_2=1$ and $f_{m+2}=f_{m+1}+f_m$ for $m\ge 1$. For a set $D$ of positive integers, a $k$-term $D$-diffsequence is a strictly increasing sequence $x_1<\cdots<x_k$ with $x_{i+1}-x_i\in D$ for each $1\le i<k$. The number $\Delta(D,k;r)$ is the least positive integer $N$ such that every coloring of $[N]$ with $r$ available colors contains a monochromatic $k$-term $D$-diffsequence. It is written as $\infty$ when no such $N$ exists.
