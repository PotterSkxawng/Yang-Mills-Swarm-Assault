# Certified Exact Borel Jet Through Order 30, Sturm Classification to Order 30, Rational Interval Table, and Finite Legal-Torus Testbed

## Integrator card

- **Exact claims / labels:**
  1. `PROVED-CONDITIONAL` (exact rational algebra; independent from-definitions recomputation, conditional on the published 23-monomial corrected connected-odd cost<=18 amplitude ledger, whose canonical inventory is 399 orbits / 20,768 supports with all aggregate amplitudes unchanged). A pure-stdlib exact `Fraction` Borel-jet engine reproduces all published `Q_0..Q_24` values, `G_0..G_4`, `beta^4..beta^20`, `K=-Q_0=38,000,400`, the Stokes ratio `Q_1/(2Q_0)=228,893,999/9,500,100`, leading lateral magnitude `2|Q_0|=76,000,800`, and the quadratic discriminant `-3,102,129,929,005,353,536`. It extends the exact corrected jet to `Q_25..Q_30`:
     - `Q_25 = 578340386328636510905464443878283450457/218898028105706503564532121600000`
     - `Q_26 = -5894804353297652770975117321299792580908887/2162712517684380255217577361408000000`
     - `Q_27 = 109076197958983655696622336510387549672019241/38928825318318844593916392505344000000`
     - `Q_28 = -715367154609401472976693062397744905436723903/249144482037240605401064912034201600000`
     - `Q_29 = 1483967471589472123914618368224459201888323165709/505763298535598428964161771429429248000000`
     - `Q_30 = -25930898888614160447032743579413329726237472009557/8670227974895973067957058938790215680000000`
     and confirms `sgn(Q_r)=(-1)^(r+1)` for `15<=r<=30` (hence Stokes `s_r<0` for `15<=r<=30`), `Q_0..Q_14<0`, `Q_15>0`, `beta^18=-7,963,164,917/547,930,452,787,200`.
  2. `PROVED` (exact rational Sturm classification, extension to order 30). With `s_r=(-1)^r r! Q_r/2^r` and `P_N(x)=sum_{r=0}^N s_r x^r`, `x=1/beta`, every `P_N` for `N=1..30` is squarefree with `P_N(0)=s_0=-38,000,400<0`:
     - exactly one simple positive root `x_N in (0,1)` for `N in {1,3,5,7,9,11,13}`, with exact rational sign-crossing brackets of width `<2^-100` (`7.5e-37`) and strictly decreasing `beta_N=1/x_N` from `24.093851538405...` to `4.079620478785...`; exact `N=1` root `x_1=9,500,100/228,893,999`, `beta_1=228,893,999/9,500,100`;
     - zero positive roots for every even `N=2..30` and every odd `N=15..29` (and `N=30`), hence `P_N(x)<0` for all `beta>0`;
     - `P_N(1)>0` for odd `N<=13` (finite-`beta` sign flip) and `P_N(1)<0` otherwise. The extension `N=25..30` (all zero positive roots, all-`beta` negative) is new beyond the earlier classification through `N=24`.
  3. `PROVED` (certified rational interval table). Machin's formula with 40-term alternating series and explicit remainder bounds certifies `pi in [3141592653589793/10^15, 3141592653589794/10^15]`, hence `c_* = 3 pi^2/11` lies in `[29608813203268071361588541348547/11000000000000000000000000000000, 7402203300817022552786115721827/2750000000000000000000000000000] subset (2.69171, 2.69172)`; therefore `2 < c_* < 3` and `c_* - 2 > 6917/10000`, certifying the Borel singularity `t=2 < c_*` with rational margin. Exact `beta_1` and 12-decimal rational enclosures for `beta_N` are strictly decreasing.
  4. `PROVED` (exact finite legal-torus testbed). On all-side-`>=3` tori: local 3-cube incidence (`L=3`: 486 faces, 324 cubes, every face in exactly 4 cubes, any two distinct faces share at most 1 cube), exhaustive 625 weight-5 local supports around a fixed face contain none meeting every cube in `0` or `>=2` faces (support floor `|N|>=6`, sharp by the weight-6 link star meeting 12 cubes in 2 faces), and a single `-I` face fails cube parity. Exact `Q8,2T,2O` over `Z[sqrt2]` and `2I` over `Z[sqrt5]` (orders 8,24,48,120; unit norms, conjugation and multiplication closed; exact `w=1/2 tr` spectra) have exhaustive action-2 noncentral trace-multiset solutions only with `c=0, n<=4` (max `n=2` for `Q8`, `4` for `2T,2O,2I`), plus `c=1,n=0`; with `|N|>=6` and cube parity this excludes action 2 in these finite-subgroup sectors. Clean-room 2D `L=2` `Q8` census over all `8^5=32,768` configurations with exact dual-number criticality: `608` critical configurations, action histogram `{0:40,2:96,4:336,6:96,8:40}`, all `96` action-2 critical configurations with trace pattern `(-1,+1,+1,+1)`; full action histogram `{0:40,2:2400,3:6144,4:15600,5:6144,6:2400,8:40}`.
  5. `PROVED` (corruption controls). 19 deterministic mutations are each rejected: dropped cost-18 monomial `n18e`; sign-flipped `Q_15`/`Q_26`; tampered `beta^18`; wrong-sign `(-1)^nu` formula; `P_2` with `s_2=0` (creates a positive root); sign-flipped `P_24` leading coefficient; tampered root bracket; fake `pi=5/2` and `pi=3` interval claims; fake `w=2/3` trace in `2T` (creates an `n=6` action-2 multiset); link star missing one face; dropped cube in incidence; scaled `2O` coordinate; replaced `Q8 w=0`; off-by-one critical count; tampered critical histogram; wrong action-2 trace pattern; truncated census.
