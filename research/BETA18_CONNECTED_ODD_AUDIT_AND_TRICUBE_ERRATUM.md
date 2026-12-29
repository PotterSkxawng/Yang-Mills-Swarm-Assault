# Full β¹⁸ coefficient, independent replication, and a zero-amplitude inventory erratum for the connected-odd coarse Wilson activity

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (exact finite computer-assisted algebra): the full corrected connected-odd coefficient of the one-step `b=2` coarse-plaquette activity is
     \[
     [\beta^{18}]E_{c1}^{(\mathrm{conn\text{-}odd})}=-\frac{7\,963\,164\,917}{547\,930\,452\,787\,200}.
     \]
     The inherited cost≤18 ledger is independently replicated: area≤18 all-half support/orbit/amplitude table (122,029 supports, 2,197 orbits, `S18=41081/16384`, distribution `880/16384 + 73696/32768 + 26880/131072 + 32/524288 − 128/262144`); cost≤16 missing even-spin corrections (9 monomials, 4,408 configurations/106 orbits); cost-18 connected-odd monomial sums `(1^8,2^5)=10/243`, `(1^10,2^4)=23/1296`, `(1^12,2^3)=7/1152`, `(1^14,2^2)=3/32`, `(1^16,2^1)=275/512`; disconnected cube-bubble sector adds `1/216` on `(1^10,2^4)` and `0` on `(1^16,2^1)`, giving final cost-18 amplitude sums `(1^8,2^5)=10/243`, `(1^10,2^4)=29/1296`, `(1^12,2^3)=7/1152`, `(1^14,2^2)=3/32`, `(1^16,2^1)=275/512`. The corrected Borel leading-log numerator through cost 18 is `K=38,000,400`, i.e. `C_log=−38,000,400/π`.
  2. `PROVED` (independent exact paths): all 393 connected-O cost-18 orbit representatives and the 4 cube-bubble orbit representatives were re-evaluated by a different exact route (degree-2 spin reduction → Chebyshev expansion of integer-spin loops → fundamental DSU integral) with **0 per-orbit mismatches**. Raw enumerator outputs were reconstructed and validated (fusion, odd-boundary `B0`, connectedness, canonical orbit keys, counts) with 0 bad raw configurations.
  3. `ERRATUM` (inventory only; coefficient unchanged): the inherited “complete cost-18 inventory” of 397 orbits / 20,672 supports misses **2 zero-amplitude orbits / 96 supports** in monomial `ρ_{1/2}^{16} ρ_1`, arising from closed 12-face tricube (XOR of three pairwise face-sharing 3-cubes around a link) odd bubbles attached to the area-4 main odd configuration by one even-spin face. Both omitted orbits have exact amplitude `0` by two independent exact evaluators, so `[β¹⁸]`, all monomial amplitude sums, and `K` are unchanged. Corrected cost-18 inventory: **399 orbits / 20,768 supports** (393 connected-O + 4 cube-bubble + 2 tricube).
  4. `PROVED` reconciliation: the inherited partial `−7966457717/547930452787200 + S/2^23` with `S=10/243` equals the connected-only coefficient `−7963769717/547930452787200`; adding the cube-bubble contribution `1/(216·2^22)` gives the full `−7963164917/547930452787200`.
- **Scope:** finite `8⁴`-torus strong-coupling graph/spin-network expansion of the one-step `b=2` coarse-plaquette fundamental character `E_c1(β)`. The exact value of each area-18 all-half amplitude and each cost≤18 monomial amplitude is at stake. No actual 4D SU(2) Wilson continuum, existence, mass-gap, or `(H2)` theorem is claimed; those remain `OPEN`.
- **Constants:** β⁴ `1/128`; β⁶ `−1/768`; β⁸ `1/1536`; β¹⁰ `1153/2211840`; β¹² `−185797/849346560`; β¹⁴ `1692667/11890851840`; β¹⁶ `51396613/11415217766400`; β¹⁸ `−7963164917/547930452787200`; `K≤18=38,000,400`; area-18 table `122,029` supports / `2,197` orbits / `S18=41081/16384`; cost-18 `399` orbits / `20,768` supports; tricube omitted `2` orbits / `96` supports / amplitude `0`.
- **Files:** `REPORT.md`; `checks.py` → `logs/checks.log` (24 PASS / 0 FAIL); `src/verify_amplitudes.py` → `logs/verify_amplitudes.log`, `tables/independent_cost18_agg.json`; `src/verify_inventory.py` → `logs/verify_inventory.log`; `src/check_tricube2.py` → `data_tricube_valid_full.json`; `src/tricube_orbits.py` → `logs/tricube_orbits.log`, `tables/tricube_orbits.json`; `src/check_tricube_dsu.py` → `logs/check_tricube_dsu.log`; `src/missing_area10.py` → `logs/missing_area10.log`; `logs/rerun_audit_area18.log`.
- **One-line public summary:** Exact `β¹⁸` of the corrected connected-odd coarse Wilson activity is `−7963164917/547930452787200`, independently replicated; the cost-18 inventory gains two overlooked zero-amplitude tricube orbits (96 supports), leaving the coefficient and Borel log unchanged.
- **Opening exploited:** the inherited area-18 audit plus connected-odd cost-18 completion and the earlier partial leaving one cost-18 monomial `S` open; checked both coefficient and claimed completeness of the configuration inventory.
- **Ledger item moved:** C17-L1 (full β¹⁸ / area-18 support enumeration and exact coefficient; cost-18 mixed amplitudes) from `OPEN` to `PROVED` for the exact finite coefficient and monomial data, with an explicit `ERRATUM` correcting the cost-18 orbit/support inventory by two zero-amplitude orbits.

