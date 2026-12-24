# earlier report (E2, C14-L2) - Certified exact computations for the B4 weight-6 multiplicity 1373 and coincident d_C <= 5 OPE subtraction

## Integrator card

- **Exact claims / labels:**
  1. **B4 weight-6 multiplicity (`PROVED`, exact integer computation).** Independent monomial orbit/Gram enumeration on the 780-dimensional ambient `V6big = Lambda^3(L^2) + L^2 x Sym^2 R^4 x L^2 + DF x DF` (`DF = R^4 x L^2 - Lambda^3 R^4`) gives `Hom_{B4}(R^4 x V4, V6big)=0`, `Hom_{B4}(R^4 x V4, V5)=53`, `Hom_{B4}(R^4 x V4, Lambda^2)=0`, and first-order `Hom_{B4}(Sym^1 R^4 x R^4 x V4, V6big)=1373`. Independent signed fixed-point trace sums over all 384 signed permutations give the full table `Hom_{B4}(Sym^m R^4 x R^4 x V4, V6big) = (0,1373,0,6841,0,19142,0)` for `m=0..6`, matching the orbit counts term-by-term at `m=0,1`.
  2. **Distributional coincident subtraction (`PROVED`, exact rational distributional computation).** For homogeneity `lambda = d_C - 11` in `R^4`, the finite part of `|x|^lambda` on a ball of radius `s` has poles exactly at `d_C = 7 - 2k`. Among the allowed physical channel dimensions `{0} U {d >= 4}`, the poles are exactly `d_C = 5` (`k=1`, `a_1 = Delta phi(0)/8`, residue `2 pi^2 a_1 = (pi^2/4) Delta delta`) and `d_C = 7` (`k=0`, `a_0 = phi(0)`, residue `2 pi^2 delta`); `d_C = 0,4,6` are non-poles. Thus exact `d_C <= 5` subtraction must remove the whole `d_C = 5` channel (both its leading `s^{-2}` coefficient `-1` and its `2 pi^2 a_1 log s` contact ambiguity) and the `{0,4}` channels.
  3. **Exact subtraction arithmetic (`PROVED` finite algebra; conditional on the open Wilson OPE inputs).** Raw factors `a^{w-7} L^m sum_j s_j^{m+d-w}` have exact closed forms with `sigma = max(7-w, 7-d-m+kappa)`. The identity `raw(m=0,w=7,d=6)=raw(m=1,w=6,d=6)=a^{-1}L(1-a)/(L-1)` holds exactly, so the multiplicity-1373 first-order `d_C=6` channel keeps the post-subtraction worst exponent `sigma=1` (not `0`). The unique inclusion-minimal subtraction set giving `sigma<2` is `{0,4,5}` (`{4,5}` if connectedness kills `d_C=0`); leaving `d_C=5` gives `sigma >= 2`, `d_C=4` gives `3`, `d_C=0` gives `7`. With fixed `{0,4,5}` subtraction the weight-loss threshold is exactly `kappa < 1`; at `kappa=1` `sigma=2`.
  4. **Certified intervals/Sturm/corruption tests (`PROVED` exact).** Machin alternating-series rational arithmetic encloses `pi^2` with width `< 10^{-50}` and proves the residue constants nonzero. Exact Sturm chains prove `x^q - 1 > 0` on `[2,inf)` for `q=1..6`, certifying the positive channel-sum denominators. All 33 deliberate mutations of the certificates (wrong multiplicity 1372/1374, wrong table values, bad orbit sizes, dropped pole 5, added pole 4, wrong residue/log coefficient, scalar interval mutations, altered Sturm polynomial, altered subtraction set/`kappa` table, etc.) are rejected; all unmutated verifiers pass, including a JSON round-trip check.
