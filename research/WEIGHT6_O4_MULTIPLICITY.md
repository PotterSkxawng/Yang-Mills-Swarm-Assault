# Weight-6 dictionary multiplicities under B4, SO(4) and O(4), with certified actual-dictionary orbit/PSD and coincident-subtraction certificates

## Integrator card

- **Exact claims / labels:**
  1. **PROVED (finite, exact integer/rational computation; new independent certificate).** The actual weight-6 Smith dictionary `V6 = Lambda^3(L2) (+) (L2 (x) J4) (+) Sym^2(DF)` (`dim V6 = 500`, differentiated-Bianchi relation rank `15` in a 60-dimensional space, quotient `J4 = S_(3,1) R4`, `dim 45`) has exact `B4` channel table `Hom_{B4}(S_m, V6) = (0, 889, 0, 4413, 0, 12326, 0)` for `m = 0..6`, with `S_m = Sym^m R4 (x) R4 (x) V4`. An independent signed-monomial orbit/diagonal-PSD-Gram certificate computes `m = 0, 1, 3` directly: actual `0, 889 = 36 + 473 + 380, 4413 = 176 + 2363 + 1874`; ambient `V6big` (`dim 780`) gives `0, 1373` at `m = 0, 1`; order-zero `Hom_{B4}(R4 (x) V4, V5) = 53`. The ambient `V6big` table is `(0, 1373, 0, 6841, 0, 19142, 0)` and the bosonic quotient `V6bos` (`dim 590`) table is `(0, 1048, 0, 5202, 0, 14534, 0)`.
  2. **PROVED (finite, exact; new result closing the continuous-symmetry scope caveat).** Exact `SO(4)` and `O(4)` equivariant channel tables for the same dictionary modules, `m = 0..6`:
     - actual `V6`: `Hom_{SO(4)}(S_m,V6) = (0, 234, 0, 569, 0, 677, 0)`, `Hom_{O(4)}(S_m,V6) = (0, 120, 0, 291, 0, 347, 0)`;
     - ambient `V6big`: `SO(4) = (0, 403, 0, 950, 0, 1113, 0)`, `O(4) = (0, 203, 0, 478, 0, 560, 0)`;
     - bosonic `V6bos`: `SO(4) = (0, 306, 0, 721, 0, 843, 0)`, `O(4) = (0, 156, 0, 367, 0, 430, 0)`;
     - order-zero `Hom_{SO(4)/O(4)}(R4 (x) V4, V5) = 28 / 14` (versus `53` for `B4`).
     In particular, continuous `O(4)` reduces the actual first-order `m=1, w=6, d_C=6` multiplicity `889 -> 234 (SO(4)) -> 120 (O(4))` but does **not** eliminate the channel; order-zero `d_C=6` remains `0` at all three levels. Exact `SO(4)` decomposition of actual `V6`: `7(0,0)+3(0,2)+4(0,4)+3(2,0)+14(2,2)+5(2,4)+2(2,6)+4(4,0)+5(4,2)+3(4,4)+2(6,2)`, with `O(4)` reflection-sign differences `delta_0=1, delta_2=2, delta_4=1`.
  3. **PROVED (exact rational distributional/kinematic; reissued certificate).** In `R4`, with `lambda = d_C - 11`, the finite part of `|x|^lambda` has poles among physical dimensions `{0} U {d >= 4}` exactly at `d_C = 5` and `d_C = 7`; `d_C = 5` has leading `-pi^2 phi(0) s^{-2}` and contact residue `2 pi^2 a_1 = (pi^2/4) Delta delta` (`a_1 = Delta phi(0)/8`), while `d_C = 7` has residue `2 pi^2 a_0 = 2 pi^2 delta`; even dimensions `0,4,6` are non-poles. The inclusion-minimal subtraction set giving margin `< 2` is `{0,4,5}` (`{4,5}` connected); raw identity `raw(m=0,w=7,d=6)=raw(m=1,w=6,d=6)=a^{-1}L(1-a)/(L-1)` holds; post-`{0,4,5}` formal margin `sigma=1`; formal weight-loss table passes at `kappa in {0,1/4,1/2,3/4}` and fails at `kappa=1` (leaving `d_C=5` fails for every `kappa >= 0`).
  4. **PROVED (certificate hygiene).** Pure-stdlib verifier `checks.py` reports `TOTAL PASS 5 FAIL 0` (clean certificate, JSON round trip, corrupted serialized copies, 60/60 deliberate corruption mutations rejected); semantic core SHA-256 `ffecf849ec361b643c0a070e51ba25b0d00a49cfa05aaa9ddcf1f713c13a2202`.
