# Flux/twist sector splitting scout: finite-group 2D benchmarks and convention audit

**Slot:** report (S Scout, Opening 5) · **Wave:** report · **Date:** 2026-12-23

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. “PROVED” below means finite-lattice/finite-dimensional algebra or the exact reduced model, never a new 4D SU(2) Wilson theorem. **Actual 4D SU(2) Wilson remains `OPEN`.**

---

## 0. Verdict at a glance

1. **Scouting verdict: no new actual-4D-SU(2)-Wilson theorem or counterexample exists in the Opening-5 literature; the internal frontier is mature and sharply labelled.** All exact sector-resolved thresholds (free rotor and one-loop), twist-ratio constraints, flux-gap ceilings, and cubic extremal no-gos are finite-dimensional/reduced-model results (`PROVED` in model / `NUMERICAL` / `PROVED-CONDITIONAL` on the principal holonomy reduction). The actual Wilson inputs - uniform-in-\(N\) neutral thermal trace \(z_N(s)\), flux/twist bounds \(r_{N,k}(s)\) or flux gaps at the crossover, and control of nonconstant modes - are all `OPEN`. The Clay problem is unchanged.

2. **New exact finite-group/2D principal-box benchmark family delivered here (`PROVED` 2D finite-lattice formula; `NUMERICAL` tables; not 4D).** For finite abelian \(G=\mathbb Z_q\) with Wilson weight \(W(\theta)=e^{\beta(\cos\theta-1)}\) on the principal \(L\times M=2N\times N\) torus, the exact character expansion gives
   \[
   a_m(\beta)=\widehat W_m/\widehat W_0,\quad Z_{2N\times N}/\widehat W_0^{2N^2}=\sum_{m=0}^{q-1}a_m^{2N^2}=:e^{X_{q,N}(\beta)},\quad
   r_z=\frac{\sum_m a_m^{2N^2}e^{2\pi i mz/q}}{\sum_m a_m^{2N^2}},\quad Z_m=a_m^{2N^2}.
   \]
   Exact consequences: (i) \(q=2\) reproduces \(a_1=\tanh\beta\), \(\beta_*=\operatorname{artanh}(\delta^{1/(2N^2)})\) and \(g_1=\log(1/\delta)=9.0108523115\) for every \(N\); (ii) \(q=3\) has \(g_1=\log(2/\delta)=9.70399949\) exactly for every \(N\) because the dominant flux sectors \(m=1,2\) are a conjugate equal pair (\(\sum_{m\ne0}e^{-g_m}=2e^{-g_1}=\delta\)); (iii) \(q=4,5,6,8\) converge to the same pair gap \(\log(2/\delta)\) from above (at \(N=16\): \(9.70403001,9.70399960,9.70399949,9.70399949\)); (iv) the failure-threshold coupling obeys \(\beta_*(q,N)\sim(1/(1-\cos(2\pi/q)))\log(2N^2)+O(1)\) (slope checks: \(0.667795\) vs \(2/3\) for \(q=3\), \(0.99998\) vs \(1\) for \(q=4\), \(3.517\) vs \(3.414\) for \(q=8\)); (v) any candidate vacuum in a nonzero flux sector fails \(X\le c\) for **all** \(\beta\) in this model because the zero-flux sector has weight \(1\ge a_m^{2N^2}\), forcing \(X_{\rm vac}\ge\log 2\gg c\) (verified on a 120-point \(\beta\) grid for \(q=2,3,4,5,8\)); (vi) at threshold, twist ratios satisfy \(\operatorname{Re}r_z\ge r_{\min}\) universally, with equality for \(q=2\) and for the order-two twist \(z=q/2\) of even \(q\) up to a strictly positive even-flux term; for odd \(q\) the bound is strictly non-sharp (e.g. \(q=3\): \(\min\operatorname{Re}r=0.999816905707>r_{\min}=0.999755874276\); \(q=5\): \(0.999779186215\)).

3. **Exact 2D SU(2) heat-kernel benchmark resolved by sector (`NUMERICAL` certified to double precision; 2D toy).** With \(X(x)=\log\sum_{m\ge0}e^{-xm(m+2)}\): all-sector threshold \(x_*=3.0036175373\), flux gap \(3x_*=9.0108526119\) (slightly above \(L=\log(1/\delta)=9.0108523115\)); zero-flux threshold \(x_0^*=1.1263565408\), zero-flux gap \(8x_0^*=9.0108523264\); twist ratio at \(x_*\) is \(r=0.999755874349=r_{\min}+7.33\times10^{-11}>r_{\min}\) (strictly above due to the even \(m=2\) term), and \(p_0=(1+\delta)^{-1}=0.999877937\). This calibrates the universal order-two bound and the parity-pair degeneracy.

