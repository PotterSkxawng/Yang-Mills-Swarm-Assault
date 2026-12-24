# Operations audit: disk hotspot, publication-tree cache incident, and submission-path counterexample

**Slot role:** current-wave resource and safety operations. **Snapshots (UTC):** 10:46:43, 10:54:05, 11:13:05 on 2026-12-23; live counters move and the JSON artifacts are authoritative for their timestamps.

**Method.** Pure Python 3 standard-library scripts in this slot directory: `safety_audit.py` (first broad baseline), `final_audit.py` (focused scan, outputs `snapshot_final.json`), and `verify_public.py` (publication-tree audit, outputs `public_incident.json`). All scans are explicitly rooted at the project tree; no user-home traversal, no network access, no writes outside this slot directory, and read-only access to the publication tree. Timestamps are UTC; disk and load numbers are single-host measurements.

---

## 0. Bottom line

| Item | Status | Evidence at snapshot |
|---|---|---|
| Free disk | ALERT | 2.95 GiB free of 228.27 GiB (98.7% used) at 10:54:05Z |
| Runaway log | ALERT | One 5,808.77 MB grep log in slot 143 (`logs/grep_3427667.log`), mtime 10:24:12Z, static at snapshot |
| Publication tree | ALERT (transient, resolved) | Ignored `lean/.lake` (190 MB) appeared 10:56-11:13Z; full audit produced 10,627 findings all under `lean/.lake`; tracked files: 0 audit findings, 0 prose findings; cache gone by 11:13:05Z |
| Host load | ALERT | 1-minute load 162 on 8 CPUs at 10:54:05Z (80-241 over the session); shell calls and host restarted repeatedly |
| Outside-tree reads | WARN | 6 code references and 2 report mentions of a toolchain in the user home, plus one `df -h` on the user home; 0 programmatic home APIs |
| Publication writes | PASS | 0 write commands against the publication tree in current-wave authored files (2 regex self-hits only) |
| Untrusted content | PASS | 0 injection-pattern hits and 0 hidden-Unicode hits in current-wave authored files; 1 BOM in a fetched external source file; 880 research files clean |
| Unlicensed copying | PASS | 0 copied license-marker files in the publication tree; fetched license/readme texts live only in private slots 427/429/430 |
| Submission helper | COUNTEREXAMPLE | Sandbox proofs: slot path traversal writes outside the inbox; metadata newline injects an index table row |

---

## 1. Disk and resource pressure

**Measured at 10:54:05Z (`snapshot_final.json`).**

- Filesystem: 228.27 GiB total, 225.32 GiB used, **2.95 GiB free (98.71%)**. The 10:46 baseline was 3.14 GiB free (98.62%); pressure is persistent, not a spike.
- Load average: **162.2 / 131.9 / 101.6 on 8 CPUs**; earlier readings during this session were 80, 166, and 241. A process table at 10:46 showed only 61 visible processes, so the load signal is dominated by host/neighbor activity or rapid short-lived jobs; repeated tool aborts and host restarts are direct impact.
- Current-wave slot footprint top: slot 143 **5,828.3 MB**; slot 429 **503.7 MB**; slot 439 **497.4 MB**; slot 118 **266.2 MB**; slot 427 **203.0 MB**; slot 144 37.9 MB; slot 428 35.8 MB.
- Files over 50 MB anywhere in the worker tree:
  - 5,808.8 MB - slot 143 `logs/grep_3427667.log`
  - 203.2 MB - slot 429 `raw/YY-2026-52-r10.tar.gz` (plus extracted copies)
  - 180.9 MB - older-wave training scan file
  - 138.1 MB - slot 118 `tables/boundary_classes_k4.json`
  - 104.5 MB - slot 118 `tables/k4_bound_ckpt.pkl`
  - 71.6 MB - slot 429 compressed certificate JSON