- **Scope:** exact finite representation theory (`B4`, `SO(4)`, `O(4)`), exact distributional finite-part algebra in `R4`, exact finite channel algebra. Actual 4D SU(2) Wilson `(I1)`, exact coincident subtraction in the Wilson OPE, `(I2)`, `E`, Ward/F3, scalar Wightman reconstruction and mass gap remain `OPEN`. No actual-Wilson theorem is claimed. `O(4)` here means the Euclidean orthogonal symmetry of the local jet dictionary; no statement is made about lattice/continuum RG dynamics.
- **Constants:** `dim V6 = 500` (`20 + 270 + 210`), `dim V6bos = 590`, `dim V6big = 780`, `dim J4 = 45`, relation rank `15` of `16` in dimension `60`, `dim DF = 20`, `dim V4 = 21`, `dim V5 = 120`; tables above; `36, 473, 380`; `176, 2363, 1874`; `delta_V6 = {0:1, 2:2, 4:1}`; poles `{5,7}`; contact residues `(pi^2/4) Delta delta`, `2 pi^2 delta`; `sigma_worst = 1`; `{0,4,5}` / `{4,5}`; `kappa < 1` (formal report-style worst-case including the formal `m=0, d=6` raw channel).
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (`TOTAL PASS 5 FAIL 0`), `certificates.json` (machine-checkable certificates with digest).
- **One-line public summary:** Exact `B4`, `SO(4)` and `O(4)` character certificates show the actual weight-6 dictionary first-order `d_C=6` channel survives at multiplicities `889` (`B4`), `234` (`SO(4)`), and `120` (`O(4)`), while order-zero selection remains `0`; an independent signed-orbit diagonal-PSD certificate and exact finite-part/pole/interval/Sturm/raw certificates complete the check set with 60/60 corruption mutations rejected.
- **Opening exploited:** prior-wave ambient weight-6 certification (`1373` in `V6big`), the three-level multiplicity adjudication (`1373` ambient vs `1048` bosonic quotient vs `889` actual dictionary) that explicitly left the continuous `O(4)` refinement uncomputed, and an unfinished prototype for an explicit actual-dictionary monomial orbit/Gram PSD certificate.
- **Ledger item moved:** C14-L2 - finite/algebraic weight-6 selection and multiplicity and coincident-subtraction certificate: continuous-`O(4)` refinement decided exactly (`O(4)` multiplicity `120 != 0`; channel not removable by `O(4)` symmetry); actual-dictionary orbit/PSD certificate landed; distributional/interval/Sturm/raw certificates reissued. Actual-Wilson coincident subtraction remains `OPEN`.

## 1. Opening -> result -> ledger status change

