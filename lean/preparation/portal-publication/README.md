# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s order-30 recurrence for five-row two-defect three-colorings (OEIS A229641)

## Original statement

    Let $a(n)$ count the row-major canonical colorings of a $5\times n$ array over $\{0,1,2\}$ with exactly two monochromatic bonds of the types specified below.
    
    Does the following recurrence from OEIS A229641 hold over $\mathbb{Z}$ for every integer $n\ge 34$?
    
    $$a(n)=\sum_{j=1}^{30} c_j\,a(n-j).$$
    
    The coefficients in increasing lag order are given by
    
    $$
    \begin{aligned}
    (c_1,\ldots,c_{30})=\bigl(&18, -15, -1191, 3468, 31983, \\
    &-108707, -424479, 1614489, 2851598, -13478352, \\
    &-7797810, 66347438, -12632640, -190067859, 147888798, \\
    &287096430, -412178619, -138135927, 522690894, -168525432, \\
    &-273411640, 227616084, 9610272, -73617984, 21460464, \\
    &7359984, -4611168, 186624, 279936, -46656\bigr).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A229641 (entry dated 27 September 2013). A229641 (bibkey hardin2013a229641), FORMULA, the line starting “Empirical: a(n) = 18*a(n-1)” and ending “for n > 33.” The sequence heading and OFFSET (1,2) give the counting rule and indexing.

## Definitions and assumptions

    Number the rows $0$ through $4$ and the columns $0$ through $n-1$. Use the following unordered pairs whenever both cells lie in the array.
    
    $$\{(i,j),(i,j+1)\},\qquad \{(i,j),(i+1,j+1)\},\qquad \{(i,j+1),(i+1,j)\}.$$
    
    A bond is monochromatic when its two cells have the same color. Scan cells from left to right along each row, starting at the top row. A coloring is canonical if each color smaller than the color at a cell has already appeared in an earlier cell. The sequence starts at width $1$.
