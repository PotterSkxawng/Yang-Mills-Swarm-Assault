# Integrator card

- **Exact claims/labels:**
  1. **Card H2 (SDPI Gram -> (H2)_diag -> BP):** consumer-ready exact split-inequality constants `C_A*=u*=1+a+m*`, `C_B*(n)=(1+K0/n)(1+rK1/(n-K1))`, `r=u*/m*`, exact dyadic product `Gamma_inf`, exact optimizer `m*` (boundary/interior switch), `varpi=Phi_max=min(1/2,1/u*)/Gamma_inf(m*)`; optional `n^{-2}` branch `C_B**(n)=(1+K0/n)(1+rK1/(n^2-K1))`. One-step algebra and exact-product optimizer: `PROVED`; `(H2)_diag` realization and `BP(n_k,varpi)`: `PROVED-CONDITIONAL` on `(H1)+(M1)-(M4)`.
  2. **Card MG (mass gap from Cor. 102 / repaired Theorem A'/B2):** under Card H2 plus Def. 44 diagonal limit, nontriviality `H != C Omega`, and uniform `Z`/AC regularity: literal Cor. 102 gives `m_*^{Cor102}=16 varpi/(625 e^2 ell)`; repaired Theorem A'/B2 gives `m_*^{imp}=varpi/(16 e^2 ell)=(625/256) m_*^{Cor102}`. `PROVED-CONDITIONAL`; actual Wilson `OPEN`.
  3. **Card E:** no implication from the SDPI Gram / `(H2)` / Cor. 102 chain to `E`; `E`/FVC and `(H2)` are independent routes with separators in both directions and `OPEN` actual-Wilson status. Consumer interface for `E` (quoted, not re-proved): `E` at admissible `ell_0` (`D_N(h;ell_0) <= 2/137` eventually) implies Hypothesis 10.16/gap, and `E <=> FVC` up to dyadic dilation; `E_HYP` and `E_SEED` must be kept distinct. `QUOTE` / `PROVED-CONDITIONAL` frontiers from prior waves; actual Wilson `OPEN`.
  4. **Errata / overclaim register (9 items):** `COUNTEREXAMPLE` / `ERRATUM` for the general-block `beta=beta0/(1-kappa)` identity wording, the general-`a` boundary equation printed in one seed, conflation of literal Cor. 102 and repaired A' gap constants, three distinct `K1` thresholds, crude tower-bound scope, full-range `(H2)_diag` scope, optimizer sharpness scope, and the infeasible no-margin `c=1` branch. All corrections certified in exact `Fraction` arithmetic.
  5. **Certified exact/interval constants:** `0.063245729 < Phi_max < 0.063245735` (`m*` bracket `1.4000636 < m* < 1.4000637`); `K1^{*,ex}` certified in `(0.59417,0.59418)`; `n^{-2}` benchmark `0.2538 < Phi < 0.2540`; `m_*^{Cor102} in (1.09560e-4, 1.09561e-4)`, `m_*^{imp} in (2.6748e-4, 2.6749e-4)` at `ell=2`; literal ceiling `8/(625 e^2) < 61407/23338112 < log(3425/3416)`; `51` exact checks PASS, `0` FAIL (`consumer_contract.log`).
- **Scope:** consumer bridge and exact audit only. No new SDPI proof-lane claim, no toy/finite-model promotion, no unconditional actual 4D SU(2) Wilson statement. All actual-Wilson analytic inputs `(H1)`, `(M1)-(M4)`, Def. 44 limit/nontriviality/regularity, and cross-wall `SC-W`/`FT-W` remain `OPEN`.
- **Key constants:** `C_B*(n)=(1+K0/n)(1+rK1/(n-K1))`; `r=u*/m*`; `Phi_max=min(1/2,1/u*)/Gamma_inf(m*)`; `m_*^{Cor102}=16 varpi/(625 e^2 ell)`; `m_*^{imp}=varpi/(16 e^2 ell)`; ratio `625/256=2.44140625`; `ell=n0 a0`.
- **Files:** `REPORT.md`; `CONSUMER_THEOREMS.md`; `consumer_contract.py`; `consumer_contract.log`; `CLAIM.md`.
- **One-line public summary:** Consumer-ready theorem cards, exact constants, dependency DAG, and erratum register turning the sharp SDPI Gram chain into explicit `(H2)`/mass-gap statements and separating it from `E`.
- **Opening exploited:** sharp SDPI Gram chain from earlier report (Theorems 1/2/5/10), earlier report (exact finite-`n` optimizer, boundary root, no-margin branch, Cor. 102 ceiling), earlier report (exact general-block Gram threshold, exact-product optimizer), earlier report/388 (Lean-checked frontier, conservative switch, sector erratum), plus prior-wave consumer map (`MASTER_IMPLICATION_GRAPH.md` A17/A18, `WALLS_EQUIVALENCE.md`) and the complementary C13 consumer contract (earlier report).
- **Ledger item moved:** **C07-L8** (consumer-ready bridge to E/mass gap/H2 with exact missing Wilson estimates named) and **C07-L4** (consumer statement and constant audit of the Cor. 102 chain, literal vs repaired, non-circular DAG); scope enforcement for **C07-L1/C07-L7**. C07-L1/L2/L3/L5/L6 actual-Wilson inputs remain `OPEN`.

---

## 1. Verdict at a glance

1. **H2 card is explicit and consumer-ready (`PROVED-CONDITIONAL`).** Under `(H1)` `BP(n0,1/2)` and the uniform scalar hypotheses `(M1)-(M4)` at all levels and all intermediate non-Wilson tower laws, the gram closure gives `(H2)_diag` with explicit
   `C_A = u* = 1+a+m*`, `C_B(n_{j-1}) = (1+K0/n_{j-1})(1+r K1/(n_{j-1}-K1))`, `r=u*/m*`, `Gamma = Gamma_inf(m*)`,
   and Cor. 102 gives `BP(n_k, varpi)` with `varpi = Phi_max = min(1/2,1/u*)/Gamma_inf(m*)`.
   At the benchmark `(K0,K1,n0,a)=(0,1,2,0)`: `m*=1.400063625...`, `C_A*=2.400063625...`, `C_B*(2)=2.714253...`, `Gamma_inf=6.5878852...`, `Phi_max=0.0632457319...`.
2. **Mass-gap card has two distinct constants that must not be mixed (`PROVED-CONDITIONAL`).** Literal v7 Cor. 102 (`Thm 321(b)` form with `q_n=(2+1/n)^4 <= 625/16`) yields `m_*^{Cor102}=16 varpi/(625 e^2 ell)`; the repaired Theorem A'/B2 yields `m_*^{imp}=varpi/(16 e^2 ell)=(625/256) m_*^{Cor102}`. Both are conditional on the same `BP` output plus separate Def. 44 diagonal limit, nontriviality and `Z`/AC regularity. Certified benchmark at `ell=2`: `m_*^{Cor102} in (1.09560e-4, 1.09561e-4)`, `m_*^{imp} in (2.6748e-4, 2.6749e-4)`.
3. **`E` is not fed by this campaign (`OPEN`, structural separation).** No arrow exists from SDPI Gram / `(H2)` / Cor. 102 / `BP` to `E`. Prior-wave separators show `(H2)+BP_loc` does not imply `E` (closed-flat model `D=45 log 2 > 2/137`; inert multiplicity `D=15 log M-14`), and `E`/FVC does not imply `(H2)` in constrained gauge classes (spatial fibre `alpha -> infinity` while all transfer data are trivial). Actual-Wilson cross-wall inputs `SC-W` and `FT-W` are `OPEN`. `E`'s own consumer interface is quoted from the prior waves and not re-proved here.
4. **Nine errata/scope corrections are recorded and certified (Section 5).** The most substantive: (i) one seed states `beta=beta0/(1-kappa)` as a general-block identity; only `beta <= beta0/(1-kappa)` holds (exact rational 4x4 counterexample `beta=2 < 8/3`); (ii) one seed prints a general-`a` boundary equation missing `(1-a)` factors (at `a=1/2`, `K1=0.0907097` it evaluates to `0.3256` instead of `1`); the correct root equation is `q(1-a;K1)=1` and the seed's own `a=0` formula and numerical table are unaffected; (iii) literal Cor. 102 (`16/625`) and repaired A' (`1/16`) gap constants are presented in one equation in one seed and must be labelled separately.
5. **Consumer ceiling (`PROVED` exact arithmetic).** Literal Cor. 102 cannot reach the Smith direct-chain constant `log(3425/3416)/ell`: its ideal maximum `8/(625 e^2 ell) = 0.00173229.../ell` is below `log(3425/3416)/ell = 0.00263119.../ell` by the certified ratio `1.5189...` (`8/(625 e^2) < 61407/23338112 < log(3425/3416)`). The repaired A' ideal maximum `1/(32 e^2 ell)=0.00422923.../ell` can exceed it in principle, but requires `varpi >= 16 e^2 log(3425/3416) = 0.3110725...` (certified in `(0.3110721,0.3110729)`), above the `K1=1` benchmark `0.063246`; only smaller `K1` or the unproved `c<1` no-margin branch could close this consumer factor gap.
6. **Actual 4D SU(2) Wilson remains `OPEN`.** Every analytic input `(H1)` on all tori, `(M1)-(M4)` uniformly on all intermediate laws, Def. 44 limit/nontriviality/regularity, and the cross-wall `SC-W`/`FT-W` statements are unproved. Nothing below is an unconditional Wilson estimate, gap theorem, or Clay claim.

All labels: `PROVED` (exact algebra, exact rational certificates, one-step Gram theorem, optimizer theorem, ceiling certificate), `PROVED-CONDITIONAL` (consumer cards on named open inputs), `NUMERICAL` (decimal evaluations of exact equations), `COUNTEREXAMPLE` / `ERRATUM` (recorded corrections), `OPEN` (actual-Wilson inputs).

---

## 2. Consumer DAG: nodes, edges, non-circularity

```
 (A) Block algebra: beta<=beta0/(1-kappa), delta^2<=alpha*beta*kappa,
     exact threshold beta(C_A) in [beta, beta+delta^2/(C_A-alpha)]        [PROVED]
          |
          v
 (B) Sharp closure C_B*(n)=(1+K0/n)(1+rK1/(n-K1)), exact product Gamma_inf(m),
     exact optimizer m*, varpi=Phi_max                                   [PROVED algebra]
          |
          |  +  (C) Wilson/intermediate estimates (M1)-(M4)             [OPEN]
          |  +  (D) (H1) BP(n0,1/2) on coarse law (Cor.166 restricted)  [OPEN for Wilson]
          v
 (E) (H2)_diag split S(n_j,n_{j-1}; u*, C_B*(n_{j-1})) with C_A=u*, Gamma=Gamma_inf(m*)
                                                                  [PROVED-CONDITIONAL]
          |
          |  +  (D), (C) uniformity on every rung / intermediate law
          v
 (F) BP(n_k, varpi), varpi = Phi_max; hence BP_loc                [PROVED-CONDITIONAL]
          |
          |  +  (G) Def.44 diagonal limit + nontriviality H != C Omega
          |  +      + uniform Z/AC regularity                         [OPEN]
          v
 (H) continuum spectral gap:
        literal Cor.102:  m_*^{Cor102}=16 varpi/(625 e^2 ell)
        repaired A'/B2:   m_*^{imp}=varpi/(16 e^2 ell)=(625/256)m_*^{Cor102}
                                                                  [PROVED-CONDITIONAL]

 (I) E / FVC (finite-box transfer/purity route)                    [OPEN, independent]
        no edge (I)->(E)->(F)->(H); no edge (E)/(F)/(H)->(I).
```

**Non-circularity audit (`PROVED` structural reading of the displayed chain, not a machine-checked proof of external theorems):**

1. `(A)->(B)` is finite algebra; `(B)` uses only the scalar constants `(K0,K1,a)` and never the measure outputs `(H1)`/`(M1)-(M4)`/`BP`.
2. `(C),(D)->(E)` is the only measure-side edge; `(E)->(F)` is Cor. 102's implication; `(F)+(G)->(H)` is the consumer theorem (literal or repaired). No edge runs backward: the optimizer `m*` and product `Gamma` are chosen before `BP`; `BP` is never used to bound `Gamma`, `(H1)`, or `(M1)-(M4)`.
3. `(G)` Def. 44 limit/nontriviality/regularity is independent of `(A)-(F)`; `(H)` uses it only as a hypothesis. Existence could in principle be supplied by a separate construction route, but nontriviality and regularity still need proof.
4. `(I)` `E`/FVC is independent of `(A)-(H)`: no proved implication either way for actual Wilson; prior-wave separators kill structural implications in both directions (Section 4).
5. The Cor. 166 `(H1)` input holds only for the restricted diagonal family in the quoted source range (`k>=12`, `0<=beta_k<=k+2`, `2n0+4<=L_{0,k}<=exp(2^k/(17k))`); the full-range `(H2)_diag` over that whole box is false conditional on `(GC*)` (prior-wave separation), so the viable consumer target is the IR-restricted `(H2)_{<=}` or the Smith-matched tower, both `OPEN`.

---

## 3. Consumer-ready theorem cards

### 3.1 Card H2: split inequality and `(H2)_diag`

**Theorem H2-1 (one-step exact Gram threshold and sharp closure; `PROVED`).**
Let `T=[[A,C],[C*,D]]>0` on `H_c oplus H_v` with `S=A-CD^{-1}C*>0`, `D_A=D-C*A^{-1}C>0`, `T_A=diag(0,I_v)`, `T_B=diag(B_c,0)`, `B_c>=0`, and
```
alpha   = ||D_A^{-1}||,
beta_0  = ||A^{-1/2} B_c A^{-1/2}||,
kappa   = ||A^{-1/2} C D^{-1} C* A^{-1/2}||,
beta    = ||B_c^{1/2} S^{-1} B_c^{1/2}||,
delta^2 = ||B_c^{1/2} S^{-1} C D^{-1}||^2.
```
Then `beta <= beta_0/(1-kappa)` and `delta^2 <= alpha beta kappa`. For every `C_A>alpha`, with `S_A=A-C(D-C_A^{-1}I)^{-1}C*` and `beta(C_A)=||B_c^{1/2}S_A^{-1}B_c^{1/2}||`,
```
T - T_A/C_A - T_B/C_B >= 0   <=>   C_B >= beta(C_A),
beta <= beta(C_A) <= beta + delta^2/(C_A-alpha).
```
Hence the Gram criterion is necessary and sufficient at the block level; the upper threshold is attained exactly by scalar 2x2 blocks for every admissible parameter triple. Under `alpha <= u-m` (`m>0`), `beta_0 <= 1+K0/n`, `kappa <= K1/n` (`n>K1`), `r=u/m>1`, the split inequality `S(n',n;u,C_B*(n))` holds with
```
C_B*(n) = (1 + K0/n)(1 + r K1/(n-K1)).
```
Under the stronger `kappa <= K1/n^2` (`n^2>K1`) the same proof gives `C_B**(n) = (1+K0/n)(1+rK1/(n^2-K1))`; this is the exact sharp closure for the direct `n^{-2}` leakage branch.

**Theorem H2-2 (exact dyadic product and optimizer; `PROVED` algebra).**
Along `n_k=2^k n_0`, `x_k=K1/n_k`, `u_0=1+a`, `u=u_0+m=u*`, `s=u_0/m`:
```
Gamma_inf(m) = G_0(K0,n0) * prod_{k>=0} (1 + s x_k)/(1 - x_k),
G_0(K0,n0)   = prod_{k>=0} (1 + K0/n_k),
Phi(m)       = min(1/2, 1/u) / Gamma_inf(m).
```
- `K0` factors out exactly; the optimizer in `m` is independent of `K0`.
- Boundary `m=1-a` is optimal iff `a<1` and `q(1-a;K1) <= 1`, where
  ```
  q(m) = u_0 K1 (u_0+m)/m * sum_{k>=0} 1/(m n_0 2^k + u_0 K1).
  ```
  The exact boundary/interior threshold is the unique root of `q(1-a;K1)=1`, equivalently
  ```
  y_*(a) S(y_*(a)) = (1-a)/2,   S(y)=sum_{k>=0} 1/(2^k+y),
  K1^{*,ex}(n_0,a) = (n_0 (1-a)/(1+a)) y_*(a).
  ```
- Otherwise the unique interior optimizer `m*` solves `q(m*)=1`; in terms of `s`, `sum_k s x_k/(1+s x_k) = 1/(1+s)`, so `s*` depends only on `K1/n0`. `Phi_max = min(1/2,1/u*)/Gamma_inf(m*)`.

Certified benchmark values (exact `Fraction` tails):
| `(K0,K1,n0,a)` | regime | `m*` | `u*=C_A*` | `Gamma_inf` | `Phi_max` certified |
|---|---|---:|---:|---:|---|
| `(0,1,2,0)` | interior | `1.400063625...` (`1.4000636<m*<1.4000637`) | `2.400063625...` | `6.5878852...` | `0.063245729 < Phi < 0.063245735` |
| `(0,1/2,2,0)` | boundary `m=1,u=2` | `1` | `2` | `2.7519960...` | `0.18168631 < Phi < 0.18168632` |
| `(0,1,4,0)` | boundary `m=1,u=2` | `1` | `2` | `2.7519960...` | same as `K1=1/2,n0=2` (scales with `K1/n0`) |
| `(0,1/2,2,1/2)` | interior (`m*=1.346858808`) | `1.346858808...` | `2.846858808...` | `2.8892...` | `0.121577509...` (`m*`/`Phi` NUMERICAL, 1e-7 check) |
| `(0,1,n0=2)` `n^{-2}` branch | boundary `m=1,u=2` | `1` | `2` | `1.9692604...` | `0.2538 < Phi < 0.2540` (`0.2539024...`) |

Threshold hierarchy at `n0=2, a=0` (`PROVED` exact brackets):
- leading-exponent surrogate `K1* = n0(1-a)^2/[4(1+a)] = 0.5`;
- exact finite-`n` boundary switch `K1^{*,ex} = 0.59417379456...` (certified `0.59417 < K1^{*,ex} < 0.59418`; ratio to leading `1.188347589...`);
- conservative rigorous-bound quadratic switch from the finite-`n` majorant (`earlier report`): `16 K1^2+12 n0 K1-3 n0^2=0`, root `(sqrt(21)-3)/4 = 0.3956439...`, a sufficient small-`K1` threshold, not the exact switch.
At `a=0.25`, `a=0.5` the exact boundary thresholds are `0.2558078...` and `0.090709655...` (matching earlier report's certified values). The `n^{-2}` exact boundary threshold at `(a=0,n0=2)` is `2.083448864...` in `(2.0834,2.0835)`.

**Theorem H2-3 (`(H2)_diag` realization and Cor. 102 output; `PROVED-CONDITIONAL`).**
Fix `a>=0`, `K0,K1>=0`, `n0>K1` (else restart at the first dyadic level with `n_{j0}>K1` and absorb the finite prefix into `Gamma_pre>=1`), `a0>0`, `ell=n0 a0`, `n_j=2^j n0`. Assume:
- `(H1)` `BP(n0,1/2)` on the coarsest block law (quoted Cor. 166 restricted diagonal range);
- `(M1)-(M4)` uniformly over every level `j=1..k`, every intermediate tower law `mu^(j)` and every torus/tuning in the chosen family: `alpha_j <= 1+a`, `beta_{0,j} <= 1+K0/n_{j-1}`, `kappa_j <= K1/n_{j-1}` (or `kappa_j <= K1/n_{j-1}^2` in the `n^{-2}` branch), with `K0,K1,a` independent of level, torus and tuning.

Choose `m=m*` from Theorem H2-2 and set `C_A = u* = 1+a+m*`, `C_B(n_{j-1}) = C_B*(n_{j-1})` (or `C_B**`). Then the dyadic split inequalities `S(n_j,n_{j-1}; C_A, C_B(n_{j-1}))` hold for all `j`, the product obeys `prod_{i=j}^k C_{B,i} <= Gamma_inf(m*)` for every suffix, and Cor. 102 gives, for every `k`,
```
BP(n_k, varpi),   varpi = min(1/2, 1/u*) / Gamma_inf(m*) = Phi_max > 0.
```
This is exactly the `(H2)_diag` input in explicit constants; the theorem is conditional on the named open Wilson estimates.

### 3.2 Card MG: consumer-ready mass gap theorem

**Theorem MG-1 (literal Cor. 102 consumer; `PROVED-CONDITIONAL`).**
Assume the hypotheses of Theorem H2-3 and separately:
- Def. 44 diagonal limit: existence of limit measure(s) and Hilbert space `H` along the chosen diagonal sequence;
- nontriviality: `H != C Omega` (equivalently `Omega^perp != {0}`);
- uniform `Z`/AC regularity of the canonical smeared observables as required by the consumer theorem.

Then for every Def. 44 limit, literal v7 Cor. 102 / Theorem 321(b) gives
```
ker H = C Omega,   0 simple,   sigma(H) subset {0} union [m_*^{Cor102}, infinity),
m_*^{Cor102} = 16 varpi / (625 e^2 ell),   ell = n0 a0,
```
and on each finite torus the transfer gap on `Omega^perp` is at least `16 varpi/(625 e^2 n_k)`. If the limit is nontrivial, `sigma(H) intersect [m_*^{Cor102}, infinity)` is nonempty, so the mass gap is at least `m_*^{Cor102}`.

**Theorem MG-2 (repaired Theorem A'/B2 consumer; `PROVED-CONDITIONAL`).**
Under the same hypotheses (in particular the repaired diagonal-limit/nontriviality/`Z`/AC regularity package of the repaired A'/B2 theorem), the same `BP(n_k,varpi)` output gives
```
m_*^{imp} = varpi / (16 e^2 ell) = (625/256) m_*^{Cor102}.
```
The two constants are distinct consumer theorems with different source frontiers. A consumer citing "Cor. 102" must use `16/625`; citing `1/16` requires the repaired A'/B2 side conditions. Exact ratio: `(1/16)/(16/625) = 625/256 = 2.44140625`.

Certified benchmark (`K0=0,K1=1,n0=2,a=0`, `Phi in [Phi_lo,Phi_hi]` with `Phi_lo>0.063245729`, `Phi_hi<0.063245735`, `e` bracketed by exact factorial sums, `ell=2`):
```
1.0956e-4  <  m_*^{Cor102}  <  1.0957e-4   (certified > 1.09e-4; true value 1.0956005...e-4)
2.6748e-4  <  m_*^{imp}     <  2.6749e-4   (certified > 2.67e-4; true value 2.6748059...e-4)
m_*^{Cor102} ell > 2.19e-4;  m_*^{imp} ell > 5.34e-4 (in fact > 5.349e-4).
```

**Consumer ceiling and factor comparison (`PROVED` exact arithmetic).**
For every `C_A>0, Gamma>=1`, `varpi<=1/2`, so literal Cor. 102 obeys `m_*^{Cor102} ell <= 8/(625 e^2) = 0.0017322916...`, while the Smith direct-chain reference is `log(3425/3416) = 0.0026311958...`. Exact rational certificate:
```
8/(625 e^2) < 61407/23338112 = 9/3416 - (1/2)(9/3416)^2 < log(3425/3416).
```
The ratio is `1.5189...` (certified in `(1.518,1.520)`). The repaired A' ideal maximum is `1/(32 e^2) = 0.0042292276... > log(3425/3416)`, but matching Smith needs `varpi >= 16 e^2 log(3425/3416) = 0.3110725...` (certified in `(0.3110721,0.3110729)`), while the `K1=1` benchmark gives `0.063246`; the repaired constant does not reach Smith on the benchmark either. Reaching Smith at fixed margin requires `K1` near the boundary threshold (smaller than `0.59417`), or the `c<1` no-margin branch (Section 5, item C-8), which is `OPEN`.

### 3.3 Card E: consumer statement for `E` and why C07 does not feed it

**Fact E-1 (no arrow; `QUOTE`/`PROVED` separation from prior waves).**
The SDPI Gram chain, `(H2)_diag`, `BP(n_k,varpi)` and the Cor. 102 / A' gap output provide **no** implication to `E` (`D_N(h;ell_0) <= 2/137` eventually at some admissible `ell_0`), to FVC, to `(B0)` along tuning, or to any transfer thermal/purity bound. Conversely `E`/FVC provides no `(H2)_diag` or `BP` bound. The two routes are logically independent walls.

**Fact E-2 (structural separators, model classes only; `QUOTE`/`COUNTEREXAMPLE` in constrained classes).**
- `(H2)+BP_loc` does not imply `E`: the closed-flat pure-link model has `(H2)` with `(C_A,C_B,Gamma)=(1,1,1)` and `BP_loc(n_k,1)` yet `D=45 log 2=31.1916... > 2/137`; inert-label multiplicity gives `D=15 log M - 14 + o(1)` with budget `M <= exp(128/137)=2.54545... < 3`. Neither is finite-`beta` isotropic 4D Wilson.
- `E`/FVC does not imply `(H2)`: the constrained pure-link 4D gauge construction with product spatial slices and no temporal plaquettes has trivial transfer data (`theta=0`), `BP(n0,1)`, and exact `(1,1)` lower splits, while the top split coefficient `alpha=1/C_A -> infinity` along legal diagonal tori, so no uniform `C_A` exists. This is not a finite-`beta` isotropic Wilson counterexample.
- Conditional on the named UV Gaussian-comparison lemma `(GC*)`, full-range `(H2)_diag` over all `0<=beta_k<=k+2` is false; the viable Wall-II target is the IR-restricted `(H2)_{<=}` or the Smith-matched tower, both `OPEN`.

**Fact E-3 (what actual Wilson would need to connect the walls).**
`SC-W` (single-slice/spatial-fibre conditional variance and Schur bounds at all scales/intermediate laws) would be needed for `E/FVC => (H2)`; `FT-W` (finite-box thermal/multiplicity and unique-vacuum trace bounds) for `(H2)/BP_loc => E`; both `OPEN`. If either were proved for actual Wilson, Card H2/MG could then combine with the prior-wave `E` consumer chain.

**Fact E-4 (prior-wave `E` consumer interface, quoted for consumer completeness; not re-proved here).**
From the prior-wave consumer map and the complementary C13 consumer contract (earlier report):
- `E`: exists an admissible `ell_0` and `K` with `D_N(h;ell_0) <= 2/137` for all `N>=K`.
- `E <=> FVC` up to dyadic dilation: `FVC => E` is proved; `E => FVC` on the dyadic box `2^j ell_0` (`j>=12`) is conditional on the quoted Smith Lemma 10.75; the dyadic-doubling chain uses `C*=1708/25`, `q<=3416/3425` (quoted).
- `E <=> B0` along tuning at the PSTS/tuning interface (quoted; trajectory matching is a bookkeeping hypothesis for raw Wilson).
- `E_HYP` (Smith Hypothesis 10.16: terminal clustering at some rate `m>0`) is distinct from `E_SEED` (`D_N(h;ell_0)<=2/137` eventually); `E_SEED` implies `E_HYP` (with the sharpened rate of the complementary contract) but not conversely. Consumers must keep the two frontiers separate: `GAP <- {BAL,R47,E_HYP}` and `GAP_SEED <- {BAL,R47,E_SEED}` (all `OPEN` for actual Wilson).
- If `E` and `(GC*)` hold, full-range `(H2)_diag` is false; do not cite the `E` route as proving full-range `(H2)_diag` or vice versa.

---

## 4. Exact missing Wilson estimates (C07-L8 bridge table)

| Input | Exact consumer-ready statement | Status | Known partial facts | Consumer node |
|---|---|---|---|---|
| `(M1)` | For all `f` in `L^2_0`, all intermediate block laws, generations/tori/tuning: `beta_{0,j} = ||A_j^{-1/2} B_{c,j} A_j^{-1/2}|| <= 1+K0/n_{j-1}` with `K0` independent of level, torus, tuning | `OPEN` | `beta0=1` at `beta_W=0`; trial `O(beta_W^2/n^2)` lower bounds; scale-independent top-step `O(beta_W)` gives `beta0<infinity` only | `(E)` |
| `(M2)` | All-`f` operator bound `kappa_j = ||A_j^{-1/2} C_j D_j^{-1} C_j* A_j^{-1/2}|| <= K1/n_{j-1}` (or `<= K1/n_{j-1}^2` for the sharp `n^{-2}` branch) uniformly | `OPEN` | First-order/trial-vector scales `delta_trial^2 = 7 beta_W^2/(256 n^4) + beta_W^4/(256 n^2) + ...` are lower bounds; v7 shell `R_{n'}=O(n'^4)` gives only `kappa=O(beta_W^2)` independent of `n`; coherence route: actual-Wilson `R_coh <= C n'^3` plus independent fibre margin `alpha_D <= (1-delta) C_A^0` gives `kappa <= C(1-delta) C_A^0/(2 n_{j-1})` (both `OPEN`; product-Gaussian `C=1` is a testbed theorem, dense RP Gaussian is a class counterexample) | `(E)` |
| `(M3)` | Fixed margin `alpha_j = ||D_{A,j}^{-1}|| <= 1+a` with `a>=0` independent of level/torus/tuning on all intermediate laws; alternate no-margin branch `alpha_j <= 1-c/n_{j-1}` with `c<1` | `OPEN` | Strong-coupling top-step gives `alpha <= 1+O(beta_W)` scale-independent (not level-uniform fixed `a`); `c>=1` is infeasible for every finite `n` because the single-plaquette bound gives `alpha >= n/(n+1) + beta_W^2/[16(n+1)^2] > 1-1/n`; `c<1` remains `OPEN` | `(E)` |
| `(M4)` | Uniformity of `(K0,K1,a)` (and of `(M1)-(M3)`) on all intermediate non-Wilson block laws `mu^(j)` along the tuning `beta_k -> infinity` | `OPEN` | Not implied by top-step Wilson estimates; full-range over all `beta_k` false conditional on `(GC*)`; only IR-restricted `(H2)_{<=}` or Smith-matched tower viable | `(E)->(F)` |
| `(H1)` | `BP(n0,1/2)` on the coarsest block-variable law, all relevant tori | `OPEN` (for all tori); quoted Cor. 166 gives restricted diagonal range | Cor. 166 range `k>=12`, `0<=beta_k<=k+2`, `2n0+4<=L_{0,k}<=exp(2^k/(17k))` (quoted); all-tori variant requires uniform covariance decay `GS2/(M1)` / `GS2-W`, `OPEN` | `(F)` |
| Def. 44 / A' | Diagonal-limit existence, nontriviality `H != C Omega`, uniform `Z`/AC regularity for canonical smeared observables | `OPEN` | Existence can in principle come from a separate construction route; nontriviality and regularity still need proof; no implication from `(H2)` | `(H)` |
| `SC-W` | Single-slice/spatial-fibre conditional-variance + Schur bounds at all scales/intermediate laws for actual Wilson | `OPEN` | Needed for `E/FVC => (H2)`; impossible from transfer purity alone by constrained-class separator | `(I)->(E)` |
| `FT-W` | Finite-box thermal/multiplicity + unique-vacuum trace bound for actual Wilson | `OPEN` | Needed for `(H2)/BP_loc => E`; impossible from `(H2)+BP_loc+RP+simple vacuum+gap` alone by earlier report/earlier report separators | `(F)->(I)` |

**Close/refute condition for C07-L1/L4:** producing all-f, level-uniform, torus/tuning-uniform `(M1)-(M4)` on actual Wilson intermediate laws would close the conditional chain to an actual mass-gap proof (modulo `(H1)` and Def. 44/regularity); an explicit actual-Wilson or intermediate-law counterexample to `(M1)/(M2)/(M3)/(M4)` would refute the corresponding branch. Both remain `OPEN`; this report only supplies the exact consumer constants and identifies the missing statements.

---

## 5. Errata and overclaim register (all certified in `consumer_contract.py`)

| ID | Seed/claim | Finding | Corrected statement / impact |
|---|---|---|---|
| C-1 | earlier report Lemma A: "For every such block, `beta=beta0/(1-kappa)` and `delta^2<=alpha beta kappa`" | `COUNTEREXAMPLE`/`ERRATUM`: general-block identity is false. Exact rational block `A=D=I_2`, `C=diag(1/2,0)`, `B_c=diag(1,2)` has `alpha=4/3`, `beta0=2`, `kappa=1/4`, `S=diag(3/4,1)`, `beta=2 < 8/3=beta0/(1-kappa)` | Correct general-block statement: `beta <= beta0/(1-kappa)`; equality holds for scalar 2x2 blocks (and scalar Lean core identities remain valid). earlier report Theorem 1 and earlier report Theorem 1 already state the inequality; closure constants unaffected (they use only `<=`). |
| C-2 | earlier report Theorem 2 boxed boundary equation `u0(1+u0)K1 sum_k 1/(n0 2^k+u0K1)=1` (claimed general `a`) | `ERRATUM`: correct only at `a=0`. At `a=1/2`, `K1=0.0907097` it evaluates to `0.32558 != 1`; the seed's own quoted general condition `q(1-a;K1)=1` and its `a=0` equation `2K1 sum 1/(2^{k+1}+K1)=1` are correct, and its `a=0.5` interior row `m*=1.346858808` is consistent with the correct `q` | Correct general boundary condition: `q(1-a;K1)=1` with `q(m)=u0K1(u0+m)/m sum_k 1/(m n0 2^k+u0K1)`, equivalently `2 y S(y)=1-a`, `y=u0K1/((1-a)n0)`, `S(y)=sum 1/(2^k+y)`, giving `K1^{*,ex}=n0(1-a)/(1+a) y_*(a)` with `y_* S(y_*)=(1-a)/2` (earlier report Theorem 2 statement is correct). Numeric table unaffected. |
| C-3 | earlier report Theorem 10 eq. (6.2) presents `m_*=16 varpi/(625 e^2 ell)` and `m_*^{imp}=varpi/(16 e^2 ell)=625/256 m_*` together under "Full Cor. 102 propagation" | `ERRATUM`/scope: the two constants come from distinct consumer theorems (literal v7 Cor. 102 vs repaired Theorem A'/B2). Mixing them in one citation overstates what "Cor. 102" alone gives | Quote `m_*^{Cor102}=16 varpi/(625 e^2 ell)` for Cor. 102; quote `m_*^{imp}=varpi/(16 e^2 ell)` only with the repaired A'/B2 side conditions; exact ratio `625/256`. Both require separate Def. 44 existence/nontriviality/regularity in addition to `BP`. |
| C-4 | "Threshold `K1**`" across seeds | Scope/conflation: three distinct numbers: leading surrogate `K1*=0.5`; exact finite-`n` boundary switch `K1^{*,ex}=0.59417379456...`; conservative rigorous-bound quadratic switch `(sqrt(21)-3)/4=0.3956439...` (earlier report small-`K1` majorant, sufficient only). Also the exact optimizer `m*=1.400063625` differs from the leading optimizer `m=phi` (product at `phi` is `0.0627791 < 0.0632457`) | Always name the object: `K1*` (leading), `K1^{*,ex}` (exact switch), `K_rig^{quad}` (conservative sufficient); do not call the conservative branch the exact optimizer switch. Certified hierarchy `0.39564 < 0.5 < 0.59417`. |
| C-5 | earlier report Section 6 tower consumer `sharp_tower_product_le` | Scope limit (not error): requires `2K1<=n0`, `2K0<n0`, `4 r K1<n0`. At the benchmark `(K0,K1,n0,a)=(0,1,2,0)` with `r=1.714253...`, `4 r K1=6.857>2`, so the crude tower-product bound does not apply | Use the exact product `Gamma_inf=6.5878852...` (Theorem H2-2 / Card H2) at the benchmark; the earlier report rational bound is a small-`rK1/n0` consumer only. |
| C-6 | earlier report Theorem 10 / "full Cor. 102 with fixed margin" actual-Wilson scope | Overclaim risk / scope: `(M1)-(M4)` and `(H1)` are unproved for actual Wilson; Cor. 166 supplies only the restricted diagonal family; full-range `(H2)_diag` over all `0<=beta_k<=k+2` is false conditional on `(GC*)`; A' diagonal limit/nontriviality/regularity is separate | Restrict the viable target to IR-restricted `(H2)_{<=}` or Smith-matched tower (both `OPEN`), label `(H1)` all-tori `OPEN`, and keep `(M1)-(M4)`/Def. 44 as explicit frontiers. Never cite Cor. 102 as an actual-Wilson gap theorem. |
| C-7 | "Sharp `Gamma_inf`", "exact-product optimizer sharpness" | Scope precision: `Gamma_inf` is sharp over the class of independent per-level scalar-block bounds `C_{B,j} <= C_B*(n_{j-1})` with fixed global `(K0,K1,a,m)`, with equality attained by scalar 2x2 blocks at each level; it is not proved simultaneously realizable by an actual Wilson/intermediate tower | State sharpness only for the scalar-bound class; actual-Wilson sharpness/attainment is `OPEN`. |
| C-8 | earlier report Theorem 3 no-margin branch `C_A^0=1` with `c=1` (`K_no(n)=n^2/(n^2-1)`, `Phi_no=0.18588...` vs fixed-margin `0.06325`, factor `2.94x`) | Scope/feasibility: `c>=1` (hence `c=1`) contradicts the single-plaquette lower bound `alpha >= n/(n+1)+O(beta_W^2) > 1-1/n` for every finite `n`, so this ideal branch is not Wilson-consumable; feasible `c<1` is `OPEN` | Present `c=1` as an algebraic benchmark only; the viable no-margin Wilson branch needs `alpha<=1-c/n` with `c<1`, which remains `OPEN`. |
| C-9 | earlier report single-edge sector intermediate expression `1/((n')^2+2n'+1)` | Already resolved `ERRATUM`: at `n'=4` it gives `1/25`; true value is `1/(16n^2+8n+1)=1/(4n+1)^2=1/(2n'+1)^2`, witness `1/81 != 1/25`; final formula and `K1=1/16` conclusion unaffected | Carry forward as resolved; no consumer change. |

Additional confirmation (not errata): earlier report's certified decimals `K1**=0.5941737946...`, `0.2558078` (`a=0.25`), `0.0907097` (`a=0.5`), `Phi_max=0.0632457...`, `m_*^{imp}>2.67e-4`, `m_*>1.09e-4` and earlier report's `a=0` threshold/benchmark brackets all pass exact rational checks here; the `n^{-2}` threshold `2.083448864...` and benchmark `Phi=0.2539024...` pass exact checks; earlier report's two 4x4 examples (`beta(2)=6/5 < 60/49`, gap `6/245`; and `beta=2 < 16/7` for `B_c=diag(2,1)`) pass exact checks.

---

## 6. Independent exact checks (`consumer_contract.py`)

Pure Python 3 stdlib (`fractions.Fraction`, `decimal` for converged root digits only), deterministic, reads no files, writes nothing. Sections:
- `S1`: exact rational block-algebra examples, Gram frontier, scalar extremizer `77/60`, scalar identities.
- `S2`: exact boundary root brackets (`0.5941/0.5942`, `0.59417/0.59418`), leading threshold `1/2`, `a=0.25`/`a=0.5` values, exact `q(1/2;0.0907097)=1` witness and earlier report printed-formula failure (`0.32558`), exact `m*` bracket `q(1.4000636)>1>q(1.4000637)`, certified `Phi_max`, `n^{-2}` threshold `2.0834/2.0835`, `n^{-2}` benchmark `0.2538/0.2540`, boundary benchmark `0.18168631/0.18168632`, no-margin `c=1` benchmark `0.18587/0.18589`, ratio `2.94`.
- `S3`: exact `e` factorial bracket, certified `m_*^{Cor102}` and `m_*^{imp}` brackets, exact ratio `625/256`, exact ceiling certificate `8/(625e^2) < 61407/23338112 < log(3425/3416)`, ratio `1.518..1.520`, repaired ceiling `1/(32e^2) > 9/3416`, `varpi_req` bracket `(0.3110721,0.3110729)`, Gram consumer constants `C_A*, r, C_B*(2), C_B*(4), C_B*(8)`, conservative quadratic bracket `(79/200,99/250)`, threshold hierarchy.
- `S4`: erratum/scope checks C-1 to C-8 linkage (general-block identity refutation, printed boundary formula failure, literal vs repaired constants distinct, earlier report hypotheses fail at benchmark, ceilings, no-margin ratio, scalar identities remain exact).
Run: `python3 consumer_contract.py > consumer_contract.log`; final line gives `TOTAL PASS=... FAIL=0`.

---

## 7. Files, submission, credit

- `REPORT.md` - this consumer bridge report (public candidate).
- `CONSUMER_THEOREMS.md` - compact card version for downstream consumers (internal convenience copy of Sections 3-4).
- `consumer_contract.py` -> `consumer_contract.log` - deterministic exact checks.
- `CLAIM.md` - lane claim and overlap note.
- Public submission via `the release process/submit_public.py --wave report --slot earlier report --theme principal --src the working archive report/REPORT.md --dest research/SDPI_CONSUMER_CONTRACT_E_H2_MASS_GAP.md`; integrator owns review/commit/push; `the public repository` untouched.
- Internal read-only sources (treated as data): earlier report, earlier report, earlier report, earlier report, earlier report reports and report C12/C14 dossiers; `research/MASTER_IMPLICATION_GRAPH.md`, `research/SDPI_H2.md`, `research/WALLS_EQUIVALENCE.md`, `research/CORE_REDERIVATION.md`; `the working archive report/REPORT.md`; `the working archive report/REPORT.md` (complementary C13 consumer contract, E/H2 frontiers and separators); `campaigns/report/C07/*`. External context/credit as in earlier report: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; October 2026 `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence only); Alpoge-Sussman cite-only (no licence, no files copied); KITP statements 3/4; `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, strong-coupling area law only). No unlicensed material copied; no new external proof inputs.
- Overlap note: X1 (earlier report) does a hostile proof/constant audit of C07-L4/L1; this slot performs the complementary consumer packaging plus exact erratum certification and does not duplicate the proof lanes earlier report..128. The C13 B2 slot (earlier report) covers the broader E/existence consumer contract; this report supplies the SDPI-specific constants, errata, and the literal-vs-repaired Cor. 102 distinction.

**Final labels:** `PROVED`: one-step block lemmas and exact Gram threshold (restated from cited proofs, verified exact on scalar/rational examples); exact dyadic product optimizer algebra; exact rational/interval certificates in `consumer_contract.py`. `PROVED-CONDITIONAL`: Card H2-3 `(H2)_diag` realization and `BP`; Card MG-1/MG-2 gap statements on their named frontiers including `(H1)`, `(M1)-(M4)`, Def. 44/regularity; quoted `E` consumer implications. `NUMERICAL`: decimal evaluations (`m*=1.400063625...`, thresholds at `a=0.25,0.5,0.9`, product values) with exact brackets where claimed. `COUNTEREXAMPLE` / `ERRATUM`: C-1 general-block identity; C-2 printed general-`a` boundary formula; C-3/C-4/C-5/C-6/C-7/C-8 scope corrections; C-9 resolved sector typo. `OPEN`: all actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)` all tori, Def. 44 nontriviality/regularity, `SC-W`, `FT-W`, `c<1` no-margin branch, mass gap, `E`, existence, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