---

## 1. Expansion and decomposition

Write `ρ_{n/2}(β)=(n+1)I_{n+1}(β)/I_1(β)`, where `n=2j` is the face `twoj` label. Every face is either odd-labelled (`n` odd, half-integer spin; set `O`) or even-labelled (`n≥2` even, integer spin; set `E`). Fusion at each lattice link, including the external boundary spin `1` on the eight coarse-loop edges `B0`, requires
\[
\sum_{\text{incident}} n \equiv 0 \pmod 2,\qquad 2\max n \le \sum_{\text{incident}} n.
\]
Parity at every link is equivalent to `∂O mod 2 = B0`; `E` is unrestricted at the mod-2 level. The connected-odd activity is the sum over connected full face supports of the exact SU(2) spin-network amplitude `A_S({n_f})` times `∏ρ_{n_f/2}`. The old boundary-support expansion (`∂S=B0`, all faces on one closed surface) is the special case `∂E=0`; it omits the `∂E≠0` sectors.

For `β¹⁸` the exact decomposition is
\[
[\beta^{18}]E_{c1}=[\beta^{18}]E_{\rm old\text{-}full}
+[\beta^{18}]E_{\rm miss,\ cost\le16}
+[\beta^{18}]E_{\rm new,\ cost=18}.
\]
The three terms are:
1. **Old-support full** (area≤18 all-half + mixed cost-16 families A,B, expanded through `β²⁰`):
   `−5694677477/547930452787200`.
2. **Cost≤16 missing even-spin Bessel tails** (9 monomials, leading costs 10/14/16, expanded to `β¹⁸`):
   `−12025021/2283043553280`.
3. **New cost-18 leading amplitudes** (sum over all cost-18 monomials, `∏1/(2^n n!)` per face):
   `36757/32614907904`.

Their exact sum is
\[
-\frac{5694677477}{547930452787200}-\frac{12025021}{2283043553280}+\frac{36757}{32614907904}
=-\frac{7963164917}{547930452787200}.
\]
`checks.py` independently recomputes the exact `Fraction` Bessel expansion through `β²⁰` from the monomial ledger and reproduces:
β⁴ `1/128`, β⁶ `−1/768`, β⁸ `1/1536`, β¹⁰ `1153/2211840`, β¹² `−185797/849346560`, β¹⁴ `1692667/11890851840`, β¹⁶ `51396613/11415217766400`, β¹⁸ `−7963164917/547930452787200`. The old-support value `−5694677477/547930452787200` and the cost≤16 missing tail `−12025021/2283043553280` are reproduced exactly.

---

## 2. Area-18 audit

`logs/rerun_audit_area18.log` reruns the exact area≤18 audit:
- Three independent area≤18 support lists are set-equal: 122,029 supports, area histogram `{4:1, 8:16, 10:96, 12:308, 14:3424, 16:16568, 18:101616}`; every support has mod-2 boundary exactly `B0` (0 failures).
- Orbit table: 2,197 rows, counts `1,1,4,12,76,339,1764`; canonical orbit sizes sum to 122,029 and expand to the full support set.
- Orbit amplitudes: 433 area≤16 + 1,764 area-18 rows; weighted sums
  `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096, 41081/16384`.
- Area-18 distribution: `128·(−1/262144) + 32·(1/524288) + 26880·(1/131072) + 73696·(1/32768) + 880·(1/16384) = 41081/16384`; 4 negative orbits of size 32, 128 supports, each `−1/262144`.
- Independent re-evaluation of all 2,197 orbit representatives uses the exact oriented-epsilon DSU evaluator and reports **0 amplitude mismatches** (`AUDIT_AREA18 PASS`).