- **Scope:** finite 4D `8^4`-lattice SU(2) strong-coupling graph/spin-network formal Borel algebra for the one-step `b=2` coarse-plaquette activity and a finite legal-torus lattice/group testbed. Not an actual 4D SU(2) Wilson theorem: actual-Wilson existence, mass gap, `(H2)`, `O4c`, `BP_loc`, all-order resummation/Stokes cancellation, orders `N>30`, and general noncentral-curvature/complex legal-torus saddle membership remain `OPEN`.
- **One-line summary:** An independent exact recomputation certifies the corrected cost<=18 Borel-jet coefficients through `u^30 log u`, extends exact Sturm root classification of truncated Stokes prefactors to order 30, certifies rational intervals for `pi`, `c_*=3pi^2/11` (`t=2<c_*`) and the finite-`beta` sign-flip thresholds, and re-certifies the finite legal-torus support/trace-field exclusions and the 2D `Q8` census with corruption controls.

## Exact jet and Sturm extension

Writing `z=1/beta`, `u=1-t/2`, `B E(t)=sum_{N>=0}(Q_N/pi)u^N log u + analytic`, with `S_nu(z)=sum_k b_k^(nu) z^k`, `b_k^(nu)=(nu+1/2)_k(1/2-nu)_k/(k!2^k)`, corrected-sign `Q_N(S_nu)=(-1)^(nu+1)(nu+1/2)_N(1/2-nu)_N/(N!)^2`, `rho_{n/2}=(n+1)S_{n+1}/S_1`, and product rule `Q_N^{fg}=(1/N!) sum_{n+m=N}(-1)^m 2^m n!(Q_n^f a_m^g + Q_n^g a_m^f)`, the independent engine reproduces all published `Q_0..Q_24`, `G_0..G_4`, `beta^4..beta^20` and `K=-Q_0=38,000,400`, and extends exactly to `Q_30` with the sign law `sgn(Q_r)=(-1)^(r+1)` for `15<=r<=30`.