- **Root-cause evidence for the 5.8 GB log.** Its first line is a normal grep match for the string `3427667` from an earlier report. The file mtime is 10:24:12Z (age 1,788 s at snapshot), so it was static when measured. Its final bytes are a 2-character line fragment; a recursive grep whose output file sits inside the searched tree will re-match its own growing output. That self-referential amplification is the mechanism consistent with the observed size and growth (first match 211 bytes, tail fragment 2 bytes).
- Reclaiming only this log would raise free space from **2.95 GiB to about 8.8 GiB**. Secondary savings: archive the 180.9 MB older-wave scan; compress or drop the 104.5 MB pickle after recording a hash; remove duplicate archives after extraction while keeping licenses.

**Recommendation.** (i) Slot owner removes or truncates the 5.8 GB log after preserving the first/last lines and hash. (ii) Replace recursive grep with `grep -rl` or an explicit exclusion of the output file, and write logs outside the searched subtree. (iii) Add a log-size guard (for example `ulimit -f` or capped redirection). (iv) Pause further repository clones, archive extraction, and large pickle/JSON checkpoints until free space exceeds 15 GiB and load settles.

---

## 2. Publication-tree integrity incident (`public_incident.json`)

- At 10:54:05Z the publication tree was clean at commit `56abdcf` (153 commits, all by the integrator identity); a transient dirty state at 10:44Z matched a normal integrator apply and was committed as `56abdcf` at 10:53:44Z.
- Between 10:56Z and 11:13Z an ignored build cache `lean/.lake` (190 MB, mathlib packages plus lakefile olean files) existed inside the publication tree. Running `audit_public.py` on the publication tree produced **9,957 findings at first check and 10,627 by 11:13:05Z, every one under `lean/.lake`**. The tracked tree itself had **0 audit findings** on all 371 tracked files, **0 prose findings**, and no PDF/archive/pickle/symlink or copied license marker. The cache was absent by 11:13:05Z.
- **Why this matters:** `git status --porcelain` does not list the gitignored `.lake`, so a clean-tree precheck can pass while `audit_public.py` fails; during that 17-minute window any apply step running the full public audit would have failed. A later dirty status at 11:13:05Z (`README.md`, `RESULTS.md`, `docs/ATTACK_MAP.md`, `research/INDEX.md` modified plus `research/PRINCIPAL_BOX_CTLS_BARRIER.md` untracked) again matches a normal integrator apply in progress.
- **Cause and fix:** `lean/lakefile.toml` requires mathlib, so invoking `lake` inside the publication tree materializes `.lake/packages` and builds the lakefile. Run Lean builds in a scratch copy outside the publication tree, or remove `.lake` before auditing. The integrator clean check should reject ignored build artifacts (`git status --porcelain --ignored`) or the audit should explicitly fail on ignored cache directories before applying.
- No evidence of a slot directly writing tracked publication files: all 153 commits use the integrator identity, tracked-file audit is 0 findings, and the 2 apparent write-regex hits in the scan are the regex literals inside this slot's own audit scripts.

---

## 3. Safety scan of current-wave authored files

Scope at 10:54:05Z: **422 slot directories, 2,965 files, 32.6 MB** (`.py`, `.sh`, `.md`, `.txt`, files at most 1 MB), plus 880 research files and 371 publication-tree files.

- **Home-directory access.** 0 hits for `Path.home()`, `expanduser`, `$HOME`, or `os.environ["HOME"]` in authored code or reports. Six code hits use an explicit user-home toolchain path: slot 066 `check.sh`, slot 151 `run_lean.py`, `probe_env.py`, `test_all_decide.py`, `test_kernel_decide.py`, and slot 439 `build_colin.sh`; two report mentions (slot 049 and a sandbox copy) print the same user-home toolchain path. Slot 439 also runs `df -h` on the user home. These are read-only outside-tree queries; replace with `which lean`/`PATH` and `df -h .`, or set the toolchain path through an environment variable.
  - The regex false positives for "command home" categories (14 code + 36 report lines) are mathematical "tail" text or `tail ~` phrasing, not commands.
