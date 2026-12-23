# C14 Scout: cross-A Gram repair for product-Gaussian coherence, exact two-edge theorem, state map and attacks

**Role:** S1 Scout/Literature, Campaign C14: higher-chaos, SU(2character chaos, intermediate laws). **Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Everything below is exact finite-dimensional/model-class algebra; **no actual 4D SU(2) Wilson theorem or mass-gap step is claimed** (all actual-Wilson targets remain `OPEN`).

## 0. Verdict at a glance

1. **The published product-Gaussian `C=1` proof has a real, repairable-arithmetic gap (`COUNTEREXAMPLE` to the proof, not to the inequality).** A prior report §1.2's claim that `A`-seam blocks are orthogonal for `A != A'`, repeated as "sign-Gram proof correct" in prior reports, is **false**. For `alpha=(1,1)` and `A={e}`, `A'={e,f}`, `|<W_{e,sigma}, W_{ef,sigma,tau}>| = 1/8` (a prior report's finding was right); both a prior report's cross-`A` orthogonality and a prior report's `adjudicate_coh.py` `R_exact` omit these terms. The within-`A` sign Gram `||W_{A,sigma}||^2=D_T-D_C`, `<W_{A,sigma},W_{A,sigma'}>=-D_C` is **correct**; only cross-`A` (`A cap A' != empty`) was dropped.
2. **Exact cross-`A` Gram formula (`PROVED`).** With `q_e=2^{-alpha_e}`, `Q_A=prod_{e in A}q_e`, `T_A(sigma)=prod_{e in A} lambda_e He_{alpha_e}(u_{e,sigma_e}) prod_{f notin A}He_{alpha_f}(c_f)`, `W_{A,sigma}=T_A(sigma)-Q_A He_alpha(c)`:
   \[
   \langle W_{A,\sigma},W_{A',\sigma'}\rangle
   =\alpha!\bigl[Q_{A\cup A'}\,\mathbf 1_{\sigma=\sigma'\text{ on }A\cap A'}-Q_A Q_{A'}\bigr].
   \]
   Hence disjoint `A,A'` are orthogonal (`Q_{A\cup A'}=Q_AQ_{A'}`), while nested/overlapping blocks are nonorthogonal; agreement gives a positive term, disagreement a negative one. Exact polynomial checks in `checks.py` reproduce `1/8` and all signs.