- **Opening.** The ambient weight-6 over-space `V6big` (`780`-dimensional) was certified to give `Hom_{B4}(S_m,V6big) = (0,1373,0,6841,0,19142,0)`. Subsequent quotient work identified the actual Smith dictionary `V6` (`500`-dimensional) with `B4` table `(0,889,0,4413,0,12326,0)`, but left two things open: (i) whether imposing the full continuous `O(4)` symmetry of the local jet dictionary reduces the first-order multiplicity `889` to `0` or another exact value; (ii) an explicit signed-monomial orbit/Gram PSD certificate for the actual dictionary, independent of character averaging.
- **Result.** Exact `SO(4) ~ (SU(2)xSU(2))/Z2` Laurent-polynomial character algebra gives `Hom_{SO(4)}(S_1,V6) = 234`; the disconnected `O(4)` coset twisted-character formula gives `Hom_{O(4)}(S_1,V6) = 120`. Both are nonzero, so the first-order `m=1, w=6, d_C=6` channel survives `O(4)` symmetry. The independent orbit/PSD certificate computes actual `V6` directly at `m=0,1,3`: `0`, `889 = 36+473+380`, `4413 = 176+2363+1874`, with ambient control `1373` at `m=1` and order-zero `V5` `53`.
- **Ledger status change.** C14-L2 finite multiplicity: `B4` `889` is now refined by exact `SO(4)` `234` and `O(4)` `120`; the open continuous-symmetry caveat is closed in the negative (no reduction to zero). C14-L2 finite/algebraic subtraction certificates are independently reissued. Actual 4D SU(2) Wilson coincident subtraction remains `OPEN`.

## 2. Actual weight-6 dictionary module and `B4` tables

The actual dictionary is
```
V6 = Lambda^3(L2) (+) (L2 (x) J4) (+) Sym^2(DF),
L2 = Lambda^2 R4,   DF = (R4 (x) L2) / Lambda^3 R4,
J4 = S_(3,1) R4 = (Sym^2 R4 (x) L2) / R,   dim R = 15, dim J4 = 45,
```
with dimensions `20 + 6*45 + 20*21/2 = 20 + 270 + 210 = 500`. The 16 differentiated-Bianchi relation vectors
`R_{d;abc} = S_{da} (x) F_{bc} + S_{db} (x) F_{ca} + S_{dc} (x) F_{ab}`
in the 60-dimensional space `Sym^2 R4 (x) L2` have exact rational rank `15` (computed by exact Gaussian elimination in `checks.py`), giving quotient dimension `45`. The ambient over-space is `V6big = Lambda^3(L2) + L2 (x) (Sym^2 R4 (x) L2) + DF (x) DF` (`780`), and the bosonic intermediate quotient is `V6bos = Lambda^3(L2) + L2 (x) (Sym^2 R4 (x) L2) + Sym^2(DF)` (`590`).

All module characters are computed as symmetric functions of the power sums `p_k` of `R4`:
`chi_L2 = (p1^2 - p2)/2`, `chi_DF = p1 chi_L2 - chi_{Lambda^3 R4}`, `chi_J4 = h3 h1 - h4`, `chi_V4 = (chi_L2^2 + chi_L2(g^2))/2`, `chi_{Lambda^3 L2} = (chi_L2^3 - 3 chi_L2 chi_L2(g^2) + 2 chi_L2(g^3))/6`, `chi_{Sym^2 DF} = (chi_DF^2 + chi_DF(g^2))/2`, `chi_{S_m} = h_m p1 chi_V4`.

B4 is enumerated as all `384` signed `4 x 4` permutation matrices. Averaging exact integer characters over the group reproduces:
```
Hom_{B4}(S_m, V6big) = (0, 1373, 0, 6841, 0, 19142, 0)
Hom_{B4}(S_m, V6bos) = (0, 1048, 0, 5202, 0, 14534, 0)
Hom_{B4}(S_m, V6)    = (0,  889, 0, 4413, 0, 12326, 0)     (m = 0..6)
Hom_{B4}(S_0, V5) = 53,   Hom_{B4}(S_1, V5) = 0.
```
The `B4` table is independently certified by the orbit/PSD method of Section 4 at `m = 0, 1, 3`.

## 3. Exact SO(4) and O(4) refinement (new)

### 3.1 SO(4) character algebra