- **Scope:** all positive results are finite representation theory (`B4`), exact distributional finite-part algebra in `R^4`, and exact finite/kinematic channel algebra. Actual 4D SU(2) Wilson `(I1)`, `(H-OPE-ext)`, exact coincident subtraction in the Wilson OPE, `(I2)`, `E`, Ward/F3, Wightman reconstruction and mass gap remain `OPEN`. No actual-Wilson theorem is claimed.
- **Constants:** multiplicity `1373` (`m=1`); table `(0,1373,0,6841,0,19142,0)`; order-zero `0` and `53`; poles `{5,7}`; contact residues `2 pi^2 a_1 = (pi^2/4) Delta delta`, `2 pi^2 a_0`; raw identity constant `a^{-1}L(1-a)/(L-1)`; `sigma_worst=1`; subtraction `{0,4,5}` / connected `{4,5}`; `kappa<1`.
- **Files:** `the working archive report/CLAIM.md`, `the working archive report/checks.py`, `the working archive report/checks.log` (`TOTAL PASS 62 FAIL 0`), `the working archive report/certificates.json` (machine-checkable certificates).
- **One-line public summary:** Independent exact certificates confirm the B4 weight-6 multiplicity 1373 and order-zero selection, the exact distributional poles and Delta-delta/delta contact structure at `d_C=5,7`, the unique minimal `{0,4,5}` coincident subtraction with `sigma=1` and `kappa<1`, plus certified intervals, Sturm checks and corruption tests.
- **Opening exploited:** `the working archive report/REPORT.md` §1-§2 and `checks.py`; `the working archive report/REPORT.md`; `the working archive report/REPORT.md`; `campaigns/report/C19/DOSSIER.md`.
- **Ledger item moved:** C14-L2 - finite/algebraic components independently certified (B4 weight-6 multiplicity 1373, order-zero selection, exact `d_C<=5` pole/contact subtraction structure); actual-Wilson coincident subtraction remains `OPEN`. Bookkeeping note: `LANES.md` assigns earlier report to C14-L2 while `campaigns/report/C14/LEDGER.md` currently lists earlier report against C14-L6; I executed the named earlier report C14-L2 mission and recorded this mismatch in CLAIM.md for earlier report/262.

## 1. Opening -> result -> ledger status change

- **Opening exploited:** the report C19 seed reported the B4 weight-6 Hom tables (`0`, `53`, `1373`, `6841`, `19142`) through character-polynomial sums and the distributional finite-part theorem in `the working archive report/REPORT.md`; no independent combinatorial orbit/Gram certificate, certified rational interval enclosure, Sturm denominator certificate, or systematic corruption suite existed for C14-L2.
- **Result:** independent exact certificates (`the working archive report/certificates.json`) reproduce all C14-L2 finite/algebraic values by a distinct method and add interval/Sturm/corruption layers; `checks.py` reports `TOTAL PASS 62 FAIL 0`.
- **Ledger status change:** C14-L2 finite/algebraic subclaims are now independently certified (`PROVED` finite representation/distributional/algebra); the actual-Wilson subtraction premise in C14-L2 remains `OPEN` and must not be promoted by this report.

## 2. B4 weight-6 selection and multiplicity 1373

Represent `B4` as the 384 signed `4 x 4` permutation matrices generated by three adjacent coordinate swaps and one sign flip (`A0`: generated group has order 384 and equals all signed permutations). All representations are realized as monomial signed-permutation actions on explicit combinatorial bases:
- `R^4` basis `{e_0,...,e_3}`; `L^2 = Lambda^2 R^4` basis `e_i ^ e_j` (`6`); `V4 = Sym^2(L^2)` (`21`); `Lambda^3 R^4` (`4`); `Lambda^3(L^2)` (`20`).
- `D = R^4 x L^2` (`24`), `DF = D - Lambda^3 R^4` (`20` virtually), `V5 = L^2 x DF` (`120`).
- `V6big = Lambda^3(L^2) + [L^2 x Sym^2 R^4 x L^2] + [DF x DF]`, expanded virtually as `T1 + T2 + T31 - 2 T32 + T33` with dimensions `20 + 360 + 576 - 192 + 16 = 780` (`A1`).
- Source `A_m = Sym^m R^4 x R^4 x V4` (`dim 84` at `m=0`, `336` at `m=1`).

Two independent computations are performed:

1. **Monomial orbit/Gram enumeration (`m=0,1`).** On `A_m* x X = A_m x X` (all representations are real orthogonal monomial, so `A* = A`), enumerate the orbits of the signed basis under the four generators. An orbit contributes exactly one invariant vector iff the product of edge signs around every cycle is `+1`; incompatible orbits contribute `0`. Because the compatible stabilizer acts trivially, the invariant vectors have disjoint supports and coefficients `+-1`, so their Gram matrix is diagonal with positive diagonal entries equal to orbit sizes (diagonal PSD, `A7`). Results:
   - `m=0`: all five `V6big` virtual terms have `0` compatible orbits; `Hom(R4 x V4,V6big)=0`. For `V5`, `L^2 x D` contributes `64` and `L^2 x Lambda^3 R^4` contributes `11`, giving `Hom(R4 x V4,V5)=64-11=53`; `Hom(R4 x V4,Lambda^2)=0` (`A4`).
   - `m=1`: the five-term virtual combination of compatible orbit counts is `1373` (`A5`), with `T1` contributing `36` and `T2` contributing `632` compatible orbits and the `DF x DF` expansion supplying the remainder.
