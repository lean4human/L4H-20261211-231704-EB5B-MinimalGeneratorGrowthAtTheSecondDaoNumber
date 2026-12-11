# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Growth in the minimal number of generators at the second Dao number

## Original statement

    Let $(R,\mathfrak m)$ be any two-dimensional regular local ring with infinite residue field. Let $I$ be any $\mathfrak m$-primary ideal with $d_{3\mathfrak m}(I)\ge 1$, and put $t=d_{2\mathfrak m}(I)$. Write $\mu(K)$ for the least number of generators of an ideal $K$ over $R$.
    
    Is it always true that
    $$\mu(I\mathfrak m^{t+1})=\mu(I\mathfrak m^t)+1?$$

## Source or original work

    Cleto B. Miranda-Neto, Douglas S. Queiroz, and Rafael H. Trajano. Dao Numbers of Reductions, Blowup Algebras, and a Conjecture of Hanes. 2026. Question Four dot Sixteen on printed page twenty-three, with the hypotheses of the preceding corollary.

## Definitions and assumptions

    Rings are commutative, unital, and Noetherian. Write $k=R/\mathfrak m$. For an ideal $J$, the notation $J:x$ denotes $\{r\in R:rx\in J\}$, and $J:\mathfrak m$ denotes $\{r\in R:r\mathfrak m\subseteq J\}$.
    
    The Dao number $d_{2\mathfrak m}(I)$ is the least nonnegative integer $a$ such that for every integer $n\ge a$, there is a nonempty Zariski-open subset $U_n$ of the $k$-vector space $\mathfrak m/\mathfrak m^2$ with
    $$(I\mathfrak m^n):x=(I\mathfrak m^n):\mathfrak m$$
    for every $x\in\mathfrak m$ whose class lies in $U_n$. The open subset may depend on $n$.
    
    The Dao number $d_{3\mathfrak m}(I)$ is the least nonnegative integer $b$ such that
    $$(I\mathfrak m^{n+1}):\mathfrak m=I\mathfrak m^n$$
    for every integer $n\ge b$.
