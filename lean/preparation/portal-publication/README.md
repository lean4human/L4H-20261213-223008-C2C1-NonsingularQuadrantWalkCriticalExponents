# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Garbit, Mustapha, and Raschel’s conjecture on critical exponents of nonsingular quadrant walks

## Original statement

    Does every nonsingular quadrant step set with positive step weights satisfy the six-case critical-exponent classification in Conjecture 27 and Table 3?
    
    Let $P=(x^*,y^*)$ minimize the weighted step inventory $I$ on $[1,\infty)^2$, and put $\rho=I(P)$ and $(g_x,g_y)=\nabla I(P)$. Let $(x_s,y_s)$ be the unique positive critical point of $I$. Set $p_1=\pi/\arccos(-c)$, with the covariance factor
    $$c=\frac{I_{xy}(x_s,y_s)}{\sqrt{I_{xx}(x_s,y_s)I_{yy}(x_s,y_s)}}.$$
    The conjecture asserts $q_n\asymp \rho^n n^{-\alpha}$ with the following values of $\alpha$.
    
    - Balanced. If $P=(1,1)$ and both gradient coordinates vanish, then $\alpha=p_1/2$.
    - Axial. If $P=(1,1)$ and one gradient coordinate is zero and the other is positive, then $\alpha=1/2$.
    - Free. If $P=(1,1)$ and both gradient coordinates are positive, then $\alpha=0$.
    - Transitional. If exactly one coordinate of $P$ equals $1$ and both gradient coordinates vanish, then $\alpha=p_1/2+1$.
    - Directed. If exactly one coordinate of $P$ equals $1$ and one gradient coordinate is zero and the other is positive, then $\alpha=3/2$.
    - Reluctant. If both coordinates of $P$ exceed $1$ and both gradient coordinates vanish, then $\alpha=p_1+1$.
    
    Here $\asymp$ means bounds above and below by positive constant multiples for all sufficiently large $n$. The constants may depend on the step set and its weights.

## Source or original work

    Julien Courtiel, Stephen Melczer, Marni Mishna, and Kilian Raschel, Weighted Lattice Walks and Universality Classes, arXiv:1609.05839v2, 2017. Section 6.2, Conjecture 27 on printed page 34 and Table 3 on printed page 35.

## Definitions and assumptions

    Let $S\subset\mathbb{Z}^2$ be a finite step set. Nonsingularity means that $S$ is contained in no closed half-plane through the origin. Assign an arbitrary weight $w_{u,v}>0$ to each step $(u,v)\in S$, and let
    $$I(x,y)=\sum_{(u,v)\in S}w_{u,v}x^u y^v,\qquad x,y>0.$$
    
    Each walk starts at $(0,0)$, uses steps in $S$ and has every vertex in $\mathbb{Z}_{\ge 0}^2$. Its weight is the product of its step weights. The total weight $q_n=[t^n]Q(1,1;t)$ sums over all such walks of length $n$, with arbitrary endpoint in the quadrant.

## Source attribution

Authors: Rodolphe Garbit, Slim Mustapha, Kilian Raschel

Location: Section 6.2, Conjecture 27 on printed page 34 and Table 3 on printed page 35.

Courtiel, Melczer, Mishna, and Raschel record the quadrant specialization and prove the centrally weighted Gouyou-Beauchamps case. Their Remark 28 credits Garbit and Raschel for the exponential growth result and J. Duraj for asymptotic estimates in the interior-minimum case.

Previous manuscript commit: `32751207344a1e11684acefcebeaa4054f013bee`

## 中文题名

Garbit、Mustapha 与 Raschel 关于非奇异象限格路临界指数的猜想

## 中文题面

任意非奇异象限步集配以正步权时，是否都满足猜想 27 和表 3 所给的六类临界指数？

设 $P=(x^*,y^*)$ 是加权步多项式 $I$ 在 $[1,\infty)^2$ 上的最小点，记 $\rho=I(P)$ 及 $(g_x,g_y)=\nabla I(P)$。设 $(x_s,y_s)$ 是 $I$ 的唯一正临界点。令 $p_1=\pi/\arccos(-c)$，其中协方差系数为
$$c=\frac{I_{xy}(x_s,y_s)}{\sqrt{I_{xx}(x_s,y_s)I_{yy}(x_s,y_s)}}.$$
猜想断言 $q_n\asymp \rho^n n^{-\alpha}$，其中 $\alpha$ 按下列六类确定。

- 平衡型。若 $P=(1,1)$ 且两个梯度分量均为零，则 $\alpha=p_1/2$。
- 轴向型。若 $P=(1,1)$ 且梯度的一个分量为零、另一个为正，则 $\alpha=1/2$。
- 自由型。若 $P=(1,1)$ 且两个梯度分量均为正，则 $\alpha=0$。
- 过渡型。若 $P$ 恰有一个坐标等于 $1$ 且两个梯度分量均为零，则 $\alpha=p_1/2+1$。
- 定向型。若 $P$ 恰有一个坐标等于 $1$ 且梯度的一个分量为零、另一个为正，则 $\alpha=3/2$。
- 受限型。若 $P$ 的两个坐标均大于 $1$ 且两个梯度分量均为零，则 $\alpha=p_1+1$。

这里 $\asymp$ 表示对所有充分大的 $n$，存在正的常数倍上下界。界中的常数可以依赖步集及权重。
