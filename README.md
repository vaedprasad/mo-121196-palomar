# Dense reciprocal pairs of binary power series

Read the [paper (PDF)](paper/dense-reciprocals.pdf) or its [LaTeX source](paper/main.tex).

Roland Bacher asked in 2013 whether the coefficients of a binary power series and its inverse can both be ones at nearly every position, when averaged over the same initial segments. More precisely, write $A=\sum_{j\ge0}a_jx^j$ and $A^{-1}=\sum_{j\ge0}b_jx^j$ in $\mathbb F_2[[x]]$, with $a_0=1$. For every $\varepsilon>0$ we construct $A$ such that
$$
\limsup_{N\to\infty}\frac{1}{2N}\sum_{j=0}^{N-1}(a_j+b_j)>1-\varepsilon.
$$
The sum in this display counts the coefficients as ordinary integers. [Original question](https://mathoverflow.net/questions/121196) · [Official Lean statement](https://github.com/lefttosolve2/open-math-agents/blob/main/statements/mo-121196.lean)

## Constructing the pair

Fix $h\ge1$, let $L=4^h$, and put $P=1+x+x^{3L}$. In characteristic two, taking a fourth power sends $x$ to $x^4$ and leaves the coefficients unchanged. Thus the formal product
$$
V=\prod_{j\ge0}P(x^{4^j})
$$
satisfies $V=PV^4$. Every coefficient uses only finitely many factors. The constant coefficient is one, so cancellation gives $PV^3=1$.

Set
$$
H=\frac{P}{1+x}=1+\frac{x^{3L}}{1+x},\qquad T=x^{2L}V^2,
\qquad A=H(1+T),\qquad B=H(1+T+T^2).
$$
Every coefficient of $H$ from degree $3L$ onward equals one. The two factors defining $A$ and $B$ make them reciprocal because $(1+T)(1+T+T^2)=1+T^3$ and
$$
H^2T^3=\frac{x^{6L}}{(1+x)^2}=(H+1)^2.
$$
It follows that $AB=H^2+(H+1)^2=1$.

## Counting the coefficients that can change

Write $W=V/(1+x)$. Let $v(n)$ and $w(n)$ count the nonzero coefficients of $V$ and $W$, respectively, in degrees $0,\ldots,n-1$. Besides $V=PV^4$, we have
$$
W=V^4+x^{3L}(1+x+x^2+x^3)W^4.
$$
The number of nonzero coefficients of $V^4$ below $4n$ is exactly $v(n)$. A shift can only reduce this count, and adding series can only cancel overlapping coefficients. Applying these facts to both identities gives
$$
v(4n)\le 3v(n),\qquad w(4n)\le v(n)+4w(n).
$$

When $4n\le L$, the $x^{3L}$ term cannot contribute, so $v(4n)\le2v(n)$. From $v(1)=1$ we get $v(L)\le2^h$. Below degree $L$, $W$ agrees with $V^4$, so $w(L)\le2^h$ as well. The two general inequalities above give $(v+w)(4n)\le4(v+w)(n)$. Iterating from $L$ yields
$$
v(4^kL)+w(4^kL)\le 2\cdot2^h\cdot4^k.
$$

Expanding the constructed pair and using $PV^4=V$ gives
$$
A+H=x^{2L}\bigl(V^2+x^{3L}(1+x)W^2\bigr),\qquad B+A=x^{4L}W.
$$
Below degree $N$, at most $v(N)+2w(N)$ coefficients of $A$ differ from $H$. At most $w(N)$ more coefficients change in passing from $A$ to $B$. Since $H$ has at most $3L$ zeros, the total number of zeros in the two length-$N$ prefixes is at most
$$
6L+2v(N)+5w(N)\le 6L+5\bigl(v(N)+w(N)\bigr).
$$
At $N=4^k L$, the fraction of zero coefficients among the $2N$ positions is therefore at most $3/4^k+5/2^h$. Letting $k$ tend to infinity gives a joint upper density of ones at least $1-5/2^h$. Choosing $h$ with $5/2^h<\varepsilon$ proves the claim.

## Scope and prior work

Bacher also asked for rational fractions. The series above are algebraic of degree three. Indeed $P'=1$ for $h\ge1$, so $P$ is squarefree and $1/P$ cannot be a cube in $\mathbb F_2(x)$. Thus $V^3=1/P$ generates a cubic extension. Conversely, $A$ determines $V^2=(A/H+1)/x^{2L}$ and hence $V=P(V^2)^2$, so $A$ generates the same extension. The rational-fraction question remains separate. [Bacher’s rational follow-up](https://mathoverflow.net/questions/121731)

Cooper, Eichhorn and O’Bryant studied reciprocal binary series in 2006, including random series, finite supports and the densities of their reciprocals. In 2016, Katherine Alexander Anders published four families of four-term polynomials whose reciprocals have densities tending to one. In each family the polynomial itself has finite support. The construction here gives high joint density for both members of the reciprocal pair. [Cooper, Eichhorn and O’Bryant](https://arxiv.org/abs/math/0506496) · [Anders](https://doi.org/10.1142/S179304211650041X)

## Lean verification and authorship

`Challenge.lean` gives the definitions and the theorem. `Solution.lean` independently supplies the same definitions and proves the theorem. The only deliberate placeholder is in the Challenge. Run the following from this directory with [Lean's toolchain manager](https://github.com/leanprover/elan) installed.

```sh
lake exe cache get
lake build
lake comparator --config comparator.json
```

The manifest pins Mathlib at `56a005855ea17e0b0958f73ec801ae140b0a1679` on Lean 4.35.0. The earlier implementation passed the Left to Solve checker on Lean 4.33.1. Vaed Prasad directed the investigation. OpenAI Codex developed the construction, wrote the formal proof, and assisted with the exposition. Attribution to the original statement formalizer and the proof revision appears in [formalization.yaml](formalization.yaml). [Left to Solve proof](https://github.com/lefttosolve2/open-math-agents/pull/147462) · [Remote verification](https://github.com/lefttosolve2/open-math-agents/actions/runs/46396434011/job/141771515137)

## Licenses

The formalization is distributed under the [Apache License 2.0](LICENSE). The manuscript and PDF are copyright 2026 Vaed Prasad and are licensed under [Creative Commons Attribution 4.0 International](https://creativecommons.org/licenses/by/4.0/).