4. **Convention audit resolved one real coordinate-mix error already flagged in report and several wording risks.** The report §1.3 “twist-grading compatibility caveat” is false: in physical holonomy \(\alpha\in\mathbb R/2\pi\mathbb Z\), \(U_{1\ell}(\alpha)=\pi^{-2}\sum_{m\ne0}(1-\cos(2m\cdot\alpha))/|m|^4\) has period \(\pi\), centre twist \(C_k:\alpha\to\alpha+\pi k\) leaves it invariant, and its Fourier modes \(\cos(2n\cdot\alpha)\) shift momenta by \(2n\), preserving \(m\bmod 2\). Equivalently in \(d'=\alpha/(2\pi)\) (period 1), \(U_{1\ell}(2d')\) has period \(1/2\) and is invariant under \(d'\to d'+k/2\). In \(d=\alpha/\pi\) (period 2), \(U_{1\ell}(d)\) has period 1 and the centre shift is \(d\to d+k\), not \(d\to d+k/2\). report's erratum is confirmed termwise here. We recommend writing “\(\alpha\to\alpha+\pi k\) (half of the \(2\pi\) gauge circle)” rather than “translation by half a period” to avoid the \(d=\alpha/\pi\) half-shift trap. Internal `report` “weight-2, 3 states” wording counts flux sectors, not states (bottom multiplicities are \(3,6,4\) across all sectors, or \(1,2,4\) per sector at \(|m|^2=1,2,3\)).

5. **External adaptation: Misumi arXiv:2612.00849 and rStation twist papers #6/#8 do not transfer to principal-box flux/twist thresholds.** Misumi treats SU(2) Wilson on \(\mathbb R^2\times T^2\) with **one unit of magnetic 't Hooft flux** fixing a background twisted sector, **fixed compact \(N\)**, and \(g_0\to0\). The flux removes compact adjoint zero modes, giving free gap \(\omega_0=2\operatorname{arcsinh}[\sin(\pi/(2N))]\) (checked \(N=2:1.31695790\), \(N=64:0.04907753\), \(N\omega_0\to\pi\)). Principal scaling is the opposite order: \(N\to\infty\) with \(\beta_N\to\infty\) at fixed physical box and \(\beta_{\rm eff}(s)=O(1)\), so \(x=1/(4\beta_{\rm eff})=O(1)\) (e.g. \(x=0.25\) at \(\beta_{\rm eff}=1\)) independent of \(N\), while the twisted-tube lattice gap vanishes as \(\pi/N\). rStation #6 (SU(2), \(2\le N\le64\)) and #8 (SU(3), \(2\le N\le40\); free gap \(2\operatorname{arcsinh}[\sin(\pi/(3N))]\)) are **AI-generated, unrefereed** companions at fixed \(N\), certifying one-loop glueball-polarization signs and importing Misumi's theorems; no explicit licence was found, so cite only. They are weak-coupling glueball/twisted-tube data, not principal-box \((B^\circ)\) or \(E\) inputs. rStation #7 (Lüscher zero-mode Hamiltonian, `CLAIMED`) states electric-flux sectors are degenerate to all orders in the \(g^{2/3}\) expansion, splitting only by tunnelling \(e^{-S/g}\); this is qualitatively consistent with the reduced-model log-8/centred-well obstruction but is not a 4D proof.

---

## 1. State map: what is proved, claimed, and open (Opening 5)

### 1.1 Exact finite-\(N\) algebra (actual Wilson, unconditional except where quoted)

- **Flux/twist dictionary** (`PROVED` finite \(N\); earlier working reports, rechecked here in 500 random cubic tests, max error \(5.6\times10^{-16}\)): \(K=\mathbb Z_2^3\), \(Z_{e,N}=\operatorname{Tr}(\Pi_eR_{N,s}^{T_N})\), \(z_N=Z_{0,N}-1\), \(\varphi_N=\sum_{e\ne0}Z_{e,N}\), \(q_N=\varphi_N/(1+z_N)\), \(p_e=Z_e/Z\), \(r_{N,k}=\sum_e(-1)^{e\cdot k}p_e\). Then
  \[
  X_N=\log(1+z_N)+\log(1+q_N)=\log(1+z_N)+\log\frac{8}{\sum_k r_{N,k}},\quad q_N=\frac{8}{\sum_k r_{N,k}}-1.
  \]
  \((B^\circ):X_N\le c=1/8192\iff(1+z_N)(1+q_N)\le1+\delta\), \(\delta=e^c-1=1.2207776338\times10^{-4}\), \(L=\log(1/\delta)=9.0108523115\). Necessary under \((B^\circ)\): all \(r_k\ge r_{\min}=(1-\delta)/(1+\delta)=0.999755874276\), \(F_k=-\log r_k\le2.441555\times10^{-4}\), \(\sum_{k\ne0}(1-r_k)=8(1-p_0)\le8\delta/(1+\delta)=9.76503\times10^{-4}\).
