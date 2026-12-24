# earlier report - Direct compact-quotient spectral decision for the constant-holonomy toron model

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (exact algebra): on the compact constant-holonomy quotient `M=SU(2)^3/SO(3)_Ad` with the canonical centre-invariant lift `W_c(V)=sum_{i<j} sin^2 r_i sin^2 r_j sin^2 gamma_ij` (`0<=W_c<=3`), the Haar average is exactly `<W_c>=9/8`.
  2. `PROVED` (all-beta Weyl comparison, compact constant-holonomy model): for every `beta>0`, with `H_beta=H_free(beta)+beta W_c` and relative trace `theta_rel(H)=sum_{j>=1} e^{-(E_j-E_0)}`,
     `e^{-3 beta} Theta_free(beta) <= theta_rel(H_beta) <= e^{9 beta/8} Theta_free(beta)`
     (refined lower side `e^{E0_lb(beta)-3 beta} Theta_free(beta)` for `beta<sqrt(2/3)`, `E0_lb=9 beta/8-(9/4)beta^3/(3/4-9 beta^2/8)`), where `Theta_free(beta)=sum_{n!=(0,0,0)} d(n) exp(-[sum_i n_i(n_i+2)]/(4 beta))` is the exact Peter-Weyl free-rotor excited trace.
  3. `PROVED` (certified exact rational computation, compact constant-holonomy model): the compact-quotient threshold is bracketed by
     `147/2000 = 0.0735 < beta_c^compact < 19/250 = 0.076`,
     more precisely: `(B°)` (`theta_rel<=delta`) holds for every `0<beta<=147/2000` (exact check `e^{9 beta/8} Theta_free(beta)<=delta` at `beta=147/2000`, ratio `0.988215`), and fails for every `19/250<=beta<=1` (exact unimodal endpoint certificate `3 e^{-3 beta-3/(4 beta)}>delta`; refined Schur witness at `beta=151/2000=0.0755`, lower ratio `1.03347`). Numerical free-rotor root `0.074187`, refined root `~0.075247`.
  4. `PROVED` (comparison): the certified compact-quotient bracket `[0.0735,0.076]` lies strictly below the inherited flat-chart `K=238` `a=21/20` bracket `[1763/20000,441/5000]=[0.08815,0.08820]` (gap `>=0.01215`). Hence the flat-chart Ritz non-failure region `beta in (0.076,0.08815]` is **not** a compact-quotient non-failure region: in the compact constant-holonomy model `(B°)` already fails there.
  5. `PROVED` (sector-resolved, compact model): at `beta=1` all eight centre sectors reproduce earlier report traces exactly (`w=0:0.624306490`, `w=1:0.832232216`, `w=2:1.185053279`, `w=3:1.004598142`); `(B°)` holds sectorwise for every `beta<=1/6` (exact `e^{3 beta}Theta_a^rel(beta)<=delta` for all 8 sectors, worst ratio `0.498707`). `NUMERICAL` sector free-rotor relative crossing brackets: `w=2:[0.176456,0.195704]`, `w=1:[0.182709,0.204373]`, `w=0:[0.187410,0.211047]`, `w=3:[0.237818,0.270521]` (order `w2<w1<w0<w3`).
  6. `OPEN`: certified compact threshold for `beta>1` beyond the inherited earlier report `beta=1` failure (the simple lowest-class lower bound covers up to `beta<~3.3` but is not claimed further); actual 4D SU(2) Wilson `(B°)/(B_tun)/E` and mass gap.
- **Scope:** reduced compact constant-holonomy / SO(3)-invariant toron model on `M=SU(2)^3/SO(3)_Ad` with `W_c`. No flat-chart Ritz truncation, no chart-to-compact transfer theorem, no actual 4D SU(2) Wilson theorem is claimed.
- **Constants:** `delta in (122077763/10^12, 122077764/10^12)`; `<W_c>=9/8`, `osc(W_c)<=3`; flat-chart bracket `[0.08815,0.08820]`; compact bracket `[0.0735,0.076]`; `Theta_free(1)=5.985686470234...`; exact tail bound `6.215e-19` for `n_i>=15, beta<=1`.
- **Files:** `REPORT.md`, `checks.py` -> `checks.log` (26 PASS / 0 FAIL; pure Python 3 stdlib, deterministic), `probe_compact.py`, `probe2.py` (exploratory provenance).
- **One-line public summary:** Replacing chart transfer by an exact all-beta Peter-Weyl comparison on the compact holonomy quotient brackets the centre-invariant toron transition at `0.0735<beta_c<0.076`, strictly below the flat-chart Ritz threshold `0.0882`.
- **Opening exploited:** earlier report (previous H1 wildcard): canonical compact lift `W_c`, exact `SU(2)^3/SO(3)_Ad` Peter-Weyl free-rotor spectrum/traces at `beta=1`, compact Weyl theorem `theta>=e^{-(3+Omega)}Theta_free(1)`; earlier report left the all-beta compact threshold `OPEN`; earlier report flat-chart K=238 `a=21/20` bracket `[0.08815,0.08820]`.
- **Ledger item moved:** C03-L2 compact-quotient spectral decision: `OPEN` for all-beta compact threshold -> `PROVED` (certified exact bracket `[0.0735,0.076]` in the compact constant-holonomy model, plus sectorwise non-failure and flux crossing brackets); C03-L1/C03-L6 interface and C03-L4 relevance input (flat chart does not decide compact quotient in `(0.076,0.08815]`).

