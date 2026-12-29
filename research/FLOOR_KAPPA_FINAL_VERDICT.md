# Final verdict on the OPE density-floor staircase: sigma=max(1,kappa), exact threshold kappa<2, and the actual weight-6 multiplicity 889

## Summary card

- **Exact claims and status.**
  1. Exact order-aware channel exponent `sigma_m(w,d;kappa,theta)=max(7-w-theta, 7-m-d+kappa-theta)` from exact geometric summation (uniform in `L>=2`, `N>=1`, damping `theta`, floor exponent `kappa`).
  2. With the full Ward source (`m=0,1,2`), B4 order-zero selection and fixed `{0,4,5}` subtraction: `sigma_fixed(kappa)=max(1,kappa)`, and `sigma_fixed(kappa)<2` **iff `kappa<2`** (`kappa<1` is only a sufficient subrange).
  3. Width-2 adaptive staircase: for every integer `j>=0` and `kappa in [2j,2j+2)`, the unique inclusion-minimal downward-closed removed prefix is `{0,4,5,...,5+2j}` (connected variant `{4,5,...,5+2j}`), worst remaining channels `(m=0,d=7+2j)` and `(m=1,d=6+2j)`, `sigma_worst=max(1,kappa-2j) in [1,2)`, ceiling `kappa<2j+2`.
  4. Exact witnesses at `L=16`, `a=16^{-N}`: `kappa=3/2`, `(m,w,d)=(1,6,6)`: `R_1=64^N(64/3)(1-4^{-N}) ~ a^{-3/2}`, `sigma=3/2<2` (stale value `5/2` is false); `kappa=1`: `R_1=a^{-1}16N`, `a^2R_1->0`, `sigma=1` (not 2); `kappa=2`: `R_1=(256/15)a^{-2}(1-a)`, `sigma=2` exact boundary.
  5. `H_VANISH_D6` is power-neutral: removing the first-order `d_C=6` channel alone leaves `sigma_fixed(kappa)=max(1,kappa)` and ceiling `kappa<2` unchanged. Raising the ceiling to `kappa<4` needs both `d_C=6` and `d_C=7` removed (`{0,4,5,6,7}`). Qualifier: exact power-neutrality is conditional on the order-zero `(m=0,w=7,d=7)` channel being nonzero (certified order-zero `Hom` values are available at `d=0,4,5,6`; `d=7` is a pinned inherited channel, not dynamically proved).
  6. Actual first-order `d_C=6` multiplicity: `dim V_6=500=20+270+210`; `Hom_{B4}(Sym^1 R4 x R4 x V4,V_6)=889=36+473+380>0` (SO(4)=234, O(4)=120); ambient `1373` and bosonic-ambient `1048` are not actual multiplicities. Order-zero `Hom(R4 x V4,V_6)=0`, `Hom(R4 x V4,V_5)=53`.
  7. The falsifiable kill test (exact `kappa=3/2` channel recomputation disagreeing with `sigma=max(1,kappa)`, or certified vanishing of the first-order `d_C=6` multiplicity 889) is **not triggered**: the recomputation agrees and 889 is nonzero. The atom is resolved in exact finite/kinematic channel algebra.
- **Scope:** exact finite/kinematic OPE floor channel algebra and exact finite B4 representation arithmetic only. No actual 4D SU(2) Wilson E/OPE estimate, subtraction theorem, density floor, Ward/F3, reconstruction, UV-OS, mass gap or Clay claim is proved or refuted. All actual-Wilson leaves remain open; no actual-Wilson row is promoted.
- **Constants:** `sigma_m=max(7-w-theta,7-m-d+kappa-theta)`; `sigma_fixed=max(1,kappa)`; threshold `kappa<2`; `eta_max=min(1,2-max(1,kappa))`; `Q_j=16 s_j^{1/4}`, `max_j Q_j=8` at `kappa=3/2, eta=1/4`; `q_min(M)=M-4` even / `M-3` odd; `V_6=500`, `Hom=(0,889,0,4413,0,12326,0)` for `m=0..6`; ambient `1373`, bosonic `1048`, kernel `484=159+325`; `D*=2/137`; `C_*=1708/25`; `q=3416/3425`; `0.002631195<log(3425/3416)<0.002631196`.
- **Files:** public report only; supporting internal evidence comprises independent exact checkers (logs with 26, 32, 47, 51, 54, 55, 62, 65, 68, 69, 77, 85, 161, 319 passing checks and zero failures), a kernel-compiled Lean core with `#print axioms` audit (only standard axioms `propext`, `Classical.choice`, `Quot.sound`; no `sorry`/`native_decide`/extra imports; 62-check rational certificate), and a consumer/bridge card naming every missing actual-Wilson hypothesis.
- **One-line public summary:** Exact rational channel arithmetic settles the OPE floor-staircase conflict: the sharp kinematic exponent with fixed `{0,4,5}` subtraction is `sigma=max(1,kappa)` with exact threshold `kappa<2`, the staircase has width 2, removing the first-order `d_C=6` channel is power-neutral, and the actual first-order `d_C=6` multiplicity is `889`; all actual-Wilson inputs remain open.
- **Ledger item moved:** final decisive verdict for the kinematic exact-algebra atom (closed by proof in stated scope); errata against stale `kappa<1`/`sigma=1+kappa`/`H_VANISH_D6`-ceiling consumer lines propagated to the errata register; no actual-Wilson leaf moved.