2. **Signed fixed-point trace sums (`m=0..6`).** For each of the 384 group elements, compute exact integer traces on the factor bases and use multiplicativity of trace on tensor products; divide `sum_g tr(A_m)(g) tr(X)(g)` by 384, verifying exact divisibility. This yields `(0,1373,0,6841,0,19142,0)` (`A2`), matches the orbit values term-by-term at `m=0,1` (`A6`), and gives `53`, `0` for `V5`, `Lambda^2` (`A3`).

**Conclusion (`PROVED`, finite representation):** B4 symmetry selects the order-zero `d_C=6` channel `0` and allows the `d_C=5` channel with multiplicity `53`; at first Taylor order `m=1`, weight `w=6`, the `d_C=6` channel is allowed with exact multiplicity `1373`. This is independent of the character-polynomial implementation in earlier report and confirms it.

## 3. Distributional finite parts and exact `d_C <= 5` subtraction certificate

Let `psi_phi(r^2) = sum_{k>=0} a_k r^{2k}` be the spherical average of a smooth test function `phi` on `R^4`. Since `dx = 2 pi^2 r^3 dr = pi^2 u du` (`u=r^2`), for `lambda = d_C - 11`:
`FP int_{|x|<=s} |x|^lambda phi(x) dx = pi^2 sum_k a_k * 2 s^{lambda+2k+4}/(lambda+2k+4) = 2 pi^2 sum_k a_k s^{d_C+2k-7}/(d_C+2k-7)`.
A pole occurs iff `d_C + 2k - 7 = 0`, i.e. `d_C = 7 - 2k`. Exact rational table (`B2`, 20 entries for `d_C in {0,4,5,6,7}`, `k=0..3`) includes:
- `d_C=0`: `(-2/7)s^{-7} + (-2/5)s^{-5} + (-2/3)s^{-3} + (-2)s^{-1} + ...`
- `d_C=4`: `(-2/3)s^{-3} + (-2)s^{-1} + 2s + (2/3)s^3 + ...`
- `d_C=5`: `-s^{-2} + [POLE, log coeff 2] a_1 + a_2 s^2 + (1/2)a_3 s^4 + ...`
- `d_C=6`: `-2 s^{-1} + 2s + (2/3)s^3 + (2/5)s^5 + ...`
- `d_C=7`: `[POLE, log coeff 2] a_0 + a_1 s^2 + (1/2)a_2 s^4 + (1/3)a_3 s^6 + ...`

The pole set among allowed physical dimensions `{0} U {d>=4}` is exactly `{5,7}` (`B1`); for even `d`, `d+2k-7` is odd and never zero (`B5`). Exact spherical moments on `S^3` (`E[omega_i^2]=1/4`, `E[omega_i^4]=1/8`, `E[omega_i^2 omega_j^2]=1/24`, odd moments zero, `E[(sum omega_i^2)^2]=1`) verify `a_1 = Delta phi(0)/8` on all quadratic monomials (`B4`). Hence:
- `d_C=7` pole residue is `2 pi^2 a_0 = 2 pi^2 delta` (a `delta` contact);
- `d_C=5` pole residue is `2 pi^2 a_1 = (pi^2/4) Delta delta` (a `Delta-delta` contact), while its `k=0` term is `-pi^2 phi(0) s^{-2}`.

Thus exact coincident subtraction of `d_C <= 5` must kill the entire `d_C=5` channel: neither a local counterterm nor finite-order `g(r)^n` accuracy removes the leading `s^{-2}` power and the `Delta-delta` contact ambiguity; `d_C=0,4,6` are non-poles with unique analytic-continuation finite parts.

## 4. Certified rational interval and Sturm certificates

- **Interval (`C1-C3`):** Machin's formula `pi = 16 atan(1/5) - 4 atan(1/239)` is evaluated with exact alternating-series rational brackets for 45 terms. The resulting interval encloses `pi^2` with width `< 10^{-50}`; both bounds lie in `(9,10)` and `2 pi^2 > 0` is certified, so the `d=5` and `d=7` residues are nonzero (`2 pi^2` is the residue for the witness `phi(x)=|x|^2` at `d=5` and for `phi=1` at `d=7`).
- **Sturm (`D1-D2`):** Exact rational Sturm chains prove `P_q(x)=x^q-1` has zero real roots in `[2,inf)` and `P_q(2)>0` for `q=1..6`. Hence `L^q-1>0` for every integer `L>=2`, certifying the signs/positivity of the exact channel-sum denominator `L^q-1` used in the closed forms.