Use `SO(4) ~ (SU(2) x SU(2))/Z2`; irreps are indexed by integers `(a,b) >= 0` with dimension `(a+1)(b+1)` and torus character
`chi_{a,b}(x,y) = chi_a(x) chi_b(y)`, `chi_a(x) = x^a + x^{a-2} + ... + x^{-a}`.
On the maximal torus, `R4` has character `(x + x^{-1})(y + y^{-1})`, so the power sums are `p_k(x,y) = (x^k + x^{-k})(y^k + y^{-k})`. The Weyl integration formula for class functions is
```
I_{SO(4)}(f) = (1/4) CT[ f(x,y) (2 - x^2 - x^{-2})(2 - y^2 - y^{-2}) ].
```
Then `m_{a,b}(X) = I_{SO(4)}(chi_X chi_{a,b})` gives exact multiplicities (verified to be nonnegative integers, symmetric `m_{a,b}=m_{b,a}`, and summing with `(a+1)(b+1)` to `dim X`). `Hom_{SO(4)}(S_m,X)` is computed both from the decompositions and directly as `I_{SO(4)}(chi_{S_m} chi_X)`; the two agree for every table entry.

Key exact `SO(4)` decompositions:
```
V6    = 7(0,0)+3(0,2)+4(0,4)+3(2,0)+14(2,2)+5(2,4)+2(2,6)+4(4,0)+5(4,2)+3(4,4)+2(6,2)
J4    = (0,2)+(2,0)+(2,2)+(2,4)+(4,2)
R     = (0,2)+(2,0)+(2,2)                    (sum dim 15)
V6big = 9(0,0)+9(0,2)+6(0,4)+1(0,6)+9(2,0)+21(2,2)+9(2,4)+2(2,6)+6(4,0)+9(4,2)+4(4,4)+1(6,0)+2(6,2)
V6bos = 9(0,0)+5(0,2)+5(0,4)+5(2,0)+18(2,2)+6(2,4)+2(2,6)+5(4,0)+6(4,2)+3(4,4)+2(6,2)
```
Resulting tables `(m = 0..6)`:
```
SO(4) V6big = (0, 403, 0, 950, 0, 1113, 0)
SO(4) V6bos = (0, 306, 0, 721, 0, 843, 0)
SO(4) V6    = (0, 234, 0, 569, 0, 677, 0)
SO(4) V5 at m=0: 28   (V5 has no SO(4) diagonal (a,a) component)
```

### 3.2 O(4) coset (reflection-twined) characters

`O(4) = SO(4) |_| sigma SO(4)` where a reflection `sigma` acts on the torus by `alpha -> -alpha`, `beta -> beta`. For a functorial construction `X = F(R4)`, the operator `h = sigma g` on `R4` has eigenvalues `{1, -1, z, z^{-1}}` with `z = x/y` (for `g` with rotation angles `alpha, beta`). Hence the twisted character `chi_X^tw(z) = tr_X(sigma g)` is the same symmetric-function character evaluated at power sums `p_k^tw(z) = 1 + (-1)^k + z^k + z^{-k}`. It expands uniquely in
```
psi_a(z) = z^a + z^{a-2} + ... + z^{-a}   (twisted character of the O(4)-irrep extending (a,a) with positive reflection sign):
chi_X^tw(z) = sum_a delta_a^X psi_a(z),   delta_a^X = c_a - c_{a+2},
```
where `c_k` is the coefficient of `z^k` (and `c_{-k}=c_k`). The other diagonal extension has sign `-psi_a`; off-diagonal induced pairs `(a,b) (+) (b,a)` contribute zero on the coset. Exact compatibility checks pass for every module: `|delta_a^X| <= m_{a,a}^X` and `m_{a,a}^X - delta_a^X` is even; for example actual `V6` has diagonal multiplicities `m_{0,0}=7, m_{2,2}=14, m_{4,4}=3` and `delta_0=1, delta_2=2, delta_4=1`, giving `O(4)` signs `(4,3), (8,6), (2,1)` for `(a,a)=(0,0),(2,2),(4,4)`. The relation module `R` has `delta_2=-1` while `J4` has `delta_2=+1`, so `J4amb = J4 + R` has two opposite-sign `(2,2)` copies (`delta_2=0`), a nontrivial internal consistency check.