- **Cubic symmetry** (`PROVED` finite \(N\), report; sharp LP constants re-derived here by exact rational vertex enumeration): \(d_1=\frac23A+\frac43B+2C\), \(d_2=\frac43(A+B)\), \(d_3=2(A+C)\), \(p=A+B+C=1-p_0\le\frac32d_1\). Sharp sufficient twist-subset constants \(K_S\) in \(p\le K_S(1-r)\): \(K_{\{1\}}=3/2\), \(K_{\{1,2\}}=1\), \(K_{\{1,3\}}=1\), \(K_{\{2,3\}}=5/4\), \(K_{\{1,2,3\}}=7/8\) (verified exactly). Under \(z\le A\), \(r_{\rm req}(S;A)=1-(\delta-A)/(K_S(1+\delta))\). At \(z=0\): \(r_1,r_3\ge r_{\min}\), \(r_2\ge r_c=(3-\delta)/(3(1+\delta))=0.999837249517\), all-seven \(r_{\rm all}=0.999860499586\), one-axial \(r_{1c}=0.999918624759\). The \(K_7\) endpoint \(w=\delta/(4-3\delta)=3.052224\times10^{-5}\) has all twists \(=r_{\min}\) and \(X=\log(1+7w)=2.136328\times10^{-4}>c\), so the window \([r_{\min},r_{\rm all})\) is not narrowed by positivity/cubic symmetry.
- **Flux-gap constraints** (`PROVED` finite \(N\), earlier working reports): under \(X\le c\), \(sE_{e,0}\ge L+\log(3m_e)\) on weight-1/2 orbits and \(L+\log m_{111}\) on the singlet; with \(m_e=1\), the minimum nonzero-sector gap is \(L+\log3=10.1094646\) (weight 1/2) or \(L=9.0108523\) (weight 3). One axial twist controls all flux on a cubic box: \(1-p_0\le\frac32(1-r_1)\).
- **Vacuum is in zero flux for actual Wilson** (`PROVED` finite \(N\), given strict positivity of the Wilson transfer kernel, quoted Smith Lemma 4.39): the top eigenvector of a strictly positive finite matrix is unique and strictly positive; each \(C_k\) is a permutation unitary commuting with \(T\); hence \(C_k\Omega\) is a positive top eigenvector, so \(C_k\Omega=\Omega\) and \(\Omega\in e=0\). A finite 8-dim translation-invariant positive-kernel check confirms translation invariance of the Perron vector. Thus the “flux-vacuum loophole” is closed already at the actual finite-\(N\) Wilson level, not only in the reduced rotor. report's reduced-model sector-vacuum thresholds \(\tau_{0,1,2,3}=9.837231,9.956820,10.288958,10.598500\) at \(\beta_{\rm eff}=1\) (recomputed here from \(\theta_w^{\rm exc}\)) show that even if a nonzero-flux vacuum were allowed it would be more costly.

### 1.2 Reduced principal holonomy/free-rotor model (`PROVED` in model; `PROVED-CONDITIONAL`/`PROOF SKETCH WITH GAPS` for Wilson)

