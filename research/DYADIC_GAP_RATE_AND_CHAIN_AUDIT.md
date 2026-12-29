# Sharpened dyadic gap-rate and trace-threshold constants, with a proof-chain certificate audit

## Summary

Directed rational interval arithmetic sharpens the certified clean gap-rate constant in Smith's dyadic defect-doubling step from `363/50000 = 0.00726` to `7264561/10^9 = 0.007264561`, isolates the cubic trace threshold `x*` of the equivalence `Phi_*(x*)=2/137` to 40 decimals, and raises the self-consistent trace threshold to the clean rational value `17/6250 = 0.00272`. It also audits a live finite proof-chain certificate: the minimal cut-set count for the block-averaging gap family is 30 rather than 9, three reported failures are arithmetic-harness defects, and two live shortest-chain certificates use inequivalent graph abstractions (shortest bundle size 8 versus 9).

**Scope.** All statements are exact finite scalar-envelope arithmetic, directed interval certificates, or finite hypergraph enumeration. They prove no analytic estimate and no actual four-dimensional SU(2) Wilson theorem; existence, clustering seed `E`, OPE/Ward inputs, Wightman reconstruction, mass gap, and the Clay problem remain open.

## 1. Sharpened gap-rate constant

Let `Phi(u) = -log(1 - (e^u - 1)^2/2)` be the exact scalar envelope of Smith's Lemma 10.75 and define the greedy tuple at seed `s>0` by `b_0=1`, `c_k=Phi(b_k s)/s^2`, `b_{k+1}=2b_k+c_k s`, and `C_exp(s)=8c_0+4c_1+2c_2+c_3`. This tuple is the global minimum in the exact scalar envelope, and `q(s)=s C_exp(s)` is strictly increasing.

At Smith's fixed seed `s=2/137`, a 100-digit directed integer interval computation gives

- `68004180688439417043/10^18 < C_exp(2/137) < 68004180688439417044/10^18`,
  with `C_exp(2/137) = 68.004180688439417043343451821077809662561499056...`;
- `q_exp = (2/137) C_exp = 0.992761761875027986034210975490187002373160570...`;
- `-log(q_exp) = 0.007264561269590074089528795621279241927343221...`;
- consequently `-log(q_exp) > 7264561/10^9 = 0.007264561 > 363/50000 = 0.00726`.

Under the unchanged fixed-box seed `D_N(h;ell_0) <= 2/137` for all `N >= K` and the rest of the conditional continuum chain, Smith's Lemma 10.75 and Proposition 10.76 therefore give
`gap(H_{T^(j)}) >= ell_0^{-1} log(1/q_exp) > 7264561/(10^9 ell_0)`.
The exact improvement factor over the previous clean bound is `7264561/7260000`.

## 2. Cubic trace threshold and self-consistent threshold

For `Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1+(e^{3^i x}-1)^2)`, the unique root of `Phi_*(x)=2/137` is bracketed to 40 decimals:

`0.0027115718183142348941596861001220908692 < x* < 0.0027115718183142348941596861001220908693`.

The printed value `0.002711571818314235` is its correctly rounded 18-decimal representation; its residual lies in `(1.172709056671e-18, 1.172709056672e-18)`, slightly above `1e-18`. Also `e^{x*}-1 = 0.00271525145429124904476731446247...`.

The unique positive root of `q(s)=1` is bracketed to 35 decimals:
`0.01469226812432777214781639843076756 < s_opt_exp < 0.01469226812432777214781639843076757`.
The clean rational seed `s_c = 3673067/250000000 = 0.014692268` satisfies `s_c < s_opt_exp` and `q(s_c) = 0.999999990390278243... < 1`, with `1-q(s_c) > 9e-9`.

The exact trace threshold solving `Phi_*(x_sup)=s_opt_exp` is bracketed by
`0.00272001677376359434330659043102990 < x_sup < 0.00272001677376359434330659043102991`;
for `s_c`, the threshold is bracketed by
`0.00272001676258043129786583065281341 < x_new < 0.00272001676258043129786583065281342`.
In particular the clean rational trace threshold `17/6250 = 0.00272` strictly exceeds the old `x*` and satisfies
`Phi_*(17/6250) = 0.014692081644198560... < 0.014692268 < s_opt_exp`,
so it yields a positive gap `> 9e-9/ell_0`. The guaranteed rate at this extreme near-threshold seed is small; the sharp quantitative rate at the fixed seed `2/137` is `7264561/10^9` from Section 1.

## 3. Certificate audit

**Block-averaging gap cut count.** The six minimal input bundles of this subgraph have exactly **30** minimal hitting sets: two of size 2 (containing the diagonal-limit input plus one of two cross-route leaves), four of size 3 (containing the regularity input and one of two cube-route leaves plus a cross-route leaf), and 24 of size 6 (containing neither the diagonal-limit nor regularity input). Every one blocks all six bundles and is deletion-minimal. The earlier certificate assertion of 9 is an error.

**Three harness failures.** The remaining failures in that certificate are not mathematical: (i) `2**5/6` is a binary float compared against `Fraction(16,3)`; (ii) `17/(3 pi^4) = 0.058173899...` was tested against an invalid lower threshold `0.0582` (the correct bracket is `0.05817 < c_* < 0.05818`); (iii) the `1e-18` tolerance is tighter than the residual of the correctly rounded 16-decimal `x*`.

**Cross-certificate conflict.** Two live shortest-chain certificates use inequivalent abstractions. One retains an older eight-leaf existence pack plus a gap leaf, giving shortest size 9; it keeps the four frame and sharp-time inputs only as unused reserves. The other equates existence with full Wightman reconstruction, giving a unique eight-leaf bundle including those four frame/sharp-time inputs and dropping five older pack leaves without a rule mapping. Their shortest bundles intersect only in three leaves (the Remark 4.7 proof-sketch input, the stress/Ward input, and the Wilson defect `E`) and differ symmetrically in 11 leaves. Both finite graphs reproduce their own counts, but the shortest length (8 versus 9) is abstraction-dependent until one union graph maps every old leaf to a frontier node or keeps it as an independent open leaf.

## 4. Verification

A deterministic pure-stdlib Python certificate (`certify.py`) performs 26 checks with exact scaled-integer directed intervals and exact finite enumeration: `TOTAL PASS=26 FAIL=0`. Decisions use exact integers; decimal displays are not inputs to any pass/fail decision. The check covers the root brackets, constant enclosures, raised thresholds, the 30-cut enumeration with blocking/minimality checks, the three harness-error classifications, and replay of the alternative eight-leaf hypergraph.

**Labels.** `PROVED`: all directed interval brackets, clean constants `7264561/10^9`, `17/6250`, `3673067/250000000`, the 30-cut count and its blocking/minimality, the alternative hypergraph replay, and harness-error classifications. `PROVED-CONDITIONAL`: the gap-rate theorem card and raised-threshold gap card on the unchanged Smith chain. `ERRATUM`: the reported cut count and the cross-certificate graph abstraction conflict. `OPEN`: actual four-dimensional SU(2) Wilson existence, seed `E`, OPE/Ward inputs, Wightman/frame inputs, mass gap, and Clay.

**Credit.** A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean* (Zenodo 24094979, CC-BY-4.0), for Lemma 10.75, Proposition 10.76, and the scalar-envelope framework. No external code was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