Finally,
```
Hom_{O(4)}(A,B) = (1/2) ( Hom_{SO(4)}(A,B) + sum_a delta_a^A delta_a^B ).
```
This yields:
```
O(4) V6big = (0, 203, 0, 478, 0, 560, 0)
O(4) V6bos = (0, 156, 0, 367, 0, 430, 0)
O(4) V6    = (0, 120, 0, 291, 0, 347, 0)
O(4) V5 at m=0: 14.
```
Every entry is an integer and obeys the inclusion monotonicities `Hom_{O(4)} <= Hom_{SO(4)}` and `Hom_{O(4)} <= Hom_{B4}` (observed throughout all tables). The nonzero value `Hom_{O(4)}(S_1,V6)=120` proves that the first-order `d_C=6` channel cannot be removed by full continuous `O(4)` symmetry; order-zero `Hom_{O(4)}(R4 (x) V4,V6)=0` again confirms selection.

### 3.3 Interpretation and scope caveat resolved

- The `B4` multiplicity `889` is the lattice-hyperoctahedral count; the continuous group reduces it to `234` (`SO(4)`) and `120` (`O(4)`), but it stays nonzero in all three sectors at `m=1` (`36+473+380` under `B4`).
- The prior explicit caveat ("imposing continuous `O(4)` could reduce the multiplicity further; that stronger count is not claimed") is now decided exactly: `O(4)` does reduce it, to `120`, and does not eliminate it.
- This is a finite dictionary statement about the local jet module `V6`; it does not assert an actual 4D SU(2) Wilson OPE estimate or dynamical nonvanishing beyond the dictionary channel.

## 4. Actual-dictionary signed-orbit / diagonal-PSD Gram certificate

Each monomial module is realized with the four standard `B4` generators (three adjacent coordinate swaps and one sign flip). Basis sets: `R4` (`4`), `L2` (`6`), `Sym^m R4` (sorted monomials), `V4 = Sym^2(L2)` (`21`), `E = Lambda^3 R4` (`4`), `Lambda^3(L2)` (`20`), `D = R4 (x) L2` (`24`), `Sym^2(D)` (`300`), `Lambda^2(E)` (`6`), tensor products, etc. The actual dictionary is evaluated in the exact `K`-theory identity
```
V6 = L3L2 + L2 (x) Sym^2(R4) (x) L2 - L2 (x) R4 (x) E + L2 + Sym^2(D) - D (x) E + Lambda^2(E)
```
(dimensions `20 + 360 - 96 + 6 + 300 - 96 + 6 = 500`), with ambient control
`V6big = L3L2 + T2 + D(x)D - 2 D(x)E + E(x)E` (`780`) and `V5 = L2(x)D - L2(x)E` (`120`).

For each term `X` and source `S_m` (dimensions `84, 336, 1680` for `m=0,1,3`), all states of `S_m (x) X` are partitioned into signed-monomial orbits under the four generators. An orbit contributes one invariant vector iff every cycle sign product is `+1`; incompatible orbits contribute none. On a compatible orbit the propagated signs give an invariant vector supported exactly on that orbit with coefficients `+-1`; different orbits have disjoint supports, so the invariant-vector Gram matrix is **diagonal with positive diagonal entries equal to the orbit sizes** (an explicit diagonal PSD Gram certificate per term). Counts are then combined virtually. Results:
```
m=0: actual 0 = 0+0+0; ambient 0; V5 = 64 - 11 = 53
m=1: actual 889 = 36 + 473 + 380; ambient 1373; V5 = 0
m=3: actual 4413 = 176 + 2363 + 1874
```
Per-term compatible-orbit data (states / compatible / incompatible / compatible-size sum / min-max size):
```
m=1: L3L2       6720 / 36   / 264   / 792   / 12-24
     T2         120960 / 632 / 4488 / 14904 / 12-24
     L2(x)R4(x)E 32256 / 170 / 1214 / 3936  / 12-24
     L2         2016 / 11   / 83    / 228   / 12-24
     Sym2D      100800 / 539 / 3761 / 12504 / 12-24
     DE         32256 / 170 / 1214 / 3936  / 12-24
     Wedge2E    2016 / 11   / 83    / 228   / 12-24
     DD (amb)   193536 / 1012 / 7132 / 24000 / 12-24
     EE (amb)   5376 / 33   / 211   / 696   / 12-24
m=0: L2D compat 64, L2E compat 11 -> V5 53; all actual/ambient terms 0.
m=3: L3L2 33600/176; T2 604800/3152; L2R4E 161280/842; L2 10080/53;
     Sym2D 504000/2663; DE 161280/842; Wedge2E 10080/53.
```
All orbit partitions cover every state (`compatible_size_sum <= states`, verified orbit partition counts); every nonempty compatible Gram diagonal has minimum orbit size `12 >= 1`, hence is positive definite. This independent method matches the character table entries `0, 889, 1373, 4413, 53` exactly.