---

## 1. Model and theorem

Let `M=SU(2)^3/SO(3)_Ad`, with `g_i=exp(i v_i.sigma)`, `r_i=|v_i| in [0,pi]`. The canonical centre-invariant compact constant-holonomy Hamiltonian is
`H_beta = H_free(beta)+beta W_c`, `H_free(beta)=-(1/(4 beta))Delta_M`,
`W_c(V)=sum_{i<j} sin^2 r_i sin^2 r_j sin^2 gamma_ij`, `cos gamma_ij=(v_i.v_j)/(r_i r_j)`.
By earlier report: `W_c` is smooth, SO(3)- and centre-invariant, `0<=W_c<=3`, max `3` at `r_i=pi/2` with orthonormal directions, and agrees with the flat-chart `W` through total degree 4 at the identity.

**Lemma 1 (`PROVED`, exact Haar average).** `<W_c>_Haar = 9/8`.
*Proof.* On unit `S^3=SU(2)`, normalized Haar has `r` density `(2/pi) sin^2 r` on `[0,pi]` and uniform direction `n in S^2`. `int_0^pi sin^4 r dr = 3pi/8`, so `E[sin^2 r]=3/4`; `E[(n_i.n_j)^2]=1/3` gives `E[sin^2 gamma_ij]=2/3`; independence of `g_i,g_j` gives each pair average `(3/4)^2(2/3)=3/8`; three pairs give `9/8`. `∎`

**Theorem 2 (`PROVED`, all-beta comparison).** For every `beta>0`:
`e^{-3 beta} Theta_free(beta) <= theta_rel(H_beta) <= e^{9 beta/8} Theta_free(beta)`,
where `E_j^free(beta)` are the Peter-Weyl free-rotor eigenvalues, `E_0^free=0`,
`Theta_free(beta)=sum_{j>=1} e^{-E_j^free(beta)}`, and `theta_rel(H)=sum_{j>=1}e^{-(E_j(H)-E_0(H))}`.
For `beta<sqrt(2/3)` the lower bound improves to
`theta_rel(H_beta) >= e^{E0_lb(beta)-3 beta} Theta_free(beta)`,
`E0_lb(beta)=9 beta/8 - (9/4) beta^3/(3/4 - 9 beta^2/8)`.

*Proof.* `osc(beta W_c)<=3 beta` and `W_c>=0`. Weyl's inequalities give `E_j^free <= E_j(H_beta) <= E_j^free+3 beta` and `E_0(H_beta)>=0`. The constant function `1` is normalized and `H_free 1=0`, so `E_0(H_beta) <= <1,H_beta 1> = beta <W_c> = 9 beta/8`. Since `theta_rel=e^{E_0} sum_{j>=1}e^{-E_j}`, the two-sided inequality follows.

For the refined ground lower bound, split `H_beta` relative to `span{1}⊕Q`: block `a=beta <W_c>=9 beta/8`, coupling `w=beta QW_c 1`, `B=QH_free Q+beta QW_c Q >= E_1^free Q = (3/(4 beta))Q`. `Var(W_c) <= (range)^2/4=9/4`, so `||w||^2 <= (9/4)beta^2`. The two-by-two Schur estimate `lambda_min >= a - ||w||^2/(b-a)` with `b=3/(4 beta)` gives the displayed `E0_lb` for `3/(4 beta)>9 beta/8`, i.e. `beta<sqrt(2/3)`. `∎`

**Exact Peter-Weyl spectrum.** Writing `n_i=2 j_i in N_0`, `E_{j1j2j3}^free(beta)=[sum_i n_i(n_i+2)]/(4 beta)` with multiplicity `d(n)=sum_lambda m_lambda^2`, where `m_lambda` is the multiplicity of spin `lambda` in the triple tensor product; the centre sector is `(n_1 mod 2,n_2 mod 2,n_3 mod 2)` (earlier report §3). The exact trace is truncated at `n_i<=14` (641291 states, 372 distinct energy classes `C=sum n_i(n_i+2)`); the omitted tail is bounded by `6.215e-19` uniformly for `beta<=1` (`checks.py`: `dim_end <= prod(n_i+1)^2`, `n(n+2)/(4 beta)>=17n/4` and exact rational geometric sums). `exp(-y)` is bounded by integer fixed-point odd/even alternating Taylor sums at scale `10^{40}` after binary exponent scaling; no float enters any certified inequality.