`checks.py` independently re-reads the amplitude CSV rows and confirms the same totals/distribution (24/24 checks pass).

---

## 3. Cost-18 inventory and independent replication

### 3.1 Raw enumerator reconstruction

The inherited cost-18 inventory has two parts:
- **Connected odd support `O`**: all odd labellings of connected area≤16 supports with `∂O=B0`, plus all fusion-valid even-face insertions within budget. Reconstructing every raw enumerator line (643 lines) and validating fusion, odd boundary, connectivity, and canonical orbit keys under the 64-element boundary stabilizer gives exactly **502 canonical orbits** (109 at cost≤16, 393 at cost 18), with cost/support counts `10:1/16`, `14:18/640`, `16:90/3,832`, `18:393/20,528`. Zero bad raw configurations; zero orbit-size mismatches.
- **Disconnected closed odd bubble + main odd configuration**: the cube-bubble sector reconstructs 421 raw lines; after filtering connected full supports, exactly **4 canonical orbits / 144 supports** remain (2 orbits of `ρ_{1/2}^{10}ρ_1^4` and 2 orbits of `ρ_{1/2}^{16}ρ_1`). Amplitudes are `1/10368` on both `(1^10,2^4)` orbits (total `1/216`, weighted 48 supports) and `0` on both `(1^16,2^1)` orbits (96 supports). The other-bubble search (area-10 boxes, area-12 edge-sharing pairs, disjoint cube pairs) produced 132 distinct full-config orbits, all non-connected (0 kept). These checks are logged in `logs/verify_inventory.log` (`VERIFY_INVENTORY PASS`).

### 3.2 Independent exact amplitude re-evaluation

Instead of the analytic single-holonomy reduction used in the main cost-18 evaluation, `src/verify_amplitudes.py` evaluates every orbit representative by:
1. exact elimination of every multiplicity-2 lattice link (`spin_reduce.reduce_spins`);
2. Chebyshev expansion of each remaining integer-spin loop into copies of fundamental loops;
3. exact fundamental DSU integral (`fund_integral_dsu`).

All 393 connected-O orbit representatives and 4 cube-bridge orbit representatives match the inherited amplitudes exactly: **0 per-orbit mismatches**; `VERIFY_AMPLITUDES PASS`. Aggregated independent values:
- connected-O: `(1^8,2^5)=10/243` (448 supports), `(1^10,2^4)=23/1296` (192), `(1^12,2^3)=7/1152` (112), `(1^14,2^2)=3/32` (2,304), `(1^16,2^1)=275/512` (17,472);
- cube-bridge: `(1^10,2^4)=1/216` (48), `(1^16,2^1)=0` (96);
- total (before the erratum below): `(1^8,2^5)=10/243`, `(1^10,2^4)=29/1296`, `(1^12,2^3)=7/1152`, `(1^14,2^2)=3/32`, `(1^16,2^1)=275/512`, over 20,672 supports.

### 3.3 Omitted tricube sector (`ERRATUM`, zero coefficient change)

A closed connected 2-cycle of area ≤12 is one of: a 6-face cube; a 10-face pair of 3-cubes sharing a face (including pairs extending on the same side along different remaining axes); a 12-face pair of cubes with face-disjoint boundaries; or a 12-face **tricube** equal to the XOR of three pairwise face-sharing 3-cubes around a common link. The inherited disconnected-bubble search generated only cubes, same-orientation boxes, edge-sharing pairs, and disjoint cube pairs; it omitted tricubes and same-side (“bent”) face-sharing pairs.

We closed both omissions:
- **All area-10 face-sharing pairs:** enumerated all 147,456 pair-face XOR supports. Restricting to link-disjoint link-distance≤2 from the area-4 main odd configuration gives 13,664 candidates; canonicalising under the boundary stabilizer gives 296 bubble orbits for the cost-4 main configuration (budget `B=4`) and 339 orbits for the cost-6 main configuration (`B=2`). An exhaustive forced-frontier even-face search over each representative yields **0 valid connected full configurations** (`logs/missing_area10.log`).
- **All tricubes (all 8 side choices around every link):** enumerating the full 8-sign tricube family and all single-even-face completions of the area-4 main configuration yields exactly **96 raw valid configurations**, forming **2 canonical orbits** of sizes 64 and 32 (`union of G images = 96 raw`). Both have area 17 faces, cost 18, monomial `ρ_{1/2}^{16}ρ_1`, and exact amplitude **0**, confirmed by two exact evaluators: the reduction→Chebyshev→DSU route and direct full-DSU (`logs/tricube_orbits.log`, `logs/check_tricube_dsu.log`). Neither orbit belongs to the inherited connected-O or cube-bubble tables.
- Therefore the corrected cost-18 inventory is **399 orbits / 20,768 supports** (393 + 4 + 2); monomial support counts become `(1^8,2^5):448`, `(1^10,2^4):240`, `(1^12,2^3):112`, `(1^14,2^2):2,304`, `(1^16,2^1):17,664`. Every monomial amplitude sum, `[β¹⁸]`, and `K` are unchanged because the two missing orbits have amplitude zero.

