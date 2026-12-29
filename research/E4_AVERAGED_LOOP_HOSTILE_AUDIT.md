# Hostile audit of the E4 averaged winding-loop ratio obstruction: repaired intermediate bounds and a fresh exact finite surrogate

## Summary

Independent exact rational/interval/enumeration checks audit the finite `Z_2` averaged winding-loop ratio countermodels used in the E4 obstruction. The abstract finite `Z_2` conclusions survive, with three displayed intermediate/numerical errata repaired:

1. **Dependent-pair step in the random-subspace union bound.** In the low-weight difference event, the claimed expected ordered-pair count `2^{2K-M}` undercounts diagonal pairs `c=c'`. For a nonzero translation of order `m>=2`, at most `2^{M/m}<=2^{M/2}` diagonal solutions contribute, giving the repaired bound `E[#] <= 2^{2K-M}+2^{K-M/2}+2*2^{K-M} <= 3*2^{K-M/2}` and a valid union-bound margin (at `k=12`: `log2 P <= -9.444e21`). The earlier apparent factor-2 issues in the other three events are not sustained.
2. **Missing `L^6`/`L^4` factors in the full-support mixture cross term.** The displayed ratio bound for the full-support positive-density mixture retains `L^8` after dividing by `L^6` (temporal) or `L^4` (spatial). Corrected cross-term exponents are `7k-2+K+d-M` (temporal) and `4k-2+K+d-M` (spatial), differing by `+9k`/`+6k` from the printed expression. Since `K+d+11k+1<M` for every even `k>=12`, the corrected cross term is still `<2^{-4k-2}` and the final ratio bound `E'/Var<2^{-4k}` survives.
3. **Numerical bound `2x log2(e/x)<3e-5`.** At `k=12`, `x=2^{-20}`, certified rational interval arithmetic gives `4.089623690e-5 < 2x log2(e/x) < 4.089996219e-5`, so `<3e-5` is false; the bound actually needed downstream, `x log2(e/x)<2.1e-5`, is true.

The audit also records quantifier/scope points: the UV-wing legality `3n_k-2<=d_k<=L_k/4` requires `k>=K_0(n_0)` (`K_0(2)=K_0(3)=12`, `K_0(5)=14`, `K_0(10)=16`), the product-measure benchmark `L_k/n_k=2^{k/2}/n_0` diverges only for fixed `n_0`, and the `Z_2` character models have half-range 1 whereas the `SU(2)` trace loop has half-range 2, so mixture constants do not transfer verbatim.

A fresh exact `M=12` repetition-code finite surrogate (`D=span{273,546,1092,2184}`, 16 codewords, min weight 3, 3-bit rotation invariant, surjective uniform coarse map, 2-bit cube exterior injective, loop mask 585) is exhaustively enumerated over all 4096 configurations. For `mu_eps=(1-eps)mu_D+eps U`, exact values `E'_eps=Var=49/193, 61/961, 64/4033, 1039/1047568` at `eps=1/4,1/16,1/64,1/1024` satisfy `E'/Var >= a/b` with `a/b=1/769,1/3841,1/16129,1/261889`, while `eps=0` gives `E'=0<Var=1`. Eight tamper controls are rejected. The pure-stdlib checker reports `PASS=321 FAIL=0` (exit 0).

## Scope

All statements are finite arithmetic, combinatorics, or abstract finite `Z_2`/probability finite-surrogate results. No actual 4D SU(2) Wilson theorem or counterexample is claimed. The actual-Wilson averaged winding-loop ratio witness remains OPEN, and the full-support positive-density `Z_2` mixture is not known to be a finite-range Gibbs measure with a fixed local potential.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