The lateral Stokes jump is `Delta G(beta)=2 pi i e^{-2 beta} sum_{r>=0} s_r beta^{-r}` with `s_r=(-1)^r r! Q_r/2^r`; `P_N(x)=sum_{r=0}^N s_r x^r`. Exact primitive integer Sturm chains give:

| truncation order `N` | positive roots of `P_N` | consequence on `(0,infinity)` (`x=1/beta`) |
|---|---:|---|
| even `N=2,4,...,30` | 0 | `P_N(x)<0` for all `x>0` (all `beta>0`) |
| odd `N=1,3,5,7,9,11,13` | 1 (simple) | sign flip at `beta_N=1/x_N`; `P_N<0` on `(0,x_N)`, `>0` on `(x_N,infinity)` |
| odd `N=15,17,...,29` | 0 | `P_N(x)<0` for all `x>0` (all `beta>0`) |

Root enclosures for the seven one-root orders: `x_1=0.041504364646974` exact `9,500,100/228,893,999` (`beta_1=24.093851538405...`); and the `N=3,5,7,9,11,13` thresholds are bracketed to width `<2^-100` with `beta_N` approximately `14.667061082654, 10.384810396798, 7.900885448444, 6.256612258889, 5.066183174930, 4.079620478785` (strictly decreasing).

## Certified rational interval table

Machin's 40-term alternating-series bounds certify `pi in [3141592653589793/10^15, 3141592653589794/10^15]`; hence `c_*=3pi^2/11 in (2.69171, 2.69172)` and `c_*-2 > 6917/10000`, so `t=2 < c_*`. The exact `beta_1=228,893,999/9,500,100` has 12-decimal enclosure `[24.093851538404, 24.093851538405]`; the reciprocal root brackets for `N=3,5,7,9,11,13` yield disjoint 12-decimal rational enclosures. All exact endpoints are stored in the machine-readable certificate.

## Legal-torus finite testbed

- Local cube-support floor `|N|>=6` on all-side-`>=3` tori is machine-certified on `L=3` (`486` faces, `324` cubes, `625` weight-5 candidates, zero valid; link star of weight `6` valid and sharp; single `-I` face odd in its four cubes).
- Exact finite-subgroup action-2 trace-multiset classification over `Z[sqrt2]` (`Q8,2T,2O`) and `Z[sqrt5]` (`2I`): every `c=0` solution has at most `4` noncentral faces (`max n=2` for `Q8`), plus `c=1,n=0`; with the support floor and cube parity this excludes action 2 in these finite-subgroup sectors.
- Clean-room 2D `L=2` `Q8` census over `32,768` configurations: `608` critical configurations with histogram `{0:40,2:96,4:336,6:96,8:40}`; all `96` action-2 critical configurations have trace pattern `(-1,+1,+1,+1)`; full action histogram `{0:40,2:2400,3:6144,4:15600,5:6144,6:2400,8:40}`.

## Checks and reproducibility

The check script is pure Python 3 standard library, deterministic, exact `Fraction`/integer arithmetic, reads no files, and writes a machine-readable certificate; its log ends `SUMMARY PASS=209 FAIL=0` (exit 0). The 19 rejected corruption controls are logged alongside every positive certificate assertion. All statements are finite-lattice formal-algebra, finite-group or finite-torus statements; no actual 4D SU(2) Wilson claim is made. Prior finite spin-network/formal-series constants were used read-only; no external code or unlicensed material was copied.

**Final labels:** `PROVED-CONDITIONAL` (finite exact rational jet conditional on the published 23-monomial amplitude ledger over the canonical 399-orbit / 20,768-support inventory); `PROVED` (exact Sturm classification `N=1..30`, certified rational interval table, finite legal-torus testbed, corruption controls); `OPEN` (all actual 4D SU(2) Wilson targets, all-order resummation, `N>30`, general noncentral-curvature/complex legal-torus saddles).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