## 1. Exact channel algebra

Let `L=b^4` (`L=16` or `81`), `a=L^{-N}`, `s_j=a L^j=L^{j-N}` for `j=0,...,N-1`, `N>=1`. For Taylor order `m`, residual order `w`, channel dimension `d`, floor exponent `kappa>=0` and damping `theta>=0`, the raw pairing is

`R_m(w,d;kappa,theta) = a^{w-7+theta} L^m sum_{j=0}^{N-1} s_j^{m+d-w-kappa}`.

With `p=m+d-w-kappa`, exact geometric summation gives `R_m = a^{w-7+theta}L^m(1-a^p)/(L^p-1)` for `p>0`, `R_m = a^{w-7+theta}L^m N` for `p=0` (critical log), and `R_m = a^{m+d-7-kappa+theta}L^m(1-L^{pN})/(1-L^p)` for `p<0`. Hence the exact growth exponent is

`sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta)`.

The formula `max(7-w-theta,7-d+kappa-theta)` is the `m=0` specialization; it drops the Taylor order `m` and overstates first-order `m=1,w=6` channels by 1.

## 2. Allowed channels, fixed subtraction and threshold

Allowed minimal channels from B4 order-zero selection are `m=0`: `d=5` and odd `d>=7`; `m=1`: `d in {0,4}` and even `d>=6`; `m=2`: odd `d>=5`. Without subtraction `d=0,4,5` destroy the margin. Exact removal of `{0,4,5}` leaves `m=0` odd `d>=7`, `m=1` even `d>=6`, `m=2` odd `d>=7`, giving

`sigma_fixed(kappa) = max(1,kappa)`, and `sigma_fixed(kappa) < 2` iff `kappa < 2`.

The `eta` window is `(0,1)` for `0<=kappa<=1` and `(0,2-kappa]` (closed only if the net channel log power `Q<=0`, else open) for `1<kappa<2`; `eta_max(kappa)=min(1,2-max(1,kappa))`, and `eta_max(2)=0`. Exhaustive enumeration of all 512 subsets of `{0,4,5,6,7,8,9,10,11}` confirms `{0,4,5}` is the unique inclusion-minimal removal set for every `kappa<2`, and `{0,4,5,6,7}` for `kappa in [2,4)`.

## 3. Exact witnesses

At `kappa=3/2`, `m=1,w=6,d=6`, `L=16`: `R_1 = 64^N(64/3)(1-4^{-N})`, `R_1 a^{3/2}=(64/3)(1-4^{-N}) in [16,64/3)` for every `N>=1`, so `sigma=3/2<2`. The stale value `5/2` is false: `R_1 a^{5/2}=(64/3)(1-4^{-N})16^{-N} -> 0`. At `eta=1/4`, `Q_j=16 s_j^{1/4}` has `max_j Q_j=8` for all `N`, and `kappa+eta=7/4<=2`. At `kappa=1`: `R_1=a^{-1}16N` (critical log), `a^2R_1=16Na -> 0`, `sigma=1`, not 2. At `kappa=2`: `R_1=(256/15)a^{-2}(1-a)`, `a^2R_1 -> 256/15`, so `sigma=2` exactly and the strict inequality fails at the boundary.

## 4. Width-2 adaptive staircase and H_VANISH_D6

Removing all allowed dimensions `d<=M` (`M>=5`) gives `q_min(M)=M-4` (`M` even) or `M-3` (`M` odd), `sigma_M(kappa)=max(1,kappa-q_min(M)+2)`, ceiling `kappa<q_min(M)`. For `kappa in [2j,2j+2)` the unique inclusion-minimal prefix is `{0,4,5,...,5+2j}`, with `sigma_worst=max(1,kappa-2j) in [1,2)` and ceiling `kappa<2j+2`. At each boundary `kappa=2j+2` the old prefix gives `sigma=2` and the next prefix gives `sigma=1`. The old unit-step staircase coincides only on even intervals `[2j,2j+1)` and over-removes one dimension on every odd interval `[2j+1,2j+2)`.

