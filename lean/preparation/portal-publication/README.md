# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov’s fourth conjecture on diagonal sums with triangular offsets in OEIS A396981

## Original statement

    Prove that the array \(A\) satisfies the following identity for every triple of nonnegative integers \(n,k,m\). The sum includes both endpoints.
    
    $$
    \sum_{j=0}^{n} A\bigl(n-j,\, k+T_{k+m+j}\bigr)
    = A\bigl(n,\, T_{k+m+1}-m\bigr).
    $$

## Source or original work

    Mikhail Kurkov, The On-Line Encyclopedia of Integer Sequences, entry A396981, 2026. See Conjecture Four in the Formula section and the array definition in the entry heading.

## Definitions and assumptions

    Write \(T_t=\frac{t(t+1)}{2}\) for the triangular number at index \(t\ge 0\) in OEIS A000217. For each integer \(q\ge 1\), write \(f(q)=\left\lfloor \sqrt{2q}+\tfrac{1}{2}\right\rfloor\) for the term at index \(q\) of OEIS A002024.
    
    Let \(A\) be the array of nonnegative integers indexed by nonnegative integers \(n,k\). Set \(A(0,k)=1\) for every \(k\ge 0\) and \(A(n,0)=0\) for every \(n\ge 1\). For \(n,k\ge 1\), define the entries by
    $$
    A(n,k)=A\bigl(n,k-f(k)\bigr)+\bigl(n+f(k)-1\bigr)A(n-1,k).
    $$
