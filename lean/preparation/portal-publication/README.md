# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Su–Hu minimum rectangular size for full negative regression counterexamples

## Original statement

    Let $p$ be a probability mass function on a product of an arbitrary finite family of nonempty finite chains. For each coordinate $i$, let $p_i$ be the marginal law, and write $R(p)=\prod_i |\operatorname{supp}(p_i)|$. Prove that $R(p)\ge 81$ whenever $p$ has full negative regression dependence and fails negative association. Prove that there exists a strictly positive law on $\{0,1,2\}^4$ that has full negative regression dependence, fails negative association, and attains $R(p)=81$. The law in Table 4.1 provides a witness.

## Source or original work

    Yuting Su and Taizhong Hu, “Full negative regression dependence: counterexamples for tail dependence and negative association,” arXiv:2609.23313v1, p. 12, Remark 4.7.

## Definitions and assumptions

    Use the coordinatewise order on each coordinate block. Full negative regression dependence means that for every pair of disjoint blocks $I,J$ and every increasing real function $f$ on the $I$-block, the conditional mean of $f(X_I)$ given $X_J=b$ is at most that given $X_J=a$ whenever $a\le b$ and both conditioning values have positive probability. Negative association means that any two increasing real functions on disjoint blocks have nonpositive covariance. The lower bound allows zero joint masses.
