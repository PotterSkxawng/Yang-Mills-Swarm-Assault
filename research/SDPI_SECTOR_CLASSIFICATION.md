# All-chaos exact classification in the product-Gaussian block model and certified legal-torus sectors

**Scope and labels.** This note is a finite-dimensional theorem in the 1D product-Gaussian block-average testbed of the SDPI literature (not a gauge/Wilson theorem; actual 4D SU(2) Wilson targets remain `OPEN`). Labels: `PROVED`, `COUNTEREXAMPLE`, `NUMERICAL`, `OPEN`.

## 0. Result at a glance

1. **All-chaos theorem at `(L,n)=(4,2)` (`PROVED`, exact rational).** For every Wiener-chaos degree `m>=1` and every block-degree sector of total degree `m`, the sector SDPI constants are functions of the support occupancy only, and their exact all-`m` suprema are
   \[
   \sup_{m\ge1}\beta=\frac{15}{14},\quad
   \sup_{m\ge1}\delta^2=\frac1{100},\quad
   \sup_{m\ge1}\varepsilon_D=\frac1{16},\quad
   \sup_{m\ge1}\ell=\frac1{48},\quad
   \sup_{m\ge1}\kappa=\frac1{71},
   \]
   with `alpha=1` in every nonempty sector. All five non-`alpha` suprema are already attained at `m=2`; per-chaos maxima are `beta=(1,15/14,29/28,29/28,...)`, `delta^2=(0,1/100,29/3675,...)`, `eps_D=(0,1/16,1/32,...)`, `ell=(0,1/48,7/384,...)`, `kappa=(0,1/71,1/85,...)`. Attainment: `beta` and `eps_D` at two opposite degree-1 blocks (`eps_D` also); `delta^2` at the single-block degree-2 sector; `ell` and `kappa` at two adjacent degree-1 blocks.
2. **All-chaos proof method (`PROVED`).** At `M=8, n'=4, n=2, a=2` classify sectors by the number `r` of active blocks:
   - `r=4`: every fine 4-window meets support, so `lambda_0=1` and all non-`alpha` constants are trivial (`beta=1`, rest `0`).
   - `r=3`: only one fine window can miss support; its miss probability is `p=q_a q_b<=1/4` with `q_b=2^{-b}`; `lambda_0 in {7/8,1}` with prob `p`, and `beta=1+p/7`, `eps_D=p/8`, `delta^2=(1/2)p(1-p)/49`, `ell=2p(1-p)/64`, `kappa=1-1/((1-p/8)(1+p/7))`, all maximized at `p=1/4`, giving `(29/28,1/32,3/1568,3/512,3/899)`, each at or below the `m=2` global maxima (`beta` `29/28<15/14`).
   - `r=2`: adjacent blocks give `lambda_B=3/4` and `P(D=1,2,3)=(uv, u+v-2uv, (1-u)(1-v))`, `u,v in (0,1/2]`; maximizing the resulting explicit rational functions gives `kappa<=1/71`, `ell<=1/48`, `delta^2<=73/7350<1/100`, `eps_D<=0`, `beta<=71/70`. Opposite blocks give two-point `lambda_0 in {7/8,1}` with `p=2uv<=1/2`: `beta<=15/14`, `eps_D<=1/16`, `kappa<=1/225`, `delta^2<=1/392`, `ell<=1/128`.
   - `r=1`: single block degree `b>=2`, `q=2^{-b}`: `lambda_0 in {1/2,5/8}`; `beta=4/5+2q/5<=1`, `eps_D=-1/4+q/2<=0`, `kappa<=1/81`, `delta^2=2q(1-2q)/25<=1/100`, `ell=q(1-2q)/8<=1/64`.
   This is a complete all-`m` proof at this torus; it upgrades the previously finite-`m` observations (`m<=12`/`m<=8`) to an exact theorem and closes the `D=2` cumulative-maximum question in the `delta^2, eps_D, ell, kappa` channels.