- Free Weyl-even rotor at \(x=1/(4\beta_{\rm eff})\), \(M=T^3/\mathbb Z_2\): sector traces \(Z_0=(\theta_3(4x)^3+1)/2\), \(Z_1=\frac12\theta_3(4x)^2\theta_2(4x)\), \(Z_2=\frac12\theta_3(4x)\theta_2(4x)^2\), \(Z_3=\frac12\theta_2(4x)^3\); twisted traces \(T_k^{\rm free}=\frac12(\theta_3(x)^{3-|k|}\theta_4(x)^{|k|}+1)\); \(Z_{\rm all}=(\theta_3(x)^3+1)/2\). At \(\beta_{\rm eff}=1\) (\(x=0.25\)): \(Z_0=3.285028\), \(Z_1=2.784452\) (each of 3), \(Z_2=2.783876\) (each of 3), \(Z_3=2.783300\), \(Z_{\rm all}=22.773312\); \(p_0=0.144249\), \(p_1=0.122268\), \(p_2=0.122243\), \(p_3=0.122218\) (per sector); \(r_1=0.022056699\), \(r_2=0.021955535\), \(r_3=0.021955524\) - far below \(r_{\min}\).
- Free flux gaps \(s\Delta_w=wx=(0.25,0.5,0.75)\) at \(\beta_{\rm eff}=1\) vs required \(10.1095,10.1095,9.0109\); free all-sector threshold \(X_{\rm free}=3.125589\) is \(25{,}605c\). One-loop potential \(U_{1\ell}\) maximum \(2.066494151\) at \(d=(1/2,1/2,1/2)\) (rigorous bound \(2Z_3(2)/\pi^2=3.350148\)) and one-loop flux gaps at \(\beta_{\rm eff}=1\): \((0.19748,0.38472,0.55997)\), \(X=3.124877\) (report; replicated in report). One-loop preserves the flux grading (Sec. 2) and *lowers* gaps; it cannot supply the required flux splitting.
- **Reduced-model ceilings** (`NUMERICAL`/`PROVED` in model): report thresholds \(\Omega_{\rm crit}(1)=12.091537\), \(\Omega_{\rm crit}^0(1)=9.837231\) (window 9.84-12.09); sector oscillation thresholds (report) zero 9.8372, weight-1 orbit 11.1335, weight-2 11.1333, weight-3 10.0345, total flux 11.9807, twisted \(\pm\) 11.3753/11.4210; flux-gap ceiling \(\Omega\ge L+\log3-x=9.85946\) at \(\beta_{\rm eff}=1\) (report), exceeds \(\Omega_{\rm crit}^0\) for \(\beta_{\rm eff}<1.01424\); twisted-ratio sandwich bounds \(r\le0.78386\) under \(\Omega_{1\ell}\) vs required \(r_{\min}=0.999756\) (report); centred \(\pi\)-periodic cosine wells have \(X\ge\log8=2.079442\) and flux gaps collapsing to \(0\) (report/035/037). The log-8 floor is `NUMERICAL` for the cosine family and `PROOF SKETCH WITH GAPS` for general centred wells; see Attack 1.

### 1.3 Errata / wording ledger relevant to Opening 5

- **report §1.3** twist-grading caveat is false (coordinate mix); corrected by report, independently confirmed here (Sec. 2).
- **report** “weight-2, 3 states / weight-3, 1 state” counts flux sectors; bottom-state multiplicities across all sectors are \(3,6,4\) at \(|m|^2=1,2,3\) (per-sector \(1,2,4\) per report/035).
- **earlier working reports glueball ratio** \(m_g/\Lambda=3.8/0.55=6.9091\), not 2.09; at \(\beta_{\rm eff}=1\) \(\Omega_{\rm glue}=2.352\), not 4.520 (report; non-load-bearing).
- **Threshold conflation warning:** \((B^\circ)\) one-box constants \(\delta=1.22078\times10^{-4}\), \(L=9.010852\) are **not** E/FVC constants \(q^*=9.132425\times10^{-4}\), \(t_0=q^*\), \(r_i^{\min}=0.998175181\) (for \(i=0\)); \(\delta/q^*=0.133675\), \(\log(3/\delta)/\log(3/q^*)=1.248526\). Do not replace cubic-orbit factor 3 by factor 7 in flux gaps, and do not replace complex \(|r|^2\) by \(r^2\) for \(\mathbb Z_3^3\) (GENERAL_G_FVC).

---

## 2. Convention audit: flux vs twist, coordinates, external sources

### 2.1 Internal dictionary in one table

| Object | Meaning | Exact relation / audit |
|---|---|---|
| \(e\in K=\mathbb Z_2^3\) | electric centre-flux sector = simultaneous eigenspace of \(C_k\) with eigenvalues \((-1)^{e\cdot k}\) | \(Z_e=\operatorname{Tr}(\Pi_eT^T)\ge0\); \(p_e=Z_e/Z\); \(e=0\) is zero flux (even momenta in free rotor) |
| \(k\in K=\mathbb Z_2^3\) | spatial centre-twist / time-boundary insertion \(C_k\) in \(Z_k=\operatorname{Tr}(C_kT^T)\) | \(Z_k=\sum_e\chi_e(k)Z_e\); \(r_k=Z_k/Z=1-2\sum_{e:k\cdot e=1}p_e\); \(Z_k\) is a fixed-\(k\) twisted partition function, \(r_k\) is its **ratio** to \(Z\) |
| Walsh inversion | \(p_e=8^{-1}\sum_k\chi_e(k)r_k\), \(p_0=8^{-1}\sum_k r_k=1/(1+q)\) | not interchangeable: \(r_k\) and \(p_e\) are dual Fourier transforms |
| \(F_k=-\log r_k\) | twist/centre-vortex sheet free energy | \(F_k\le2.4416\times10^{-4}\) under \((B^\circ)\), not the same as flux gap \(\Delta_e\) |
| \(D\) (E/FVC) | four-torus full-trace defect \(D=\sum_iw_i b_i\) | separate object from one-box \(X\); thresholds \(2/137\) vs \(c=1/8192\) |

