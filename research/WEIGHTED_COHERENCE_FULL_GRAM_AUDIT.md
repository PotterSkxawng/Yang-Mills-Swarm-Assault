# Exact full-Gram audit of weighted coherence, fibre/SDPI blocks, and source fidelity

## Summary

This note red-teams the load-bearing coherence, fibre, and SDPI (strong data processing inequality) lemmas used for actual-Wilson implications. It reports three concrete outcomes, all in exact finite-dimensional or block-algebra scope.

1. **The inherited weighted-coherence upper-bound proof is invalid as printed.** The exact cross-cut Gram kernel is `p_{A union B} 1{signs agree} - p_A p_B`; a diagonal-only computation omits cross terms. On the 64-edge dense box with all Hermite degrees 1 at cube side `n'=4`, the exact full-Gram value is `W = 607271/3939968 = 0.1541309472...`, while the diagonal-only formula gives `150919/3939968 = 0.0383046258...`, a factor `607271/150919 = 4.0238...` too small, with positive cross sum `+14261/4`. The earlier certificate tests only the diagonal formula, so its claimed sharp constant `K_W=2` is not established. The exact full-Gram constant remains open in `[2, infinity)`; the proved lower bound `K_W >= 2` survives.
2. **The sharp full-Gram upper bound `W <= 2n'/(n'+3)` is not refuted in our searches, but requires a new proof.** Exhaustive `n'=2` star subsets (255), star subsets at `n'=4,6`, thousands of random configurations at `n'=2,4`, and targeted `n'=4` searches found no violation (maximum tested `W=6/7` at `n'=6`; the eight-edge star has `W=2n'/(n'+8)`, reaching `10/9` at `n'=10` and tending to 2). Status: open pending a valid proof.
3. **A printed SDPI Gram "equivalence" sentence is false for non-scalar blocks and is corrected here.** For `A=diag(1,1)`, `D=diag(1,2)`, `C=diag(0,1/2)`, `B_c=I`, one has `alpha=1`, `beta=8/7`, `delta^2=4/49`. At `C_A=2` the Loewner inequality holds exactly at `C_B=6/5`, while the aggregated Gram criterion requires `delta^2 <= (2-1)(6/5-8/7)=2/35`, which fails because `4/49 > 2/35`. The Gram criterion is sufficient and scalar-exact, not necessary; the lossless object is `beta(C_A)`. The conditional Corollary 102 chain uses only the sufficient direction, so its constants are unaffected.

## Surviving exact statements

- Corrected full-Gram four-star values at `n'=4`: `R_coh=1044495/16399`, `R_w=1044495/1572608`; numerator `n'^6 - n'^3/4 + 15/256`; the diagonal-only numerator `n'^6 + 15/256` is larger by `n'^3/4`.
- Eight-edge vertex star: `R_coh=n'^3`, `L=2/(n'+8)`, `R_w=2n'/(n'+8)` at `n'=4,6,8,10`; `L>1/n'` for `n'>8`, refuting the old Lemma L and `K_W=1`; `K_W>=2` is sharp as a lower bound in this testbed.
- Collinear adjacent pair at `n'=2`: `R_coh=24/11`, `R_w=1/10`, `L=11/60`.
- Block algebra: for the scalar family `T_c=[[1,c],[c,1]]` with `c=(N-1)/N`, `alpha_D=1`, `kappa=c^2`, `S_V=1-c^2`, and `alpha_SDPI=1/(1-c^2)=N^2/(2N-1) -> infinity`. Hence the fibre/SDPI sandwich `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)` is exact and the `(1-kappa)^{-1}` factor cannot be improved from fibre margin alone.
- The non-admissible witness `A=1, C=1/n', D=1/n'^2` has largest eigenvalue `1+1/n'^2>1` at normalization `c0=1`, but is admissible at every legal cube-Dirichlet torus with `c0=(L/n)^4 >= ((n+1)/n)^4 > 1+1/(4n^2)`. The repaired witness with `A=a=1/2` has largest eigenvalue `a+1/n'^2<=1` and still gives `W=1`, `kappa=1`, `alpha_D=n'^2`.
- Tight rational sample `(a_0,K_W,n')=(2,1,16)` with `A=D=1/2`, `C^2=1/512`: `W=1`, `alpha_D=2`, `kappa=1/128`, `alpha_SDPI=256/127=alpha_D/(1-alpha_D W/n'^2)`.

## Reproduction

Run `python3 audit_checks.py > checks.log` from the report directory: pure Python 3 standard library, exact `Fraction` arithmetic, deterministic, reads no files; result `SUMMARY PASS=105 FAIL=0`. Exact witnesses for the dense box, star families, multi-shell stars, and random searches are in the accompanying scripts.

## Scope

Every statement above is an exact finite-dimensional statement for the 4D straight-path product-Gaussian coherence testbed or an exact rational block-algebra identity. No actual 4D SU(2) Wilson positive-coupling bound, uniform fibre margin, mass gap, existence, continuum limit, or Clay statement is proved or refuted. All actual-Wilson targets remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