**Theorem 3 (`PROVED`, certified compact threshold bracket).** In the compact constant-holonomy model:
- `theta_rel(H_beta) <= delta` for every `0<beta<=147/2000=0.0735`;
- `theta_rel(H_beta) > delta` for every `19/250=0.076<=beta<=1`.
Hence the compact threshold `beta_c^compact` lies in `[147/2000,19/250]=[0.0735,0.076]`.

*Proof.* (Non-failure) `e^{9 beta/8}Theta_free(beta)` is increasing in `beta` (each term `w_C e^{9 beta/8-C/(4 beta)}` has positive derivative). At `beta=147/2000`, exact integer bounds give `e^{9 beta/8}Theta_free(beta) < 0.988215 delta_lb`; Theorem 2 gives `theta_rel<=delta` for all smaller `beta`.
(Failure) Under Theorem 2, keep the lowest energy class `C=3` (weight `3`):
`theta_rel(H_beta) >= e^{-3 beta}Theta_free(beta) >= 3e^{-3 beta-3/(4 beta)}=:phi(beta)`.
`phi'(beta)=phi(beta)(-3+3/(4 beta^2))`, so `phi` increases on `(0,1/2]` and decreases on `[1/2,infty)`; on `[19/250,1]` its minimum is at an endpoint. Exact rational exp bounds certify `phi(19/250)=1.236805e-4>delta` and `phi(1)=7.055324e-2>delta`. `∎`
Refined witness: at `beta=151/2000=0.0755`, `e^{E0_lb(beta)-3 beta}Theta_free(beta) >= 1.03347 delta_ub`; the refined numerical root is `~0.075247`.

**Comparison with the flat chart (Theorem 4, `PROVED`).** The flat-chart `K=238, a=21/20` certified threshold bracket is `[0.08815,0.08820]` (earlier report), while the compact constant-holonomy model is bracketed in `[0.0735,0.076]`. The two brackets are disjoint: the compact model fails `(B°)` by `beta=0.076`, which is inside the flat-chart Ritz-criterion non-failure region `(0.076,0.08815]`. Therefore flat-chart Ritz non-failure does not transfer to compact-quotient non-failure, and any compact-quotient transfer theorem must cover `beta in [0.076,0.08815]` where the flat-chart certificate is inconclusive. Conversely, this does not produce an actual-Wilson statement.

## 2. Flux-sector traces and crossings

For each centre sector `a=(a_1,a_2,a_3) in {0,1}^3` (`w=sum a_i`), define the sector relative trace `Theta_a^rel(beta)=sum_{n≡a mod 2, n!=a} d(n) exp(-[sum n_i(n_i+2)-3w]/(4 beta))`. Since `W_c` is centre-invariant, `H_beta` preserves each sector and the same Weyl comparison gives `e^{-3 beta}Theta_a^rel(beta) <= theta_a^rel(H_beta) <= e^{3 beta}Theta_a^rel(beta)`. At `beta=1`, exact certificates reproduce earlier report (`w=0:0.624306490`, `w=1:0.832232216`, `w=2:1.185053279`, `w=3:1.004598142`). At `beta=1/6`, `e^{3 beta}Theta_a^rel(beta)<=delta` for all eight sectors (worst ratio `0.498707`), certifying sectorwise `(B°)` non-failure for every `beta<=1/6` and every centre-invariant added potential. The free-rotor relative crossing brackets (float display, `NUMERICAL`) are
`w=2: [0.176456,0.195704]`, `w=1: [0.182709,0.204373]`, `w=0: [0.187410,0.211047]`, `w=3: [0.237818,0.270521]` (plain roots `0.185089, 0.192334, 0.197832, 0.252075`); all are far above the global compact bracket `[0.0735,0.076]` and above the flat-chart threshold `0.0882`.

## 3. Checks, scope, open leaves

`python3 checks.py` terminates with `26 PASS / 0 FAIL` (`checks.log`): `delta` bracket; exact `<W_c>=9/8`; range identity; Peter-Weyl multiplicities `(1,1,2,5,1)`; state count `641291`; tail bound `6.215e-19`; non-failure witness ratio `0.988215`; refined failure witness ratio `1.033470`; lowest-class endpoint certificate `phi(19/250)=1.236805e-4`, `phi(1)=0.070553>delta`; `beta=1` trace `5.985686470234`; disjointness from the flat-chart bracket; all 8 sector traces; sectorwise non-failure at `1/6`; exact exp-bracket and corruption/direction tests (tampered witness `149/2000` fails the upper certificate with ratio `1.1346`).

**Labels.** Exact `<W_c>=9/8`, all-beta comparison, tail bound, bracket `[0.0735,0.076]`, sectorwise non-failure `beta<=1/6`, disjointness from flat-chart bracket: `PROVED` (reduced compact constant-holonomy model, certified exact arithmetic). Sector crossing numbers and refined root: `NUMERICAL` (float display). Inherited earlier report `W_c` properties and `beta=1` traces: re-verified exactly. **Actual 4D SU(2) Wilson `(B°)/(B_tun)/E`, compact all-`beta>1` certificate beyond the lowest-class range, nonperturbative compact potential beyond `W_c`, and the mass gap remain `OPEN`.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