Removing `d_C=6` alone (`{0,4,5,6}`) leaves `sigma=max(1,kappa)` and ceiling `kappa<2` unchanged: order-zero `d=7` supplies the `kappa` branch and first-order `d>=8` supplies the `max(1,kappa-2)` branch. Removing all of `m=1` gives `sigma=kappa`, still with ceiling `kappa<2` from `(m=0,d=7)`. Raising the ceiling to `kappa<4` requires removing both `d=6` and `d=7` (`{0,4,5,6,7}`), giving `sigma=max(1,kappa-2)`. Qualifier: the exact power-neutrality statement is conditional on the order-zero `(m=0,w=7,d=7)` channel being nonzero; certified order-zero `Hom` values are at `d=0,4,5,6` and `d=7` is a pinned inherited channel, not dynamically proved. The leading `kappa<2` threshold and all witnesses and kill tests are unaffected by this qualifier.

## 5. Actual weight-6 multiplicity

An independent exact B4 character computation over all 384 signed permutation matrices gives: `V_6=Lambda^3(L2) + [L2 tensor J4] + Sym^2(DF20)` has dimension `20+270+210=500`; `Hom_{B4}(Sym^m R4 tensor R4 tensor V4, V_6)=(0,889,0,4413,0,12326,0)` for `m=0..6`; the actual first-order `m=1, d_C=6` multiplicity is `889=36+473+380>0` (SO(4)=234, O(4)=120). Order-zero `Hom(R4 tensor V4,V_6)=0` and `Hom(R4 tensor V4,V_5)=53`. Ambient `V6big` (dim 780) has first-order multiplicity `1373=889+484` (kernel 280, split `159+325`); bosonic ambient `V6bos` (dim 590) has `1048`. Neither `1373` nor `1048` is an actual `V_6` multiplicity. A 16-generator differentiated-Bianchi relation space in `Sym^2(R4) tensor L2` has exact rank 15, is B4-invariant, and has quotient character `J4=h3*h1-h4` of dimension 45 on all 384 group elements.

## 6. Errata and consumer scope

- Stale `kappa<1` / `sigma=1+kappa` / unit-step-staircase / `H_VANISH_D6`-ceiling-shift statements (including the earlier `m`-dropped staircase and `kappa=1` obstruction claims) are superseded by the order-aware algebra above; the `kappa=1` obstruction fails because `sigma=1`, not 2. Neighboring positivity `kappa=infinity`, averaged-`L^q` counterexample, finite spectral model, endpoint plateau `P<=K`, and graph/cut certificates are independent and survive at their own scopes.
- Consumer cards: the corrected floor root is `FLOOR(kappa_eff<2)` (with constant-`kappa` or uniform scale-adaptive scope for a uniform-in-scale statement); `H_VANISH_D6` is not load-bearing for `kappa in [1,2)`. There is no bridge edge to Smith E, numerical mass gap, UV-OS, or `(H2)/H1/BP_loc`; the OPE/reconstruction QFT-content branch uses `{I1_EXT,OPE_EXT,SUB,FLOOR(kappa<2)}`. The shortest Clay existence bundle keeps 8 open leaves; Wightman-gap and unified bundles keep 11 and 14 leaves. Every actual-Wilson hypothesis remains open and named in the consumer card.
- All actual four-dimensional SU(2) Wilson inputs remain open; no actual-Wilson theorem, mass-gap theorem, or Clay claim is proved or refuted.

## 7. Reproducibility and verification

Independent exact-arithmetic check suites (standard-library Python, exact rational/integer arithmetic, deterministic, pinned inputs including the frozen opening ledger sha256 `923c8a39580e55799fb555ebb2be0ce500d8b0a71e133e3c185c883ee187b77b`) verify the closed forms, witnesses, staircase enumeration, `H_VANISH_D6` neutrality, B4 characters and corruption controls with zero failures. A kernel-compiled Lean core (`FloorKappaCore.lean`, core-only import `Init.Data.Rat.Lemmas`) is audited by `#print axioms`: 25 theorems depend only on standard axioms `propext`, `Classical.choice`, `Quot.sound` (two witnesses axiom-free); no `sorry`, `admit`, `native_decide`, extra imports or non-standard axioms. A 62-check clean-room rational certificate reproduces the exact channel map, threshold, witnesses, staircase, neutrality and B4 table with 12/12 corruption controls rejected. All results are in exact finite/kinematic scope.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