3. **Audit of the `D=2` cumulative-maximum statement (`PROVED` confirmation).** A the prior campaign Opening-21 red-team summary stated that the product-Gaussian cumulative `D=2` maximum at `L=4` stabilizes at `(beta,delta^2,eps_D,ell)=(15/14,1/100,1/16,1/48)`. Our all-`m` proof confirms this exactly for all five channels (including `kappa=1/71`): the per-chaos `m=3` value `beta=29/28` is strictly *below* `15/14` (`29/28=1.0357...<1.0714...=15/14`), and no `m>=3` sector exceeds the `m=2` maxima. This closes the previously open all-`m` proof obligation.
4. **Certified legal-torus computation (`PROVED` finite exact rational).** Exhaustive exact `Fraction` enumeration over all block-degree compositions at legal `L=2n+4` windows:
   - `L=8, n=2` (`M=16, n'=4`), all profiles `m<=5`: `kappa<=1/71=1/[8(n+1)^2-1]` with equality only at `m=2` adjacent degree-1 blocks; first-chaos maximum zero. `beta` maxima grow `29/28 (m=2), 23/22 (m=3), 299/280 (m=4), 883/840 (m=5)`; `eps_D` maxima `1/32,1/24,1/16,3/64`; `delta^2` maxima `1/100,29/3675,1/160,559/117600`; `ell` maxima `1/48,7/384,1/48,5/256`.
   - `L=10,n=3` all profiles `m<=3`: `kappa<=1/127`; `L=12,n=4` and `L=14,n=5` all `m<=2`: `kappa<=1/199`, `kappa<=1/287` respectively, all equal to `1/[8(n+1)^2-1]` at the adjacent degree-1 `m=2` sector.
5. **General legal-torus all-chaos statement (`OPEN`, supported by exact data).** The exact observed pattern is
   \[
   \sup_{m\ge1,\ \text{sectors}}\kappa=\frac{1}{8(n+1)^2-1}=\frac{1}{2(n'+2)^2-1}
   \]
   for every legal torus `L>=2n+4`; it is proved here for `L=4,n=2`, and checked exhaustively for `(L,n)=(8,2)` through `m=5`, `(10,3)` through `m=3`, and `(12,4),(14,5)` through `m=2`. The all-`m` proof for general legal `L` (in particular bounding profiles with four or more active blocks) remains `OPEN`.
6. **Consumer bridge.** These exact blocks certify that in the product-Gaussian model the compressed leakage `kappa` is genuinely all-chaos sharp at the adjacent degree-1 pair with value `1/[2(n'+2)^2-1]`, and that first-chaos truncation misses every positive SDPI defect; they give rational benchmarks for the campaign's all-chaos SDPI classification. They do not supply any 4D SU(2) Wilson estimate: actual Wilson `(H2)`, compressed SDPI, Wilson rigidity and intermediate-law constraints remain `OPEN`.

## 1. Exact sector formulas and code

For a support set `S` of fine sites, `lambda_0=N(S)/M` (`N(S)` = number of length-`n'` cyclic fine windows meeting `S`), `lambda_B=B/L` (`B` = number of length-`n` coarse windows meeting the active block set), `a=L/n`. The exact rational sector constants used are
`beta=lambda_B E[1/lambda_0]`, `delta^2=(lambda_B/a)Var(1/lambda_0)`, `eps_D=1-E[lambda_0]/lambda_B`, `ell=(a/lambda_B)Var(lambda_0)`, `kappa=1-1/(E[lambda_0]E[1/lambda_0])`, `L*=Var(lambda_0)/E[lambda_0]`.

Within one degree-`b>=1` block the support pattern probabilities are `(left, right, both)=(q,q,1-2q)` with `q=2^{-b}` (empty blocks have probability 1), so `E[lambda_0]`, `E[1/lambda_0]`, variances are exact rational moments over `3^r` patterns for `r` active blocks.

Reproducibility (pure Python 3 stdlib, exact `Fraction`): `src/product_chaos.py` (sector enumerator), `src/classify_L4.py` -> `logs/classify_L4.log` (all profiles `m<=10`, maxima by active-block count), `src/explore_L4.py` -> exact `m<=8` per-channel witnesses, `src/explore_legal.py` -> `logs/explore_legal.log` (legal-window exhaustive all-profile runs), `src/witnesses.py` -> `logs/witnesses.log` (per-channel witnesses), `src/checks.py` -> `logs/checks.log` (assertion suite covering the all-`m` `r=1,2,3` formulas, exhaustive `L=4 m<=8`, legal `L=8 m<=3`, and adjacent-block `n=2..5` bounds). Any exact audit should re-run `python3 checks.py`.

## 2. Open items

- General legal-`L` all-`m` proof of `kappa<=1/[8(n+1)^2-1]` (and exact all-chaos `beta,delta^2,eps_D,ell` maxima / threshold chaos depth); current evidence: exact finite enumeration plus `L=4` all-`m` theorem.
- Massive/correlated Gaussian and non-Gaussian RP character chaos beyond exact finite blocks; SU(2) character all-chaos blocks with `beta_W>0`; Wilson rigidity/intermediate-law `(H2)` classification.
- Actual 4D SU(2) Wilson: all targets `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