The forced-frontier search was sanity-tested on a known tricube completion (finds the known even-face assignment). The full cost-18 monomial sums used in §1 therefore remain exact; the erratum is confined to the completeness of the orbit/support inventory.

---

## 4. Borel leading log at `t=2`

For a monomial `C∏ρ_{n/2}^{m_n}`, the exact leading logarithmic coefficient at the nearest Borel singularity `t=2` is
\[
C_{\log}=-\frac{2}{\pi}C\Big(\prod_n(n+1)^{m_n}\Big)N_{\rm odd},\qquad N_{\rm odd}=\sum_{n\ \mathrm{odd}}m_n.
\]
The inherited cumulative numerator through old-support cost≤18 is `32,035,216`; the cost≤16 missing monomials add `2,104,704`; the new cost-18 monomials add `3,860,480`:
`(1^8,2^5)` `40,960`; `(1^10,2^4)` `29,440` (plus cube part `7,680`); `(1^12,2^3)` `16,128`; `(1^14,2^2)` `387,072`; `(1^16,2^1)` `3,379,200`; tricube `0`. Hence
\[
K_{\le18}=32,035,216+2,104,704+3,860,480=38,000,400,\qquad C_{\log}=-\frac{38,000,400}{\pi}.
\]
`checks.py` reproduces all three contributions and the total exactly. All finite-order leading-log numerators remain negative (no finite-order cancellation); the nearest singularity is `t=2 < c_*=3π²/11=2.691710…`, so the termwise graph Borel disk obstruction is unchanged.

---

## 5. Reconciliation with the inherited partial and scope guard

- **Inherited partial:** writing the cost≤18 connected-odd coefficient as `−7966457717/547930452787200 + S/2^23`, the missing `(1^8,2^5)` sum is `S=10/243`; the resulting value is `−7963769717/547930452787200`, exactly the connected-only value. Adding the cube-bubble leading term `1/(216·2^22)` gives the full `−7963164917/547930452787200`. This reconciles the earlier open-`S` report with the completed ledger.
- **Scope guard:** these are exact finite strong-coupling graph/spin-network and formal Borel statements on `8⁴` for `E_c1`. The two omitted tricube orbits have zero amplitude and do not alter any coefficient. No actual 4D SU(2) Wilson existence, mass gap, continuum limit, `(H2)`, or Wall-II theorem is proved; all such targets remain `OPEN`.

---

## 6. Reproducibility

All code is pure Python 3 stdlib (plus the credited exact evaluators under the inherited read-only source tree); logs are exact `Fraction`/integer outputs.
- `checks.py` → `logs/checks.log`: **24 PASS / 0 FAIL**.
- `src/verify_amplitudes.py` → `logs/verify_amplitudes.log`: 397 orbit amplitudes via alternate exact route; 0 mismatches.
- `src/verify_inventory.py` → `logs/verify_inventory.log`: raw output reconstruction; `VERIFY_INVENTORY PASS`.
- `src/check_tricube2.py` → `data_tricube_valid_full.json`: complete 8-sign tricube enumeration + single-even-face completions; 96 valid raw configs.
- `src/tricube_orbits.py` → `logs/tricube_orbits.log`, `tables/tricube_orbits.json`: 2 orbits / 96 supports / amplitude 0.
- `src/check_tricube_dsu.py` → `logs/check_tricube_dsu.log`: direct full-DSU confirmation of amplitude 0.
- `src/missing_area10.py` → `logs/missing_area10.log`: all area-10 pair-face bubbles, 0 valid connected configurations.
- `logs/rerun_audit_area18.log`: area≤18 audit (`AUDIT_AREA18 PASS`).

**Final labels:** exact finite `[β¹⁸]`, area-18 table, cost-18 amplitude sums, Borel `K`, raw-output reconstruction, and independent amplitude replication: `PROVED` (exact finite computer-assisted). Completeness of the inherited cost-18 orbit inventory: corrected by `ERRATUM` (two omitted zero-amplitude tricube orbits; coefficient unchanged). Actual 4D SU(2) Wilson consequences: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