3. **Corrected transverse-pair table (`PROVED` exact Fractions).** prior reports' transverse values omitted cross-`A`; corrected values for `R_coh(He_a He_b)/n'^3` are e.g. `n'=4`: `He1He1=1/11`, `He1He2=11/35` (old `1/5`), `He2He2=55/111` (old `13/37`), `He3He3=73/137` (old `415/959`); `n'=6`: `He2He2=92/189`; `n'=8`: `143/282`; `n'=10`: `8/15`. All remain `< 1`. Exact enumeration/checks are in `cross_gram.py`/`checks.log`.
4. **Two-edge transverse theorem (`PROVED`): `R_coh(He_a(c_e)He_b(c_f)) <= n'^3` for all `a,b>=1`, all `n'`, all parallel paths separated by `2<=b_sep<=n'` fine anchors.** Cube counts are `N_1=b_sep n'^2` per single-cut sign and `N_2=(n'-b_sep)n'^2` per equal double-cut sign. Writing `q=2^{-a}, r=2^{-b}`, the correction difference reduces to
   \[
   b m\,[q(1-q)+r(1-r)+qr(4(q+r)-3-qr)] + b^2(q^2+r^2)+m^2 q^2r^2\ge0,
   \]
   whose bracket has all nonnegative exact Bernstein coefficients on `[0,1/2]^2`; hence `n' D_0 - N_0 >= 0`. Longitudinal adjacent pairs give **exactly `R_coh = n'^3` for every `a,b`** (only one sign per single cut, disjoint `A`); disjoint/non-co-cut supports likewise reduce to the single-edge bound.
5. **Full product-Gaussian `C=1` status: `PROOF SKETCH WITH GAPS` / `OPEN` as a proof, no counterexample found.** The exact evaluator (`general_search.py`, exact `Fraction`) tests arbitrary supports incl. a four-direction star at one coarse site: best `R_coh/n'^3=0.9809615` at `alpha=(4,4,4,4)`, still `<1`. The cross-`A` terms are real and can be positive; a general multi-path proof using the 3-state per-edge Gram kernel `K_e=[[1,q,q],[q,q,0],[q,0,q]]` is the missing lemma. prior reports' "adjudicated `C=1` proof correct" verdict must be withdrawn/relabelled; a prior report's proof-gap flag stands.
6. **Scout state map (C14 core).** (i) Higher chaos Gaussian: chaos orthogonality makes every SDPI constant `sup_m`; first chaos is **not** an upper bound (exact rational massive `m=2,5,9` and product `m=2` counterexamples; `PROVED`); product all-chaos maxima at `m=2` confirmed to `m=12`, all-`m` tail monotonicity `OPEN`. (ii) SU(2) character chaos: exact fusion `X^m=sum M[m][k] chi_k` with nonnegative multiplicities; `E[X^m]-E_{<=1}[X^m]=sum_{k>=2} M[m][k] t_k>0` for all `beta>0`, so first-character truncation is a strict lower bound, and fails positivity at `beta*=1.044456862...` (`q=(2-X)^5` certificate at `beta=2`; Catalan Hankel PSD); spin-cutoff block-average constants `(alpha,beta,delta^2,ell)` remain **uncomputed `OPEN`**. (iii) Intermediate laws/rigidity: Wilson `W_n=0` rigidity holds on decaying/bounded locus and fails on centre mixtures `r_{2k}=1,r_{2k+1}=a`; power-block `r^m` leaves Wilson curve at exact germ order `beta^{2mn}`; 2D SU(2) torus normalization `Z_n=sum (a_m/(m+1))^{n^2}`; actual 4D intermediate-law all-chaos bounds `OPEN`. (iv) External survey retains no 4D weak-coupling input (existence-only the external public package; 3D/2D comparators; conditional reductions with open seeds).
7. **Top three concrete C14 attacks.** (A) Close the product-Gaussian `C=1` proof: use the exact `G(A,sigma;A',sigma')` formula and tensor kernel `K_e` plus cube-cut marginal counts (`n'^3` cubes per edge-sign) to prove `||sum_x w_x||^2 <= n'^3 D` for all supports, or find a multi-path support above `1`; `general_search.py` gives exact testing. (B) Compute the SU(2) 2-link block-average character constants `(alpha,beta,delta^2,ell)` for spin cutoff `P` with exact rational Bessel intervals and fusion operators; compare first-character positivity threshold to the first non-Wilson blocked rung. (C) Complete the real solution classification of `W_n=0` without decay (K-Bessel branch `A I_{n+1}/I_1 + B(-1)^n K_{n+1}`, period-2 and zero-pattern branches) and test which branches can be positive/intermediate-law; quantify `beta_n` tail separators across rungs.

## 1. Exact cross-`A` Gram and consequences (`PROVED`)

Setup as a prior report/O13: product standard Gaussian, straight-path `b=2` blocks, `He_alpha` product Hermite basis, `lambda_e=2^{-alpha_e/2}`, `q_e=lambda_e^2`, `Q_A=prod_{e in A}q_e`. For a cube `x`, `A=C(x) cap S`, `I=I(x) cap S`; `w_x(He_alpha)=0` if `I != empty` or `A=empty`, otherwise `W_{A,sigma}` with `sigma` the inside-half sign vector, Eq. (1.1) of a prior report:
`W_{A,sigma}=T_A(sigma)-Q_A He_alpha(c)`, `T_A(sigma)=prod_{e in A}lambda_e He_{alpha_e}(u_{e,sigma_e}) prod_{f in S\A} He_{alpha_f}(c_f)`.
Using `E[He_m(u_sigma)He_m(c)]=m! lambda`, `E[He_m(u_+)He_m(u_-)]=0`, `E[He_m(c)^2]=m!`, factorizing over edges:
- `E[T_A(sigma) T_{A'}(sigma')] = alpha! Q_{A cup A'} 1_{sigma=sigma' on A cap A'}` (zero if any shared cut edge has opposite signs; one-cut edge contributes `q_e`; same-cut contributes `q_e`).
- `E[T_A(sigma) He_alpha(c)] = alpha! Q_A`.
Therefore `G = alpha![Q_{A cup A'}1_agree - Q_A Q_{A'}]`. This is the exact formula used in `cross_gram.py`, `general_search.py`, `checks.py`. For `A={e}, A'={e,f}`, `alpha=(1,1)`: `alpha!=1, Q_A=1/2, Q_{A'}=1/4, Q_{A cup A'}=1/4, agree on e`, gives `1/4-1/8=1/8`; direct polynomial expansion of `W_{e,sigma}=(sigma/2)d_e c_f`, `W_{ef,st}=(1/4)(s d_e c_f+t c_e d_f+st d_e d_f)` reproduces all entries (exact in `checks.py`).

For a support `S`, `He_alpha` sectors are orthogonal (`alpha != beta`); an arbitrary coarse `g=sum a_alpha He_alpha` has `R_coh(g)` the `|a_alpha|^2 D(He_alpha)`-weighted average of `R_coh(He_alpha)`, so proving `C=1` reduces to monomials `He_alpha`.

## 2. Corrected exact pair data and transverse inequality (`PROVED` + finite exact checks)

For two parallel paths along dir 0 with transverse fine-anchor separation `b_sep` (`2<=b_sep<=n'`; adjacent coarse paths have `b_sep=2`) and `m=n'-b_sep`, exact cube counts are: per single-cut sign per edge `N_1=b_sep n'^2`; per equal double-cut sign `N_2=m n'^2` (total nonzero cubes `4N_1+2N_2=2n'^2(n'+2)`). Summing the exact Gram over the sign/`A` strata gives
`N = 2N_1^2[q(1-2q)+r(1-2r)] + 2N_2^2 qr(1-2qr) + 4N_1N_2 qr(2-2q-2r)`,
`D = 2N_1[q(1-q)+r(1-r)] + 2N_2 qr(1-qr)`.
Writing `N_1=b P, N_2=m P` (`P=n'^2`, `b+m=n'`), `R/n'^3=N_0/(n' D_0)`, and `n'D_0-N_0 = b m * bracket + b^2(q^2+r^2)+m^2 q^2r^2`, with `bracket=q(1-q)+r(1-r)+qr(4(q+r)-3-qr)`. Substituting `q=u/2,r=v/2` (`u,v in [0,1]`, degree `<=2` each), the Bernstein matrix is `[[0,1/4,1/4],[1/4,5/16,3/8],[1/4,3/8,11/16]] >=0`, so `bracket>=0`; hence `R<=n'^3` (`PROVED`). Exact checks cover `n'<=32`, `alpha<=5`, all `b_sep`; corrected adjacent-transverse table is in `checks.log` (`43 PASS / 0 FAIL`). Longitudinal adjacent pairs have only `A={e},sigma=0` and `A={f},sigma=1` each with `n'^3` cubes, orthogonal, so `R=n'^3` exactly for all `a,b` (stronger sharpness than single-edge `He_m -> 1`).

## 3. State map (C14) and scout ledger

| Topic | Strongest current content (source) | Label | Gap |
|---|---|---|---|
| Product-Gaussian coherence | `R_coh<=2n'^3` monomial support; a prior report single-edge/longitudinal; corrected cross-`A` formula; two-edge transverse theorem here; finite exact tests `<=0.981 n'^3` | `PROVED` pair/single; full `C=1` `PROOF SKETCH WITH GAPS` | general multi-path cross-`A` bound `OPEN`; prior reports proof verdict stale |
| Higher-chaos Gaussian SDPI | chaos orthogonality `c_all=sup_m c_m`; exact rational massive `m=1,2,5,6` brackets; product `m<=12`; `alpha_m` rises, `delta^2/ell` peak `m=3`; first chaos not an upper bound | `PROVED` finite/exact; tail monotonicity `NUMERICAL`/`OPEN` | legal-window massive `m>=3` exact; all-`m` product maxima proof `OPEN`; actual Wilson `OPEN` |
| SU(2) character chaos | fusion multiplicities nonnegative; strict lower bound for first-character truncation; exact moments/cumulants; Hankel PSD; positivity failure at `beta*=1.044456862` | `PROVED` finite algebra + exact rational intervals | spin-cutoff block constants `(alpha,beta,delta^2,ell)` uncomputed `OPEN`; multi-plaquette `OPEN` |
| Wilson/intermediate rigidity | `W_n=0` rigid on decaying/bounded locus; centre-mixture counterexamples; `r^m` germ leaves Wilson; U(1)/Villain/cyclic separations; finite truncations non-Wilson; positivity radius `alpha_*=2.2334230637` | `PROVED` model-class + exact tests | full real solution classification; actual 4D intermediate all-chaos `OPEN` |
| External survey | no external 4D weak-coupling input; the external public Oct package existence-only; lower-D/conditional comparators | `QUOTE`/`CLAIMED` | none usable for `E/H1/H2/P`; Clay `OPEN` |

**Credits.** Internal: prior reports (product-Gaussian setup/sign Gram), a prior report (`1/8` cross-`A` flag), prior reports (referee tables to correct), an earlier campaign/the prior campaign Opening-18 and Opening-27 reports (higher chaos, `W_n` rigidity), a prior report (intermediate-law trial), a prior report (external survey). External: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; `yang-mills-group/YM` commit `319ecd5...` (Apache-2.0); Alpoge-Sussman (cite-only, no licence); Goldstein-Guevara 3D abelian Higgs (Apache-2.0/CC-BY-4.0); Francescato 3D SU(2) (CC-BY-4.0, unrefereed); Piazza-Shen 2D LSI; Misumi, Shen, Nissim (adjacent dimension/regime only). No unlicensed material copied.

## 4. Files and reproducibility

`cross_gram.py` (exact cube-count evaluator for two paths, corrected vs old values), `cross_gram.log`; `general_search.py` (arbitrary-support exact evaluator; star4 search), `search_big.log`; `checks.py` -> `checks.log` (`43 PASS / 0 FAIL`, pure stdlib `Fraction`, exact polynomial moments, exact Bernstein certificate, transverse table and inequality checks). All actual 4D SU(2) Wilson targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
