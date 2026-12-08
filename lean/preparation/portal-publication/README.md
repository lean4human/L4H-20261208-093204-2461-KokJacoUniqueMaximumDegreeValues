# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kok’s Conjecture 2.3 on Unique Maximum-Degree Values of Linear Jaco Graphs

## Original statement

    For the linear Jaco graph with defining function $f(x)=x$, recursively define the right endpoint of vertex $i$ by
    
    $$R_i=2i-\#\{j:1\le j<i,\ i\le R_j\}\qquad(i\ge1).$$
    
    For $n\ge1$, let $J_n(x)$ be the simple undirected graph on $\{1,\ldots,n\}$ in which $i<j$ are adjacent exactly when $j\le R_i$. Write $\Delta_n=\Delta(J_n(x))$ for the maximum of the ordinary vertex degrees. The singleton graph has $\Delta_1=0$. Define the Wythoff compound sequence AA (OEIS A003622) by
    
    $$\phi=\frac{1+\sqrt5}{2},\qquad a(t)=\lfloor t\phi^2\rfloor-1\qquad(t=1,2,3,\ldots).$$
    
    For an integer $k$, let $U(k)$ mean that $k$ is a positive maximum-degree value attained at exactly one graph order $n\ge2$.
    
    $$U(k)\iff k\ge1\ \land\ \exists n\in\mathbb N,\ n\ge2\ \land\ \Delta_n=k\ \land\ \forall m\in\mathbb N,\ (m\ge2\land\Delta_m=k)\Rightarrow m=n.$$
    
    Conjecture 2.3 asserts the full classification of those values
    
    $$\forall k\in\mathbb Z_{\ge1},\qquad U(k)\iff\exists t\in\mathbb N_{\ge1},\ k=a(t).$$
    
    and that A003622 is $p$-graphical for the qualified maximum-degree parameter. More precisely, a single infinite indexed family $G_t=J_{r(t)}(x)$ of the original graphs realizes the sequence:
    
    $$\exists r:\mathbb N_{\ge1}\to\mathbb N_{\ge2},\quad\forall t\in\mathbb N_{\ge1},\quad a(t)\ge1\ \land\ \Delta_{r(t)}=a(t)\ \land\ \forall m\in\mathbb N_{\ge1},\ \bigl(\Delta_m=a(t)\Rightarrow m=r(t)\bigr).$$
    
    Here the qualified parameter is the restriction $p(J_n(x))=\Delta_n$ to graphs with $U(\Delta_n)$. The uniqueness condition counts graph orders. For instance, $a(1)=1$ comes from $J_2(x)$, where both vertices attain degree $1$.

## Source or original work

    Johan Kok, Integer sequences with conjectured relation with certain graph parameters of the family of linear Jaco graphs, arXiv:2507.16500v1, 22 July 2025. DOI 10.48550/arXiv.2507.16500. §2.2, Conjecture 2.3 and the preceding paragraph, printed p. 5. See §1, p. 2 for p-graphical and §2, pp. 2–3 for construction and the Jaconian set.

## Definitions and assumptions

    The defining function is $f(x)=x$ and the graphs are finite and undirected. All graph orders and sequence indices are positive. The value $0=\Delta_1$ is excluded from the classification, and uniqueness in the realizing family is checked against every order $m\ge1$.
