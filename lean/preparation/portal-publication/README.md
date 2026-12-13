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

## Source attribution

Authors: Yuting Su, Taizhong Hu

Location: arXiv:2609.23313v1, p. 12, Remark 4.7, arbitrary-coordinate rectangular-size question.

Su and Hu posed the arbitrary-coordinate question in Remark 4.7 and supplied the strictly positive attainment law in Table 4.1 and Propositions 4.1–4.2. The fixed TrureTuring result proves the lower bound on actual marginal supports, including laws with zero joint masses, and certifies attainment by the authors’ law.

Previous manuscript commit: `6eb482426ecbd2ef009e92b1668d9d8d0fffa498`

## 中文题名

Su–Hu 全负回归依赖反例的最小矩形大小

## 中文题面

设 $p$ 是任意有限族非空有限链的乘积上的概率质量函数。记第 $i$ 个坐标的边缘律为 $p_i$，并令 $R(p)=\prod_i |\operatorname{supp}(p_i)|$。证明若 $p$ 满足全负回归依赖且违反负关联，则 $R(p)\ge 81$。再证明 $\{0,1,2\}^4$ 上存在严格正的概率律，满足全负回归依赖、违反负关联，并达到 $R(p)=81$。论文表 4.1 给出了一个见证。

## 中文假设

各坐标块采用逐坐标序。全负回归依赖要求，对任意不相交的坐标块 $I,J$ 和 $I$-块上的任意递增实值函数 $f$，只要 $a\le b$ 且两个条件取值均有正概率，给定 $X_J=b$ 时 $f(X_I)$ 的条件均值就不超过给定 $X_J=a$ 时的条件均值。负关联要求任意两个不相交块上的递增实值函数之间的协方差非正。下界允许联合概率质量为零。

## 中文来源说明

Yuting Su、Taizhong Hu，《Full negative regression dependence: counterexamples for tail dependence and negative association》，arXiv:2609.23313v1，第 12 页 Remark 4.7。