## 5. Exact raw factors, subtraction set, and `kappa` threshold

For `a=L^{-N}`, `s_j=a L^j`, the raw `m`-th Taylor channel factor is
`Raw_m(w,d) = a^{w-7} L^m sum_{j=0}^{N-1} s_j^{m+d-w}`.
With `q = m+d-w`:
- `q>0`: `Raw = L^m a^{w-7}(1-a^q)/(L^q-1)`, exponent `sigma=7-w`;
- `q=0`: `Raw = L^m a^{w-7} N`, critical logarithm, `sigma=7-w`;
- `q<0`, `p=-q`: `Raw = L^{m+p} a^{d+m-7}(1-a^p)/(L^p-1)`, `sigma=7-d-m`.

Including weight loss `kappa`, `sigma = max(7-w, 7-d-m+kappa)`; critical logarithm iff `m+d-w+kappa=0`. Exact direct-sum and closed-form evaluations agree on all 1,260 grid points (`E1`: `L in {2,3,5,7,16}`, `N in {1,2,3,5}`, `m in {0,1,2}`, `w in {6,7,8}`, `d in {0,4,5,6,7,8,9}`). The exact identity `Raw_0(7,6)=Raw_1(6,6)=a^{-1}L(1-a)/(L-1)` is certified (`E2`). Weighted raw sums at `kappa in {0,1/4,1/2,3/4,1}` are evaluated exactly using perfect-power `L in {16,81,256}` (`E5`).

Among downward-closed prefixes of the physical low-grade dimensions `{0,4,5,6,7,8}`, exactly the four prefixes containing `{0,4,5}` pass `sigma_worst<2`; the unique inclusion-minimal set is `{0,4,5}` (`{4,5}` connected) (`E3`). After removing `{0,4,5}`, the worst remaining channel is `d_C=6`, giving `sigma_worst=1`; leaving `d_C=5` gives `sigma>=2`, leaving `d_C=4` gives `3`, leaving `d_C=0` gives `7` (`E4`). With fixed `{0,4,5}` subtraction and `w>=6`, `sigma_worst=1+kappa`, so `sigma<2` iff `kappa<1`; leaving `d_C=5` gives `2+kappa>=2` for every `kappa>=0` (`E6`). These are exact finite/algebraic statements; they do not prove the corresponding Wilson OPE estimates.

## 6. Corruption tests and reproducibility

`checks.py` defines certificate verifiers for B4 data, finite-part data, `pi^2` intervals, Sturm polynomials, and raw/subtraction data. It mutates each certificate in 33 controlled ways (12 B4, 7 finite-part, 3 interval, 1 Sturm, 10 raw/subtraction) and asserts every mutated certificate is rejected; all 33 rejections pass. It also verifies good certificates pass and that the serialized `certificates.json` round-trip still passes the B4/finite-part/raw/interval verifiers while a corrupted serialized copy is rejected (`Z1-Z2`).

Reproduce from `[redacted]/yang-mills`:
`python3 the working archive report/checks.py` -> `TOTAL PASS 62 FAIL 0`, rewriting `checks.log` and `certificates.json`. Pure Python 3 standard library (`fractions`, `itertools`, `json`, `hashlib`, `copy`, `os`), deterministic, no file reads of upstream artifacts.

## 7. Exact labels and remaining open items

- **PROVED (finite/exact):** B4 table `(0,1373,0,6841,0,19142,0)` and order-zero selection `0`, `53`, `0` by independent orbit/Gram and signed-trace methods; distributional finite-part/pole theorem in `R^4` with poles `{5,7}` and contact map `d=7: delta`, `d=5: Delta-delta`; exact raw-factor closed forms/identity; unique minimal subtraction `{0,4,5}` (`{4,5}` connected); `sigma_worst=1`, `kappa<1`; rational `pi^2` interval; Sturm denominator certificates; corruption rejections.
- **PROVED-CONDITIONAL on named open inputs (inherited, not new here):** actual-Wilson conditional chain `(H-I1-ext)+(H-OPE-ext)+ exact d_C<=5 subtraction + floor kappa<1 => sigma=1 < 2 => ...`.
- **OPEN:** actual 4D SU(2) Wilson `(I1)`, `(H-OPE-ext)`, exact coincident subtraction in the Wilson OPE, density/operator-representative floor, `(I2)`, `E`, Ward/F3, scalar/frame E1, Wightman reconstruction, mass gap and Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
