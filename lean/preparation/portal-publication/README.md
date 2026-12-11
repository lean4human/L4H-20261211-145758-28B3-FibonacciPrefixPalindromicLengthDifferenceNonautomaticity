# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nonautomaticity of the Fibonacci word’s prefix palindromic length difference

## Original statement

    Let $u_f$ be the Fibonacci word beginning with $a$, obtained by iterating the substitution $a\mapsto ab$ and $b\mapsto a$. For $n\ge 0$, let $P(n)$ be the minimum number of nonempty palindromes whose concatenation is the length-$n$ prefix of $u_f$, with $P(0)=0$. Define the integer first difference $d_f(n)=P(n+1)-P(n)$.
    
    Set $F_0=0$, $F_1=1$, and $F_{j+2}=F_{j+1}+F_j$ for $j\ge 0$. For $n>0$, write $(n)_F=a_r\cdots a_0$ for the canonical Zeckendorf representation, with $a_i\in\{0,1\}$, $a_r=1$, $a_i a_{i+1}=0$ for $0\le i<r$, and $n=\sum_{i=0}^r a_i F_{i+2}$. Set $(0)_F=0$.
    
    For every finite binary word $s$, let $i_s(0),i_s(1),\ldots$ enumerate in increasing order all indices $n\ge 0$ for which $(n)_F$ ends in $s$, when such indices exist. The Fibonacci kernel of a sequence $w$ consists of the distinct sequences $(w(i_s(j)))_{j\ge 0}$ obtained from the nonempty index sets.
    
    Conjecture Eighteen asserts that the Fibonacci kernel of $d_f$ is infinite, equivalently that $d_f$ is not Fibonacci-automatic. The conjecture concludes that $P$ is not Fibonacci-regular. Here a Fibonacci-regular sequence admits a finite integer linear representation given by a row vector $v$, two square matrices $M_0,M_1$ of a common size, and a column vector $z$ such that $P(n)=v M_{a_r}\cdots M_{a_0} z$ for every $n\ge 0$ with $(n)_F=a_r\cdots a_0$.

## Source or original work

    Anna E. Frid, Enzo Laborde, and Jarkko Peltomäki. On prefix palindromic length of automatic words. Theoretical Computer Science 891 (2021), 13–23. DOI 10.1016/j.tcs.2021.08.016. Section Five, subsection Two, Conjecture Eighteen, on printed page fourteen of arXiv version two.

## Definitions and assumptions

    The word and the subsequences are indexed from zero. The suffix ranges over all finite binary words, including the empty word.