## 5. Distributional coincident subtraction, interval, Sturm and raw certificates

### 5.1 Finite-part poles and contacts

For `lambda = d_C - 11` in `R4`, writing the spherical average of a smooth test function as `psi_phi(r^2) = sum_{k>=0} a_k r^{2k}`,
```
FP int_{|x|<=s} |x|^lambda phi(x) dx = 2 pi^2 sum_k a_k s^{d_C+2k-7}/(d_C+2k-7).
```
Poles occur iff `d_C + 2k - 7 = 0`, i.e. `d_C = 7 - 2k`. Among physical dimensions `{0} U {d >= 4}`, the pole set is exactly `{5, 7}` (`k=1, 0` respectively); even dimensions `0,4,6` are non-poles. The exact rational table (coefficients in units of `pi^2`, `k=0..3`) is:
```
d=0: -2/7 s^-7 - 2/5 s^-5 - 2/3 s^-3 - 2 s^-1 + ...
d=4: -2/3 s^-3 - 2 s^-1 + 2 s + 2/3 s^3 + ...
d=5: - s^-2 + [POLE, log coeff 2] a_1 + a_2 s^2 + 1/2 a_3 s^4 + ...
d=6: -2 s^-1 + 2 s + 2/3 s^3 + 2/5 s^5 + ...
d=7: [POLE, log coeff 2] a_0 + a_1 s^2 + 1/2 a_2 s^4 + 1/3 a_3 s^6 + ...
```
Spherical moments on `S^3` (`E[omega_i^2]=1/4`, `E[omega_i^4]=1/8`, `E[omega_i^2 omega_j^2]=1/24`, odd moments zero, `E[(sum omega_i^2)^2]=1`) verify `a_1 = Delta phi(0)/8` on quadratic monomials. Hence `d_C=5` carries the `Delta-delta` contact residue `2 pi^2 a_1 = (pi^2/4) Delta delta` and leading `-pi^2 phi(0) s^{-2}`; `d_C=7` carries the `delta` contact `2 pi^2 a_0 = 2 pi^2 delta`. Exact `d_C <= 5` coincident subtraction must remove the entire `d_C=5` channel plus `{0,4}`.

### 5.2 Certified pi^2 interval and Sturm chains

Machin's formula `pi = 16 atan(1/5) - 4 atan(1/239)` with exact alternating rational brackets (`45` and `25` terms) yields an interval for `pi^2` of width `< 10^{-50}`, strictly inside `(9,10)`; hence `2 pi^2 > 0` and the `d=5`, `d=7` residues are certified nonzero. Exact rational Sturm chains for `P_q(x)=x^q-1`, `q=1..6`, have `0` real roots in `(2, infinity)` and `P_q(2)=2^q-1>0`, certifying `L^q - 1 > 0` for every integer `L >= 2`.

### 5.3 Raw channel factors and subtraction lattice

