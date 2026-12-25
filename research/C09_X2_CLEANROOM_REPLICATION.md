# Independent clean-room replication of strong-coupling polymer-positivity results

**One-line summary.** A clean-room exact replication confirms the infinite-rank seam-link no-go, the seam-tensor/6j/Temperley-Lieb obstruction, the repaired and sharpened degree-2 strong-coupling bounds, and the corrected fixed-coupling certificate with margin `1.007758617e-6`, while flagging an omitted non-mod-2 term in one cited certificate and minor prose errata.

**Scope.** Fixed-coupling 4D SU(2) strong-coupling polymer/sheet/link combinatorics and exact finite arithmetic only. No actual 4D SU(2) Wilson weak-coupling, crossover, mass-gap, continuum, or Clay theorem is claimed; all actual-Wilson targets remain OPEN.

## Confirmed results

1. **Unbounded seam-link flattening rank (`PROVED`, exact algebra).** For the degree-3 matching weight `L(a,b,c)=2^m/(m+1)! * nadm(a,b,c)`, the infinite matrix `(L(a,b,c))_{a;(b,c)}` has infinite rank. For every `R>=1`, the minor `M_R[r,j]=L(2r,j,j)` (`r,j=1..R`) is upper triangular: `L(2r,j,j)=0` for `j<r`, `L(2r,r,r)=2^{2r}/(2r+1)`, nonzero determinant, all entries parity-even (`2r+2j`). Independently verified for `R=1..10` (10x10 exact rank 10, determinant nonzero) plus the slice identity `L(a,b,a+b)=2^{a+b}/(a+b+1)` for `1<=a,b<=7`. Hence no finite-dimensional factorization `L(a,b,c)=sum_{alpha<=D} f_alpha(a) g_alpha(b,c)` exists: no finite-state, finite-bond-dimension, or finite-rank seam representation reproduces the exact link weights, even with signs and within the parity-even sector. Infinite-dimensional or nonlocal representations are not excluded.

2. **Seam tensor and positive loop-gas obstruction (`PROVED`, exact rational algebra).** On all 256 index tuples `T = P0⊗P0 + (1/3)P1⊗P1 = (1/3)A + (1/3)D - (1/6)B - (1/6)C`. The four pairing tensors `A,B,C,D` are linearly independent over Q (rank 4), so the coefficients `(1/3,1/3,-1/6,-1/6)` are unique: positive pairing mass `2/3`, minimal negative pairing mass `1/3`. An independent Racah evaluation gives `{1/2 1/2 1; 1/2 3/2 1} = -1/3`, and a twice-spin `{1,2,3,4}^6` scan gives 363 nonzero / 180 negative symbols. Temperley-Lieb traces are `tr(J^q)=2(-1)^{q/2}` (`q=2` weight `-2`). This obstructs the stated local positive pairing/FK loop-gas class for every `beta>0`; signed, nonlocal, and spin-channel positive descriptions are not excluded.

3. **Local graph and cap constants (`PROVED` finite/arithmetic).** The 78-cube compatibility graph has 78 vertices, 1062 edges, degrees `{22:12,24:48,34:6,42:12}`, 356 maximal cliques (12 of size 11, maximum size 11), exact independence polynomial `P_78 = 1+78w+1941w^2+19624w^3+88479w^4+183258w^5+170107w^6+62136w^7+7332w^8` (532,956 independent sets, alpha 8), and nearest negative root modulus within `[0.024190252493510478, 0.024190252493511366]`. At `beta=2.2`, `w_cube=0.040165819655187...` lies inside the reported enclosure, exceeds `r_min`, and `P_78(-w_cube)<0`; the largest threshold-weight ratio is `0.896332`, so the local criteria stop below crossover. The F=18 one-doubled cap census re-sums to 4,056 caps, k0-sum 31,632, aggregate connected coefficient `11491264/27`, with 24 anomalous caps of weight 3 versus 960 same-profile normal caps of weight `260/27`.