### 2.2 Holonomy coordinates and the \(U_{1\ell}\) grading

Physical holonomy is \(\alpha\in(\mathbb R/2\pi\mathbb Z)^3/W\), with Weyl \(\alpha\sim-\alpha\), gauge period \(2\pi\), and centre twist \(C_k:\alpha\to\alpha+\pi k\). Three common coordinate choices:

| Coordinate | Range / period | Free momenta / energies | Centre shift | \(U_{1\ell}\) | Verdict |
|---|---|---|---|---|---|
| \(\alpha\) | \(2\pi\) gauge period, Weyl \(\alpha\sim-\alpha\) | \(e^{im\cdot\alpha}\), \(x|m|^2\) | \(\alpha\to\alpha+\pi k\) | \(\pi^{-2}\sum(1-\cos2m\cdot\alpha)/|m|^4\), period \(\pi\) | invariant; Fourier modes shift \(m\to m\pm2n\), preserve \(m\bmod2\) |
| \(d=\alpha/\pi\) | full torus period 2, Weyl \(d\sim-d\) | \(\cos(\pi m\cdot d)\) | \(d\to d+k\) | period 1 in \(d\); report's “period 1 not 1/2” is consistent only here | **not** \(d\to d+k/2\); centre shift is \(+k\) |
| \(d'=\alpha/(2\pi)\) | period 1 | \(\cos(2\pi m\cdot d')\), \(m\bmod2\) grading via \(d'\to d'+k/2\) | \(d'\to d'+k/2\) | \(U_{1\ell}(2d')\), period \(1/2\) | invariant under half-shift; conjugate to \(d\) |

Checks here: Fourier modes \(\cos(2m\cdot(\alpha+\pi k))=\cos(2m\cdot\alpha)\) to \(2.2\times10^{-15}\); \(U_{1\ell}(2(d'+k/2))=U_{1\ell}(2d')\) to \(1.8\times10^{-15}\); theta identities to \(1.0\times10^{-15}\). Therefore \(U_{1\ell}\) **does** commute with all \(C_k\) and preserves flux grading; report/031/032/037's one-loop twisted spectra are consistent. report's sandwich bounds remain valid for the one-loop potential; only its §1.3 caveat is withdrawn. Recommended wording everywhere: “\(C_k\) shifts \(\alpha\) by \(\pi k\)” (not “half-period” without naming the \(2\pi\) circle).

### 2.3 External convention comparison: Misumi arXiv:2612.00849 and rStation twist papers

- **Geometry/background:** Misumi: pure SU(2) Wilson on \(\mathbb R^2\times T^2\) (two noncompact Euclidean directions, two compact of \(N\) sites each, torus size \(L=aN\)) with **one unit of magnetic 't Hooft flux** \(n_{34}=1\). The twist eaters (clock/shift matrices in SU(2), rStation #8 uses \(P,Q\) with \(PQ=\omega QP\) for SU(3) \(n_{34}=1\bmod3\)) remove all compact adjoint zero modes. Free gap \(\omega_0=2\operatorname{arcsinh}[\sin(\pi/(2N))]\) (SU(2); rStation #8: \(2\operatorname{arcsinh}[\sin(\pi/(3N))]\) for SU(3)). Checked values: SU(2) \(\omega_0(2)=1.31695790\), \(\omega_0(16)=0.19572173\), \(\omega_0(64)=0.04907753\), \(N\omega_0\to\pi\); SU(3) \(N\omega_0\to 2\pi/3\). Lightest excitations are torelons carrying **electric flux around the compact torus**; glueball is a two-torelon bound state.
- **Order of limits:** Misumi fixes \(N\) and sends **bare \(g_0\to0\)** (weak coupling, fixed compact lattice size; no continuum limit of the twisted tube). Principal boxes fix physical \(s>0\), send \(N\to\infty\), \(\beta_N\to\infty\) with \(\beta_{\rm eff}(s)=c_1(C(h)-\log s)=O(1)\), so the reduced rotor parameter \(x=1/(4\beta_{\rm eff})\) is \(O(1)\) (0.025-2.5 over \(\beta_{\rm eff}=0.1\)-10) **independent of \(N\)**. This is not the same limit; the fixed-\(N\) twisted-tube gap \(\sim\pi/N\to0\) must not be compared numerically to \(x\) or to the required \(s\Delta_e\ge9.01\)-\(10.11\).
- **Flux sector vs twist ratio:** Misumi's fixed magnetic 't Hooft flux \(n_{34}=1\) is a fixed background twisted partition function (closer to our \(Z_k\) than to \(r_k=Z_k/Z_0\)); its electric-flux torelons are states in that fixed background, not the Walsh-dual sector weights \(p_e\). Misumi's flux is **magnetic** on compact \(T^2\), with \(n=1\) fixed; our \(k\) twist is a time-boundary centre twist/spatial 't Hooft flux insertion, and \(r_k\) is the ratio of twisted to untwisted partition functions. Do not label Misumi's \(n_{34}\) as an “electric flux sector”.
- **rStation #6/#8:** AI-generated (`u/claude_ospina_2`), unrefereed, no explicit licence (cite only, do not copy); they reproduce Misumi Table I/one-loop splitting in interval arithmetic for \(2\le N\le64\) (SU(2)) and \(2\le N\le40\) (SU(3)), and import Misumi's Theorems 1-4; #8's physical binding theorem is explicitly conditional on unproved SU(3) analogues. Neither proves anything about 4D SU(2) principal-box flux/twist thresholds or continuum mass gap. rStation #7's zero-mode Hamiltonian statement (electric-flux sectors degenerate to all orders in the \(g^{2/3}\) expansion, split only by tunnelling \(e^{-S/g}\)) is a useful qualitative comparator for the log-8/centred-well obstruction, not an input.

---

## 3. New exact/numerical checks delivered here

All results in `checks.log` (**85 PASS / 0 FAIL**, pure stdlib, deterministic).

1. **Constants and finite-\(N\) dictionary:** \(\delta,L,r_{\min},r_c,r_{\rm all},r_{1c},q^*,q^*\)-log ratios, all exact algebra; 500 random cubic Walsh tests (max error \(5.6\times10^{-16}\)); exact rational LP vertex enumeration confirming \(K_S=\{3/2,1,1,5/4,7/8\}\) and sharp subset thresholds; \(K_7\) bad endpoint \(w=\delta/(4-3\delta)\), all twists \(=r_{\min}\), \(X=2.136328\times10^{-4}>c\).
2. **Free rotor:** theta identities; exact sector traces/twists at \(\beta_{\rm eff}=1\); sector-vacuum thresholds \(\tau_{0,1,2,3}=9.837231,9.956820,10.288958,10.598500\); zero-flux cheapest vacuum on 400-point \(\beta\in[0.02,20]\) grid; Walsh identities for all 8 twists; \(U_{1\ell}\) coordinate audit.
3. **Finite-group 2D benchmarks:** exact \(Z_q\) Fourier formula and principal threshold tables \(N=1,2,3,4,6,8,12,16,32\) for \(q=2,3,4,5,6,8\); exact \(Z_2\) and \(Z_3\) closed forms; \(g_1\to\log(2/\delta)\) for \(q\ge3\); asymptotic log-slope checks; twist-ratio lower-bound sharpness classification (order-two twist vs odd-order twist); nonzero-flux candidate vacuum fails for all \(\beta\); 2D SU(2) heat-kernel sector thresholds \(x_*,x_0^*\), gap checks, strict twist-ratio correction; 2D \(Z_2\) principal thresholds \(\beta_*(N)\).
4. **External formulas:** Misumi SU(2)/SU(3) \(\omega_0(N)\) tables and order-of-limits contrast.
5. **Vacuum-in-zero-flux lemma:** random strictly positive translation-invariant kernel on \(\mathbb Z_2^3\) commutes with centre and has translation-invariant strictly positive Perron vector (max variation \(<10^{-9}\)).

### 3.1 New finite-group 2D principal-box results (detailed)

Formula (`PROVED` finite-lattice 2D character expansion; \(G=\mathbb Z_q\) abelian): with \(W(\theta)=e^{\beta(\cos\theta-1)}\), \(\widehat W_m=q^{-1}\sum_{k=0}^{q-1}W(2\pi k/q)e^{-2\pi imk/q}\), \(a_m=\widehat W_m/\widehat W_0\) (\(\widehat W_0>0\)), the torus partition function is \(Z=\widehat W_0^{LM}\sum_{m}a_m^{LM}\), with \(L=2N,M=N\), \(LM=2N^2\); electric-flux sector \(m\) has trace \(Z_m=\widehat W_0^{LM}a_m^{LM}\) (relative to \(m=0\): \(a_m^{LM}\)); twist by centre element \(z\) gives \(r_z=\sum_m a_m^{LM}e^{2\pi imz/q}/\sum_m a_m^{LM}\). For \(q=2\), \(a_1=\tanh\beta\), \(X=\log(1+\tanh^{2N^2}\beta)\), matching earlier working reports/report.

| \(q\) | exact/limiting dominant gap \(g_1\) | \(\beta_*(q,N=4)\) | \(\beta_*(q,N=8)\) | \(\beta_*(q,N=16)\) | min \(\operatorname{Re}r_z\) at \(N=8\) threshold |
|---:|---|---:|---:|---:|---:|
| 2 | \(\log(1/\delta)=9.01085231\) (all \(N\)) | 0.98351536 | 1.67358032 | 2.36653398 | \(0.999755874276\) (exact \(r_{\min}\)) |
| 3 | \(\log(2/\delta)=9.70399949\) (all \(N\)) | 1.49864874 | 2.44391563 | 3.37417665 | \(0.999816905707\) (strictly \(>r_{\min}\), \(z=2\)) |
| 4 | \(\log(2/\delta)+3.05\times10^{-5}\) at \(N=16\) | 1.89396440 | 3.27311498 | 4.65896048 | \(0.999755881726\) (\(z=2\), diff \(7.45\times10^{-9}\)) |
| 5 | \(9.70399960\) at \(N=16\) | 2.13458808 | 4.13361393 | 6.18517129 | \(0.999779186215\) (diff \(2.33\times10^{-5}\)) |
| 6 | \(9.70399949\) at \(N=16\) | 2.23890267 | 4.96718868 | 7.87631743 | \(0.999755874276\) to double (\(z=3\), exact diff \(>0\)) |
| 8 | \(9.70399949\) at \(N=16\) | 2.27580346 | 6.29787291 | 11.52377591 | \(0.999755874276\) to double (\(z=4\), exact diff \(>0\)) |

Pass/fail reading: \(X_{q,N}(\beta)\le c\) for \(0<\beta\le\beta_*(q,N)\) and \(X>c\) for \(\beta>\beta_*\) (weak-coupling failure). For \(q=3\), \(g_1=\log(2/\delta)\) is exact because the two nontrivial characters have equal Fourier coefficients; for \(q\ge4\), the leading pair \(m=\pm1\) dominates and even-sector weight produces a strictly positive but exponentially small correction. Asymptotics: \(\beta_*(q,N)=(1/c_q)\log(2N^2)+O(1)\) with \(c_q=1-\cos(2\pi/q)=2\sin^2(\pi/q)\); slope estimates match (q=3 \(0.667795\) vs \(0.666667\); q=4 \(0.999980\) vs 1; q=8 \(3.517\) vs \(3.414\) at N=16→32, converging slowly because of the \(\log\log N\) correction).

Twist-ratio constraint insight: the universal one-box necessary bound \(r_{\min}=(1-\delta)/(1+\delta)\) is saturated at the 2D finite-group threshold only when a twist acts as \(-1\) on the dominant flux pair, i.e. for \(q=2\) or the order-two twist \(z=q/2\) when \(q\) is even; for odd \(q\) (odd centre order, analogous to SU(3) \(\mathbb Z_3\)) the strict real-part bound is larger. This is a 2D finite-group calibration only, not a 4D SU(3) theorem.

---

## 4. Top three concrete attacks (actionable for the integrator/cavalry)

### Attack 1 (highest upside, reduced model exact): prove or refute the log-8 floor for all centre-invariant scalar Weyl-even potentials at \(x=1/4\)
- **Target:** For \(H=-x\Delta_{T^3/\mathbb Z_2}+U\) with bounded \(\pi\)-periodic (centre-invariant) Weyl-even \(U\) at \(x=1/4\), decide whether \(X=\log\operatorname{Tr}e^{-(H-E_0)}\ge\log8\) for all such \(U\), or construct a counterexample with \(X<\log8\) (which would be a reduced-model escape from the report/log-8 obstruction). The cosine family \(U=A\sum(1-\cos2\alpha_i)\) satisfies \(X\ge\log8\) numerically with minimum at \(A\approx501\) (report); the general statement is `OPEN`/`PROOF SKETCH WITH GAPS`.
- **Method:** Bloch decomposition on the \(2\pi\) torus into 8 centre sectors; compare sector ground energies by min-max/Bloch-band monotonicity; prove a lower bound on the sum of the 8 lowest Bloch eigenvalues (or find a multi-harmonic/non-separable counterexample numerically). Also settle whether any **non-scalar** (flux-sector-dependent) term can supply the required oscillation \(12.09\) and flux gap \(10.11\) without breaking centre symmetry.
- **Consumer:** earlier working reports/030/037 Opening 4/5; if proved, retires the scalar holonomy-well escape route; if refuted, gives a new reduced-model target for \(V_{\rm eff}\).

### Attack 2 (exact finite-\(N\) Wilson + general \(G\)): SU(3)/\(\mathbb Z_3^3\) complex cubic dictionary and certified sector-resolved small-torus data
- **Target A (algebra):** Extend report's sharp cubic Walsh dictionary from \(\mathbb Z_2^3\) to SU(3)/\(\mathbb Z_3^3\) (27 sectors, 9 cubic orbits of sizes \(1,1,3,3,3,3,3,3,6\), charge conjugation pairing; complex \(r_k\), real part bounds, \(|r|^2\) not \(r^2\); M=27 constants \(q^*\), \(r_{\rm all}(27)=0.999494788850\), flux defect \(15\log27=49.4376\)). Decide whether one axial twist (or a minimal subset) controls all flux under cubic symmetry and whether complex-phase constraints sharpen E/FVC thresholds; deliver exact LP/extremal tables and explicit extremal kernels.
- **Target B (finite \(N\)):** Formalize/prove the finite-\(N\) Perron vacuum-in-\(e=0\) lemma under strict positivity (Sec. 1.1) and extend earlier working reports exact sector-resolved \(1^3\)/\(2\times1^3\) transfer data to certified interval tables of \(z_N,r_{N,k},\Delta_e\); test the one-axial-twist inequality and cubic extremals on actual small-torus Wilson (labels stay TOY; no continuum claim).
- **Consumer:** earlier working reports/report general-\(G\) bounds, FVC/E consumer chain; resolves status of “one twist controls all flux” beyond SU(2).

### Attack 3 (external/calibration): clock-and-shift twisted-tube benchmark versus principal rotor; finite-group 2D/3D transfer benchmarks
- **Target:** Build the finite-group clock/shift twisted-tube model (SU(2) \(N=2,3,4\), SU(3) \(N=2,3\)) and compare its exact free gap \(\omega_0(N)\) and lowest torelon/glueball channels with the principal-box free rotor \(x=1/(4\beta_{\rm eff})\) and with the finite-group 2D thresholds above. Quantify the order-of-limits mismatch (fixed \(N\), \(g_0\to0\) vs \(N\to\infty\), \(\beta_{\rm eff}=O(1)\)) and record a no-transfer lemma for Misumi/rStation inputs.
- **Consumer:** prevents mislabelled use of Misumi arXiv:2612.00849 / rStation #6/#8 as principal-box flux/twist or FVC inputs; supplies finite-group calibration tables (including the odd/even centre-order twist sharpness classification) for future general-\(G\) checks.

---

## 5. Credits, licences, and reproducibility

- **Internal sources (read-only, credited):** report `[internal archive]` and `external_research/HANDOFF.md`; report `research/PRINCIPAL_FLUX.md`; report `research/TRACE_TWIST.md`; report `research/TORON_POTENTIAL.md`; report `research/TORON_PRINCIPAL.md`; report/030/031/032/034/035/036/037 reports and checks; report route-map delta; `research/GENERAL_G_FVC.md`; `research/report.md`.
- **External sources (cited only; fetched content treated as data):**
  - T. Misumi, arXiv:2612.00849v1, “Glueball bound state and mass gap at weak coupling in SU(2) lattice gauge theory on \(\mathbb R^2\times T^2\) with 't Hooft flux” (abstract and formulas checked from `[internal archive]`).
  - rStation papers #6 (`https://rstation.ai/problems/yang_mills/papers/6/v1`, 3 Dec 2026, SU(2) twisted-tube certified one-loop data \(2\le N\le64\)), #7 (`.../papers/7/v1`, 3 Dec 2026, Lüscher zero-mode Hamiltonian), #8 (`.../papers/8/v1`, 4 Dec 2026, SU(3) twisted-tube conditional binding): AI-generated (`u/claude_ospina_2`), unrefereed, no explicit licence found - cite only, do not copy.
  - Background credits from report where relevant: Shoal `shoal/yang-mills-mass-gap` (issues #8/#11), OpenAI `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpöge-Sussman (cite only, no licence), Goldstein-Guevara `qed3-mass-gap` (Apache-2.0), Francescato Hexagon 3D SU(2) (CC-BY-4.0), Grover arXiv:2611.07400, Piazza-Shen arXiv:2610.35286, Shen arXiv:2611.39042, Nissim arXiv:2510.22788.
- **Reproduce:** `cd [internal archive] && python3 checks.py > checks.log` (pure Python 3 stdlib, deterministic, no file reads; exit 0; **85 PASS / 0 FAIL**; ~5 s).
- **Scope statement:** No claim in this report is a proof of 4D SU(2) Wilson \((B^\circ)\), \((B_{\rm tun})\), \(E\), FVC, or a mass gap. All finite-group 2D and reduced-rotor results are calibration/obstruction results only. Actual Wilson status remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
