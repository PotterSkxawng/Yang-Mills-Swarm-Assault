# report - P2: Sheet-excess tail bound and erratum to the 0.600210 parity crossing

**Slot:** report (Campaign C07, Proof/Breach 2) · **Workdir:** `the working archive`.

## 0. Verdict at a glance

1. **Weighted excess-sheet tail theorem (`PROVED`, conditional only on the cited v4 Prop. A26/R5 sheet identity and the audited report `w_0(K)<=4u^F` bound for `beta<=0.600203`).** For a connected unfolded square-tiled surface map `C` with `F=sum_p k_p` faces on `n` distinct support plaquettes (`E=F-n` excess sheet incidences) and monodromy-summed weight `w_comp(C)`, one has
   `w_comp(C) <= u^F (4/9)^E`
   and, by the 5-choice map exploration through a fixed link,
   `sum_{C connected through ell, F faces} w_comp(C) <= (12/5)(5u)^F (4/9)^{max(E,0)}`.
   Thus every multi-sheet unfolded component pays an explicit exponential excess-sheet discount `(4/9)^E`, in addition to the parity `F` even. This is a valid all-order bound for **connected** unfolded maps (including arbitrary repeated plaquettes/monodromy), replacing the refuted naive component count on that class. **Failure point:** the full `(G2-rest)` weight is a sum over `mu`-connected components of a possibly **disconnected** unfolded surface `Sigma(pi,id)` (R5, Prop. A14); the disconnected assemblies are not counted by a single 5-choice exploration (doubled cube has `r=2`), so this theorem does not by itself prove `(G2-rest)`.
2. **Certified counterexample/erratum to the report `0.600210` parity crossing (`PROVED` arithmetic on the stated profile; `NUMERICAL` ceiling value).** report's `fast_ceil_parity.py` omitted the non-mod-2 `n=11` closed supports found by report (sheet vectors `(1,1,2)` at `F=12` and `(2,1,1),(1,2,1)` at `F=16`; contributions `4x^12*4800` and `4x^16*39,321,600`). At `beta_0=600203/1000000`, `F_s=0.011565`, `q_s->1^+`, `x=0.1536887...`:
   - without `n=11`: margin `+3.717e-6` (reproduces the borderline crossing), ceiling `~0.6002107`;
   - adding the `F=12` term only: margin `+3.83e-7`;
   - adding both report terms: `4x^16*39,321,600 = 1.524e-5`, margin **`-1.486e-5`**, ceiling **`~0.60017` < 0.600203**.
   Hence the parity + `R_tail`-start-24 profile does **not** cross the first-strip endpoint once the known `n=11` sector is included; the earlier `0.600210` figure is an omission artifact.
3. **Labels:** connected-map excess tail **PROVED** (given v4 sheet identities + audited `w_0<=4u^F` domain); `n=11` omission and negative margin **PROVED arithmetic / COUNTEREXAMPLE**; ceiling `~0.60017` **NUMERICAL**; full all-order multi-sheet `(G2-rest)` and actual 4D SU(2) Wilson **OPEN**. No breakthrough claim is made.

## 1. Excess-sheet inequality (proof)

Let `K` be a connected sheet component, support `gamma` of `n` plaquettes with sheet numbers `k_p>=1`, `F=sum_p k_p`, support links `L`, link multiplicities `m_l=1/2 sum_{p ni l} k_p`. Then `sum_l m_l = 2F` (each of `F` square faces has 4 edges, paired: `4F/2=2F` edge pairs) and every support link has `d_l>=2` (a link incident to one plaquette would force a forbidden within-plaquette pairing); since `sum_l d_l=4n`, `|L|<=2n`.

The sheet-expansion link factor is `c(m)=2^m/(m+1)!`. Since `c(m+1)/c(m)=2/(m+2)<=2/3` for all `m>=1`, `c(m)<=(2/3)^{m-1}` for every `m>=1`. Therefore
`prod_l c(m_l) <= (2/3)^{sum_l(m_l-1)} = (2/3)^{2F-|L|} <= (2/3)^{2F-2n} = (4/9)^{F-n}`.
Using the audited universal per-component bound `w_0(K)<=4u^F` (report Lemma 1; report verified `h_k R^k` decreasing through `beta<=0.600203`), we obtain
`w_0(K)<=4u^F prod_l c(m_l) <= 4 u^F (4/9)^{F-n}`.
For a fixed unfolded map with `F` faces, the 5-choice exploration through a fixed link gives at most `3*5^{F-1}` connected maps (identity of G2REST Lemma 2, valid for repeated plaquettes). Summing over `n<=F` gives the stated connected-map tail. Parity (`F` even, report Lemma 4.1) restricts to even `F`.

## 2. Counterexample computation: omitted report n=11 sector kills 0.600210

report proved exactly: 30 translation classes of closed 11-plaquette supports (four degree-3 links), with admissible sheetings `F=12` (`4800` structures through a fixed link) and `F=16` (`39,321,600` structures through a fixed link); the universal per-component bound gives `4x^12*4800` and `4x^16*39,321,600` per link. report `profile_variants.py` / `fast_ceil_parity.py` `R_low` contains only doubled-cube/seam `F=12,16` terms from report and omits both `n=11` terms. Re-evaluating the same parity, `S_emb` tail from 24, `R_tail=(12/5)(5x)^24/(1-(5x)^2)` profile (`KAPPA, MU, NP` as in report / v4):

| included `n=11` terms | margin at `beta_0=0.600203` (`F_s=.011565`, `q_s->1`) | profile ceiling |
|---|---:|---:|
| none (report) | `+3.717e-6` | `~0.6002107` |
| `F=12` only | `+3.83e-7` | `~0.6002038` |
| both `F=12,16` (complete report) | **`-1.486e-5`** | **`~0.60017`** |

The `F=16` contribution alone is `4*(0.1536887...)^16*39,321,600 = 1.524e-5`, which exceeds the total uncorrected margin by factor `4.1`. This is an erratum to the report borderline profile ceiling (not to parity itself and not to the already-open status of the true profile with exact non-embedded shells).

## 3. Failure point / what would close multi-sheet G2-rest

R5 writes the connected sheet component weight as `4^{-(r-1)}` times a product over `r` connected components of `Sigma(pi,id)`. The excess-sheet theorem controls one connected component; a full proof needs a convergent overlap-cluster sum over `r>=2` components sharing support plaquettes (smallest example: doubled cube `r=2`, `F=12`, `E=6`). Crude ordered-attachment bounds produce a superexponential `(1+F/5)^F` overcount and fail; using the exact embedded/local vertex inequality plus R5 join discount on the overlap graph is the named missing lemma. No full `(G2-rest)` or actual-Wilson theorem is claimed.

## 4. Reproduction

- `src/profile_check.py` (float, reproduces report and n=11 omission numbers; log in `logs/profile_check.log`).
- `src/profile_check2.py` (same with both report terms; pure stdlib; run as documented).
- `src/certify_n11_profile.py` (exact `Fraction` Bessel enclosure certificate of the negative margin at `beta_0` with both `n=11` terms; stdlib).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
