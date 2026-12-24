# Sharp SDPI Gram chain, non-circular Corollary 102 dependency DAG, and exact n^{-2} thresholds

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | `PROVED` algebra: sharp cross-leakage `delta^2 <= alpha*beta*kappa`, scalar saturation, exact Gram frontier `beta(C_A)`, sharp closure `C_B*(n)`, exact finite-product optimizer and threshold `K_1^{*,ex}`, sharp `n^{-2}` branch `C_B**(n)` and exact threshold `K_1**`. `PROVED-CONDITIONAL`: full Corollary 102 chain with sharp constants and a certified acyclic 11-node dependency DAG. `COUNTEREXAMPLE`: general-block `beta=beta0/(1-kappa)` equality, non-scalar strict Gram bound, vanishing-margin family, fixed-margin obstruction `C_A^0=1`. `OPEN`: actual 4D SU(2) Wilson inputs `(M1)-(M4)+(H1)` and A' diagonal limit/regularity/nontriviality. |
| Scope | Exact Hilbert-space block algebra, exact rational/interval certificates, and a conditional Corollary 102 consumer theorem. No actual 4D SU(2) Wilson estimate, no continuum mass-gap theorem, and no Clay-level claim is proved here. The `K_1=1/16` computation is a conditional/model calibration using the single-edge Hermite sector value, not an all-f Wilson operator bound. |
| Constants | Benchmark `(K0,K1,n0,a)=(0,1,2,0)`, `ell=2`: `m*=1.400063625031...`, `Phi=varpi=0.063245731872...` certified in `(0.063245731,0.063245733)`, `m_*^{Cor102}` in `(1.0956e-4,1.0957e-4)`, `m_*^{imp}` in `(2.6748e-4,2.6749e-4)`, ratio `625/256`. Exact threshold brackets `0.59417<K_1^{*,ex}<0.59418` and `2.0834<K_1**<2.0835`, ratio in `(3.506,3.507)`. Ceiling `8/(625e^2) < 61407/23338112 = x-x^2/2 < log(3425/3416)` for `x=9/3416`. `K1=1/16, n0=2`: `Phi` in `(0.4795,0.4797)`, `m_*^{Cor102}` in `(8.30e-4,8.32e-4)`, `m_*^{imp}` in `(2.027e-3,2.030e-3)`. |
| Files | `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic, reads no files), `checks.log` (`SUMMARY PASS=69 FAIL=0`). |
| One-line public summary | Sharp SDPI-to-Corollary-102 chain closed conditionally with an acyclic dependency DAG and exact certified constants; exact `n^{-2}` thresholds calibrated; actual Wilson inputs remain open. |
| Opening exploited | Prior sharp SDPI campaign: cross-leakage `delta^2<=alpha*beta*kappa`, sharp closure `C_B*(n)`, exact scalar attainer, exact-product optimizer and `K_1^{*,ex}`, general-block Gram threshold `beta(C_A)`, `n^{-2}` branch `C_B**`, Corollary 102 propagation, Lean sharp-converse and sector-erratum cores, and the Corollary 102/Theorem 101 source statements. |
| Result / ledger item moved | Campaign C07 ledger item L4 moves from `OPEN` to `PROVED-CONDITIONAL` (full Corollary 102 chain with sharp constants and a certified non-circular DAG whose only open leaves are `(H1)`, `(M1)-(M4)`, and A' side conditions). L3 moves from `OPEN` to `PROVED` algebra plus certified exact `n^{-2}` thresholds (Wilson instantiation stays `OPEN`). L1, L2, L5, L6, L8 are adjudicated `OPEN` at actual Wilson with exact failing leaves; L7 is `PROVED` testbeds, scope-separated. |

---

## 1. Verdict at a glance

1. **Full conditional chain is closed and non-circular (`PROVED-CONDITIONAL`).** The chain
   `BLOCK_LEMMA + SCHUR_GRAM -> SHARP_CLOSURE -> EXACT_PRODUCT -> COR102_BOOTSTRAP -> TOWER_GAP -> TARGET_4D_SU2`
   is represented by an 11-node dependency graph with a strict rank certificate (every edge increases rank), Kahn acyclicity (all 11 nodes visited), sink verification (`TARGET_4D_SU2` reaches nothing), and an open-leaf check (`OPEN_H1`, `OPEN_M`, `OPEN_A_PRIME` are not produced by any conditional node). The only open inputs are `(H1)` on all tori, `(M1)-(M4)` level-uniform on all intermediate laws, and the separate A' diagonal-limit/regularity/nontriviality package.
2. **All sharp constants are recomputed and certified (`PROVED` algebra + exact rational brackets).** The scalar extremizer `(A,C,D,Bc)=(9/100,1/10,10/9,99/1000)` gives `(alpha,beta0,kappa)=(1,11/10,1/10)`, `C_B*=77/60`, with the Gram/Loewner determinant zero exactly at `77/60` and negative below. The exact boundary thresholds satisfy `0.59417<K_1^{*,ex}<0.59418` and `2.0834<K_1**<2.0835`, with ratio in `(3.506,3.507)` and exact `n0^2` scaling. The benchmark optimizer gives `Phi` in `(0.063245731,0.063245733)` and the gap constants in their certified brackets.
3. **Sharp `n^{-2}` branch is calibrated at the single-edge Hermite scale (`PROVED` conditional/model, not actual Wilson).** At `K1=1/16`, `K0=0`, `n0=2` and `a=0`, the boundary branch `m*=1,u*=2` is valid, giving `Phi` in `(0.4795,0.4797)` and `m_*^{imp}` in `(2.027e-3,2.030e-3)` (with `ell=n0=2`). At `n0=4`, `Phi` is in `(0.4948,0.4949)`. This quantifies what an all-f `kappa<=1/(16n^2)` bound would yield; it is not an all-f Wilson bound.
4. **Counterexamples and errata are explicit.** For general blocks `beta=beta0/(1-kappa)` is only an inequality (`beta=2<8/3` example); the exact non-scalar gap `beta(2)=6/5<60/49` shows the Gram frontier `beta(C_A)` is strictly better than the scalar-bound expression for non-scalar blocks; vanishing margin fails (`C_B^{min}=299/99` at `n=10`, limit `1+u K1=3`); `C_A^0=1` fixed margin is impossible because `alpha>=n/(n+1)>1-1/n`.
5. **Actual 4D SU(2) Wilson remains `OPEN`.** No all-f level-uniform `(M1)-(M4)`, all-tori `(H1)`, or A' diagonal-limit theorem is proved here; no toy, finite-model, scalar-block, Gaussian, character, or conditional result is presented as an actual-Wilson proof.

---

## 2. Block setup, sharp cross-leakage, and exact Gram frontier

Let `T = [[A,C],[C*,D]] > 0` on `H_c + H_v`, `S = A - C D^{-1} C* > 0`, `D_A = D - C* A^{-1} C > 0`, `T_A = diag(0,I_v)`, `T_B = diag(B_c,0)`, and define

- `alpha = ||T^{-1/2} T_A T^{-1/2}|| = ||D_A^{-1}||`,
- `beta = ||B_c^{1/2} S^{-1} B_c^{1/2}||`, `beta0 = ||A^{-1/2} B_c A^{-1/2}||`,
- `kappa = ||A^{-1/2} C D^{-1} C* A^{-1/2}||`,
- `delta^2 = ||T_A T^{-1} T_B^{1/2}||^2 = ||B_c^{1/2} S^{-1} C D^{-1}||^2`.

**Sharp cross-leakage (`PROVED`).** `delta^2 <= alpha*beta*kappa`. This follows from the Woodbury identity `C* S^{-1} C = K_A + K_A D_A^{-1} K_A` with `K_A = C* A^{-1} C`, `M = D^{-1/2} K_A D^{-1/2}` in `[0,kappa I]`, giving `D^{-1} C* S^{-1} C D^{-1} = D^{-1/2} M(I-M)^{-1} D^{-1/2} <= kappa D_A^{-1}`; factoring `delta^2` through `S^{-1/2}` finishes. For scalar blocks this holds with equality.

**Exact general-block Gram frontier (`PROVED`).** For `C_A > alpha`, set `S_A = A - C(D - C_A^{-1} I)^{-1} C* > 0` and `beta(C_A) = ||B_c^{1/2} S_A^{-1} B_c^{1/2}||`. Then

`T - T_A/C_A - T_B/C_B >= 0  <=>  C_A > alpha and C_B >= beta(C_A)`,

and the resolvent identity gives `beta <= beta(C_A) <= beta + delta^2/(C_A - alpha)`. Thus the SDPI Gram margin criterion `alpha <= C_A`, `beta <= C_B`, `delta^2 <= (C_A-alpha)(C_B-beta)` is equivalent to the Loewner inequality, with equality for scalar 2x2 blocks. For a fixed non-scalar block the upper bound can be strict: `A=diag(1,1)`, `D=diag(1,2)`, `C=diag(0,1/2)`, `Bc=I` gives `alpha=1`, `beta=8/7`, `delta^2=4/49`, and `beta(2)=6/5 < 60/49 = beta + delta^2/(2-alpha)` with gap `6/245`.

**Scalar erratum (`COUNTEREXAMPLE` to general-block equality).** The general Schur bound is `beta <= beta0/(1-kappa)`, not an identity. For `A=D=I_2`, `C=diag(1/2,0)`, `Bc=diag(1,2)`, one has `alpha=4/3`, `beta0=2`, `kappa=1/4`, `S=diag(3/4,1)`, `beta=max(4/3,2)=2`, while `beta0/(1-kappa)=8/3`. The closure proof uses only `<=`, so all downstream constants stand.

**Sharp closure (`PROVED`).** Under `alpha <= u-m` with `u=u0+m`, `u0=1+a`, `m>0`, `r=u/m`, `beta0 <= 1+K0/n`, `kappa <= K1/n`, and `n>K1`, the split inequality holds with

`C_B*(n) = (1 + K0/n)(1 + r K1/(n - K1))`.

Proof: `beta + delta^2/(u-alpha) <= beta(1 + alpha*kappa/(u-alpha)) <= beta(1+(r-1)kappa) <= beta0(1+r kappa/(1-kappa)) <= (1+K0/n)(1+rK1/(n-K1))`. No `beta<=2`, `n>=4`, or `K0+2K1<=n` condition is needed. The scalar block `A=1`, `D=1/[alpha(1-kappa)]`, `C^2=kappa D`, `B_c=beta0` attains all three bounds and the closure equality, so `C_B*(n)` is sharp in the three-norm hypothesis class. The rational extremizer `A=9/100`, `C=1/10`, `D=10/9`, `Bc=99/1000` gives `S=81/1000`, `alpha=1`, `beta0=11/10`, `kappa=1/10`, `beta=11/9`, `delta^2=11/90`, and `gramCB` at `u=3` equal to `77/60 = C_B*(n=10, K0=K1=1, r=3/2)`; the exact Loewner determinant is zero at `77/60`, negative below, positive above.

---

## 3. Non-circular Corollary 102 dependency DAG

### 3.1 Node and edge certificate (`PROVED-CONDITIONAL`)

Nodes (11): `BLOCK_LEMMA`, `SCHUR_GRAM`, `SHARP_CLOSURE`, `NMINUS2_CLOSURE`, `EXACT_PRODUCT`, `COR102_BOOTSTRAP`, `TOWER_GAP`, `OPEN_H1`, `OPEN_M`, `OPEN_A_PRIME`, `TARGET_4D_SU2`.

Edges (producer -> consumer):

| Producer | Consumers | Rank |
|---|---|---:|
| `BLOCK_LEMMA` (`delta^2 <= alpha*beta*kappa`) | `SHARP_CLOSURE`, `NMINUS2_CLOSURE` | 0 |
| `SCHUR_GRAM` (`beta<=beta0/(1-kappa)`, exact `beta(C_A)`) | `SHARP_CLOSURE`, `NMINUS2_CLOSURE` | 0 |
| `SHARP_CLOSURE` (`C_B*(n)`) | `NMINUS2_CLOSURE`, `EXACT_PRODUCT`, `COR102_BOOTSTRAP` | 1 |
| `NMINUS2_CLOSURE` (`C_B**(n)`) | `EXACT_PRODUCT` | 2 |
| `EXACT_PRODUCT` (`Gamma_inf(m)`, optimizer, thresholds) | `COR102_BOOTSTRAP` | 3 |
| `COR102_BOOTSTRAP` (v7 Corollary 102) | `TOWER_GAP` | 4 |
| `TOWER_GAP` (v7 Theorem 66 / repaired A' constants) | `TARGET_4D_SU2` | 5 |
| `OPEN_H1` (BP at coarsest scale, all tori) | `COR102_BOOTSTRAP`, `TARGET_4D_SU2` | 0 |
| `OPEN_M` (`(M1)-(M4)` level-uniform inputs) | `SHARP_CLOSURE`, `EXACT_PRODUCT`, `TARGET_4D_SU2` | 0 |
| `OPEN_A_PRIME` (diagonal limit, regularity, nontriviality) | `TOWER_GAP`, `TARGET_4D_SU2` | 0 |
| `TARGET_4D_SU2` | none (sink) | 6 |

`checks.py` section S0 certifies: (i) every edge strictly increases rank; (ii) Kahn's algorithm visits all 11 nodes (acyclic); (iii) `TARGET_4D_SU2` reaches only itself (sink); (iv) the conditional nodes `BLOCK_LEMMA`, `SCHUR_GRAM`, `SHARP_CLOSURE`, `NMINUS2_CLOSURE`, `EXACT_PRODUCT`, `COR102_BOOTSTRAP`, `TOWER_GAP` all reach `TARGET_4D_SU2`; (v) none of the open leaves `OPEN_H1`, `OPEN_M`, `OPEN_A_PRIME` is produced by a conditional node. Hence no consumer output feeds a producer and the DAG is non-circular.

### 3.2 Consumer theorem with exact constants (`PROVED-CONDITIONAL`)

Assume along a dyadic tower `n_j = 2^j n0` (`j=0..k`), with `a_0>0`, `ell=n0 a_0`:

- `(H1)` `BP(n0,varpi0)` holds for the coarsest block law (for example `varpi0=1/2` in the restricted Corollary 166 window);
- `(M1)-(M3)` uniformly at every split level and every torus/tuning: `alpha_j <= u0`, `beta0,j <= 1+K0/n_{j-1}`, `kappa_j <= K1/n_{j-1}` with `n0>K1`, and `m>0`, `u=u0+m`, `C_A = u`; for the `n^{-2}` branch replace `kappa_j <= K1/n_{j-1}` by `K1/n_{j-1}^2` and use `C_B**`;
- `(M4)` the same constants hold uniformly on all intermediate non-Wilson tower laws `mu^{(j)}`;
- A' side conditions: diagonal-limit existence, nontriviality, uniform `Z`/AC regularity.

Then at every level `S(n_j,n_{j-1};u,C_B(n_{j-1}))` holds, the suffix products of `C_B` are at most `Gamma_inf(m) = prod_l (1+K0/n_l)(1+s x_l)/(1-x_l)` with `s=u0/m`, `x_l=K1/n_l` (or `x_l=K1/n_l^2` in the `n^{-2}` branch), and Corollary 102 gives

`BP(n_k, varpi),  varpi = min(1/2, 1/u) / Gamma_inf(m) = Phi(m)`,

since `min(varpi0,1/C_A) >= min(1/2,1/u)`. With the repaired A'/B2 side conditions, the continuum gap constants are

`m_*^{Cor102} = 16 varpi / (625 e^2 ell)`,  `m_*^{imp} = varpi / (16 e^2 ell) = (625/256) m_*^{Cor102}`.

The exact optimizer in `m` is: for `u>2`, the unique root `m*` of `q(m)=1`, where

`q(m) = u0 K1 (u0+m)/m * sum_{k>=0} 1/(m n0 2^k + u0 K1)`,

is strictly decreasing from `+infinity` to `0`; for `0<=a<1` the boundary `m=1-a` is optimal iff `q(1-a)<=1`, equivalently the exact threshold equation `u0(1+u0) K1 sum_k 1/(n0 2^k + u0 K1)=1`. At `a=0,n0=2` this is `sum_l K1/(2*2^l+K1)=1/2`, solved by `K_1^{*,ex}` in `(0.59417,0.59418)`. At the benchmark `(K0,K1,n0,a)=(0,1,2,0)`, `m*` is in `(1.400063625,1.400063626)` (from exact sign checks `q(a)>1>q(b)`), `Phi(m*)` is bracketed in `(0.063245731,0.063245733)` using the exact product bracket and the derivative envelope of `log Phi`, and `m_*^{Cor102}`, `m_*^{imp}` are in `(1.0956e-4,1.0957e-4)`, `(2.6748e-4,2.6749e-4)` at `ell=2`.

### 3.3 Why the DAG is not circular

The only route to `TARGET_4D_SU2` runs through `TOWER_GAP`, which consumes `COR102_BOOTSTRAP` and `OPEN_A_PRIME`. `COR102_BOOTSTRAP` consumes `EXACT_PRODUCT` and `OPEN_H1`; `EXACT_PRODUCT` consumes `SHARP_CLOSURE`, `NMINUS2_CLOSURE`, and `OPEN_M`; `SHARP_CLOSURE` consumes `BLOCK_LEMMA` and `SCHUR_GRAM`. The restricted Corollary 166 partial result for `(H1)` is proved by one-link convolution contraction on the coarsest block-variable law and does not use Corollary 102 or the target `BP(n_k,varpi)`; the all-tori `(H1)` remains an external open leaf. No conditional node has an edge back into an open leaf or into a rank <= its own rank.

---

## 4. Exact `n^{-2}` branch and certified calibration

If the leakage bound is strengthened to `kappa <= K1/n^2` (`n^2>K1`), the same closure argument gives `C_B**(n) = (1+K0/n)(1+r K1/(n^2-K1))`. The exact dyadic product uses `x_l = K1/(2^l n0)^2 = K1/(4^l n0^2)`; at `a=0` the boundary criterion is `sum_l x_l/(1+x_l) <= 1/2`, i.e. `sum_l K1/(4*4^l+K1) <= 1/2` for the equality threshold at `n0=2`. `checks.py` section S2 certifies with exact `Fraction` partial sums and geometric tails:

- `K_1** in (2.0834, 2.0835)` at `(a=0,n0=2)`;
- `K_1**/K_1^{*,ex}` in `(3.506,3.507)`;
- exact `n0^2` scaling: at `n0=4` the threshold is in `(8.3336,8.3340)`;
- `K1=1` lies strictly between `K_1^{*,ex}` and `K_1**`; `K1=1/16` is strictly below `K_1**`.

**Single-edge Hermite calibration (`PROVED` conditional/model only).** The isolated single-edge Hermite sector quantity `sectorKappa(p,delta)=q delta^2/(1+delta+q delta^2)` with `q=p(1-p)` is maximized at `p=1/2`, giving `1/(16n^2+8n+1)=1/(4n+1)^2 <= 1/(16n^2)` at `delta=1/(2n)`; the intermediate expression `1/((n')^2+2n'+1)` in the prior P1 report is a typo (`1/25` at `n'=4`), while the true value is `1/81` and the final bound is unchanged. Substituting the sector scale `K1=1/16` into the `n^{-2}` branch with `K0=0, a=0` and boundary `m*=1,u*=2` yields `Gamma_inf = prod_l (1+x_l)/(1-x_l)`, `x_l = 1/(16 n0^2 4^l)`, `Phi = 1/(2 Gamma_inf)`. `checks.py` section S5 certifies:

| `n0` | `Gamma_inf` bracket | `Phi` bracket | `m_*^{Cor102}` (ell=n0) | `m_*^{imp}` (ell=n0) |
|---:|---|---|---|---|
| 2 | `(1.04254, 1.04256)` | `(0.4795, 0.4797)` | `(8.30e-4, 8.32e-4)` | `(2.027e-3, 2.030e-3)` |
| 4 | `(1.01046, 1.01048)` | `(0.4948, 0.4949)` | positive, bracketed | positive, bracketed |

This is a conditional calibration: it does not assert that actual Wilson or intermediate laws satisfy `kappa<=1/(16n^2)`, `beta0<=1+K0/n`, or the fixed-margin condition. Those all-f estimates remain `OPEN`.

---

## 5. Corollary 102 constant ceiling (`PROVED` exact rational certificate)

For `varpi0<=1/2`, literal Corollary 102 has `varpi<=1/2` for every `C_A>0, Gamma>=1`, hence `m_*^{Cor102} = 16 varpi/(625e^2 ell) <= 8/(625e^2 ell)`. With `x=9/3416`, `x - x^2/2 = 61407/23338112`, and `log(3425/3416)=log(1+x) > x - x^2/2`. Using the exact rational lower bound `e > E_lo = sum_{k=0}^{30} 1/k!`, `checks.py` section S4 certifies the exact rational inequality

`8/(625 e^2) < 8/(625 E_lo^2) < 61407/23338112 < log(3425/3416)`,

so literal Corollary 102 cannot reach the Smith direct-chain constant `log(3425/3416)/ell` for any `ell>0`: matching it would require `varpi_req = 625 e^2 log(3425/3416)/16 > 1/2`, which is impossible. The repaired A'/B2 constant gives ideal maximum `1/(32e^2 ell) > log(3425/3416)/ell`, but requires `varpi >= 16 e^2 log(3425/3416)` in `(0.311,0.312) < 1/2`; the exact `K1=1` benchmark `Phi` in `(0.063245731,0.063245733)` and the `K1=1/16` conditional calibration `Phi<0.480` are both below this threshold. This is a constant comparison, not a Wilson obstruction.

---

## 6. Counterexamples and obstruction audit

1. **General-block Schur identity (`COUNTEREXAMPLE`):** `beta=2<8/3=beta0/(1-kappa)` for `A=D=I2`, `C=diag(1/2,0)`, `Bc=diag(1,2)`; scalar blocks satisfy equality identically. Only `<=` is used in the closure.
2. **Non-scalar Gram gap (`PROVED`):** `beta(2)=6/5<60/49` with gap `6/245` on the diagonal 4x4 example above; scalar blocks attain the upper bound, so no general-block refinement beyond `beta(C_A)` follows from the three scalar norms alone.
3. **Fixed margin at `C_A^0=1` (`COUNTEREXAMPLE`/`PROVED` obstruction):** at product Haar `alpha>=n/(n+1)` (single-fine-plaquette trial; exact rational check `n/(n+1)>1-1/n`), so `alpha<=1-m` fails for every `m>0` once `n` is large. The Gram route must use `C_A^0=1+a` with `a>0`; the all-f fixed-margin bound `alpha<=1+a-m` along the actual weak-coupling tower remains `OPEN`.
4. **Vanishing margin (`COUNTEREXAMPLE`):** with `u=2`, `K0=0`, `K1=1`, `alpha_n=u-1/n^2`, `beta0=1`, `kappa=1/n^2`, the scalar block with `A=1`, `D=1/[alpha_n(1-kappa)]`, `C^2=kappa D`, `B=beta0` has `C_B^{min}(n)=beta+delta^2/(u-alpha_n)`. At `n=10` this is exactly `299/99>3`, and `C_B^{min}(n)->1+u K1=3`; hence no `C_B=1+K/n` can hold for all large `n` from `alpha<u` without a uniform margin or a quantitative gap.
5. **Corollary 102 ceiling (`PROVED`):** see Section 5; literal Corollary 102 cannot match the Smith direct-chain constant for any `ell`.

---

## 7. Ledger adjudication (C07)

| Item | Status at checkpoint | Reason / exact open leaf |
|---|---|---|
| L1: actual-Wilson all-f level-uniform Gram inequality and `(M1)-(M4)` | `OPEN` (actual Wilson); algebra `PROVED` | Algebra chain proved; exact failing leaves are all-f `(M1)` `beta0<=1+K0/n`, `(M2)` `kappa<=K1/n` (or `/n^2`), fixed-margin `(M3)` `alpha<=1+a-m` with `a>0`, and `(M4)` intermediate-law uniformity. `C_A^0=1` and vanishing margin are obstructed as above. |
| L2: cross-leakage and optimized K0,K1; finite-n exact product optimizer and Wilson instantiation | algebra `PROVED`; Wilson instantiation `OPEN` | `delta^2<=alpha*beta*kappa`, exact product optimizer, and thresholds are proved/rechecked; a concurrent finite-level optimizer and joint `(K0,K1)` frontier lane is tracked separately and not duplicated here; actual-Wilson instantiation needs `(M1)-(M4)`. |
| L3: `n^{-2}` branch, fixed margin `(M3)`, boundary thresholds with exact constants | `PROVED` algebra + certified thresholds; Wilson `OPEN` | `C_B**` proved; exact brackets `K_1**` in `(2.0834,2.0835)`, ratio in `(3.506,3.507)`, `n0^2` scaling; `K1=1/16` conditional calibration; fixed-margin `C_A^0=1` obstruction proved. Wilson all-f `kappa<=K1/n^2` and fixed-margin estimates remain `OPEN`. |
| L4: full Corollary 102 chain with sharp constants and non-circular DAG | `PROVED-CONDITIONAL` | 11-node acyclic DAG certified by rank, Kahn, sink, and open-leaf checks; all constants recomputed; only open leaves are `(H1)` all-tori, `(M1)-(M4)`, and A' diagonal-limit/regularity/nontriviality. |
| L5: coarse `(H1)` all tori and A' diagonal limit, regularity, nontriviality | `OPEN` | Only the restricted Corollary 166 window (`k>=12`, `0<=beta_W<=k+2`, `L<=exp(2^k/(17k))`) is available; all-tori `(H1)` and Def. 44 A' limit/nontriviality/regularity are unproved. |
| L6: SDPI for intermediate non-Wilson block laws and uniformity `(M4)` | `OPEN` | Exact for product Haar/Haar refinements; top-Wilson strong-coupling step gives only scale-independent `C_A,C_B=1+O(beta_W)`, which cannot iterate because intermediate laws are non-Wilson; no all-f `1+K/n` bound or uniformity. |
| L7: finite-n/Gram/Gaussian/character testbeds and separators; no toy-to-Wilson leak | `PROVED` testbeds; scope-separated | Scalar extremizer, 4x4 Schur example, non-scalar gap, vanishing-margin family verified in `checks.py`; Gaussian/character testbed results (product-Gaussian coherence `C=1`, dense RP Gaussian counterexample, SU(2) character formulas) keep explicit model labels; no toy-to-Wilson transfer. |
| L8: bridge to C05/C06/C08/E and exact missing Wilson estimates | `OPEN` | Exact missing estimates are `(M1)-(M4)`, all-tori `(H1)`, A' diagonal limit/nontriviality/regularity, i.e. the conditional theorem's open leaves. |

Two concurrent campaign lanes (a finite-level optimizer/joint `(K0,K1)` frontier claim and a hostile audit claim) are recorded in the campaign board but not adjudicated here because their reports had not landed at this checkpoint; no results are attributed to them.

---

## 8. Reproducibility, files, and credit

`checks.py` is pure Python 3 standard library, deterministic, reads no files, and uses exact `Fraction` arithmetic throughout; infinite products/series are bracketed with explicit geometric tail bounds. Run `python3 checks.py`; `checks.log` records **69 PASS / 0 FAIL**. Sections: S0 DAG rank/acyclicity/sink/open-leaf certificates; S1 scalar extremizer, determinant signs, 4x4 Schur counterexample, non-scalar Gram gap; S2 exact `K_1^{*,ex}` and `K_1**` brackets, ratio and `n0^2` scaling; S3 exact `q(m)` sign bracket, `Gamma(m)` product bracket, `Phi(m*)` bracket and derivative envelope; S4 exact `e` rational bounds, Corollary 102 gap brackets, ceiling certificate and threshold brackets; S5 `K1=1/16` conditional calibration; S6 vanishing-margin and `C_A^0=1` obstruction checks.

External context and credit (not mathematical inputs; no unlicensed material copied): Shoal `shoal/yang-mills-mass-gap` issues #8/#11; October 2026 Yang-Mills package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit or mass gap); Alpoge-Sussman (cite only, no license); KITP statements 3/4; `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; strong-coupling area law only); Yi Yu Zenodo 25530047 (cite only, no license; rational-certificate style only). Internal prior-wave algebra (sharp block lemma, closure, exact-product optimizer, finite-n threshold, general-block Gram threshold, Lean sharp-converse and sector erratum, Corollary 102/Theorem 101 statements) is credited through the campaign ledger and prior reports; no files were copied. Labels: `PROVED` for exact algebra and certified rational inequalities; `PROVED-CONDITIONAL` for the Corollary 102 consumer chain; `NUMERICAL` for the decimal displays of exact bracketed values; `COUNTEREXAMPLE` for the strict general-block identity, non-scalar gap, vanishing margin, and `C_A^0=1` obstruction; `OPEN` for all actual 4D SU(2) Wilson and continuum targets.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