4. **Degree-2 closed-support repair (`PROVED` on its restricted scope).** The canonical boundary-link completion argument for connected closed all-degree-2 supports through a fixed link is sound and gives `N_n <= 6*5^{n-1}`. Independent enumeration through `n=8` gives `N_1..N_5=0`, `N_6=12`, `N_7=0`, `N_8=0` (501,214 states; every recorded support validated as closed, all-degree-2, connected), and closed supports necessarily have even `n` by a checkerboard parity of plaquette lower corners. Independent exact Bessel enclosures reproduce `B_deg2 <= 1.538812106141575e-5` at `beta=539/1000`, `<= 2.237436304548e-5` at `beta=556/1000`, and `<= 2.244725138075e-5` at `beta=55615/100000`. The unrestricted connected-support count remains false (`6,105,2282,53928` for `n=1..4`; fixed-root `1,20,458,11132`).

5. **Sharpened degree-2 bound and seam-link table (`PROVED` arithmetic; counts c_10..c_14 conditional in this replication).** Using the reported closed-support counts `c_6=12,c_10=180,c_12=240,c_14=3276`, the sharpened bound reproduces exactly: `B_deg2 <= 8.677545384188e-9` at `beta=539/1000` (finite `8.677541503006e-9`, `n>=16` tail `3.881182e-15`, `k>=25` tail `3.619e-165`) and `<= 1.254996684537e-8` at `beta=55615/100000`. The exhaustive seam-link table maxima at total sheets `<=12` also reproduce: `R^2=14.693878` at `(4,4,4)` for degree 3, `112.966531` at `(3,3,3,3)` for degree 4, and `1046.984694` at `(2^6)` for degree 6. I independently enumerated `c_6=12` and `c_8=0`, but did not re-enumerate `c_10,c_12,c_14` from the boundary-class cache; that count input is conditional in this replication.

6. **Corrected fixed-coupling conditional certificate (`PROVED-CONDITIONAL`, exact arithmetic).** With corrected embedded counts `(80,2728)`, all three cap shells, the non-mod-2 term `R_n11=4x^12*4800+4x^16*39321600`, and the stated tails, all three revised rows reproduce exactly:
   - `beta=55615/100000`, `Fs=3/200`, `qs=1001/1000`: `total=0.014998992241`, `margin=1.007758617e-6`, `T0=11608`, gap `>=5.8356204651e-5`; `R_n11=7.281583584e-6`.
   - `beta=556/1000`, `Fs=2/125`: `total=0.015954286951`, `margin=4.571304882e-5`, `T0=11626`, gap `>=5.8265854429e-5`.
   - `beta=539/1000`, `Fs=61/4000`: `total=0.008384601207`, `margin=6.865398793e-3`, `T0=11613`, gap `>=5.8331079273e-5`.
   The box is conditional on the tree inequality, finite-shell inputs including quoted shells, and an unproved weighted all-order seam/mixed-k tail; it is not a crossover or actual-Wilson theorem.

## Errata

- **Omitted non-mod-2 term.** A cited corrected certificate (`total=0.014991710658`, margin `8.289342e-6`) omits `R_n11`; the all-known-terms value is `total=0.014998992241`, margin `1.007758617e-6` (factor `8.2255` tighter, still positive; `T0` and gap unchanged). Any further `F>=18` shell above `1.00776e-6` kills this witness.
- **Incomplete intermediate margin.** An intermediate reconciliation margin `1.00931e-6` adds `R_n11` but omits `R_caps16+R_caps18=1.551396e-9`; the correct margin is `1.007758617e-6`.
- **Minor prose errata in the sharpened degree-2 note.** A quoted `8.677541503006e-9` is the finite all-shell total, not the n=6-only contribution (`8.677499857470e-9`); and the printed upper bound `sum h_k <= 0.0284622410123` rounds down (exact upper `0.028462241012315`, round up to `0.0284622410124`). Neither is load-bearing.
- **Snapshot mismatch.** One consumer report states the degree-2 bound remains a proof sketch; the later closed-support repair and sharpened bound above supersede that status on the embedded all-degree-2 sector only.

## Reproduction

Pure Python 3 standard library (`int`/`fractions.Fraction` decisions). Three scripts: `replicate_core.py` (50 checks, core constants and graph), `verify_w40.py` (27 checks, strong-coupling algebra and errata), `verify_repair.py` (degree-2 repair, sharpened bound, revised certificate rows). Each prints PASS/FAIL and writes a log and JSON record.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