For `a=L^{-N}` and `s_j = a L^j`,
`Raw_m(w,d) = a^{w-7} L^m sum_{j=0}^{N-1} s_j^{m+d-w}` has exact closed forms with `q=m+d-w` and `sigma = max(7-w, 7-d-m+kappa)`. Direct and closed forms agree on all `1,260` grid points (`L in {2,3,5,7,16}`, `N in {1,2,3,5}`, `m in {0,1,2}`, `w in {6,7,8}`, `d in {0,4,5,6,7,8,9}`). The exact identity `raw(m=0,w=7,d=6)=raw(m=1,w=6,d=6)=a^{-1}L(1-a)/(L-1)` holds. Among downward-closed prefixes of `{0,4,5,6,7,8}`, exactly the four prefixes containing `{0,4,5}` give formal `sigma_worst < 2`; the unique inclusion-minimal set is `{0,4,5}` (`{4,5}` connected). Post-subtraction formal `sigma_worst = 1`; leaving `d=5` gives `>= 2`, leaving `d=4` gives `3`, leaving `d=0` gives `7`. In the formal worst-case definition (including the formal `m=0,d=6` raw channel at `w=6`), `sigma_worst = 1 + kappa`, so `sigma < 2` iff `kappa < 1`; leaving `d=5` fails at every `kappa >= 0`. These are finite/kinematic statements, not Wilson OPE estimates.

## 6. Verification, corruption tests, reproducibility

Run `python3 checks.py` (pure Python 3 standard library, deterministic, no third-party imports, no file reads of upstream artifacts). It builds `certificates.json` and `checks.log` and reports:
```
PASS V0 clean certificate verifies with 0 errors
PASS V1 JSON round-trip verifies
PASS V2 corrupted JSON copy rejected
PASS V3 corrupted orbit JSON copy rejected
PASS V4 corruption suite rejects 100% of 60 mutations (rejected=60 accepted_bad=0)
TOTAL PASS 5 FAIL 0
```
The verifier independently recomputes and cross-checks: digest over the semantic core; dimensions; relation rank/dimension; `SO(4)` decomposition positivity, symmetry and dimension; diagonal `O(4)` sign parity/absolute bounds; all `SO(4)` and `O(4)` Hom tables from decompositions/deltas; inclusion monotonicities; exact anchor tables; orbit partition identities, size histograms, PSD diagonal positivity (`min >= 1` for nonempty), sector sums and virtual combinations; finite-part formula recomputation; exact Machin interval recomputation and `pi^2` width/bounds; Sturm root counts and `P(2)`; raw grid/identity/subtraction/kappa tables. The 60 mutation tests cover wrong dimensions/ranks/tables, altered `SO(4)` decomposition entries, sign/parity violations of `delta`, orbit counts/sizes/histograms/sectors, finite-part poles/coeffs, `pi^2` interval shifts/flags, Sturm entries, raw/subtraction/kappa fields, and digest corruption.

## 7. Exact labels and remaining open items

- **PROVED (finite/exact):** actual dictionary `V6` (`dim 500`) `B4` table `(0,889,0,4413,0,12326,0)` and ambient `V6big` `(0,1373,0,6841,0,19142,0)`, bosonic `V6bos` `(0,1048,0,5202,0,14534,0)`; exact `SO(4)` tables `(0,234,0,569,0,677,0)` / `(0,403,0,950,0,1113,0)` / `(0,306,0,721,0,843,0)` and `O(4)` tables `(0,120,0,291,0,347,0)` / `(0,203,0,478,0,560,0)` / `(0,156,0,367,0,430,0)`; order-zero `V5` multiplicities `53` (`B4`), `28` (`SO(4)`), `14` (`O(4)`); order-zero `V6` vanishing `0` at all levels; exact `SO(4)` decomposition and `O(4)` reflection signs; exact differentiated-Bianchi rank `15`; distributional poles `{5,7}`, contacts `(pi^2/4) Delta delta` and `2 pi^2 delta`, minimal subtraction `{0,4,5}` / `{4,5}`, raw identity, `pi^2` interval width `< 1e-50`, Sturm certificates, 60/60 corruption rejections.
- **PROVED-CONDITIONAL on named open Wilson inputs (inherited):** the formal subtraction/margin chain `(I1)-type floor + OPE subtraction + kappa<1 => sigma=1 < 2 => ...`.
- **OPEN:** actual 4D SU(2) Wilson weighted density floor, exact coincident Wilson OPE subtraction, dynamical first-order `d_C=6` vanishing, `(I2)`, `E`, Ward/F3, scalar Wightman reconstruction, mass gap, Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
