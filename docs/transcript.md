# Formalizing *An exponential improvement for diagonal Ramsey* in Lean 4 — chat

A copy of the conversation between me and Claude (Claude Code). Times are UTC. Claude's work steps (commands, file edits) are collapsed under “▸ steps”; click to expand.

## Messages sent by Noah

1. [My goal for a class project is to formalize this paper, partly or entirely, in Lean, with …](#you-message-1) <sub>2026-12-09 20:08</sub>
2. [Walk me through what you've done so far.](#you-message-2) <sub>2026-12-09 20:13</sub>
3. [Are you still running tasks in the background? Can I shut off my computer?](#you-message-3) <sub>2026-12-09 20:18</sub>
4. [Alright, is everything set up now?](#you-message-4) <sub>2026-12-09 21:40</sub>
5. [can I give you permission to update environments at will?](#you-message-5) <sub>2026-12-09 21:41</sub>
6. [Alright. Where can I find the lean file? I'd like to edit it/see changes](#you-message-6) <sub>2026-12-09 21:43</sub>
7. [Give instructions to open the folder & push changes in vs code. I already have github inst…](#you-message-7) <sub>2026-12-09 21:44</sub>
8. [Lets pick up where we left off. Summarize whats been done so far](#you-message-8) <sub>2026-12-10 21:00</sub>
9. [I'd like you to organize your work in the following way: first, present all relevant defin…](#you-message-9) <sub>2026-12-10 21:09</sub>
10. [No need to stop after phase 1, just follow my suggestions. I'd like you to prove Theorem 1…](#you-message-10) <sub>2026-12-10 21:11</sub>
11. [will you keep going when your limit resets?](#you-message-11) <sub>2026-12-11 01:01</sub>
12. [Continue until you are done](#you-message-12) <sub>2026-12-11 01:02</sub>
13. [I hit my usage limit while you were working, but it has reset now. Please continue from wh…](#you-message-13) <sub>2026-12-11 02:01</sub>
14. [You're all finished?](#you-message-14) <sub>2026-12-11 03:26</sub>
15. [Here are some questions: 1. How closely did you follow the paper? Mention where you diverg…](#you-message-15) <sub>2026-12-11 21:24</sub>
16. [What are the final number of lemmas, theorems, appendices, etc., that you formalized](#you-message-16) <sub>2026-12-11 21:40</sub>

---

### You (message 1)
<sub>2026-12-09 20:08</sub>

> 📎 *2303.09521v2.pdf*
>
> My goal for a class project is to formalize this paper, partly or entirely, in Lean, with AI. Start by summarizing the paper. Is theorem 1.1 the only major result, and the rest of the paper helps prove theorem 1.1?
>
> Also, set up the repository. One directory should be called "lean" with all the tools you need for lean. Another one is "sources" containing the paper and any other necessary references. The final one is "tools" with your programs.

[↑ back to messages](#messages-sent-by-noah)

#### Claude

<details><summary>▸ 5 steps</summary>

- Ran a command
- Ran a command
- Read `scratch/paper.txt`
- Ran a command
- Read `scratch/paper.txt`

</details>

Still reading the paper (now on Sections 6–12) before writing the summary and setting up the repo.

<details><summary>▸ 3 steps</summary>

- Ran a command
- Ran a command
- Ran a command

</details>

Network is available. Installing the Lean toolchain (elan) and fetching related references in parallel.

<details><summary>▸ 3 steps</summary>

- Ran a command
- Ran a command
- Ran a command

</details>

arXiv and github.com web pages are blocked by the network policy (raw GitHub works), so I'll record those references with links instead. Now creating the Lean/Mathlib project.

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

The network policy blocks the Lean toolchain host (release.lean-lang.org) and github.com. Checking the environment docs.

<details><summary>▸ 4 steps</summary>

- Read documentation
- Get environment
- Create environment
- Ran a command

</details>

It also needs `releases.lean-lang.org` (plural). Adding that host to the new environment.

<details><summary>▸ 2 steps</summary>

- Get environment
- Update environment

</details>

While the network change propagates, I'll write the repo docs. Quick host check first:

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

All hosts reachable now. Installing the toolchain and creating the Mathlib project (in the background since the cache download is large).

<details><summary>▸ 3 steps</summary>

- Ran a command
- Ran a command
- Ran a command

</details>

Meanwhile, fetching the reference papers and Bhavik Mehta's existing Lean 3 formalization of this paper (a useful reference).

<details><summary>▸ 4 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Key finding: this paper's Theorem 1.1 has already been fully formalized in **Lean 3** by Bhavik Mehta (~17.5k lines). Checking license and the Mathlib download progress.

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Mathlib is still downloading. Writing the summary, references index, tools, and a Lean skeleton in the meantime.

<details><summary>▸ 3 steps</summary>

- Wrote `sources/paper_summary.md`
- Wrote `sources/README.md`
- Ran a command

</details>

Now the tools scripts:

<details><summary>▸ 3 steps</summary>

- Ran a command
- Wrote `tools/progress.py`
- Ran a command

</details>

Mathlib cache still downloading. Writing the Lean skeleton (definitions and theorem statements, with `sorry` placeholders for now):

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Now the root README and .gitignore, while waiting:

<details><summary>▸ 3 steps</summary>

- Ran a command
- Ran a command
- ToolSearch

</details>

Mathlib is still downloading. I'll commit what's done in the meantime.

<details><summary>▸ 2 steps</summary>

- Ran a command
- Ran a command

</details>

I'm waiting for the Mathlib download to finish; I'll build and check the Lean files when it does.

---

### You (message 2)
<sub>2026-12-09 20:13</sub>

> Walk me through what you've done so far.

[↑ back to messages](#messages-sent-by-noah)

#### Claude

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Here's where things stand.

## 1. Reading and summarizing the paper

I read the whole paper (Campos, Griffiths, Morris and Sahasrabudhe, arXiv:2303.09521v2, 59 pages), focusing on the parts the main theorem depends on. The full summary and a dependency map are in `sources/paper_summary.md`.

**Your question: is Theorem 1.1 the only major result?** No, there are two:

- **Theorem 1.1:** R(k) ≤ (4 − ε)^k for large k. This is the headline result.
- **Theorem 1.2:** R(k, ℓ) ≤ e^{−δℓ + o(k)} C(k+ℓ, ℓ) for ℓ ≤ k. This is a separate exponential improvement for off-diagonal Ramsey numbers.

Theorem 1.1 only needs part of the paper:
- **Needed:** Sections 3–12, plus Appendix A and some of the inequalities in Appendix D.
- **Not needed:** Sections 13–14 and Appendices B and C. They exist to prove Theorem 1.2, which also gives a second proof of 1.1 with a better ε (2⁻⁷ instead of 2⁻¹⁰).

The chain for Theorem 1.1 runs as follows:
- **Section 3** defines the "Book Algorithm".
- **Sections 4–7** analyse its steps.
- **Section 8** is the Zigzag Lemma, the hardest step.
- **Sections 9–10** prove off-diagonal bounds, which are useful results in their own right.
- **Section 11** reduces the diagonal case to the off-diagonal one.
- **Section 12 and Appendix A** finish with a numerical calculation.

**Important for scoping your project:** Theorem 1.1 has already been fully formalized, which you may want to tell your instructor.
- **Lean 3:** Bhavik Mehta, about 17.5k lines. Because it's Lean 3, it doesn't compile with today's Lean 4 and Mathlib.
- **Isabelle:** Lawrence Paulson.

Porting or re-proving pieces in Lean 4 is still real work, but you should decide how you'll use these as references.

## 2. Network setup
The default cloud environment blocked the Lean toolchain servers, GitHub and arXiv. I created a personal environment for this repo, "final_project (Lean + Mathlib)", that allows those hosts, and this session now uses it.

## 3. Repository layout (committed locally, not pushed yet)
- **`lean/`**: a Lean 4 project using Mathlib, with Mathlib pinned to a specific commit.
  - `Basic.lean` defines Ramsey numbers R(k, ℓ) using Mathlib's graph library. It contains one small sanity lemma that is actually proved, and the Erdős–Szekeres bound R(k, ℓ) ≤ C(k+ℓ, ℓ), which is stated with `sorry`.
  - `MainResults.lean` states Theorems 1.1 and 1.2, also with `sorry`.
- **`sources/`**:
  - the paper;
  - v1 of the paper, which v2 cites for the proofs in Appendix D;
  - Gupta–Ndiaye–Norin–Wei's follow-up paper (R(k) ≤ 3.8^k);
  - the summary and a README listing the references.

  Mehta's Lean 3 code is cloned into `sources/external/`. I set git to ignore that folder; `tools/fetch_references.sh` downloads it again.
- **`tools/`**:
  - `setup_lean.sh`: installs Lean, downloads Mathlib and builds.
  - `build.sh`: rebuilds the project.
  - `update_mathlib.sh`: moves to a newer Mathlib.
  - `extract_paper_text.sh`: converts the paper PDF to plain text.
  - `progress.py`: lists remaining `sorry`s and tracks which paper results are done. You tag Lean declarations with `[paper: Lemma 5.1]` for it to find them.

## Still in progress
- **Mathlib download:** the precompiled Mathlib files are still downloading.
- **Lean files not yet checked:** the Lean files haven't been compiled, so it's possible a statement needs a small fix. Once the download finishes I'll run `lake build`, fix anything that fails, and commit.
- **Push:** after that I'll push to the `claude/sleepy-dijkstra-d8uukf` branch.

A natural first milestone is proving the Erdős–Szekeres bound in Lean 4, since everything else depends on it.

---

### You (message 3)
<sub>2026-12-09 20:18</sub>

> Are you still running tasks in the background? Can I shut off my computer?

[↑ back to messages](#messages-sent-by-noah)

#### Claude

<details><summary>▸ 2 steps</summary>

- Ran a command
- WrapUp

</details>

Yes, you can shut off your computer. Nothing is running on it: this session runs in a cloud container, and the only background task is the Mathlib download, which runs in that container.

So nothing gets lost, I just pushed everything to GitHub on the branch `claude/sleepy-dijkstra-d8uukf`. That includes the summary, the three folders, the scripts and the Lean files.

- **If the container stays up:** the download will finish, and I'll build and check the Lean files when you next send a message.
- **If the cloud reclaims the container while it's idle:** you lose only the downloaded files. Running `tools/setup_lean.sh` in a new session downloads them again (it takes a few minutes).

The Lean files haven't been compiled yet, so checking that they build is the first thing to do next time.

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

The Mathlib download ran out its one-hour time limit and downloaded nothing, so something is blocking it. Running it in the foreground to see the error:

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

The Mathlib build cache is served from `cache.mathlib.org`, a host I didn't anticipate, and the network policy blocks it. Adding it to this project's environment:

<details><summary>▸ 3 steps</summary>

- Get environment
- Update environment
- Ran a command

</details>

Mathlib downloaded. Now building the project:

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

---

### You (message 4)
<sub>2026-12-09 21:40</sub>

> Alright, is everything set up now?

[↑ back to messages](#messages-sent-by-noah)

#### Claude

Yes, almost: the project builds successfully. Running the last checks, then committing.

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Expected result: three `sorry` placeholders and no errors. Updating the README's list of required hosts, then committing and pushing:

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

One more step: I'll save a setup script to the project's environment, so future sessions start with Lean and Mathlib already installed. First, testing it from the directory where it will run:

<details><summary>▸ 2 steps</summary>

- Ran a command
- Update environment

</details>

---

### You (message 5)
<sub>2026-12-09 21:41</sub>

> can I give you permission to update environments at will?

[↑ back to messages](#messages-sent-by-noah)

#### Claude

<details><summary>▸ 1 step</summary>

- WrapUp

</details>

**Is everything set up?** Yes.

- **Mathlib download:** the earlier download had failed because Mathlib's cache lives on `cache.mathlib.org`, which I hadn't allowed. I added that host, and all 9,189 precompiled Mathlib files downloaded.
- **Build:** the Lean project builds with no errors. The only warnings are the 3 `sorry` placeholders: the Erdős–Szekeres bound, Theorem 1.1 and Theorem 1.2.
- **Progress tracker:** `tools/progress.py` works. It marks `ramsey_le_choose` as done because that proof has no `sorry` of its own, but it still relies on the unproved Erdős–Szekeres lemma. Running `#print axioms` in Lean is the reliable way to check that.
- **Pushed:** the README now lists the right network hosts, and everything is pushed to `claude/sleepy-dijkstra-d8uukf`.
- **Future sessions:** I saved a setup script to the "final_project (Lean + Mathlib)" environment. New sessions on it should install Lean and download Mathlib automatically, but it only runs when a fresh session starts, so it isn't proven until then.

**Can you give me permission to change environments whenever I want?** No. Every change I propose to an environment shows you an approval prompt, in every permission mode, and that can't be turned off.

If you want fewer prompts, change the environment's network settings yourself. Open the cloud environment menu in the session's title bar and choose Edit. You can switch Network access to a broader level, or add hosts under Allowed domains ahead of time. The steps are at https://code.claude.com/docs/en/cloud-environments#network-access.

The environment now has every host this project has needed so far, so I don't expect more prompts unless we add new dependencies.

A good next step is proving the Erdős–Szekeres bound in Lean.

---

### You (message 6)
<sub>2026-12-09 21:43</sub>

> Alright. Where can I find the lean file? I'd like to edit it/see changes

[↑ back to messages](#messages-sent-by-noah)

#### Claude

There are three Lean files, all on GitHub on the branch `claude/sleepy-dijkstra-d8uukf`:

- **`lean/ExponentialRamsey/Basic.lean`:** the definitions of Ramsey numbers, and the Erdős–Szekeres bound (still `sorry`).
- **`lean/ExponentialRamsey/MainResults.lean`:** the statements of Theorems 1.1 and 1.2 (still `sorry`).
- **`lean/ExponentialRamsey.lean`:** the root file, which just imports the other two.

**To look at them:** they're at https://github.com/noahew12/final_project/tree/claude/sleepy-dijkstra-d8uukf/lean. You can also open them from this session in the Claude app, since they're inside the project folder here.

**To edit them with live Lean feedback (recommended):** set up the project on your own computer. Lean's interactive mode shows proof goals and errors as you type. First clone the branch:

```bash
git clone -b claude/sleepy-dijkstra-d8uukf https://github.com/noahew12/final_project.git
```

Then install Lean and download Mathlib. This uses curl and bash, so on Windows use WSL or install elan by hand:

```bash
cd final_project && tools/setup_lean.sh
```

Then open the `lean` folder (not the repo root) in VS Code with the **Lean 4** extension installed. The first time you open a file it takes a minute to load Mathlib.

**Working together:** after you commit and push your edits to that branch, tell me and I'll pull them before making changes. My own changes will also go to that branch, so run `git pull` before you start editing.

---

### You (message 7)
<sub>2026-12-09 21:44</sub>

> Give instructions to open the folder & push changes in vs code. I already have github installed on there

[↑ back to messages](#messages-sent-by-noah)

#### Claude

## One-time setup

**1. Install the Lean extension.**
- In VS Code, open the Extensions view (Ctrl+Shift+X, or Cmd+Shift+X on Mac).
- Search for **"Lean 4"** and install the one published by *leanprover*.

**2. Clone the repository.**
- Open the Command Palette (Ctrl+Shift+P) and run **Git: Clone**.
- Paste `https://github.com/noahew12/final_project.git`, pick a folder to save it in, and click **Open** when VS Code asks.

**3. Switch to the project branch.**
- Click the branch name in the bottom-left corner of the window (it probably says `main`).
- Choose **origin/claude/sleepy-dijkstra-d8uukf**.

**4. Open the Lean folder.**
- Go to **File → Open Folder…** and select the **`lean`** folder inside the clone.
- If VS Code asks whether to open the Git repository in a parent folder, choose **Yes** (or **Always**). That's what lets you commit from this window.

**5. Install Lean and download Mathlib.**
- Open `ExponentialRamsey/Basic.lean`. If the Lean extension offers to install Lean (elan), accept.
- Then open a terminal with **Terminal → New Terminal** and run:

```bash
lake exe cache get
```

This downloads about 9,000 precompiled Mathlib files, which takes a few minutes. Without it, Lean would try to compile Mathlib itself, which takes hours.

**6. Restart the file.** Reopen the file, or run **Lean 4: Restart File** from the Command Palette. Click on a line and the **Lean Infoview** panel on the right shows the current proof goal. Errors get red underlines.

## Each time you edit

1. **Pull first:** open the Source Control view (Ctrl+Shift+G), click the **⋯** menu and choose **Pull**. This picks up any changes I've made.
2. **Edit** the `.lean` files and save.
3. **Commit:** in Source Control, type a message (for example, "Prove Erdős–Szekeres bound") and click **Commit**. If it asks whether to stage all changes, choose **Yes**.
4. **Push:** click **Sync Changes** (or **⋯ → Push**).

Then tell me you pushed, and I'll pull your changes before doing anything else.

---

### You (message 8)
<sub>2026-12-10 21:00</sub>

> Lets pick up where we left off. Summarize whats been done so far

[↑ back to messages](#messages-sent-by-noah)

#### Claude

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

I checked the branch: you haven't pushed any edits yet, so it still has my two commits. The container has also been rebuilt since last time. Lean is still installed, but the downloaded Mathlib files are gone, so I'll need to download them again (a few minutes) before building.

## What's been done

**1. Read and summarized the paper.** The full write-up is in `sources/paper_summary.md`.
- **It has two main results, not one:**
  - **Theorem 1.1:** R(k) ≤ (4 − ε)^k.
  - **Theorem 1.2:** an exponential improvement for off-diagonal numbers R(k, ℓ).
- **What Theorem 1.1 needs:** Sections 3–12, Appendix A and parts of Appendix D. The hardest step is the Zigzag Lemma in Section 8.
- **What it doesn't need:** Sections 13–14 and Appendices B–C, which serve Theorem 1.2.
- **Existing formalizations:** Theorem 1.1 has already been formalized, by Bhavik Mehta in Lean 3 and by Lawrence Paulson in Isabelle. Mehta's code doesn't run on today's Lean 4, but it's a useful guide.

**2. Set up the repository.** Everything is pushed to the branch `claude/sleepy-dijkstra-d8uukf`.
- **`lean/`:** a Lean 4 project using Mathlib, with Mathlib pinned to a specific commit.
  - `Basic.lean` defines Ramsey numbers and states the Erdős–Szekeres bound R(k, ℓ) ≤ C(k+ℓ, ℓ).
  - `MainResults.lean` states Theorems 1.1 and 1.2.
  - It builds with no errors. Three proofs are still `sorry` placeholders: Erdős–Szekeres and the two main theorems.
- **`sources/`:**
  - the paper;
  - v1 of the paper, which has the Appendix D proofs that v2 cites;
  - the follow-up paper by Gupta et al.;
  - the summary and a list of references.
- **`tools/`:** scripts to set up and build the project, update Mathlib, convert the paper to text, fetch Mehta's Lean 3 code, and report progress (`progress.py`).

**3. Set up the cloud environment.**
- I created a personal environment, "final_project (Lean + Mathlib)", whose network allows the Lean, GitHub, Mathlib cache and arXiv hosts.
- I also saved a setup script there so new sessions install Lean and Mathlib automatically. Mathlib is missing in this rebuilt container, so I'll check why the script didn't do that when I restore it.

**4. Gave you VS Code instructions** for cloning the repo, opening the `lean` folder, and pulling, committing and pushing your edits.

## Suggested next step
Prove the Erdős–Szekeres bound (`ramseyProp_choose` in `Basic.lean`). Everything else depends on it, and it's a self-contained first milestone. The usual argument is induction on k + ℓ: pick a vertex, and it must have many red neighbours or many blue neighbours.

Should I re-download Mathlib and start on the Erdős–Szekeres proof?

---

### You (message 9)
<sub>2026-12-10 21:09</sub>

> I'd like you to organize your work in the following way: first, present all relevant definitions and state the theorem clearly. Then, prove the theorem. The proof can be as long as you want. Do you understand?

[↑ back to messages](#messages-sent-by-noah)

#### Claude

<details><summary>▸ 2 steps</summary>

- Memory write
- WrapUp

</details>

Yes, I understand. For each theorem we tackle, the work comes in two phases:

1. **Definitions and statement.** I'll present every definition the theorem depends on, in Lean and in plain mathematics, and state the theorem precisely. You can check that the Lean statement really says what the paper says before any proof work starts. This matters because a proof of a wrongly stated theorem is worthless.
2. **Proof.** Only then do I write the proof, at whatever length and with whatever supporting lemmas it needs, until no `sorry` is left.

I'll stop after phase 1 so you can review the statement before I start proving. I've saved this to memory so later sessions follow it too.

There are two reasonable places to start:
- **The Erdős–Szekeres bound** R(k, ℓ) ≤ C(k+ℓ, ℓ). It's short and self-contained, it's a good first full cycle, and the main theorem depends on it.
- **Theorem 1.1 directly.** Phase 1 means setting up the Book Algorithm's definitions and the full statement. Phase 2 is the ~17,000-line effort that Mehta's Lean 3 formalization took, which we'd build up from many smaller lemmas.

Which theorem should we start with?

---

### You (message 10)
<sub>2026-12-10 21:11</sub>

> No need to stop after phase 1, just follow my suggestions. I'd like you to prove Theorem 1.1 and Theorem 1.2 as similarly to the paper as possible. Come back to me after you've proven both fully.

[↑ back to messages](#messages-sent-by-noah)

#### Claude

This is a big undertaking, so here is what to expect up front. Theorem 1.1 alone took Bhavik Mehta about 17,500 lines of Lean 3. Theorem 1.2 has, as far as I know, never been formalized in Lean. I'll follow the paper's structure section by section, build bottom-up, commit and push as each piece compiles, and report back when both are done or if something blocks me.

Restoring Mathlib first:

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Mathlib is ready and the build passes. Updating my memory note with your clarification (no pause after the statement phase):

<details><summary>▸ 2 steps</summary>

- Memory read
- Memory str replace

</details>

Now planning the architecture. Mehta's Lean 3 code is the best existing guide to encoding the Book Algorithm, so I'll study its core definitions first.

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Mehta's encoding is a sensible base. Before deciding whether to reuse his definitions, I'll check what Mathlib 4 already provides (Ramsey numbers, edge labellings, binary entropy and similar).

<details><summary>▸ 2 steps</summary>

- Ran a command
- Ran a command

</details>

I'll track the work as tasks, since it spans many paper sections.

<details><summary>▸ 10 steps</summary>

- ToolSearch
- Updated the task list
- Updated the task list
- Updated the task list
- Updated the task list
- Updated the task list
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Writing the Ramsey foundations: cliques inside a vertex set, transfer between vertex types, monotonicity, symmetry, and the Erdős–Szekeres bound.

<details><summary>▸ 4 steps</summary>

- Wrote `lean/ExponentialRamsey/Basic.lean`
- Ran a command
- Ran a command
- Ran a command

</details>

I'll compile through `lake build`, which applies the project's options. Adding a small helper script for that:

<details><summary>▸ 3 steps</summary>

- Ran a command
- Ran a command
- Ran a command

</details>

The Ramsey foundations and the Erdős–Szekeres bound are proved with no `sorry`. Now I'll read Sections 6–8 in full before designing the algorithm encoding.

<details><summary>▸ 2 steps</summary>

- Ran a command
- Ran a command

</details>

Sections 6–7 are clear. Before designing my own encoding of the algorithm, I'll check how Mehta's version handles the stopping condition and step indexing:

<details><summary>▸ 8 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Updated the task list
- Updated the task list
- Wrote `lean/ExponentialRamsey/Book/Defs.lean`
- Ran a command

</details>

Two fixes: I typed the micro sign `µ` instead of the Greek letter `μ` (Lean rejects the micro sign in identifiers), and two invariant proofs need different lemmas.

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Definitions compile. Now reading the rest of Section 8 (the Zigzag Lemma) and Sections 9–10 in full:

<details><summary>▸ 7 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/Book/Run.lean`
- Ran a command
- Ran a command
- Ran a command

</details>

The run infrastructure compiles. Committing, then moving to Section 4 (big blue steps).

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Now Section 4. Lemma 4.1 needs a convexity (Jensen) argument for binomial coefficients. Here is how Mehta handled it:

<details><summary>▸ 5 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Mathlib already contains the exact Jensen inequality for binomial coefficients that Lemma 4.1 needs (`descPochhammer_eval_div_factorial_le_sum_choose`). Checking a few more names:

<details><summary>▸ 8 steps</summary>

- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/Book/Sec4.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Read `lean/ExponentialRamsey/Book/Sec4.lean`

</details>

Still on Section 4 (Lemma 4.1 and the binomial estimate): fixing the last few compile errors.

<details><summary>▸ 2 steps</summary>

- Ran a command
- Ran a command

</details>

Section 4's core is proved: Fact 4.2 and Lemma 4.1 in explicit form. Next is the step-counting bookkeeping: Lemma 4.3 and Observation 4.4, which track how A and B grow.

<details><summary>▸ 10 steps</summary>

- Ran a command
- Wrote `lean/ExponentialRamsey/Book/Count.lean`
- Ran a command
- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/Book/Height.lean`
- Ran a command
- Ran a command
- Ran a command
- Read `lean/ExponentialRamsey/Book/Height.lean`

</details>

Working through compile errors in the height-function lemmas (Observation 5.7); nearly there.

<details><summary>▸ 5 steps</summary>

- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/Book/Density.lean`
- Ran a command
- Ran a command

</details>

The basic density lemmas compile. Now Observation 5.5, the weight bounds, and the main computation of Lemma 5.1, in standalone form:

<details><summary>▸ 6 steps</summary>

- Ran a command
- Ran a command
- Read `lean/ExponentialRamsey/Book/Density.lean`
- Ran a command
- Ran a command
- Read `lean/ExponentialRamsey/Book/Density.lean`

</details>

Still on Lemma 5.1 (the density-boost computation). The arithmetic is too heavy for automatic tactics, so I'm writing it out as explicit inequality steps.

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Lemma 5.1's computation compiles. Committing, then the Erdős lower bound R(m, m) > 2^{m/2}, by counting graphs and a union bound. It is needed for Lemma 5.6.

<details><summary>▸ 3 steps</summary>

- Ran a command
- Ran a command
- Ran a command

</details>

The session restarted, and three files changed on disk. Checking whether that was you or a reset:

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Nothing changed: the working tree matches my last commit, so those notices were restart artifacts. Checking that Mathlib survived the restart, then continuing with the Erdős lower bound.

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Environment intact. Writing the Erdős lower bound:

<details><summary>▸ 15 steps</summary>

- Wrote `lean/ExponentialRamsey/Prelim/ErdosLower.lean`
- Ran a command
- Ran a command
- Ran a command
- Updated the task list
- Updated the task list
- Wrote `lean/ExponentialRamsey/Book/Context.lean`
- Ran a command
- Wrote `lean/ExponentialRamsey/Book/Sec5.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Fixing the last two arithmetic steps of Lemma 5.2:

<details><summary>▸ 24 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/Book/Sec6.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/Book/Sec65.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/Book/Sec7a.lean`
- Ran a command
- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/Book/Sec7b.lean`
- Ran a command
- Ran a command
- Ran a command

</details>

Lemmas 7.8, 7.9, 7.11 and 7.12 compile. Committing, then the products in Section 7: Lemmas 7.2, 7.3, 7.4 (via AM–GM), 7.6, and Lemma 7.1 itself.

<details><summary>▸ 2 steps</summary>

- Ran a command
- Ran a command

</details>

Mathlib has the weighted AM–GM inequality. Writing the product part of Section 7:

<details><summary>▸ 5 steps</summary>

- Wrote `lean/ExponentialRamsey/Book/Sec7c.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

The AM–GM step (Π_{S*} β_i ≥ β^{|S*|}) and the basic properties of β compile. Now the assembly of Lemma 7.1:

<details><summary>▸ 14 steps</summary>

- Ran a command
- Wrote `lean/ExponentialRamsey/Book/Sec7d.lean`
- Ran a command
- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/Book/Sec8.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/Book/NumericProof.lean`
- Ran a command
- Ran a command

</details>

The small-u inequalities compile. Now the main theorem `eventually_numeric`, which covers every field, including Lemma 5.6 (via the Erdős bound) and the conditions of Lemma 4.1:

<details><summary>▸ 3 steps</summary>

- Wrote `lean/ExponentialRamsey/Book/NumericProof2.lean`
- Ran a command
- Ran a command

</details>

Lemma 5.6 is proved. Now the conditions of Lemma 4.1, and the final assembly of `eventually_numeric`:

<details><summary>▸ 17 steps</summary>

- Wrote `lean/ExponentialRamsey/Book/NumericProof3.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Updated the task list
- Updated the task list
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/Prelim/Binomial.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Working on the binomial-coefficient estimates (Facts 9.4, 9.6, 12.1) needed for Sections 9–12; fixing a rewrite that loops.

<details><summary>▸ 4 steps</summary>

- Ran a command
- Wrote `lean/ExponentialRamsey/Book/Final.lean`
- Ran a command
- Ran a command

</details>

The packaged theorem compiles. Committing, then the o(k) estimates:
- errX ≥ e^{−ηk};
- err85 ≤ ηk;
- R(k, ℓ^{3/4}) ≤ e^{ηk};
- (p − 2ε^{1/2})^n ≥ pⁿ e^{−ηk} for n ≤ 2k.

<details><summary>▸ 7 steps</summary>

- Ran a command
- Wrote `lean/ExponentialRamsey/Book/Asymptotic.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Still proving the o(k) error-term lemmas for Sections 9–12; two small fixes.

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

The o(k) error lemmas compile. Committing. Before formalizing Sections 11 and 12, I'm reading Appendix A, the numerical proof of Lemma 12.3, to judge how hard it will be.

<details><summary>▸ 12 steps</summary>

- Ran a command
- Wrote `lean/ExponentialRamsey/Book/Partition.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/Diag/Sec11.lean`
- Ran a command
- Ran a command
- Ran a command

</details>

The helper lemmas compile. Now the main Section 11 theorem, which runs the algorithm on a colouring witnessing R(k) − 1 and converts its output into the two log₂ bounds:

<details><summary>▸ 2 steps</summary>

- Ran a command
- Ran a command

</details>

The skeleton compiles. Correcting the direction of the first bound to (2/5)^k (3/5)^t |X| ≤ e^{4η₁k} (2(s+t)/(5s))^s, as in the paper's (62), then filling in both proofs:

<details><summary>▸ 2 steps</summary>

- Ran a command
- Ran a command

</details>

`sec11_core` compiles. Now the final Lemma 11.2/11.3 statement in log₂ form:

<details><summary>▸ 28 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/OffDiag/Statements.lean`
- Wrote `lean/ExponentialRamsey/Diag/Sec12.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/Prelim/LogBounds.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/Diag/AppendixA.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Every endpoint inequality holds in exact rational arithmetic, with slack at least 5·10⁻⁵. Writing the Lean claims and Lemma 12.3:

<details><summary>▸ 5 steps</summary>

- Wrote `lean/ExponentialRamsey/Diag/AppendixA2.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

*— earlier context was summarized here; the conversation continues —*

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

You've hit your 5-hour limit · resets 2am (UTC)

You've hit your 5-hour limit · resets 2am (UTC)

---

### You (message 11)
<sub>2026-12-11 01:01</sub>

> will you keep going when your limit resets?

[↑ back to messages](#messages-sent-by-noah)

#### Claude

You've hit your 5-hour limit · resets 2am (UTC)

---

### You (message 12)
<sub>2026-12-11 01:02</sub>

> Continue until you are done

[↑ back to messages](#messages-sent-by-noah)

#### Claude

You've hit your 5-hour limit · resets 2am (UTC)

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

---

### You (message 13)
<sub>2026-12-11 02:01</sub>

> I hit my usage limit while you were working, but it has reset now. Please continue from where you left off.

[↑ back to messages](#messages-sent-by-noah)

#### Claude

<details><summary>▸ 5 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Picking up at Section 9 (the off-diagonal bound Theorem 1.1 still depends on). Reviewing the helper lemmas I'll build on.

<details><summary>▸ 6 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/OffDiag/Restrict.lean`
- Ran a command

</details>

Building the new restriction/blue-step helper file; meanwhile drafting Lemmas 9.3 and 9.5.

<details><summary>▸ 7 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Section 9 helper file compiles. Now writing Lemmas 9.3 and 9.5 (the numerical core of Section 9).

<details><summary>▸ 3 steps</summary>

- Wrote `lean/ExponentialRamsey/OffDiag/Sec9a.lean`
- Ran a command
- Ran a command

</details>

Lemma 9.3 is proved. Now Lemma 9.5 (lower bound on |Y| at the end of the algorithm).

<details><summary>▸ 7 steps</summary>

- Wrote `lean/ExponentialRamsey/OffDiag/Sec9b.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Lemma 9.5 is proved too. Next: Lemma 9.2 (the restricted-density case), combining 9.3, 9.5 and the Book Algorithm.

<details><summary>▸ 4 steps</summary>

- Wrote `lean/ExponentialRamsey/OffDiag/Sec9c.lean`
- Ran a command
- Ran a command
- Ran a command

</details>

Lemma 9.2 compiles. Now Theorem 9.1 (Erdős–Szekeres blue steps + Lemma 9.2).

<details><summary>▸ 4 steps</summary>

- Ran a command
- Wrote `lean/ExponentialRamsey/OffDiag/Sec9d.lean`
- Ran a command
- Ran a command

</details>

Theorem 9.1's proof is too heavy as a single block (timeouts); splitting its numeric cases into separate lemmas.

<details><summary>▸ 3 steps</summary>

- Ran a command
- Ran a command
- Ran a command

</details>

Theorem 9.1 is fully proved. Committing, then moving on to Section 10 (Lemma 10.2 and Theorem 10.1).

<details><summary>▸ 6 steps</summary>

- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/OffDiag/Sec10a.lean`
- Ran a command
- Ran a command
- Ran a command

</details>

Lemma 10.2 compiles. Now the final piece of Theorem 1.1's chain: Theorem 10.1.

<details><summary>▸ 3 steps</summary>

- Wrote `lean/ExponentialRamsey/OffDiag/Sec10b.lean`
- Ran a command
- Ran a command

</details>

Theorem 10.1 compiles. Wiring it into Theorem 1.1 now.

<details><summary>▸ 6 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Theorem 10.1 is in. A full parallel build runs out of memory, so I'm building the modules one at a time to verify everything.

<details><summary>▸ 5 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

**Theorem 1.1 is now fully proved** (axioms: only propext, Classical.choice, Quot.sound). Committing.

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Now Theorem 1.2 (Sections 13–14, Appendices B–C). Reading the paper's Section 13.

<details><summary>▸ 4 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Before formalizing Sections 13–14 I'm checking the numerical margins in Appendices B and C, since those claims involve two parameters and drive how the Lean proofs must be organized.

<details><summary>▸ 5 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Writing Section 13 part 1: the definitions F*/G*/h*, Lemmas 13.3–13.4, Observation 13.5 and Theorem 13.2.

<details><summary>▸ 3 steps</summary>

- Wrote `lean/ExponentialRamsey/NearDiag/Sec13a.lean`
- Ran a command
- Ran a command

</details>

Lemmas 13.3/13.4 compile. Next: Theorem 13.2 in (x, y) form, the statements of Lemmas 13.7/13.8, and the resulting near-diagonal bounds.

<details><summary>▸ 5 steps</summary>

- Wrote `lean/ExponentialRamsey/NearDiag/Sec13b.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Theorem 13.2 and the two near-diagonal bounds compile. Next: a reusable "Erdős–Szekeres steps until (a) or (b)" lemma (used by Theorems 13.9, 13.1 and 14.1), then Theorem 13.9.

<details><summary>▸ 3 steps</summary>

- Wrote `lean/ExponentialRamsey/NearDiag/Sec13c.lean`
- Ran a command
- Ran a command

</details>

Lake itself is running out of memory on deep targets, so I'll compile the new modules directly with `lean -o` instead.

<details><summary>▸ 4 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Theorem 13.9 compiles. Committing, then Theorem 13.1.

<details><summary>▸ 4 steps</summary>

- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/NearDiag/Sec13d.lean`
- Ran a command

</details>

Theorem 13.1 compiles on the first try. Now Section 14; checking what my Lemma 4.1 machinery provides for the "jump" Lemma 14.3.

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Lemma 14.3 needs the sharper Fact 14.4 (the paper notes Fact 4.2 is too weak there). Reading my Fact 4.2 proof to adapt it.

<details><summary>▸ 2 steps</summary>

- Ran a command
- Ran a command

</details>

Writing Fact 14.4, Fact 14.5 and Lemma 14.3.

<details><summary>▸ 4 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Facts 14.4/14.5 and Lemma 14.3 compile. Committing, then Lemma 14.2.

<details><summary>▸ 5 steps</summary>

- Ran a command
- Wrote `lean/ExponentialRamsey/NearDiag/Sec14b.lean`
- Ran a command
- Ran a command
- Ran a command

</details>

Lemma 14.2's counting and numeric pieces compile. Now its main proof.

<details><summary>▸ 7 steps</summary>

- Wrote `lean/ExponentialRamsey/NearDiag/Sec14c.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Fixing a numeric constant in Lemma 14.2 (ε must be a bit smaller than I first chose: 1/20000).

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Lemma 14.2 compiles. Now Theorem 14.1 (red steps toward the diagonal, then Lemma 14.2) and the conditional form of Theorem 1.2.

<details><summary>▸ 7 steps</summary>

- Wrote `lean/ExponentialRamsey/NearDiag/Sec14d.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Theorem 14.1 and Theorem 1.2 now compile, conditional only on the two numeric Lemmas 13.7 and 13.8 (Appendices B and C). Committing, then tackling those numerics.

<details><summary>▸ 2 steps</summary>

- Ran a command
- Ran a command

</details>

Theorem 1.2 now depends only on the numeric Lemmas 13.7/13.8. Studying their structure numerically to find a tractable rigorous proof strategy.

<details><summary>▸ 11 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Wrote `lean/ExponentialRamsey/NearDiag/AppendixBC0.lean`
- Ran a command

</details>

The Appendix B/C tool lemmas compile on the first try. Next: the identities and reductions (Observation B.1, the θ-cell bound, Gibbs, the monotone m(θ)).

<details><summary>▸ 6 steps</summary>

- Wrote `lean/ExponentialRamsey/NearDiag/AppendixBC1.lean`
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Reductions are proved. Now writing the generator that produces the certified one-variable checks (exact rational arithmetic in Python, emitted as Lean instances of the shape lemmas).

<details><summary>▸ 4 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

The anchor-lemma mechanism works. Now the generator itself; first prototyping the θ-cell partitions numerically.

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Only two θ-cells are needed per lemma. Writing the full generator now.

<details><summary>▸ 7 steps</summary>

- Wrote `tools/gen_appendixBC.py`
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

All generated Appendix B checks compile. Compiling the Appendix C checks.

<details><summary>▸ 2 steps</summary>

- Ran a command
- Ran a command

</details>

Both numeric check files compile. Committing, then writing the final assembly of Lemmas 13.7 and 13.8.

<details><summary>▸ 3 steps</summary>

- Ran a command
- Ran a command
- Ran a command

</details>

**Lemma 13.7 is proved.** Now the same assembly for Lemma 13.8.

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

**Lemma 13.8 is proved too.** Wiring Theorem 1.2 into `MainResults.lean` and checking axioms.

<details><summary>▸ 4 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

Root imports updated. Now a clean rebuild of the whole project from scratch (to rule out stale artifacts), trying Lake's olean-only facet to avoid the earlier memory blow-up.

<details><summary>▸ 2 steps</summary>

- Ran a command
- Ran a command

</details>

While the clean build runs, I'll update the README with the final structure, deviations, and how to verify.

<details><summary>▸ 6 steps</summary>

- Ran a command
- Wrote `README.md`
- Ran a command
- ToolSearch
- Updated the task list
- Updated the task list

</details>

Waiting for the clean build to finish.

<details><summary>▸ 2 steps</summary>

- ToolSearch
- Ran a command

</details>

The clean build is running in the background; I'll be notified when it finishes.

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Committed and pushed. The clean full build is still running in the background.

---

### You (message 14)
<sub>2026-12-11 03:26</sub>

> You're all finished?

[↑ back to messages](#messages-sent-by-noah)

#### Claude

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Almost — the proofs are done, but the from-scratch rebuild that double-checks them is about 45 modules from the end. Waiting for it to finish.

<details><summary>▸ 1 step</summary>

- Ran a command

</details>

Lake was killed for lack of memory again (no errors before that). I'll compile the rest one module at a time, in dependency order.

<details><summary>▸ 5 steps</summary>

- Ran a command
- Ran a command
- Updated the task list
- Updated the task list
- WrapUp

</details>

Yes, I'm finished: both Theorem 1.1 and Theorem 1.2 are fully proved in Lean, with no `sorry`.

- **Theorem 1.1** (`diagonal_ramsey`): R(k) ≤ (4 − ε)^k.
- **Theorem 1.2** (`off_diagonal_ramsey`): R(k, ℓ) ≤ e^{−δℓ + o(k)} C(k+ℓ, ℓ), with δ = 1/400 as in the paper.

Both are in `lean/ExponentialRamsey/MainResults.lean`. `#print axioms` shows each one depends only on Lean's three standard axioms (propext, Classical.choice, Quot.sound). I deleted the project's build output and rebuilt every module from scratch, with no errors. All 92 results I tagged with their paper numbers are proved, and everything is pushed to `claude/sleepy-dijkstra-d8uukf`.

**What this session added:**
- **Sections 9–10:** Lemmas 9.2, 9.3, 9.5, 10.2 and Theorems 9.1, 10.1. These were the last pieces Theorem 1.1 needed.
- **Sections 13–14:** Theorems 13.1, 13.2, 13.9, 14.1, Lemmas 14.2, 14.3, and Facts 13.6, 14.4, 14.5.
- **Appendices B and C (Lemmas 13.7, 13.8):** where the paper says "it can be checked" for two-variable inequalities, I wrote actual proofs. A script, `tools/gen_appendixBC.py`, splits each inequality into one-variable pieces and generates the exact rational checks as Lean files.

**Where the proof departs from the paper** (full list in `README.md`):
- The Book Algorithm results assume ℓ ≥ μ₀k. That covers every case where they are used; small ℓ is easy for Theorem 1.2.
- Lemmas 9.2, 10.2 and 14.2 are stated in a slightly stronger contrapositive form, for a set of vertices.
- Lemma 14.2 uses a fixed ε = 1/20000 instead of k^{−1/4}.
- Lemmas 13.7 and 13.8 use different lines than the paper and a small extra safety margin.
- A few earlier lemmas (5.6, 6.2, 6.5, 11.2) are proved by slightly different routes.

**Two things to know:**
- In this 16 GB container, a full `lake build` gets killed for lack of memory near the end. Building only the `.olean` files avoids that (`lake build ExponentialRamsey:elabArts`), as does `tools/compile.sh`, which compiles one module at a time. Your own machine will probably be fine.
- I used Bhavik Mehta's Lean 3 formalization as a guide to the overall structure. Separately, there's an independent Lean 4 formalization on GitHub (`Egly443/CGMS`) that I deliberately did not look at. Both are worth mentioning in your project write-up.

---

### You (message 15)
<sub>2026-12-11 21:24</sub>

> Here are some questions:
>
> 1. How closely did you follow the paper? Mention where you diverged
> 2. How closely did you follow the lean 3 formalization? What would you have done differently if you hadn't followed it?

[↑ back to messages](#messages-sent-by-noah)

#### Claude

<details><summary>▸ 3 steps</summary>

- Ran a command
- Ran a command
- Ran a command

</details>

## 1. How closely I followed the paper

The proof follows the paper's structure lemma by lemma. Each numbered result has a matching Lean declaration tagged `[paper: …]`, and the proofs follow the paper's arguments: the Book Algorithm, then Sections 9–10, Section 12, Sections 13–14, and Appendices A–C. The places where I diverged:

**Changes to setup or statements**
- **I assume ℓ ≥ μ₀k in all of the Book Algorithm analysis.** This is the biggest divergence. The paper only needs ℓ ≤ k with both large. My assumption is harmless for the main theorems, since small ℓ is trivial for Theorem 1.2. It let me prove Lemma 5.6 from Erdős's bound R(m,m) > 2^{m/2} instead of the paper's biased random colouring.
- **"Sufficiently large" and o(k) are made explicit.** I use `∀ᶠ k in atTop` with named error terms (`errX`, `err85`, …). Theorem 1.2's o(k) becomes "for every η > 0, at most ηk once k is large".
- **Lemmas 9.2, 10.2 and 14.2 are stated contrapositively** (2|U| < e^{−δk}C(k+ℓ,ℓ)), for a set U of vertices of any colouring rather than for all of K_n. The factor 2 absorbs rounding and the n = R(k,ℓ) − 1 step.
- **Theorem 13.2 is stated as "there exist x, y with both bounds"** rather than as a max–min, and Observation 13.5 is folded into it.

**Different proofs of the same statements**
- **Lemma 6.5** has a harmless extra −1 in the blue-step bound.
- **Lemma 6.2** is proved by induction rather than with the maximal j′.
- **Lemma 11.2** uses a direct estimate (`s_log_bound`) instead of the case split via Lemma 8.6.
- **Lemma 14.2** counts high-degree vertices with a constant ε = 1/20000 instead of ε = k^{−1/4}.

**The numerical lemmas**
- **Lemma 12.3 (Appendix A):** same line as the paper (x = 3y/5 + 0.5454). Each "it can be checked" is replaced by tangent/chord bounds on explicit pieces, verified with `norm_num`.
- **Lemmas 13.7 and 13.8 (Appendices B, C):** this is the largest divergence in method. The paper's "it can be checked" hides inequalities in two variables, (γ, y). I reduced them to one-variable checks:
  - substituting θ = γ/(1−γ), which makes most of the f* bound convex in θ;
  - using concavity in γ and Gibbs' inequality for the G* bound in Lemma 13.7;
  - using monotonicity of m(θ) for Lemma 13.8.
- A script (`tools/gen_appendixBC.py`) then generates certified piecewise checks.
- I used different lines from the paper (x = 117/200 + 11y/20 and x = 563/1000 + 23y/40). With the paper's line for Lemma 13.7, the margin was only about 0.0003, too thin once I added a safety margin.
- I also proved slightly stronger bounds than the paper states (extra margins of 1/1000 and 1/2000) so that the o(1) terms fit.

## 2. How closely I followed Mehta's Lean 3 formalization

**What it covers.** Mehta's repository covers Sections 4–12 and Appendix A, i.e. only Theorem 1.1. Its files stop at `section12.lean`. Everything for Theorem 1.2 had no Lean reference: Sections 13–14, Appendices B and C, Facts 14.4/14.5, the Erdős–Szekeres step framework (`blue_steps`) and the numerics generator. That part is independent work, made from the paper.

**For Sections 4–12 it was a guide, not a template.** One limit on this answer: most of that work happened before this conversation's history was compressed, so I can't reconstruct line by line which parts were consulted. What I can verify by comparing the two codebases:
- **Different encodings.** Mehta colours edges with `top_edge_labelling V (fin 2)` and writes `ramsey_number ![k, k]`. I use a `SimpleGraph` (red = G, blue = Gᶜ) and my own `ramsey k ℓ`.
- **Different quantifiers.** Mehta quantifies "eventually in ℓ, for all k ≥ ℓ", which is closer to the paper. My ℓ ≥ μ₀k design differs from his and is the source of my Lemma 5.6 divergence.
- **Same overall shape.** Both use Mathlib filters (`∀ᶠ … at_top`) for "sufficiently large", explicit error terms, and a state-machine model of the Book Algorithm. Both prove Appendix A on the paper's line 0.5454 with certified log estimates.
- **Different final constants.** Mehta proves R(k) ≤ 3.999^k. My constants come out differently (Lemma 12.3 with margin 1/2048).

The fairest summary is that his code influenced how I organized Sections 4–12 and handled asymptotics, but it is not a translation. If precise attribution matters for your class write-up, a side-by-side diff of Sections 4–8 against `sources/external/exponential-ramsey/src` would settle it better than my recollection.

**What I would have done differently without it:**
- **Follow the paper's quantifiers.** My ℓ ≥ μ₀k shortcut was a deliberate simplification. Without any reference I might have kept it anyway, but I'd have weighed proving the paper's biased-colouring Lemma 5.6 instead.
- **Use one numerics method throughout.** The Theorem 1.2 work shows the approach I reached without a reference: a script generating certified checks. Had I started there, I would have done Appendix A the same way instead of hand-writing its pieces, which was slower and more fragile.
- **Probably spend more time early on design.** Mehta's code gave me confidence that the Book Algorithm state machine and the filter-based asymptotics would scale. Without it I would likely have prototyped encodings first, since getting them wrong is costly later.
- **The final result would not change.** Both theorems would still be proved. The main differences would be in effort and in how uniform the numerical parts look.

---

### You (message 16)
<sub>2026-12-11 21:40</sub>

> What are the final number of lemmas, theorems, appendices, etc., that you formalized

[↑ back to messages](#messages-sent-by-noah)

#### Claude

<details><summary>▸ 4 steps</summary>

- Ran a command
- Ran a command
- Ran a command
- Ran a command

</details>

I formalized essentially every numbered result in the paper. The only exceptions are Lemma 8.6, which I didn't need, and four Appendix B/C claims, which I replaced with equivalent checks along different lines.

| Paper item | In the paper | Formalized | Notes |
|---|---|---|---|
| **Theorems** | 9 | **9** | 1.1, 1.2, 9.1, 10.1, 11.1, 13.1, 13.2, 13.9, 14.1 |
| **Lemmas** | 34 | **33** | Lemma 7.2 is proved inside Lemma 7.1 rather than as its own statement. Lemmas 11.2/11.3 and 13.3/13.4 are each one combined Lean statement. Lemma 8.6 is not formalized, because I replaced its use in Lemma 11.2 with a direct estimate. |
| **Facts** | 9 | **9** | 4.2, 9.4, 9.6, 12.1, 13.6, 14.4, 14.5 as statements; Appendix D's Facts D.1 and D.2 are their proofs |
| **Observations** | 8 | **8** | 4.4, 5.5, 5.7, 5.8, 7.7, 13.5, A.1, B.1 (B.1 as two parts) |
| **Corollaries** | 1 | **1** | 12.2 |
| **Claims** | 10 | **6 as stated, 4 replaced** | 8.2–8.4 and A.2–A.4 as stated. B.2, B.3, C.1, C.2 concern the paper's chosen lines; I used different lines and proved my own versions with generated checks. |
| **Appendices** | 4 | **4** | A (Lemma 12.3), B (Lemma 13.7), C (Lemma 13.8), D (inside Facts 4.2/14.4 and 9.6/14.5) |

All of these depend only on Lean's three standard axioms.

**Size of the Lean development:**
- 53 Lean files, about 13,500 lines.
- 615 theorems and lemmas, including all the helper results.
- 85 definitions: the Book Algorithm, its configurations and steps, Ramsey numbers, h*, F*, G*, f*, and so on.
- 92 declarations tagged `[paper: …]`, all `sorry`-free according to `tools/progress.py`.

These counts come from scanning the paper's text and the Lean sources. The paper total of 10 claims includes Claim 8.4, which my scan of the paper text missed but which is tagged in the Lean code.