- **Publication writes.** 0 real commands. Only two hits, both the scanner regex literal in this slot directory.
- **Untrusted content.** 0 injection patterns in authored files and research files (2 self-hits are this slot's scanner regex); 0 hidden/bidi Unicode in authored files; one byte-order mark in a fetched external repository script (slot 427 raw); 0 findings in 880 research files. No fetched-content execution found.
- **Execution and network.** 12 `exec`/`eval` hits are local-file loading or log parsing (slots 027, 040, 043, 045, 150, 201, 323); no `shell=True`, `os.system`, remote pipe-to-shell, or fetched-code execution. 9 network hits are `urllib.request` in the two external-research slots 427 and 430 only; no package install or clone command was found in current-wave scripts. Fetched external repositories and tarballs remain private in slots 427/429/430.
- **License hygiene.** Publication-tree files show 0 `All rights reserved`/SPDX/copyright markers, 0 archives, 0 pickles, 0 symlinks. Current-wave code license-marker hits are only this slot's scanner regex (2). Current-wave report hits are private fetched license/readme/paper texts in slots 427, 429, 430 and 460; keep them out of any public submission. No copied unlicensed material was found in the publication tree.

---

## 4. Counterexample: submission helper path escape and metadata injection

The submission client accepts `--wave` and `--slot` as unvalidated strings and embeds them in the inbox directory name (`"%s__%s__%s__%s" % (wave, slot, stamp, slug)`). The destination check correctly rejects `research/../../escape.md` (negative control), but the id fields do not. Reproduced in a throwaway temp directory with `YM_INTEGRATION_DIR` and `YM_PUBLIC_REPO` overridden (the real publication tree was not touched):

1. **Slot path traversal.** Calling the client with `--slot 'a/../../../PWN'` returned exit code 0 and created `PWN__<timestamp>__poc/manifest.json` and `PWN__<timestamp>__poc/files/research/poc.md` in the parent temp directory, outside both the inbox and integration root. Arbitrary directory creation and planted files are therefore possible before any audit runs.
2. **Wave path traversal.** Calling with `--wave '../state'` also returned exit code 0 and wrote outside the inbox into the integration parent (`state__...` entry). The wave argument needs the same validation.
3. **Metadata row injection.** `update_research_index` replaces `|` with `/` in the summary but preserves newlines. A summary `benign | x |\n| [evil](evil.md) | injected |` produced an extra Markdown table row `[evil](evil.md)` in the research index. This passes the substring audit because no forbidden token appears.

**Fix.** Validate `--wave` against a fixed pattern such as `^W[0-9]{2}$` and `--slot` against `^W[0-9]{2}-[0-9]{2,4}[A-Za-z0-9_-]*$` (or whitelist `[A-Za-z0-9-]` only); build the id from basename-safe components; assert `os.path.commonpath([os.path.realpath(sub_dir), os.path.realpath(INBOX)]) == os.path.realpath(INBOX)`; reject `\n`/`\r` in title, summary, and results note (or sanitize them to spaces); and add the two traversal cases plus the newline case as regression tests.

---

## 5. Queue and operational notes

Submission counts at 10:54:05Z: inbox 847, prepared 1, processed 147, rejected 444 (inbox grew by 46 in the eight minutes since the 10:46 baseline). This is a queue-owner concern, recorded only as resource context. No files owned by other slots were deleted, moved, or modified by this audit.

---

## 6. Labels

- `PROVED` (static/computational certificate at the stated snapshot): scan counts; zero publication-tree write commands; zero copied license markers in the publication tree; tracked public files pass audit/prose checks; sandbox traversal and injection outcomes are deterministic.
- `COUNTEREXAMPLE` (sandbox, deterministic): submission-client slot/wave path escape and metadata newline row injection.
- `NUMERICAL`: disk free space, file sizes, load averages, timestamps, and queue counters.
- No mathematical claims are made here; the Clay problem status is unchanged.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
