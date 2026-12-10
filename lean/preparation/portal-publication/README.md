# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chen's fixed-order inclusion probability conjecture

## Original statement

    Fix a positive integer $r$. Show that there exist finite populations $U_m$ with real values $y_m(i)$ for $i\in U_m$, sample sizes $1\le n_m\le N_m:=|U_m|$, and pairs of sampling designs $P_m,Q_m$ on the same space $\mathcal S_m=\{S\subseteq U_m:|S|=n_m\}$. Require $n_m\to\infty$ and $N_m\to\infty$. For every $m$ and every $A\subseteq U_m$ with $|A|\le r$, require exact agreement
    $$P_m(\{S\in\mathcal S_m:A\subseteq S\})=Q_m(\{S\in\mathcal S_m:A\subseteq S\}).$$
    Use the same centered and scaled sample mean in both designs,
    $$T_m(S)=\sqrt{n_m}\left(\frac{1}{n_m}\sum_{i\in S}y_m(i)-\frac{1}{N_m}\sum_{i\in U_m}y_m(i)\right).$$
    Show that the laws of $T_m$ under $P_m$ and $Q_m$ converge weakly to real probability laws $\mu$ and $\nu$, respectively, with $\mu\ne\nu$.

## Source or original work

    Jiahua Chen, Low-Order Inclusion Probabilities Do Not Determine Asymptotic Normality, arXiv:2610.09168v1 (6 October 2026), §1, p. 3, final paragraph, and §6, p. 17, final paragraph.

## Definitions and assumptions

    The matching order $r$ is fixed as $m$ grows. A design is a probability law on the subsets of the prescribed size. The populations, their values, the sizes and the two designs may depend on $r$.
