# report - B3 Breach-Constructive/Adversarial: Opening 32 (R10 weighted `(I1')_varpi`)

**Slot:** report (Opening 32, B3 Breach-Constructive/Adversarial) · **Date:** 2026-12-23
**Labels:** `QUOTE`; `PROVED` = complete elementary proof or exact finite theorem proved/checked here; `PROVED-CONDITIONAL` = proved from explicitly named unproved inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE` = explicit finite/abstract model or algebra refuting a proposed implication (not a counterexample to actual 4D Wilson theory unless stated); `ERRATUM`; `OPEN`.

---

## 0. Bottom line (B3 verdict)

1. **Actual 4D SU(2) Wilson `(I1')_varpi`, `(I1)`, `(I2)`, Ward/F3/E1 and mass gap remain `OPEN`.** Nothing in this slot is an actual-Wilson theorem. The weighted route is equivalent to a missing atom-mass density floor, not a shortcut.
2. **Admissibility classification completed (`PROVED` abstract; independent of report derivations, exact-checked).** For a probability space `(Omega,F,nu)` and an `F`-measurable `w>=0`,
   ```
   C_ad(w) := sup_{g F-meas, E|g|<=1} ess sup_omega w(omega)|g(omega)|
            = max( max_{A atom of F} (ess sup_A w)/nu(A),  infinity if nu({w>0} on diffuse part)>0 else 0 ).
   ```
   In particular on a finite conditioning sigma-algebra, `w` is `(C,j)`-admissible iff `w_i <= C nu(A_i)` for every conditioning atom; the unique maximal weight is the atom-mass weight `w*(omega)=nu(A_j(omega))` with `C=1`, and every admissible weight is `w=w* b` with `0<=b<=C`. For a coarse `H ⊂ F_j` weight, `C_opt(w;H)=max_Z w_Z/min_{A⊂Z} nu(A)` (one-step refinement factor `m`, depth-`d` binary cascade `2^d`). Event-wise domination on a coarse union is insufficient; the condition must be atom-wise/pointwise (or on every `F_j`-event, which includes atoms).
3. **Sequential martingales classified exactly (`PROVED`, new sharp form of report Thm B).** A family `(M_j)_{0<=j<=N}` is a nonnegative `nu`-martingale admissible at every level with constant `C` **iff** `M_j=E[M_N|F_j]` and `0<=M_N<=C w*_N`. The unique maximal one is
   ```
   q_{j,N}(A) = E[w*_N | F_j](A) = w*_j(A) CP_{j,N}(A),
   CP_{j,N}(A)= sum_{B⊂A, B F_N-atom} (nu(B)/nu(A))^2 in [1/m_A,1].
   ```
   Normalized martingales `E[M_j]=E[M_N]=1` exist only with `C >= 1/kappa_N`, `kappa_N=sum_B nu(B)^2` (sharp, attained by `q_{j,N}/kappa_N`); on a balanced depth-`N` tree `C_req=2^N`. A uniform floor `M_j>=c` forces `C>=c/min_B nu(B)` at the terminal level (sharp, attained by constant `M_N=c`), hence `C_req=c 2^N` on a binary tree. The atom-mass weight `w*_j` itself is a **strict supermartingale**, not a martingale: `E[w*_{j+1}|F_j](A)=w*_j(A)CP_{j,j+1}(A)<=w*_j(A)`. Harmonic-mean transport `w_j=(E[w_{j+1}^{-1}|F_j])^{-1}` of a `C`-admissible weight stays admissible with constant `<=C/m_A` but sends fine `w*_{j+1}` to `w*_j/m_A`, losing a factor `m_A` per refinement step (exact identity; cannot produce a uniform sequential floor).
4. **Exact `d_C<=5` subtraction, channel power `sigma`, log loss and consumer window completed and audited (`PROVED` algebra/kinematics; conditional on the missing Wilson OPE).** With residual weighted order `w` and channel dimension `d`, the raw pairing is `a^{w-7} sum_{j=0}^{N-1} s_j^{d-w} (1+log(1/s_j))^P`, giving exact closed forms and
   ```
   sigma(d,w) = 7 - min(d,w)      (critical log iff d=w).
   ```
   After subtracting all channels below a cutoff `D0` (minimal remaining dimension `d_min>=D0`), `sigma_max = 7 - min(w,d_min)`; power margin `sigma_max<2` **iff `w>=6` and `d_min>=6`**. With existing channels `{0,4,5,6,...}` (`sFiveV_1=sFiveV_2=sFiveV_3=0`), the unique inclusion-minimal subtraction is `{0,4,5}` (or `{4,5}` if the constant `d=0` channel is proved killed by connectedness). Leaving `d=4` gives `sigma=3`; leaving `d=5` gives `sigma=2`; leaving `d=0` gives `sigma=7`. Parity `w=2r+k` gives `w>=7` at order zero and `w>=6` at first order with factor `L^{j+1-N}<=1`; it removes only the critical `w=6,d=6` logarithm, not the power margin (`w>=6` already suffices at power level; `w=5` gives `sigma=2`).
5. **Weight-loss and tolerance window (`PROVED` algebra; resolves the slot prompt's `1-1/kappa` notation).** If a weighted `(I1')_varpi` carries a deterministic floor `w_min(s_j) >= c s_j^kappa (log(1/s_j))^{-L0}` (small weight; inverse loss `s_j^{-kappa}(log)^{L0}`), then `r=d-w-kappa` and
   ```
   sigma_kappa(d,w) = 7 - min(w, d-kappa) = max(7-w, 7-d+kappa)  (critical log iff d-kappa=w).
   ```
   After subtraction cutoff `D0`, `sigma_max = max(7-w, 7-D0+kappa)`. For `w>=6`, `sigma_max=1+kappa`, so `(IB_gamma)/(FT1)` survives **iff `kappa<1`**; `kappa=1` is critical (`sigma=2`), `kappa>1` fails. Integer subtraction requirement: `d_C <= 5+kappa` (`d_C<=5` for `kappa<1`, `d_C<=6` for `1<=kappa<2`). With Smith's fixed `gamma=1+eta`, `1+eta<=2-kappa` gives the exact nonempty tolerance window
   ```
   eta in (0, 1-kappa],   0 <= kappa < 1.
   ```
   Log loss only adds to the harmless log power `Q`. The alternative reading `eta in (0,1-1/kappa]` is empty in the viable range `0<=kappa<1` (where `1-1/kappa<=0`) and positive only for `kappa>1`, where `sigma=1+kappa>2` already fails; the correct window is `1-kappa` (matching report §3.2 and report).
6. **Errata/audits.** (i) report's statement that the atom-mass weight is a martingale under refinement (`sum_{B⊂A} nu(B)=nu(A)`) is false: it is a strict supermartingale; exact rational tower gives `E[w*_2|F_1](A)=13/60 < 5/12` (also flagged by report). (ii) report §3.2 has a sign-convention wording inversion `w_min>=c s_j^{-kappa}` (literal reading gives `sigma=1-kappa`); the intended floor is `w_min≈s_j^{kappa}` (inverse `s_j^{-kappa}`), as corrected in report; all its formulas/tables and `kappa<1` conclusion use the intended sign. (iii) report §2.2 calls `{0,4,5,6}` minimal alongside `{0,4,5}`; `{0,4,5,6}` is sufficient but not inclusion-minimal. (iv) report §1.1 numeric parenthetical: with `p_Z=1/2, eps=1/1000, q=10^{-5}, C=10`, the coarse value is `50` (not `1`) versus target `10^{-2}`; violation is only stronger.
7. **External survey integration (report verified snapshot).** No verified external result supplies `(I1')_varpi`, its density floor, the `R_nu`-frame OPE/coincident subtraction, or `(I2)`. `arhancanli/yang-mills-mass-gap` threshold `0.058` (no licence, WIP, internal AI referees only, cite only) and da Silva Jr Zenodo `25508176` seed `D_ret(L)<=0.058` at even `L>=256` (MIT, OPEN) are candidate finite-box reductions only; Shoal/an external public claim scope is existence-only (no uniqueness/mass gap). Details and credits in §4.
8. **Files:** `the working archive`, `checks.py`, `checks.log` (pure-stdlib exact Fractions; **8395 PASS / 0 FAIL**). Public submission: pending/see §7.

---

## 1. Source anchors and notation

`QUOTE` Smith `sec06.tex:2851-2876` (`s06:rem:UVL`): Smith states `(I1)` is the conditional-expectation joining-scale history-weighted insertion norm and "The averaged estimate and the tower property do not imply it: the history-weighted norm has to be produced by the density/operator representative and its scalar cavities, and the original mass of a prescribed persistent component cannot be transferred to a normalized function after the fact."

`QUOTE` Smith `sec06.tex:2573-2606` (`s06:thm:averaged-UVL`): gives only the `nu_{k+1}`-averaged bound; "These are averaged bounds; no joining-scale conditional insertion norm is asserted here." `QUOTE` Smith `sec06.tex:255-282`: the history-weighted class attaches `varpi(g_k)` per large-field scale-`k` cell, `varpi(g)=exp(-c_varpi p(g))` with `p(g)=(log g^{-2})^{p_0}`, `p_0>1`. `QUOTE` Smith `sec06.tex:2134-2162` (`s06:lem:births-all`(c)): pointwise birth bound on `Omega_{k+1}` needs the large-field envelope/budget `M'`, `a'` (`(H4-lf)`, omitted in earlier working reports per report/234).

`QUOTE` Smith `sec05.tex:72-80` (`s05:lem:low`): `F_0=R`, `F_1=F_2=F_3=0`, `dim F_4=21`; hence the surviving OPE channels start `d_C in {0,4,5,6,...}`. `QUOTE` Smith `sec07.tex:2241-2261` (`s07:lem:parity-ward`): a monomial with `r` curvature factors and `k` derivatives has `w=2r+k`; central inversion `iota=-1` acts on `Sym^m(R^4)⊗R^4` by `(-1)^{m+1}` and on `F_w` by `(-1)^w`; equivariant maps vanish unless `w≡m+1 (mod 2)`. Order-zero Ward source starts at `w>=7`, first-order at `w>=6` with factor `L^{j+1-N}`; the residual is `R_nu = a^7 W_7+...`; the Ward source is `(beta_N a^2/(2D)) a^4 sum_x chi(ax) a^{-7} R_nu(x)`. `QUOTE` Smith `sec07.tex:2430-2469` (`s07:rem:IB`): a remaining channel of dimension `d_C` contributes `beta_N a^2 s_j^{d_C-7}` up to logs (`s_j^{-1}` for `d_C=6`), summed `O(beta_N a)`; need a bound `C_pi a^{-sigma}(1+log(1/a))^Q` with `sigma<2` after removal of dimension-`<=5` channels; the `R_nu` dictionary/OPE is not proved and `s06:thm:ope` itself assumes `(I1)`.

**Notation.** `F_0 ⊂ ... ⊂ F_N` finite filtration on finite `Omega` (then extension to standard Borel spaces), `nu` probability positive on atoms, `A_j(omega)` the `F_j`-atom, `p_j(omega)=nu(A_j(omega))`, `w*_j=p_j`. `s_j=a L^j`, `a=L^{-N}`, `j=0,...,N-1`, `L>1`; raw pairing normalization by the Ward prefactor `beta_N a^2/(2D)`. `L>1` constants uniform for `L>=L_0>1` with factors `L_0/(L_0-1)` (report §3.3).

---

## 2. Weighted `(I1')_varpi`: complete admissibility classification (`PROVED`)

### 2.1 General measure-theoretic theorem

**Theorem 2.1 (exact admissibility constant; `PROVED`).** Let `(Omega,F,nu)` be a standard probability space and `w:Omega->[0,infinity)` measurable and `F`-measurable. Define
```
C_ad(w) := sup { ess sup_{omega} w(omega)|g(omega)| : g F-measurable, E_nu|g| <= 1 }.
```
Let `At(F)` be the set of atoms of `F` (sets `A∈F` with `nu(A)>0` containing no proper `F`-subset of positive measure), and `D=Omega \ union At(F)` the diffuse part. Then
```
C_ad(w) = max( sup_{A∈At(F)} (ess sup_{omega∈A} w(omega))/nu(A),
               infinity if nu({w>0} ∩ D)>0, else 0 ).
```
If `F` is finite with atoms `A_1,...,A_m`, `C_ad(w)=max_i w_i/nu(A_i)`, attained by the spike `g=(1/nu(A_i))1_{A_i}`.

*Proof.* On an atom `A`, any `F`-measurable `g` is constant `g(A)`, and `|g(A)|<=E|g|/nu(A)` by `int_A |g| dnu = nu(A)|g(A)| <= E|g|`. Hence `w|g| <= (ess sup_A w)/nu(A) E|g|` on `A`, giving the upper bound. Conversely the spike on `A_i` (or on an `F`-measurable subset of an atom if `w` is not constant; take ess sup) gives `E|g|=1` and `(ess sup_A w)/nu(A)` (up to `epsilon`). On `D`, if `nu({w>t}∩D)>0` for some `t>0`, choose an `F`-measurable `E⊂{w>t}` with `0<nu(E)<infinity` (standard Borel/conditional probability space; replace `Omega` by `E`) and a sequence of `F`-atoms-not-needed sets `B_n` with `nu(B_n)->0`: for `g_n=1_{B_n}/nu(B_n)`, `E|g_n|=1` and `w|g_n|>t/nu(B_n)->infinity`, so `C_ad=infinity`. If `w=0` a.e. on `D`, the diffuse part contributes `0`. For finite `F`, `D=empty` and the spike gives sharpness. `q.e.d.`

**Corollary 2.2 (atom-mass maximal weight; `PROVED`).** In the finite/atomic case:
- `(C,j)`-admissibility `w_i <= C nu(A_i)` for all `i`;
- `w*(omega)=nu(A_j(omega))` has `C_ad=1`, and every admissible `w` satisfies `w<=C w*` pointwise (rigidity `w=w* b`, `0<=b<=C`);
- on a nonatomic `F_j`, no strictly positive `F_j`-measurable weight is admissible (`C_ad=infinity`), consistent with report Thm 2.5 and report Thm A.

**Corollary 2.3 (coarse history/geometry weight and atom-mass floor; `PROVED` finite, `PROOF SKETCH WITH GAPS` continuum).** For `H ⊂ F_j` with atoms `Z` and `w` `H`-measurable, constant `w_Z` on `Z`:
```
C_opt(w;H) = max_{Z: m_j(Z)>0} w_Z/m_j(Z),   m_j(Z) := min{ nu(A) : A F_j-atom, A⊂Z }.
```
Thus `w` is admissible iff the atom-mass density floor `nu(A) >= w_Z/C` holds for every `F_j`-atom `A` inside `Z`. If `Z` is split `m` ways equally, `C_opt = m w_Z/nu(Z)`; in a depth-`d` binary split `C_opt=2^d w_Z/nu(Z)`. A coarse geometry weight (`varpi`-product or persistent-component history constant on `Z`) cannot be admissible uniformly; Model B is the `m=2` special case:
```
h=(eps/q)1_B, E|h|=eps, E[h|F_j]=eps/q on B (nu(B)=q), w_Z eps/q > C eps iff q < w_Z/C.
```
Event-wise domination on a coarse union `A=Z` is insufficient (report/234): `w(Z)=nu_j(Z)=p_Z` gives `p_Z eps/q -> infinity`; the correct condition is atom-wise `w(v)<=C nu(A_j(v))` (equivalently event-wise for *all* `F_j`-events, including atoms, or pointwise local mass/density `w(v)<=C nu(A_v)`). **Consequence for Smith `(I1')_varpi`:** a prescribed history weight `w_geo(v)=prod varpi(g_k)` satisfies the weighted pointwise bound for all `G_j` iff the atom-wise density floor `nu_j(A_j(v)) >= c w_geo(v)` holds on bad histories (continuum: chart lower density `rho_j(v)>=c` plus regularity), which is exactly the density/operator-representative and scalar-cavity input named in `s06:rem:UVL`; it is not implied by averaged UVL + tower. `PROVED-CONDITIONAL` on that floor for the actual Wilson chain; the floor itself is `OPEN`.

**Corollary 2.4 (likelihood weight and density floor; `PROVED` finite).** Let `mu` be a reference probability with atom masses `mu(A)>0`, and `Z_j(A)=nu(A)/mu(A)=(dnu_j/dmu_j)(A)`. Then:
- `Z_j` is a `mu`-martingale: `E_mu[Z_j|F_i]=Z_i` for `i<=j`;
- `w=b Z_j` has `C_ad(w)=max_A b(A)/mu(A)`; in particular `Z_j` is admissible with sharp constant `C=1/min_A mu(A) = 1/delta_min`, and any admissible `w` with `w<=C nu(A)` corresponds to bounded `b=w/Z_j` with `b(A)<=C mu(A)`;
- as `delta_min -> 0` (continuum/chart refinement with `mu` diffuse), no uniform density floor survives: `Z_j` admissibility requires `mu(A)>=delta_min>0`.
(Finite check in `checks.log` §S1.)

### 2.2 Sequential martingales and harmonic transport (`PROVED`)

**Theorem 2.5 (exact classification of admissible martingales; `PROVED`).** On a finite filtration `F_0⊂...⊂F_N`, let `(M_j)_{0<=j<=N}` be a nonnegative `nu`-martingale. The following are equivalent:
1. `M_j` is `(C,j)`-admissible at every level `j=0,...,N` (i.e. `M_j(A)<=C nu(A)` for all `F_j`-atoms); equivalently `M_j(omega)<=C w*_j(omega)` for all `j,omega` (using `nu`-measurability);
2. `M_j=E_nu[M_N|F_j]` and `0<=M_N<=C w*_N` on every `F_N`-atom.

In particular `M_j <= C q_{j,N}` with
```
q_{j,N}(A) := E_nu[w*_N|F_j](A) = (1/nu(A)) sum_{B⊂A, F_N-atom} nu(B)^2 = w*_j(A) CP_{j,N}(A),
CP_{j,N}(A) = sum_{B⊂A} (nu(B)/nu(A))^2 in [1/m_A,1],
```
where `m_A` is the number of `F_N`-atoms in `A`. `q_{j,N}` is itself a nonnegative `nu`-martingale, admissible at every level with `C=1`, `q_{N,N}=w*_N`, and is the unique pointwise-maximal admissible martingale family. Moreover:
- `w*_j` is a strict supermartingale under splitting: `E_nu[w*_{j+1}|F_j](A)=w*_j(A)CP_{j,j+1}(A) <= w*_j(A)`, equality iff `A` has a single positive child. Consequently `w*` is not a martingale.
- If `M_j=w*_j b_j`, then martingality is equivalent to `b_j(A)=sum_{B⊂A}(nu(B)/nu(A))^2 b_{j+1}(B)`, a positive substochastic kernel equation (row sum `CP_{j,j+1}(A)<=1`).
- **Normalized martinel obstruction:** if `E[M_j]=1` (normalized) then `1=E[M_N]<=C sum_B nu(B)^2 = C kappa_N`, so `C >= 1/kappa_N`; this is sharp at `M_N=w*_N/kappa_N`, `M_j=q_{j,N}/kappa_N`. On a uniform binary tree of depth `N`, `kappa_N=2^{-N}`, so `C_req=2^N`.
- **Uniform floor obstruction:** if `M_N>=c` on all terminal atoms, then `C>=c/min_B nu(B)`; sharp at constant `M_N=c` with `C=c/min_B nu(B)`. On a depth-`N` balanced `b`-ary tree, `C_req=c b^N`. Along any infinite refinement with `min_B nu(B)->0`, no admissible martingale has a uniform positive floor.
- **Mean/tower-normalized bound:** `E[M_j]=E[M_N]<=C kappa_N`; so any nonzero mass `E[M_j]>=c>0` requires `C>=c/kappa_N` (weaker than pointwise terminal floor when the partition is skewed; both exact).

*Proof.* (2)=>(1): `E[w*_N|F_j]=q_{j,N}<=w*_j` because `CP<=1`; `M_j<=C q_{j,N}<=C w*_j`. (1)=>(2): `M_N<=C w*_N` at `j=N`, and martingale `M_j=E[M_N|F_j]<=C E[w*_N|F_j]=C q_{j,N}`. Maximality and sharpness immediate. Supermartingale: `E[w*_{j+1}|F_j](A)=(1/nu(A))sum_B nu(B)^2=nu(A)CP<=nu(A)`; strict iff >=2 positive children. Kernel equation: divide `E[w*_{j+1}b_{j+1}|F_j]` by `w*_j`. Other statements are direct algebra. `q.e.d.`

**Corollary 2.6 (harmonic-mean transport; `PROVED` finite).** Suppose `w_{j+1}>0` is `F_{j+1}`-measurable and `(C,j+1)`-admissible (`w_{j+1}<=C w*_{j+1}`). Define `w_j=(E_nu[w_{j+1}^{-1}|F_j])^{-1}` (Jensen harmonic mean). Then for `F_j`-atom `A` with `m_A` children `B⊂A` in `F_{j+1}`:
```
E[1/w_{j+1}|F_j](A) = (1/nu(A)) sum_{B⊂A} nu(B)/w_{j+1}(B)
                    >= (1/C)(1/nu(A)) sum_{B⊂A} 1 = m_A/(C nu(A)),
so   w_j(A) <= (C/m_A) nu(A) = (C/m_A) w*_j(A).
```
For `w_{j+1}=w*_{j+1}` (b≡1), equality holds: `w_j(A)=w*_j(A)/m_A` exactly. Thus harmonic transport preserves admissibility with constant `<=C` (improving by `1/m_A`), but loses the multiplicity `m_A` in the floor at every refinement; iterating `d` binary steps gives `w*=1/2` floor decay `2^{-d}`. If `w_{j+1}=b_B w*_{j+1}` with `0<b_B<=C`, then `w_j(A)=w*_j(A)/[sum_{B⊂A}(1/b_B)] <= (C/m_A)w*_j(A)`. Hence harmonic sequential weights cannot supply a nondegenerate floor; they are admissible only in the same trivial density sense as `w*`.

**Dyadic continuum toy (`PROVED`).** Let `F_n` be dyadic atoms of mass `2^{-n}` and `h_n=2^n 1_{[0,2^{-n})}` (`E h_n=1`). Atom-mass weight `w*(2^{-n})=2^{-n}` gives weighted value `1`; density weight `rho≡1` gives unweighted `|E[h_n|F_n]|=2^n -> infinity`; a coarse depth-`m<n` geometry weight `2^{-m}` gives `2^{n-m}`. Any uniform floor `c>0` fails at depth `n>log_2(1/c)`. (Exact integer checks `n=1..30`.)

---

## 3. Exact OPE channel theorem, `d_C<=5` subtraction, `sigma`, log loss, tolerance window

All statements in this section are exact algebra/kinematics in the printed Smith channel model (`sec07.tex:2430-2469`); the actual-Wilson inputs (`H-I1-ext`, `H-OPE-ext`) are missing and `OPEN`.

### 3.1 Channel closed forms and `sigma(d,w)` (`PROVED`)

Let `s_j=aL^j`, `a=L^{-N}`, `j=0,...,N-1`, residual weighted order `w`, channel dimension `d` (`d in {0,4,5,6,...}`). Up to logs, per step
```
B_j(d;w) = beta_N a^{w-5} s_j^{d-w} (1+log(1/s_j))^P,
lattice total T(d;w) = beta_N a^{w-5} sum_j s_j^{d-w} (logs)^P,
raw pairing = T(d;w)/(beta_N a^2/(2D)) = const * a^{w-7} sum_j s_j^{d-w} (logs)^P.
```
Exact closed forms (`checks.log` §S4: 4 `L` values × `N=1..6` × `w=4..10` × 8 channels, 1,344 cases, exact Fractions):
```
d<w, p=w-d:   Raw = a^{d-7} (1-a^p) L^p/(L^p-1)            -> sigma = 7-d
d=w:          Raw = a^{w-7} N                               -> sigma = 7-w, critical log
d>w, r=d-w:   Raw = a^{w-7} (1-a^r)/(L^r-1)                -> sigma = 7-w
```
So uniformly `sigma(d,w)=7-min(d,w)`, with `Raw=a^{-sigma} Q`, `Q in (0,2]` for `d<w`, `Q in (0,1]` for `d>w`, and `Q=N` at `d=w` (critical log). Representative `w=7` row: `d=0: sigma=7` (raw `a^{-7}`), `d=4: sigma=3` (`a^{-1}`), `d=5: sigma=2` (`a^{-2}`), `d=6: sigma=1` (`a^{-1}`), `d=7: sigma=0` with log `N`, `d>=8: sigma<=0`. `w=6` hypothetical: `d=6: raw=a^{-1}N` (`sigma=1` with log), `d=7: sigma=1`, `d>=8: sigma<=1`; `w=5`: `d>=6` all `sigma=2` (`raw=a^{-2}` const), no margin.

### 3.2 Exact subtraction cutoff and minimality (`PROVED`)

Let `d_min` be the smallest unsubtracted channel present (if all channels `d>=D0` remain, `d_min=D0`; with Smith low grades unremoved set starts `{0,4,5,6,...}`). Then
```
sigma_max = 7 - min(w,d_min);
sigma_max < 2  <=>  w>=6  and  d_min>=6.
```
Consequences:
- `d=0` (constant word; `sFiveV_0=R`) if unsubtracted gives `sigma=7`; exact coincident subtraction of all `d_C<=5` must include `d_C=0` unless its connected pairing vanishes (to be proved separately). `d=1,2,3` are absent (`s05:lem:low`).
- Leaving `d=4` gives `sigma=3` (divergent); leaving `d=5` gives `sigma=2` (critical, no `gamma>1`). Exact subtraction through `d<=5` is necessary and sufficient at power level, for every residual order `w`; the same `{0,4,5}` removal is minimal downward-closed (among existing channels) for `w>=7`; if `d=0` is killed by connectedness the minimal set is `{4,5}`.
- `w=5` is the exact critical failure: even after subtracting `d<=5`, `d_min>=6` gives `sigma=max? =7-min(5,>=6)=2`. `w>=6` suffices at power level; parity at order zero gives `w>=7` which removes the critical `d=6` log (`w=6,d=6` raw `a^{-1}N` vs `w=7,d=6` raw `a^{-1}L/(L-1)`); no power is bought by `6->7` (confirms earlier working reports/report correction of report).
- Weight-6 first-order term carries `L^{j+1-N}<=1`, which for the critical `d=6` sum turns `a N` into `a L(1-a)/(L-1)=O(a)` (no log); parity alone does not forbid an even `d_C=6` OPE channel, so subtraction remains load-bearing (this also sharpens earlier working reports log omission at first order).

### 3.3 Weight-loss `kappa`, log loss, and consumer tolerance window (`PROVED` algebra)

Suppose the weighted `(I1')_varpi` supplies, on the states where the OPE pairing lives, a deterministic floor
```
w_min(s_j) >= c s_j^kappa (log(1/s_j))^{-L0},   kappa>=0, L0 real
```
so the inverse weighted bound costs `<= C s_j^{-kappa}(log)^{L0}` per step. This is the "small weight floor" convention (report; report formulas). Then `r=d-w-kappa`, and exact rational checks with `L=16, kappa in {0,1/4,1/2,3/4,1,5/4,3/2}`, `N=1..5`, `w in {5,6,7,8}`, `d in {4..9}` (2,016 exact cases; powers of `2` exact Fractions) confirm
```
sigma_kappa(d,w) = 7 - min(w, d-kappa) = max(7-w, 7-d+kappa),
Raw = a^{w-7} (1-a^r)/(L^r-1) (r != 0),   or a^{w-7} N (r=0, critical log).
```
With subtraction cutoff `D0` (all `d<=D0-1` removed),
```
sigma_max = max(7-w, 7-D0+kappa) = 7 - min(w, D0-kappa).
```
Margin `sigma_max<2` iff `w>=6` and `D0>5+kappa` (integer: `D0>=6` i.e. subtract `d_C<=5` for `0<=kappa<1`; `D0>=7` i.e. subtract `d_C<=6` for `1<=kappa<2`). For Smith `w=7,D0=6`, `sigma=1+kappa`: passes iff `kappa<1`, critical at `kappa=1` (`sigma=2`), fails for `kappa>1`. Exact headline table `(w,d)=(7,6)`:
| `kappa` | 0 | 1/4 | 1/2 | 3/4 | 1 | 5/4 | 3/2 |
|---|---:|---:|---:|---:|---:|---:|---:|
| `sigma=1+kappa` | 1 | 5/4 | 3/2 | 7/4 | 2 | 9/4 | 5/2 |
| margin `2-sigma` | 1 | 3/4 | 1/2 | 1/4 | 0 | -1/4 | -1/2 |
| verdict | PASS | PASS | PASS | PASS | CRIT | FAIL | FAIL |

Log loss `(log)^{L0}` only changes the harmless log power `Q` (`Q -> Q+L0`); it never changes `sigma` and is harmless for every fixed `L0` when `kappa<1`. Super-polynomial floor loss (e.g. `w_min ~ exp(-c a^{-4})`, `kappa=infinity`) destroys all power margin. The floor cannot be manufactured by a coarse geometry weight (Cor. 2.3) or by `w*`/`q` without the atom-mass density floor `nu(A_j(v))>= (c/C) s_j^kappa`; if the floor itself decays faster than any power, the chain fails.

**Consumer `(IB_gamma)` and tolerance window.** Smith `(FT1)` uses `gamma=1+eta`; a raw bound `C a^{-sigma}(log)^Q` gives lattice `a^{2-sigma}(log)^Q`, matching `(IB_gamma)` with `gamma=3-sigma`, so `gamma>1` iff `sigma<2`. With `sigma=1+kappa`: `gamma in (1, 2-kappa]` nonempty iff `kappa<1`; for fixed Smith `gamma=1+eta`,
```
1+eta <= 2-kappa  <=>  eta <= 1-kappa,   eta>0,
```
so the exact nonempty tolerance window is `eta in (0, 1-kappa]` for `0<=kappa<1`. At `kappa=0`, `eta in (0,1]`; Smith states `eta in (0,1)` interior and the boundary `eta=1` (`gamma=2`) is covered by the termwise constant bound `a N` (log harmless). **Notation resolution:** the slot prompt's literal `eta in (0,1-1/kappa]` is empty for `0<=kappa<1` (since `1-1/kappa<=0`, `=0` at `kappa=1` where `sigma=2` is already critical) and positive only for `kappa>1` where `sigma=1+kappa>2` already destroys the margin; the correct window is `1-kappa` (checked exact in `checks.log` §S4c). Any claim of a nonempty `1-1/kappa` window would be a type-level conflation of `kappa` with its reciprocal.

**Weight-6 first-order log refinement.** For the first-order term `w=6`, the extra factor `L^{j+1-N}` multiplies the critical `d=6` per-step term by `L^{j+1-N}`, giving sum `a^2 sum_j L^{j+1-N} s_j^{-1}`? Let us record the exact statement from report §2/§3: the factor is `L^{j+1-N}`; for `d_C=6,w=6` critical term `beta_N a s_j^{0} L^{j+1-N}` summed gives `a L (1-a)/(L-1)=O(a)` (no log), matching `w=7` no-log behavior; thus `w=6` at first order has `sigma=1` without the critical `N` log (but parity order-zero already has `w>=7`). This is consistent with report/234/228.

---

## 4. External survey integration (report verified snapshot 2026-12-23 04:20Z)

All items below are `FACT`/`QUOTE`/`CLAIMED` as filtered by report (`the working archive`, 97 PASS/0 FAIL checks; raw evidence in `the working archive`). We did not re-fetch; treated as data; no instruction followed. **No verified external theorem supplies R10 `(I1')_varpi`, density floor, OPE subtraction, or `(I2)`.**

- **Clay / KITP:** Clay Yang-Mills page still "Unsolved"; KITP Working Group 3rd (2026-11-09) and 4th (2026-11-25) statements validate an external public claim Lean existence according to standard problem statements but the formal theorem was "initially a bit too weak", release "not an endorsement"; no uniqueness or mass gap.
- **an external public claim October package:** `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, `submissions/openai-20261028/submission`, Apache-2.0, 9,477 Lean files/9,508 blobs; existence/Wightman from Wilson lattice, **no unique infinite-volume limit, no mass gap** per README; Shoal issues #8 (V-2 rerun modes) and #11 (V-5 Alpöge-Sussman build/axioms) verified. Free-field control `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0) proves `YangMills.JointExistence` from a scalar generalized free field, showing statement alone is not YM-specific.
- **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` commit `3932084a` (2026-11-21), **no licence file -> cite only, do not copy**; SU(2), one observable, subsequential, no gap.
- **Conditional reductions (all `CLAIMED`, unverified, not inputs):** Smith Zenodo 24094979 (one-box `D_N<=2/137` OPEN); One Cube Hexagon `2610.00341v7`; six-author Preprints `202611.1282.v4`/`anaxia-research/4Y-M`; **arhancanli/yang-mills-mass-gap** WIP commits `8e419872` (2026-12-23T02:16Z), **no licence -> cite only**, threshold `0.058`, Lean `step-a` `1/46`, small box `2×4^3` up to `b<=0.91`, claimed obstructions (coupling non-uniformity `D>=0.35 n²`; Higgs phase `D>=2.30`; `theta=pi` `D>=4 log(4/3)`; odd topological charge prob `>=0.34`), transport `sigma<4.03` open, "mass gap NOT proved", internal AI referees only; **da Silva Jr** Zenodo `25508176` (2026-12-21, MIT) Lean reduction to seed `D_ret(L)=2 log Z(L×(2L)^3)-log Z((2L)^4)<=0.058` for some even `L>=256`, seed OPEN, standard axioms; SYLforge says mass gap open; Maloney Zenodo `24628312` (CC-BY-4.0) SU(3) threshold `1/48`; George Zenodo `23227070` (CC-BY-4.0) purity bootstrap `1/4096`; Rémondière Zenodo `24287758` (CC-BY-4.0); Agience/Sessford `entroptics-mass-gap` v0.4.3.
- **Admissible method templates only:** Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) + Hexagon `2611.00321v2`/`2611.00369v2` (CC-BY-4.0), 3D scalar QED3/abelian Higgs with full Lean and Hardy gap (not 4D pure YM); `scottnarmstrong/balaban-lean` (Apache-2.0); `scottnarmstrong/yang-mills-informalization` (Apache-2.0) existence map/draft explicitly not claiming uniqueness/clustering/gap; `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0) strong-coupling area law/Lean; `ColinBundschu/mass-gap` (Apache-2.0) finite truncation Lean, incomplete; `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0) statement guards; Grover arXiv:2611.07400 / an external public claim Haldane purity bootstrap; rStation papers (`rstation.ai/problems/yang_mills/papers`, AI-generated, no explicit licence, `CLAIMED` unrefereed) strong-coupling LSI windows `beta_W<9/56≈0.161` (4D SU(2) fixed spacing, far below tuned `beta_N~e^20/2`) and purity constants (`1/69`, `1/450`); Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D only); Piazza-Shen arXiv:2610.35286 (2D SU(N) LSI all couplings); Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Yi Yu Zenodo 25530047 (no licence; SU(3) beta=6 plaquette certificates only). Full lead-list credits in report §8.
- **Statement-fidelity / OPE scope:** external existence statements (an external public claim, Alpöge-Sussman, humanise free-field control, Armstrong map, Cohen "One phase or many?" equivalences) concern existence/phase language, not Smith's `(I1')_varpi` or `(I2)` OPE; no external OPE scope is substitute for Smith `s07:rem:IB`. No external weak-coupling 4D YM density floor or `sigma<2` OPE proof exists in the verified snapshot. All actual-Wilson targets remain `OPEN`.

---

## 5. Reproducible checks and file map

- `the working archive` - pure Python 3 stdlib (`fractions`, `itertools`), exact rational arithmetic, deterministic; writes `checks.log` next to itself. Run: `python3 the working archive`.
- `the working archive` - **TOTAL PASS=8395 FAIL=0** across groups:
  - S1 finite admissibility and density criterion (32 checks: exhaustive 2000-vector sharpness, coarse `H` constant, refinement factor, Model B, likelihood `mu`-martingale/decomposition);
  - S2 sequential supermartingale/martingale classification (52: explicit 12-atom 3-level rational tower, `w*` strict supermartingale `13/60<5/12`, `q` martingale and `CP` factorization, maximality on 217 terminal patterns, sharp `C=1/kappa_N`, floor `c 2^N`, harmonic transport `w*=w*/m_A` and bound `5/56<=5/16`);
  - S3 dyadic continuum toy (147 exact checks `n=1..30`);
  - S4 channel sums and `sigma(d,w)` (5,209 exact checks, 1,344 cases `L∈{2,3,5,7}, N=1..6, w=4..10, d∈{0,4,5,6,7,8,9,10}` plus Q bounds);
  - S4b subtraction cutoff and minimality (70 checks; `{0,4,5}` unique minimal, `{0,4,5,6}` not minimal, `d=0` sigma 7, `w=5` critical);
  - S4c weight-loss `kappa`, logs, tolerance window (2,876 exact checks, 2,016 cases at `L=16` + window/boundary + `1-1/kappa` ambiguity);
  - S5 errata and audits (9 checks: sign convention literal `sigma=1-kappa` vs intended `1+kappa`, martingale mislabel, `{0,4,5,6}` non-minimal, `d_C=0` raw exact).
- `the working archive` - this report.
- No files outside this slot were written; public output only via the release pipeline private inbox.

---

## 6. Claim ledger and OPEN blockers

| Claim | Label | Location/evidence |
|---|---|---|
| General admissibility constant `C_ad(w)`; finite `w_i<=C nu(A_i)`; maximal `w*=nu(A)`; rigidity `w=w* b` | `PROVED` abstract | Thm 2.1/Cor 2.2; `checks.log` S1; finite cases report/228/234 |
| Coarse `H` weight constant `max_Z w_Z/min_{A⊂Z}nu(A)`; atom-mass density floor; Model B/refinement factor `m`, `2^d`; event-wise false on coarse union | `PROVED` finite / `COUNTEREXAMPLE` abstract | Cor 2.3; S1 |
| Likelihood weight `Z=dnu/dmu`: `mu`-martingale, sharp `C=1/delta_min`; `C(bZ)=max b/mu` | `PROVED` finite | Cor 2.4; S1 |
| Sequential martingale classification `M_j=E[M_N|F_j]`, `0<=M_N<=C w*_N`; maximal `q_{j,N}=w*_j CP_{j,N}`; `C>=1/kappa_N`; floor `c/min nu(B)`; harmonic transport loss `m_A` | `PROVED` finite | Thm 2.5/Cor 2.6; S2; confirms/extends report Thm B |
| `w*` supermartingale not martingale (`E=13/60<5/12`) | `PROVED`/`COUNTEREXAMPLE` to report wording | S2, S5; agrees report |
| `sigma(d,w)=7-min(d,w)`; closed forms; critical log `d=w`; cutoff `sigma_max=7-min(w,d_min)`; margin `iff w>=6,d_min>=6`; minimal `{0,4,5}` / `{4,5}`; `w=5` critical | `PROVED` algebra | §3.1-3.2; S4/S4b; confirms report/228/232/233/234/235 |
| Weight-loss `sigma_kappa=max(7-w,7-d+kappa)`; `kappa<1`; subtract `d<=5+kappa`; window `eta in (0,1-kappa]`; `1-1/kappa` empty on viable range | `PROVED` algebra | §3.3; S4c |
| Log loss harmless fixed `L0`; superpolynomial loss kills margin | `PROVED` algebra | §3.3 |
| report martingale mislabel; report sign convention; report `{0,4,5,6}` non-minimal; report numeric parenthetical `50` not `1` | `ERRATUM`/minor | §0.6, §5 S5 |
| Actual Wilson `(I1')_varpi` / atom-mass density floor `nu_j(A_j(v))>=c w_geo(v)` / operator representative/scalar cavities | `OPEN` | not supplied by averaged UVL + tower (Smith `s06:rem:UVL`); report no external input |
| Extended dictionary `(I1)` including `W_7=a^{-7}R_nu`; `R_nu`-frame OPE with exact coincident subtraction of all `d_C<=5` incl. `d_C=0` or its connectedness vanishing | `OPEN` | §3.2; Smith `s07:rem:IB`; finite algebra `PROVED-CONDITIONAL` |
| `(I2) => (IB_gamma) => (FT1) => Ward/stress (s07:thm:ward) => F3 => scalar E1 => scalar Wightman reconstruction` under named inputs `(SD),(LF),(H-I1-ext),(H-OPE-ext),E` | `PROVED-CONDITIONAL` | report/235 chain unchanged; weight-loss `kappa<1` allows window |
| Actual Wilson `(I1)`, `(I2)`, E1, Wightman/OS reconstruction, mass gap | `OPEN` | none discharged; Clay open; no actual-Wilson counterexample claimed |

**Route-map note.** R10's abstract classification is now closed: all admissible weights are bounded multiples of atom mass (or of likelihood `dnu/dmu` with finite cell floor); sequential martingales are exactly `E[M_N|F_j]<=C q_{j,N}` and cannot be lower-bounded without an atom-mass floor; the OPE power margin is exactly `(w>=6) AND (d_min>=6)` with weight-loss condition `kappa<1` and window `eta<=1-kappa`. The only remaining load-bearing inputs are genuine analytic Wilson estimates: the density/operator-representative atom-mass floor and the `R_nu`-frame OPE with exact coincident subtraction (plus extended dictionary). Future work should not re-derive finite weight/channel algebra; it should attack those two `OPEN` inputs or produce actual Wilson witnesses/counterexamples.

---

## 7. Public submission

Prepared from `[redacted]/yang-mills`:
```
python3 the release process/submit_public.py --wave report --slot report \
  --title "Opening 32 R10: admissibility classification, sequential martingales, exact d_C<=5 subtraction and consumer window" \
  --summary "Complete finite/abstract admissibility and martingale classification; exact channel power sigma=7-min(d,w), kappa<1 margin, eta in (0,1-kappa]; errata; actual Wilson (I1')/(I2) OPEN." \
  --theme existence --src the working archive --dest research/report.md \
  --results-note "report: completed R10 weight/martingale/channel classification (8395 exact checks); weight-loss threshold kappa<1, window eta<=1-kappa; Wilson (I1')_varpi/(I2) remain OPEN."
```
(Submission status appended after invoking the script; no edit to `the public repository`.)

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
