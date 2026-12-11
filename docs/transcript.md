# Chat: formalizing *An exponential improvement for diagonal Ramsey* in Lean 4

A copy of the conversation between the user and Claude (Claude Code), exported from the session log. Each tool call is a collapsible block with its input and output (long outputs are truncated). The assistant's private reasoning is not included.

---

## 🧑 You  <sub>2026-12-09 20:08 UTC</sub>

@"/root/.claude/uploads/3aa0b9ee-a918-5bef-a37c-c0170f258077/35eff3f0-2303.09521v2.pdf" My goal for a class project is to formalize this paper, partly or entirely, in Lean, with AI. Start by summarizing the paper. Is theorem 1.1 the only major result, and the rest of the paper helps prove theorem 1.1?

Also, set up the repository. One directory should be called "lean" with all the tools you need for lean. Another one is "sources" containing the paper and any other necessary references. The final one is "tools" with your programs.

## 🤖 Claude  <sub>2026-12-09 20:08 UTC</sub>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git status && ls -la && git log --oneline | head; which pdftotext lean lake elan; P="/root/.claude/uploads/3aa0b9ee-a918-5bef-a37c-c0170f258077/35eff3f0-2303.09521v2.pdf"; pdftotext -layout "$P" /tmp/claude-0/s/256485473242/scratchpad/paper.txt && wc -l /tmp/claude-0/s/256485473242/scratchpad/paper.txt
```

**Output**

```
On branch claude/sleepy-dijkstra-d8uukf

No commits yet

nothing to commit (create/copy files and use "git add" to track)
total 12
drwxr-xr-x 3 root root 4096 Dec  9 20:05 .
drwxr-xr-x 3 root root 4096 Dec  9 20:05 ..
drwxr-xr-x 7 root root 4096 Dec  9 20:08 .git
fatal: your current branch 'claude/sleepy-dijkstra-d8uukf' does not have any commits yet
/usr/bin/pdftotext
2979 /tmp/claude-0/s/256485473242/scratchpad/paper.txt
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 1,700p /tmp/claude-0/s/256485473242/scratchpad/paper.txt
```

**Output**

```
<persisted-output>
Output too large (48.2KB). Full output saved to: /root/.claude/projects/-home-user-Final-Project/3aa0b9ee-a918-5bef-a37c-c0170f258077/tool-results/bh2znkuhm.txt

Preview (start and end):
                                               AN EXPONENTIAL IMPROVEMENT FOR DIAGONAL RAMSEY

                                            MARCELO CAMPOS, SIMON GRIFFITHS, ROBERT MORRIS, AND JULIAN SAHASRABUDHE

                                                 Abstract. The Ramsey number R(k) is the minimum n ∈ N such that every red-blue
                                                 colouring of the edges of the complete graph Kn on n vertices contains a monochromatic
[… 46.3KB omitted …]
   We are now ready to show that density-boost steps boost the density. The proof is
straightforward: we simply count red edges.
Proof of Lemma 5.1. Recall that i ∈ R ∪ S, that X = Xi−1 and Y = Yi−1 , that p = pi−1 ,
and let x = xi be the current central vertex. Set α = αh(p) , and suppose first that
                       X                      |NR (x) ∩ X| · |NR (x) ∩ Y |
                             ω(x, y) ⩾ − α ·                               .         (16)
                                                         |Y |
                     y∈NR (x)∩X

Note that the number of red edges between NR (x) ∩ X and NR (x) ∩ Y is
           X                               X                                     
                 |NR (x) ∩ NR (y) ∩ Y | =          p · |NR (x) ∩ Y | + ω(x, y)|Y | ,
        y∈NR (x)∩X                              y∈NR (x)∩X

by (4), and observe that, by (16), this is at least
                p · |NR (x) ∩ X| · |NR (x) ∩ Y | − α · |NR (x) ∩ X| · |NR (x) ∩ Y |.
It follows that the density of red edges between NR (x) ∩ X and NR (x) ∩ Y is at least p − α,
and thus (a) holds, as required.
   We may therefore assume, recalling (5), that
                     X                           |NR (x) ∩ X| · |NR (x) ∩ Y |
                            ω(x, y) ⩾ ω(x) + α ·                              .          (17)
</persisted-output>
```

</details>

<details><summary>⚙️ <b>Read</b> — Read /tmp/claude-0/s/256485473242/scratchpad/paper.txt</summary>


**Output**

```
1	                                               AN EXPONENTIAL IMPROVEMENT FOR DIAGONAL RAMSEY
2	
3	                                            MARCELO CAMPOS, SIMON GRIFFITHS, ROBERT MORRIS, AND JULIAN SAHASRABUDHE
4	
5	                                                 Abstract. The Ramsey number R(k) is the minimum n ∈ N such that every red-blue
6	                                                 colouring of the edges of the complete graph Kn on n vertices contains a monochromatic
7	                                                 copy of Kk . We prove that
8	                                                                                      R(k) ⩽ (4 − ε)k
9	arXiv:2303.09521v2 [math.CO] 4 Aug 2025
10	
11	
12	
13	
14	                                                 for some constant ε > 0. This is the first exponential improvement over the upper bound
15	                                                 of Erdős and Szekeres, proved in 1935.
16	
17	
18	
19	
20	                                                                                  1. Introduction
21	                                            The Ramsey number R(k) is the minimum n ∈ N such that every red-blue colouring of
22	                                          the edges of the complete graph on n vertices contains a monochromatic clique on k vertices.
23	                                          Ramsey [20] proved in 1930 that R(k) is finite for every k ∈ N, and a few years later
24	                                          Erdős and Szekeres [12] rediscovered Ramsey’s theorem, and showed that R(k) ⩽ 4k . An
25	                                          exponential lower bound on R(k) was obtained by Erdős [11] in 1947, whose beautiful non-
26	                                          constructive proof of the bound R(k) ⩾ 2k/2 initiated the development of the probabilistic
27	                                          method (see [2]). For further background on Ramsey theory, we refer the reader to the classic
28	                                          text [15], or the excellent recent survey [8].
29	                                            Over the 75 years since Erdős’ proof, the problem of improving either bound has attracted
30	                                          an enormous amount of attention. Despite this, however, progress has been extremely slow,
31	                                          and it was not until 1988 that the upper bound of Erdős and Szekeres was improved by a
32	                                          polynomial factor, by Thomason [24]. About 20 years later, an important breakthrough was
33	                                          made by Conlon [6], who improved the upper bound by a super-polynomial factor, in the
34	                                          process significantly extending the method of Thomason. More recently, Sah [21] optimised
35	                                          Conlon’s technique, obtaining the bound
36	                                                                                                     2
37	                                                                                  R(k) ⩽ 4k−c(log k)
38	                                          for some constant c > 0. This represents a natural barrier for the approach of Thomason and
39	                                          Conlon, which exploits quasirandom properties of colourings of E(Kn ) with no monochro-
40	                                          matic Kk that hold when n is close to the Erdős–Szekeres bound. For the lower bound, even
… (380 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /tmp/claude-0/s/256485473242/scratchpad && grep -nE "^ *[0-9]+\. [A-Z]|^ *(Theorem|Lemma|Corollary|Proposition|Claim|Observation|Definition) [0-9]+\.[0-9]+" paper.txt | grep -v "^.*by Lemma" | head -150
```

**Output**

```
20:                                                                                  1. Introduction
51:Theorem 1.1. There exists ε > 0 such that
80:Theorem 1.2. There exists δ > 0 such that
176:                           2. An outline of the algorithm
345:                                 3. The Book Algorithm
392:     1. Degree regularisation: We remove from X all vertices with few red neighbours in Y ;
398:     2. Big blue step: If there exist R(k, ℓ2/3 ) vertices x ∈ X such that
404:     3. The central vertex: Choose a vertex x ∈ X with ω(x) maximal such that
407:     4. Red step: If the density of red edges between NR (x) ∩ X and NR (x) ∩ Y is at least
474:Lemma 4.1. Set b = ℓ1/4 . If there are R(k, ℓ2/3 ) vertices x ∈ X such that
519:Lemma 4.3. |B| ⩽ ℓ3/4 . That is, there are at most ℓ3/4 big blue steps during the algorithm.
527:Observation 4.4.
536:                        5. Density-boost steps boost the density
541:Lemma 5.1. Let i ∈ R ∪ S. Then at least one of the following holds: 10
551:Lemma 5.2. If i ∈ S, then βi > 0 and
571:Lemma 5.3. If i ∈ S, then pi ⩾ pi−1 and βi ⩾ 1/k 2 .
574:Lemma 5.2, since αh ⩾ ε/k = k −5/4 , by (7), and pi − pi−1 ⩽ 1, by definition.         □
581:Lemma 5.4. If i ∈ R ∪ S, then
586:Observation 5.5.                          X
609:Lemma 5.6. Let ℓ ∈ N be sufficiently large. Then
651:Observation 5.7. We have
664:Observation 5.8. If i ∈ D, then
742:                                6. Bounding the size of Y
747:Lemma 6.1.
766:Lemma 6.3.                              X               
773:Lemma 6.4.                      
826:Lemma 6.5.                        
890:                                      7. Bounding the size of X
903:Lemma 7.1.                                                         s
925:Lemma 7.2.
940:Lemma 7.3.
959:Lemma 7.4.
1047:Lemma 7.6.
1061:Observation 7.7. If i ∈ D, then
1085:Lemma 7.8. If i ∈ D, then
1101:Lemma 7.9. Let i ∈ D, and suppose that pi−1 ⩾ p0 and h(pi ) ⩽ h(pi−1 ) + ε−1/4 . Then
1122:Lemma 7.10.
1186:Lemma 7.12.
1246:                                   8. The Zigzag Lemma
1317:Claim 8.2.
… (37 more lines)
```

</details>

<details><summary>⚙️ <b>Read</b> — Read /tmp/claude-0/s/256485473242/scratchpad/paper.txt</summary>


**Output**

```
420	           X → NB (x) ∩ X,           Y → NR (x) ∩ Y,          A → A,        B → B ∪ {x}
421	
422	       and go to Step 1.
423	
424	   Observe that the algorithm continues until |X| ⩽ R(k, ℓ3/4 ) = 2o(k) , unless at some point
425	the density of red edges between X and Y becomes very small (which, as we will show later,
426	never happens). Note that the algorithm terminates, since in each round at least one vertex
427	is removed from X and added to A ∪ B.
428	   In Sections 6 and 7 we will bound the sizes of the sets X and Y in terms of the number
429	of red and density-boost steps. For the proofs of these bounds we will find it convenient to
430	introduce an index i ∈ N ∪ {0} that increases whenever the set X is updated8, and write Xi
431	and Yi for the sets X and Y at time i. We thus obtain sequences
432	
433	                     X 0 ⊇ X1 ⊇ · · · ⊇ Xm         and       Y0 ⊇ Y1 ⊇ · · · ⊇ Ym                    (8)
434	
435	for some m ∈ N, where (X0 , . . . , Xm ) is the sequence of sets X that appear during the
436	algorithm. We will write pi for the density of red edges between Xi and Yi , and R, B,
437	S and D for the sets of indices such that Xi was formed by a red step, a big blue step, a
438	density-boost step, and a degree regularisation step, respectively. We thus obtain a partition
439	
440	                                       R ∪ B ∪ S ∪ D = [m].
441	
442	For each i ∈ R ∪ S, let xi be the central vertex of the corresponding red or density-boost
443	step, and define 0 ⩽ βi ⩽ µ by
444	
445	                                    |NB (xi ) ∩ Xi−1 | = βi |Xi−1 |.                                 (9)
446	
447	Finally, we will write t = |R| for the number of red steps, and s = |S| for the number of
448	density-boost steps taken during the algorithm.
449	  In the next five sections we will prove a number of fundamental properties of the Book
450	Algorithm. We will assume throughout these sections that we are in the setting of the
451	algorithm, and that the sets Xi and Yi are as in (8). Since it will be the case in all of our
452	applications, and will simplify things slightly, let us also assume that9
453	                                                        1
454	                                     0 < µ0 ⩽ µ ⩽         ⩽ p0 ⩽ 1                                  (10)
455	                                                        2
456	for some constant µ0 > 0, and that both k and ℓ are sufficiently large, depending only on
457	µ0 . Under these assumptions, all of the o(k) error terms in the lemmas in Sections 4–8 can
458	be taken to be equal to k 1−c for some absolute constant c > 0.
459	
… (290 more lines)
```

</details>

Still reading the paper (now on Sections 6–12) before writing the summary and setting up the repo.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /tmp/claude-0/s/256485473242/scratchpad && sed -n 890,925p paper.txt; echo ----; sed -n 1246,1320p paper.txt; echo ----; sed -n 1415,1520p paper.txt
```

**Output**

```
7. Bounding the size of X
  In this section we will prove a lower bound on the size of the set X at the end of the
algorithm in terms of t and s, the number of red and density-boost steps respectively. In
order to state our bound, we need a new parameter β ∈ (0, 1) of the process, defined by11
                                     1     1 X 1
                                       = ∗             ,                               (25)
                                     β   |S | i∈S ∗ βi
where S ∗ ⊂ S is the set of ‘moderate’ density-boost steps
                           S ∗ = i ∈ S : h(pi ) − h(pi−1 ) ⩽ ε−1/4 .
                                
                                                                                           (26)
The main goal of this section is to prove the following lower bound on the size of X.

Lemma 7.1.                                                         s
                                                     o(k) ℓ        β
                                                                   t
                                      |X| ⩾ 2           µ (1 − µ)      |X0 |.              (27)
                                                                   µ
   In order to understand the right-hand side of (27), consider how the size of the set X
changes in each of the different types of step in the algorithm. The factor of (1 − µ)t comes
from the t red steps, since the central vertex always has at most µ|X| blue neighbours in X;
the factor of µℓ−s comes from the big blue steps (note that at most ℓ − s vertices are added
to B in big blue steps); the factor of β s comes from the moderate density-boost steps, via
  11Recall that β                                ∗
                    i was defined in (9). If S       = ∅ then we set β := µ.
                                                              20
the AM-GM inequality; and the factor of 2o(k) comes from the degree regularisation steps,
the ‘immoderate’ density-boost steps, and other minor losses in the calculation. We remark
that we will later, in Section 8, bound s in terms of β, which will prevent the factor of (β/µ)s
from hurting us too much.
   We begin with the red steps, for which the proof is especially simple.

7.1. Red steps. Bounding the effect of red steps on the size of X is easy, since Step 3 of
the algorithm guarantees that the central vertex x has at most µ|X| blue neighbours in X.

Lemma 7.2.
----
                                   8. The Zigzag Lemma
  The aim of this section is to bound the number of density-boost steps, and also their total
contribution to the decrease in the size of X during the algorithm. Recall from (26) that
… (180 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /tmp/claude-0/s/256485473242/scratchpad && sed -n 1733,1760p paper.txt; echo ----; sed -n 1870,2064p paper.txt; echo ----; sed -n 2389,2420p paper.txt; grep -nE "Appendix|^ *Appendix [A-Z]|^[A-Z]\. " paper.txt | head -30
```

**Output**

```
10. An exponential improvement a little closer to the diagonal
  We are now ready to prove (2), the bound on the off-diagonal Ramsey numbers R(k, ℓ)
that we will use to deduce our main result, Theorem 1.1. We will in fact find it convenient
to prove (and also to apply) the following slightly stronger bound.15

Theorem 10.1. Fix γ0 > 0, and let k, ℓ ∈ N be sufficiently large integers with γ0 ⩽ γ ⩽ 1/5,
           ℓ
where γ = k+ℓ . Then
                                                      
                                          −δk+1 k + ℓ
                              R(k, ℓ) ⩽ e                ,
                                                    ℓ
where δ = γ/40.

   As in the previous section, the lower bounds that we require on k and ℓ depend only on
γ0 . Once again, most of the complications are caused by the initial density of red edges
being too low. Similarly to the previous section, we will deal with this issue by taking blue
Erdős–Szekeres steps until we can either apply the following lemma, or Theorem 9.1.
                                                                                         ℓ
Lemma 10.2. Let k, ℓ ∈ N be sufficiently large integers with 1/10 ⩽ γ ⩽ 1/5, where γ = k+ℓ .
If                                                   
                                         −k/200 k + ℓ
                                   n⩾e                  ,                              (53)
                                                   ℓ
then every red-blue colouring of E(Kn ) in which the density of red edges is at least 1 − γ
contains either a red Kk or a blue Kℓ .

   To prove Lemma 10.2, we again apply the Book Algorithm with µ = γ. To be precise,
----
                          11. From Off-diagonal to Diagonal
  In this section we will use the Book Algorithm to bound diagonal Ramsey numbers in
terms of near-diagonal Ramsey numbers; together with some straightforward analysis, this
will allow us (in Section 12) to deduce Theorem 1.1 from Theorem 10.1.
  In order to state the main result of this section, we need to define two functions:
                                         1                 
                             Fk (x, y) = log2 R k, k − xk + x + y                     (57)
                                         k
and                                                                        
                                  1                  1                 µ(x + y)
               Gµ (x, y) = log2        + x · log2         + y · log2              .   (58)
… (227 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /tmp/claude-0/s/256485473242/scratchpad && sed -n '/^ *References/,$p' paper.txt | head -80; df -h /home/user | tail -1; ls ~/.elan 2>/dev/null; curl -sI https://github.com | head -1; curl -sI https://raw.githubusercontent.com | head -1
```

**Output**

```
References
[1] M. Ajtai, J. Komlós and E. Szemerédi, A note on Ramsey numbers, J. Combin. Theory, Ser. A, 29
    (1980), 354–360.
[2] N. Alon and J. Spencer, The Probabilistic Method (4th edition), John Wiley & Sons, 2016.
[3] T. Bohman, The triangle-free process, Adv. Math., 221 (2009), 1653–1677.
[4] T. Bohman and P. Keevash, Dynamic Concentration of the Triangle-Free Process, Random Structures
    Algorithms, 58 (2021), 221–293.
[5] M. Campos, S. Griffiths R. Morris and J. Sahasrabudhe, An exponential improvement for diagonal
    Ramsey, arXiv:2303.09521
[6] D. Conlon, A new upper bound for diagonal Ramsey numbers, Ann. Math., 170 (2009), 941–960.
[7] D. Conlon, The Ramsey number of books, Adv. Combin., 2019:3, 12pp.
[8] D. Conlon, J. Fox and B. Sudakov, Recent developments in graph Ramsey theory, Surveys in Combina-
    torics, 424 (2015), 49–118.
[9] D. Conlon, J. Fox and Y. Wigderson, Ramsey numbers of books and quasirandomness, Combinatorica,
    42 (2022), 309–363.
[10] D. Conlon, J. Fox and Y. Wigderson, Off-diagonal book Ramsey numbers, Combin. Probab. Computing,
    32 (2023), 516–545.
[11] P. Erdős, Some remarks on the theory of graphs, Bull. Amer. Math. Soc., 53 (1947), 292–294.
[12] P. Erdős and G. Szekeres, A combinatorial problem in geometry, Compos. Math., 2 (1935), 463–470.
[13] G. Fiz Pontiveros, S. Griffiths and R. Morris, The triangle-free process and the Ramsey numbers R(3, k),
    Mem. Amer. Math. Soc., 263 (2020), 125pp.
[14] R.L. Graham and V. Rödl, Numbers in Ramsey theory, Surveys in Combinatorics, London Math. Soc.
    Lecture Note Series, 123 (1987), 111–153.
[15] R.L. Graham, B.L. Rothschild and J.H. Spencer, Ramsey theory, Vol. 20. John Wiley & Sons, 1991.
[16] P. Gupta, N. Ndiaye, S. Norin and L. Wei, Optimizing the CGMS upper bound on Ramsey numbers,
    arXiv:2407.19026
[17] J.H. Kim, The Ramsey number R(3, t) has order of magnitude t2 / log t, Random Structures Algorithms,
    7 (1995), 173–207.
[18] M. Krivelevich and B. Sudakov, Pseudo-random graphs, In: More Sets, Graphs and Numbers: A Salute
    to Vera Sós and András Hajnal (E. Győri, G.O.H. Katona and L. Lovász, eds.), Bolyai Society Mathe-
    matical Studies, 15, Springer, 2006, 199–262.
[19] S. Mattheus and J. Verstraete, The asymptotics of r(4, t), Ann. Math., 199 (2024), 919–941.
[20] F.P. Ramsey, On a problem of formal logic, Proc. London Math. Soc., 30 (1930), 264–286.
[21] A. Sah, Diagonal Ramsey via effective quasirandomness, Duke Math. J., 172 (2023), 545–567.
                                                     58
[22] J.B. Shearer, A note on the independence number of triangle-free graphs, Discrete Math., 46 (1983),
    83–87.
[23] J. Spencer, Asymptotic lower bounds for Ramsey functions, Discrete Math., 20 (1977), 69–76.
[24] A. Thomason, An upper bound for some Ramsey numbers, J. Graph Theory, 12 (1988), 509–517.

… (22 more lines)
```

</details>

Network is available. Installing the Lean toolchain (elan) and fetching related references in parallel.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
mkdir -p lean sources tools && cp "/root/.claude/uploads/3aa0b9ee-a918-5bef-a37c-c0170f258077/35eff3f0-2303.09521v2.pdf" sources/CGMS-2303.09521v2.pdf && curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -o /tmp/claude-0/s/256485473242/scratchpad/elan-init.sh && bash /tmp/claude-0/s/256485473242/scratchpad/elan-init.sh -y --default-toolchain none 2>&1 | tail -3; ~/.e …
```

**Output**

```
info: downloading installer
elan 4.5.0 (36ddaff58 2026-11-30)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/sources && for v in 2303.09521v1 2407.19026; do curl -sSfL -A "Mozilla/5.0" -o $v.pdf https://arxiv.org/pdf/$v && file $v.pdf; done; curl -s https://api.github.com/repos/b-mehta/exponential-ramsey | grep -E '"(full_name|description|default_branch)"'
```

**Output**

```
curl: (22) The requested URL returned error: 403
curl: (22) The requested URL returned error: 403
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/sources && rm -f 2303.09521v1.pdf 2407.19026.pdf; curl -s -o /dev/null -w "%{http_code}\n" https://export.arxiv.org/abs/2303.09521v1; curl -sS -o /dev/null -w "%{http_code}\n" https://github.com/b-mehta/exponential-ramsey; curl -s -o /dev/null -w "%{http_code}\n" https://www.isa-afp.org/entries/Ramsey_Bounds.html; tail -5 /root/.ccr/README.md 2>/dev/null | head -3
```

**Output**

```
000
403
000
gRPC / HTTP/2-only APIs, WebSocket upgrades, client-mTLS, certificate-pinned
clients (e.g. Snowflake, ngrok), non-443 HTTPS ports, raw-TCP databases.
```

</details>

arXiv and github.com web pages are blocked by the network policy (raw GitHub works), so I'll record those references with links instead. Now creating the Lean/Mathlib project.

<details><summary>⚙️ <b>Bash</b> — Ran a command ❌</summary>

```bash
cd /home/user/Final_Project/lean && TC=$(curl -sSfL https://raw.githubusercontent.com/leanprover-community/mathlib4/master/lean-toolchain) && echo $TC && export PATH=$HOME/.elan/bin:$PATH && elan toolchain install $TC 2>&1 | tail -1 && echo "$TC" > lean-toolchain && lake --version
```

**Output**

```
Exit code 1
leanprover/lean4:v4.37.0-rc2

warning: could not check for elan self-update: failed to fetch https://github.com/leanprover/elan/releases/latest: HTTP status 403
error: error during download
info: caused by: [7] Could not connect to server (CONNECT tunnel failed, response 403)
info: backtrace:

   0: backtrace::backtrace::trace::<<backtrace::capture::Backtrace>::create::{closure#0}>
   1: <backtrace::capture::Backtrace>::create
   2: <error_chain::backtrace::imp::InternalBacktrace>::new
   3: <core::result::Result<(), curl::error::Error> as elan_utils::errors::ResultExt<()>>::chain_err::<elan_utils::utils::fetch_url_with_headers::{closure#0}::{closure#2}, &str>
   4: <std::thread::local::LocalKey<core::cell::RefCell<curl::easy::handle::Easy>>>::with::<elan_utils::utils::fetch_url_with_headers::{closure#0}, core::result::Result<u32, elan_utils::errors::Error>>
   5: elan_utils::utils::fetch_url_with_headers
   6: elan_utils::utils::fetch_url
   7: <elan_dist::manifestation::Manifestation>::install
   8: elan_dist::dist::install_from_dist
   9: <elan::install::InstallMethod>::run
  10: <elan::toolchain::Toolchain>::install
  11: <elan::config::Cfg>::find_override_toolchain_or_default
  12: <elan::config::Cfg>::toolchain_for_dir
  13: elan_init::proxy_mode::main
  14: elan_init::main
  15: std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  16: std::rt::lang_start::<()>::{closure#0}
  17: std::rt::lang_start_internal
  18: main

[agent-proxy] While this command ran, 2 connections through the agent proxy failed:
- release.lean-lang.org:443 — connect_rejected, HTTP 403 (the egress proxy refused the connection; a refusal most often means that the host is not allowed for this session, but HTTP 408, 429 or 5xx means that the proxy was busy or failed) ×2
Use the Read tool on /root/.ccr/README.md for per-tool fixes.
```

</details>

The network policy blocks the Lean toolchain host (release.lean-lang.org) and github.com. Checking the environment docs.

<details><summary>⚙️ <b>mcp__claude-code-remote__read_documentation</b> — read documentation</summary>

```json
{
 "topic": "environment.network",
 "situation": "blocked"
}
```

**Output**

```
If the work needs the blocked host, ask for it with your own tools before you tell the person to change settings. To call the host's API with a key the person holds, if request_credential is among your tools, call it: the person saves the key on a card, and saving it also allows the host. Before that, if get_environment is among your tools, make any move its description calls for, unless the perso …
```

</details>

<details><summary>⚙️ <b>mcp__claude-code-remote__get_environment</b> — get environment</summary>

```json
{}
```

**Output**

```
{"environment_id":"env_01TGvHXK7MKkNtyKmM1iHTjy","name":"Default","description":"Default - trusted network access","scope":"personal","applies_to":"my personal environment: all of my future sessions that use it, not only this one","network":{"type":"limited","allow_mcp_servers":true,"allow_package_managers":true,"allowed_hosts":[]},"environment_variable_names":null,"has_setup_script":false,"setup_ …
```

</details>

<details><summary>⚙️ <b>mcp__claude-code-remote__create_environment</b> — create environment</summary>

```json
{
 "name": "final_project (Lean + Mathlib)",
 "scope": "personal",
 "reason": "Lean formalization project: needs the Lean toolchain, Mathlib from GitHub, its build cache, and arXiv.",
 "switch_session": "network_only",
 "allow_package_managers": true,
 "allow_mcp_servers": true,
 "allowed_hosts": [
  "release.lean-lang.org",
  "reservoir.lean-lang.org",
  "github.com",
  "codeload.github.com",
  "objects.githubusercontent.com",
  "release-assets.githubusercontent.com",
  "lakecache.blob.core.windows.net",
… (8 more lines)
```

**Output**

```
{"environment_id":"env_01F9KP8gJzX6HKoRku7Gvc3C","name":"final_project (Lean + Mathlib)","scope":"personal","applies_to":"my personal environment: all of my future sessions that use it, not only this one","network":{"type":"limited","allow_mcp_servers":true,"allow_package_managers":true,"allowed_hosts":["release.lean-lang.org","reservoir.lean-lang.org","github.com","codeload.github.com","objects.g …
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command ❌</summary>

```bash
cd /home/user/Final_Project/lean && export PATH=$HOME/.elan/bin:$PATH && TC=leanprover/lean4:v4.37.0-rc2 && elan toolchain install $TC 2>&1 | tail -2 && echo "$TC" > lean-toolchain && lake --version
```

**Output**

```
Exit code 1
  20: main

warning: could not check for elan self-update: failed to fetch https://github.com/leanprover/elan/releases/latest: HTTP status 403
info: downloading https://releases.lean-lang.org/lean4/v4.37.0-rc2/lean-4.37.0-rc2-linux.tar.zst
error: could not download file from 'https://releases.lean-lang.org/lean4/v4.37.0-rc2/lean-4.37.0-rc2-linux.tar.zst' to '/root/.elan/tmp/887upiyq5gn3b7qu_file'
info: caused by: error during download
info: caused by: [7] Could not connect to server (CONNECT tunnel failed, response 403)
info: backtrace:

   0: backtrace::backtrace::trace::<<backtrace::capture::Backtrace>::create::{closure#0}>
   1: <backtrace::capture::Backtrace>::create
   2: <error_chain::backtrace::imp::InternalBacktrace>::new
   3: download::curl::download::{closure#0}::{closure#12}
   4: <std::thread::local::LocalKey<core::cell::RefCell<curl::easy::handle::Easy>>>::with::<download::curl::download::{closure#0}, core::result::Result<(), download::errors::Error>>
   5: download::download_to_path_with_backend
   6: elan_utils::utils::download_file_with_resume
   7: elan_utils::utils::download_file_with_headers
   8: <elan_dist::download::DownloadCfg>::download_and_check
   9: <elan_dist::manifestation::Manifestation>::install
  10: elan_dist::dist::install_from_dist
  11: <elan::install::InstallMethod>::run
  12: <elan::toolchain::Toolchain>::install
  13: <elan::config::Cfg>::find_override_toolchain_or_default
  14: <elan::config::Cfg>::toolchain_for_dir
  15: elan_init::proxy_mode::main
  16: elan_init::main
  17: std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  18: std::rt::lang_start::<()>::{closure#0}
  19: std::rt::lang_start_internal
  20: main

[agent-proxy] While this command ran, 4 connections through the agent proxy failed:
- releases.lean-lang.org:443 — connect_rejected, HTTP 403 (the egress proxy refused the connection; a refusal most often means that the host is not allowed for this session, but HTTP 408, 429 or 5xx means that the proxy was busy or failed) ×4
Use the Read tool on /root/.ccr/README.md for per-tool fixes.
```

</details>

It also needs `releases.lean-lang.org` (plural). Adding that host to the new environment.

<details><summary>⚙️ <b>mcp__claude-code-remote__get_environment</b> — get environment</summary>

```json
{}
```

**Output**

```
{"environment_id":"env_01F9KP8gJzX6HKoRku7Gvc3C","name":"final_project (Lean + Mathlib)","description":"Created by Claude: Lean formalization project: needs the Lean toolchain, Mathlib from GitHub, its build cache, and arXiv.","scope":"personal","applies_to":"my personal environment: all of my future sessions that use it, not only this one","network":{"type":"limited","allow_mcp_servers":true,"all …
```

</details>

<details><summary>⚙️ <b>mcp__claude-code-remote__update_environment</b> — update environment</summary>

```json
{
 "environment_name": "final_project (Lean + Mathlib)",
 "applies_to": "my personal environment: all of my future sessions that use it, not only this one",
 "reason": "Allow releases.lean-lang.org, where elan downloads the Lean toolchain.",
 "add_allowed_hosts": [
  "releases.lean-lang.org"
 ]
}
```

**Output**

```
{"environment_id":"env_01F9KP8gJzX6HKoRku7Gvc3C","name":"final_project (Lean + Mathlib)","scope":"personal","updated":true,"added_allowed_hosts":["releases.lean-lang.org"],"network_before":{"type":"limited","allow_mcp_servers":true,"allow_package_managers":true,"allowed_hosts":["release.lean-lang.org","reservoir.lean-lang.org","github.com","codeload.github.com","objects.githubusercontent.com","rel …
```

</details>

While the network change propagates, I'll write the repo docs. Quick host check first:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
for u in https://releases.lean-lang.org/ https://github.com/ https://arxiv.org/abs/2303.09521 https://mathlib4.lean-cache.cloud/ https://lakecache.blob.core.windows.net/; do echo "$u $(curl -s -o /dev/null -w '%{http_code}' -m 20 $u)"; done
```

**Output**

```
https://releases.lean-lang.org/ 302
https://github.com/ 400
https://arxiv.org/abs/2303.09521 200
https://mathlib4.lean-cache.cloud/ 404
https://lakecache.blob.core.windows.net/ 400
```

</details>

All hosts reachable now. Installing the toolchain and creating the Mathlib project (in the background since the cache download is large).

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && export PATH=$HOME/.elan/bin:$PATH && MT=$(curl -sSfL https://raw.githubusercontent.com/leanprover-community/mathlib4/master/lean-toolchain) && echo $MT && elan toolchain install $MT 2>&1 | tail -1 && elan default $MT && lean --version && lake --version
```

**Output**

```
leanprover/lean4:v4.37.0-rc2

info: default toolchain set to 'leanprover/lean4:v4.37.0-rc2'
Lean (version 4.37.0-rc2, x86_64-unknown-linux-gnu, commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea, Release)
Lake version 5.0.0-src+97c12b4 (Lean version 4.37.0-rc2)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
SHA=$(git ls-remote https://github.com/leanprover-community/mathlib4 refs/heads/master | cut -f1) && echo $SHA && cat > lakefile.toml <<EOF
name = "ExponentialRamsey"
version = "0.1.0"
defaultTargets = ["ExponentialRamsey"]

[leanOptions]
pp.unicode.fun = true
autoImplicit = false
relaxedAutoImplicit = false
maxSynthPendingDepth = 3

[[require]]
name = "mathlib"
git = "https://github.com/leanprover-community/mathlib4.git"
# Pinned for reproducibility; bump with tools/update_mathlib.sh
rev = "$SHA"

[[lean_lib]]
name = "ExponentialRamsey"
EOF
echo "leanprover/lean4:v4.37.0-rc2" > lean-toolchain; cat lakefile.toml | grep rev
```

**Output**

```
12684b83f9b4fb128b3f0fbe9553b3f6144cb253
rev = "12684b83f9b4fb128b3f0fbe9553b3f6144cb253"
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH=$HOME/.elan/bin:$PATH && (lake update 2>&1 | tail -5 && lake exe cache get 2>&1 | tail -5) > /tmp/claude-0/s/256485473242/scratchpad/lake.log 2>&1
```

**Output**

```
Command running in background with ID: bxqolntng. Output is being written to: /tmp/claude-0/-home-user-Final-Project/3aa0b9ee-a918-5bef-a37c-c0170f258077/tasks/bxqolntng.output. You will be notified when it completes. To check interim output, use Read on that file path.
```

</details>

Meanwhile, fetching the reference papers and Bhavik Mehta's existing Lean 3 formalization of this paper (a useful reference).

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/sources && for v in 2303.09521v1 2407.19026; do curl -sSfL -A "Mozilla/5.0 (research)" -o arXiv-$v.pdf https://arxiv.org/pdf/$v && file arXiv-$v.pdf; done; git ls-remote https://github.com/b-mehta/exponential-ramsey HEAD
```

**Output**

```
arXiv-2303.09521v1.pdf: PDF document, version 1.5, 4 page(s)
arXiv-2407.19026.pdf: PDF document, version 1.7
2cdad383b3235eff3a8e039566b8a600c1b8949b	HEAD
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
pdfinfo arXiv-2303.09521v1.pdf | grep -E "Pages|Title"; pdftotext -l 1 arXiv-2303.09521v1.pdf - | head -8; pdfinfo arXiv-2407.19026.pdf | grep Pages; pdftotext -l 1 arXiv-2407.19026.pdf - | head -4; pdftotext arXiv-2303.09521v1.pdf - | grep -n "Appendix D" | head
```

**Output**

```
Title:           
Pages:           57
AN EXPONENTIAL IMPROVEMENT FOR DIAGONAL RAMSEY

arXiv:2303.09521v1 [math.CO] 16 Mar 2023

MARCELO CAMPOS, SIMON GRIFFITHS, ROBERT MORRIS, AND JULIAN SAHASRABUDHE
Abstract. The Ramsey number R(k) is the minimum n ∈ N such that every red-blue
colouring of the edges of the complete graph Kn on n vertices contains a monochromatic
copy of Kk . We prove that
Pages:           24
Syntax Warning: Mismatch between font type and embedded font file
OPTIMIZING THE CGMS UPPER BOUND ON RAMSEY NUMBERS

arXiv:2407.19026v2 [math.CO] 29 Aug 2026

515:convenience, we provide a proof in Appendix D.
2019:which is an easy consequence of Stirling’s formula, see Appendix D.
2158:We’ll use the following fact in the proof of Lemma 9.5; the proof is given in Appendix D.
3545:Fact 14.4 is proved in Appendix D. To deduce Lemma 14.3, we now simply repeat the
3576:We’ll also use the following simple fact, which is also proved in Appendix D.
4250:Appendix D. Simple inequalities
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
mkdir -p /home/user/Final_Project/sources/external && cd /home/user/Final_Project/sources/external && git clone -q --depth 1 https://github.com/b-mehta/exponential-ramsey.git && cd exponential-ramsey && ls; find src -name "*.lean" | xargs wc -l | sort -n | tail -15; head -40 README.md; cat LICENSE 2>/dev/null | head -3
```

**Output**

```
leanpkg.path
leanpkg.toml
src
   367 src/log_small.lean
   402 src/prereq/ramsey_small.lean
   691 src/prereq/graph_probability.lean
   844 src/section10.lean
   968 src/section8.lean
  1079 src/section4.lean
  1108 src/necessary_log_estimates.lean
  1109 src/prereq/ramsey.lean
  1186 src/section6.lean
  1195 src/basic.lean
  1199 src/section11.lean
  1403 src/section5.lean
  1908 src/section7.lean
  2189 src/section9.lean
 17510 total
head: cannot open 'README.md' for reading: No such file or directory
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
ls src src/prereq; cat leanpkg.toml; grep -n "theorem\b" src/main_results.lean 2>/dev/null | head; grep -rn "^theorem global_bound\|^theorem diagonal_ramsey\|4 - \|3.9999" src/*.lean | head
```

**Output**

```
src:
basic.lean
log2_estimates.lean
log_small.lean
main_results.lean
necessary_log_estimates.lean
prereq
section10.lean
section11.lean
section12.lean
section4.lean
section5.lean
section6.lean
section7.lean
section8.lean
section9.lean

src/prereq:
constructive.lean
graph_probability.lean
mathlib
ramsey.lean
ramsey_prereq.lean
ramsey_small.lean
[package]
name = "exponential-ramsey"
version = "0.1"
lean_version = "leanprover-community/lean:3.51.1"
path = "src"

[dependencies]
mathlib = {git = "https://github.com/leanprover-community/mathlib", rev = "32a7e535287f9c73f2e4d2aef306a39190f0b504"}
13:and theorem look.
81:theorem exponential_ramsey_improvement : ∃ ε > 0, ∀ k, (ramsey_number ![k, k] : ℝ) ≤ (4 - ε) ^ k :=
src/main_results.lean:81:theorem exponential_ramsey_improvement : ∃ ε > 0, ∀ k, (ramsey_number ![k, k] : ℝ) ≤ (4 - ε) ^ k :=
src/necessary_log_estimates.lean:683:    (1.5454 - 7 / 5 * y) * logb 2 5 - (0.5454 + 3 / 5 * y) * logb 2 3 +
src/necessary_log_estimates.lean:708:    y * (4 - 7 / 5 * logb 2 5 - 3 / 5 * logb 2 3) +
src/necessary_log_estimates.lean:734:noncomputable def g'_deriv (y : ℝ) : ℝ := ((4 - 7 / 5 * logb 2 5 - 3 / 5 * logb 2 3) +
src/necessary_log_estimates.lean:738:noncomputable def g'_deriv_alt (y : ℝ) : ℝ := ((4 - 7 / 5 * logb 2 5 - 3 / 5 * logb 2 3) +
src/necessary_log_estimates.lean:747:      y * (4 - 7 / 5 * logb 2 5 - 3 / 5 * logb 2 3) +
… (4 more lines)
```

</details>

Key finding: this paper's Theorem 1.1 has already been fully formalized in **Lean 3** by Bhavik Mehta (~17.5k lines). Checking license and the Mathlib download progress.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
ls -a; sed -n 1,30p src/main_results.lean; cat /tmp/claude-0/s/256485473242/scratchpad/lake.log
```

**Output**

```
.
..
.git
.gitignore
leanpkg.path
leanpkg.toml
src
/-
Copyright (c) 2023 Bhavik Mehta. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Bhavik Mehta
-/
import section12

/-!
# Summary of main results

In this file we demonstrate the main result of this formalisation, using the proofs which are
given fully in other files. The purpose of this file is to show the form in which the definitions
and theorem look.
-/

namespace main_results

open simple_graph
open simple_graph.top_edge_labelling

/--
Since `fin t` denotes the numbers `{0, ..., t - 1}`, we can think of a function `fin t → ℕ`
as being a vector in `ℕ^t`, ie `n = (n₀, n₁, ..., nₜ₋₁)`.
Then `is_ramsey_valid (fin N) n` means that for any labelling `C` of the edges of the complete graph
on `{0, ..., N - 1}`, there is a finite subset `m` of this graph's vertices, and a label `i` such
that `|m| ≥ nᵢ`, and all edges between vertices in `m` are labelled `i`.
In the two-colour case discussed in the blogpost, we would have `t = 2`, and `n = (k, l)`.
In Lean this is denoted by `![k, l]`, as in the examples below.
-/
lemma ramsey_valid_iff {t N : ℕ} (n : fin t → ℕ) :
```

</details>

Mathlib is still downloading. Writing the summary, references index, tools, and a Lean skeleton in the meantime.

<details><summary>⚙️ <b>Write</b> — Wrote sources/paper_summary.md</summary>

```
# Summary: "An exponential improvement for diagonal Ramsey"

Campos, Griffiths, Morris, Sahasrabudhe. arXiv:2303.09521v2 (Aug 2025), 59 pages.
File: `CGMS-2303.09521v2.pdf`.

## The main results

- **R(k)** is the least n such that every red/blue colouring of the edges of K_n has a
  monochromatic K_k. **R(k, ℓ)** is the least n such that every colouring has a red K_k or a
  blue K_ℓ.
- Erdős–Szekeres (1935): R(k, ℓ) ≤ C(k+ℓ, ℓ), so R(k) ≤ 4^k. Before this paper, the best
  improvement was only sub-exponential: 4^{k − c(log k)²} (Sah, building on Thomason and Conlon).

**Theorem 1.1 (headline result).** There is an ε > 0 with R(k) ≤ (4 − ε)^k for all
sufficiently large k. The first proof (Sections 3–12) gives ε = 2^{-10}. The second proof
(via Section 14) gives ε = 2^{-7}.

**Theorem 1.2 (second main result).** There is a δ > 0 with
R(k, ℓ) ≤ e^{−δℓ + o(k)} C(k+ℓ, ℓ) for all ℓ ≤ k. This is an exponential improvement on
Erdős–Szekeres for off-diagonal numbers. The explicit version is Theorem 14.1 (δ = 1/400).

## Core idea: the Book Algorithm (Section 3)

A *book* (S, T) is a set S together with a set T where every edge touching S has the same
colour. If you find a red book with |T| ≥ R(k, k − |S|), you get a monochromatic K_k.

The algorithm keeps four disjoint vertex sets X, Y, A, B with these properties:
- A is a red clique, and every edge from A to X ∪ Y is red.
- B is a blue clique, and every edge from B to X is blue.

It also tracks p, the red density between X and Y. Each round does one of these steps:

1. **Degree regularisation.** Remove from X the vertices with too few red neighbours in Y.
2. **Big blue step.** If many vertices of X have blue degree ≥ µ|X|, find a big blue book
   (S, T) inside X. Then set B ← B ∪ S and X ← T.
3. **Choose a central vertex.** Pick x of low blue degree that maximises a weight ω(x).
4. **Red step.** If the red density between N_R(x)∩X and N_R(x)∩Y is still ≥ p − α_h, set
   A ← A ∪ {x}, X ← N_R(x)∩X and Y ← N_R(x)∩Y.
5. **Density-boost step.** Otherwise set B ← B ∪ {x}, X ← N_B(x)∩X and Y ← N_R(x)∩Y.
   This step *increases* p.

The size of the allowed density drop α_h depends on the "height" h(p), with ε = k^{-1/4}.
This scaling is what makes the analysis work.

## How the paper proves Theorem 1.1

| Section | Content | Needed for Thm 1.1? |
|---|---|---|
| 1–2 | Introduction and informal outline | no (motivation) |
| 3 | Defines the Book Algorithm and its parameters (ε, h(p), q_h, α_h, ω) | **yes** |
| 4 | Big blue steps are big (Lemma 4.1, a probabilistic/convexity argument); there are few of them (Lemma 4.3); step counts (Obs 4.4) | **yes** |
| 5 | Density-boost steps boost the density (Lemmas 5.1–5.4). Uses convexity (Obs 5.5) and a weak Ramsey comparison R(k, ℓ^{3/4}) ≥ k^6 R(k, ℓ^{2/3}) (Lemma 5.6, by a random colouring) | **yes** |
| 6 | Lower bound on \|Y\|: \|Y\| ≥ 2^{o(k)} p0^{s+t} \|Y0\| (Lemma 6.1) | **yes** |
| 7 | Lower bound on \|X\| in terms of t, s and β (Lemma 7.1) | **yes** |
| 8 | **Zigzag Lemma** (8.1): Σ_{moderate boosts} (1−β_i)/β_i ≤ t + k^{1−c}; hence s ≤ β/(1−β)·t + o(k) (Lemma 8.5) | **yes** (the hardest part) |
| 9 | Off-diagonal bound R(k,ℓ) ≤ e^{−δk} C(k+ℓ,ℓ) for ℓ/(k+ℓ) ≤ 1/10 (Thm 9.1) | **yes** (used in Section 10) |
| 10 | Same kind of bound for ℓ/(k+ℓ) ≤ 1/5 (Thm 10.1). This is the bound (2) | **yes** |
| 11 | Diagonal vs off-diagonal: log₂R(k)/k ≤ max min(F_k, G_µ) + η (Thm 11.1) | **yes** |
| 12 | Proof of Thm 1.1 from Thm 10.1, Thm 11.1 and a numerical lemma (Lemma 12.3) | **yes** |
| 13 | Ramsey numbers near the diagonal (Thms 13.1, 13.2, 13.9) | no (Thm 1.2 only) |
… (37 more lines)
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote sources/README.md</summary>

```
# Sources

| File | What |
|---|---|
| `CGMS-2303.09521v2.pdf` | **The paper** (v2, Aug 2025): Campos, Griffiths, Morris, Sahasrabudhe, *An exponential improvement for diagonal Ramsey*. |
| `arXiv-2303.09521v1.pdf` | v1 of the same paper (Mar 2023). v2 cites it as [5] for the proofs in Appendix D (Facts 9.4, 9.6, 14.4, ...). |
| `arXiv-2407.19026.pdf` | Gupta, Ndiaye, Norin, Wei, *Optimizing the CGMS upper bound on Ramsey numbers* (R(k) ≤ 3.8^k). This is reference [16]: an alternative, induction-based presentation. |
| `paper_summary.md` | Summary of the paper and its dependency structure. |
| `external/exponential-ramsey/` | *(not committed; fetch it with `tools/fetch_references.sh`)* Bhavik Mehta's complete **Lean 3** formalization of Theorem 1.1 (Apache 2.0). |

Other references, available online only:
- Isabelle/HOL formalization by L. C. Paulson: https://www.isa-afp.org/entries/Ramsey_Bounds.html
  (and the related AFP entries listed there).
- Mehta's Lean 3 repository: https://github.com/b-mehta/exponential-ramsey
- Erdős–Szekeres (1935), *A combinatorial problem in geometry*, Compos. Math. 2, 463–470: the
  bound R(k, ℓ) ≤ C(k+ℓ, ℓ).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/sources && python3 - <<'EOF'
p='README.md'; s=open(p).read()
s=s.replace("- Isabelle/HOL formalization by L. C. Paulson: https://www.isa-afp.org/entries/Ramsey_Bounds.html\n  (and the related AFP entries listed there).","- Isabelle/HOL formalization by L. C. Paulson, in the Archive of Formal Proofs\n  (https://www.isa-afp.org/; search for \"exponential improvement diagonal Ramsey\").")
open(p,'w').write(s)
EOF
cat /tmp/claude-0/s/256485473242/scratchpad/lake.log
```

**Output**

```
(Bash completed with no output)
```

</details>

Now the tools scripts:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/tools && cat > setup_lean.sh <<'EOF'
#!/usr/bin/env bash
# Install elan (if missing), the pinned Lean toolchain, and Mathlib's prebuilt cache.
# Usage: tools/setup_lean.sh
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
if ! command -v elan >/dev/null 2>&1 && [ ! -x "$HOME/.elan/bin/elan" ]; then
  curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh \
    | bash -s -- -y --default-toolchain none
fi
export PATH="$HOME/.elan/bin:$PATH"
cd "$ROOT/lean"
elan toolchain install "$(cat lean-toolchain)"
lake exe cache get      # download prebuilt Mathlib .olean files (avoids hours of compiling)
lake build
EOF
cat > build.sh <<'EOF'
#!/usr/bin/env bash
# Build the Lean project. Extra args go to `lake build` (e.g. a module name).
# Usage: tools/build.sh [ExponentialRamsey.Basic]
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export PATH="$HOME/.elan/bin:$PATH"
cd "$ROOT/lean" && lake build "$@"
EOF
cat > update_mathlib.sh <<'EOF'
#!/usr/bin/env bash
# Bump Mathlib to the latest master commit, sync the Lean toolchain, refetch the cache.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export PATH="$HOME/.elan/bin:$PATH"
cd "$ROOT/lean"
SHA=$(git ls-remote https://github.com/leanprover-community/mathlib4 refs/heads/master | cut -f1)
sed -i -E "s/^rev = \".*\"/rev = \"$SHA\"/" lakefile.toml
curl -sSfL "https://raw.githubusercontent.com/leanprover-community/mathlib4/$SHA/lean-toolchain" > lean-toolchain
elan toolchain install "$(cat lean-toolchain)"
lake update mathlib
lake exe cache get
echo "Mathlib -> $SHA, toolchain -> $(cat lean-toolchain)"
EOF
… (21 more lines)
```

**Output**

```
build.sh
extract_paper_text.sh
fetch_references.sh
setup_lean.sh
update_mathlib.sh
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote tools/progress.py</summary>

```
#!/usr/bin/env python3
"""Report formalization progress for the Lean project.

Convention: put a tag like `[paper: Lemma 5.1]` in the docstring of a Lean
declaration that formalizes a numbered result from the paper. This script lists
every tagged declaration and says whether its body still contains `sorry`. It also
counts `sorry` in each file.

This is a text-level heuristic. For the authoritative check, ask Lean, e.g.
`#print axioms ExponentialRamsey.diagonal_ramsey` (look for `sorryAx`).

Usage: python3 tools/progress.py [lean_dir]
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN_DIR = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "lean" / "ExponentialRamsey"

DECL = re.compile(r"^(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+)*"
                  r"(theorem|lemma|def|abbrev|instance|structure)\s+([^\s:({\[]+)", re.M)
TAG = re.compile(r"\[paper:\s*([^\]]+)\]")
SORRY = re.compile(r"\bsorry\b")


def strip_comments(src: str) -> str:
    """Blank out comments, keeping line structure so offsets still line up."""
    src = re.sub(r"/-.*?-/", lambda m: re.sub(r"[^\n]", " ", m.group()), src, flags=re.S)
    return re.sub(r"--[^\n]*", lambda m: " " * len(m.group()), src)


def main() -> None:
    files = sorted(LEAN_DIR.rglob("*.lean"))
    if not files:
        print(f"no .lean files under {LEAN_DIR}")
        return
    rows, total_sorry = [], 0
    for f in files:
        raw = f.read_text()
        code = strip_comments(raw)
        n = len(SORRY.findall(code))
        total_sorry += n
        decls = list(DECL.finditer(code))
        for i, m in enumerate(decls):
            end = decls[i + 1].start() if i + 1 < len(decls) else len(code)
            # the docstring sits just before the declaration
            prev_end = decls[i - 1].end() if i else 0
            doc = raw[prev_end:m.start()]
            tag = TAG.search(doc.split("/--")[-1]) if "/--" in doc else None
            if tag:
                done = not SORRY.search(code[m.start():end])
                rows.append((tag.group(1).strip(), m.group(2), f.relative_to(ROOT), done))
        print(f"{f.relative_to(ROOT)}: {n} sorry")
    print(f"\nTotal sorry: {total_sorry}\n")
    if rows:
        w = max(len(r[0]) for r in rows)
        for label, name, path, done in rows:
            print(f"[{'x' if done else ' '}] {label:<{w}}  {name}  ({path})")
        print(f"\n{sum(r[3] for r in rows)}/{len(rows)} tagged results sorry-free")
… (4 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cat /tmp/claude-0/s/256485473242/scratchpad/lake.log; ls /home/user/Final_Project/lean; ls /home/user/Final_Project/lean/.lake/packages 2>/dev/null
```

**Output**

```
lake-manifest.json
lakefile.toml
lean-toolchain
Cli
LeanSearchClient
Qq
aesop
batteries
importGraph
mathlib
plausible
proofwidgets
```

</details>

Mathlib cache still downloading. Writing the Lean skeleton (definitions and theorem statements, with `sorry` placeholders for now):

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
mkdir -p /home/user/Final_Project/lean/ExponentialRamsey && cd /home/user/Final_Project/lean && cat > ExponentialRamsey.lean <<'EOF'
import ExponentialRamsey.Basic
import ExponentialRamsey.MainResults
EOF
cat > ExponentialRamsey/Basic.lean <<'EOF'
/-
Basic definitions: two-colour Ramsey numbers for complete graphs.

A red/blue colouring of the edges of `K_n` is encoded as a simple graph `G` on `Fin n`:
the red edges are the edges of `G` and the blue edges are the edges of `Gᶜ`.
-/
import Mathlib

namespace ExponentialRamsey

open SimpleGraph

/-- `RamseyProp n k ℓ`: every red/blue colouring of `E(K_n)` contains a red `K_k`
or a blue `K_ℓ`. -/
def RamseyProp (n k ℓ : ℕ) : Prop :=
  ∀ G : SimpleGraph (Fin n), ¬ G.CliqueFree k ∨ ¬ Gᶜ.CliqueFree ℓ

/-- The Ramsey number `R(k, ℓ)`: the least `n` such that `RamseyProp n k ℓ` holds.
(`sInf ∅ = 0`, so this is only meaningful once we know the set is nonempty;
that follows from the Erdős–Szekeres bound below.) -/
noncomputable def ramsey (k ℓ : ℕ) : ℕ := sInf {n | RamseyProp n k ℓ}

/-- The diagonal Ramsey number `R(k) = R(k, k)`. -/
noncomputable abbrev diagRamsey (k : ℕ) : ℕ := ramsey k k

/-- Sanity check, proved: every colouring contains a red `K_0` (the empty clique). -/
theorem ramseyProp_zero_left (n ℓ : ℕ) : RamseyProp n 0 ℓ :=
  fun G => Or.inl (fun h => h ∅ (by simp [isNClique_iff]))

/-- [paper: Erdős–Szekeres bound (1)]
Every colouring of `K_N` with `N = C(k+ℓ, ℓ)` has a red `K_k` or a blue `K_ℓ`. -/
theorem ramseyProp_choose (k ℓ : ℕ) : RamseyProp ((k + ℓ).choose ℓ) k ℓ := by
  sorry

/-- [paper: Erdős–Szekeres bound (1), number form] `R(k, ℓ) ≤ C(k+ℓ, ℓ)`. -/
… (31 more lines)
```

**Output**

```
(Bash completed with no output)
```

</details>

Now the root README and .gitignore, while waiting:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && cat > .gitignore <<'EOF'
# Lean build outputs and downloaded packages
lean/.lake/
# External reference repositories (fetch with tools/fetch_references.sh)
sources/external/
# Generated text dumps
sources/*.txt
__pycache__/
EOF
cat > README.md <<'EOF'
# Formalizing "An exponential improvement for diagonal Ramsey" in Lean 4

Class project: formalize (part of) Campos, Griffiths, Morris and Sahasrabudhe,
*An exponential improvement for diagonal Ramsey* (arXiv:2303.09521), in Lean 4 with Mathlib,
working with AI assistance.

## Layout

| Directory | Contents |
|---|---|
| `lean/` | Lean 4 + Mathlib project (`lakefile.toml`, `lean-toolchain`, library `ExponentialRamsey/`). |
| `sources/` | The paper, related references, and `paper_summary.md` (summary + dependency map). |
| `tools/` | Helper scripts: setup, build, Mathlib updates, progress report, text extraction. |

## Getting started

ˋˋˋbash
tools/setup_lean.sh        # install elan + toolchain, download the Mathlib cache, build
tools/build.sh             # rebuild
python3 tools/progress.py  # list `sorry`s and tagged paper results
ˋˋˋ

Tag each Lean declaration that formalizes a numbered result with `[paper: Lemma 5.1]` in its
docstring, so that `tools/progress.py` can track it.

Network hosts this needs: `releases.lean-lang.org`, `github.com`, `raw.githubusercontent.com`
and the Mathlib cache hosts.

## Status

… (5 more lines)
```

**Output**

```
(Bash completed with no output)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
du -sh /home/user/Final_Project/lean/.lake 2>/dev/null; du -sh ~/.cache/mathlib 2>/dev/null; ps aux | grep -E "cache|lake" | grep -v grep | head -3
```

**Output**

```
478M	/home/user/Final_Project/lean/.lake
1.2M	/root/.cache/mathlib
root        62  0.0  0.0      0     0 ?        I<   20:04   0:00 [kworker/R-xfs_mru_cache]
root       707  0.0  0.0   4476  3432 ?        Ss   20:10   0:00 /bin/bash -c source /root/.claude/shell-snapshots/snapshot-bash-1796846914790-r56qpn.sh 2>/dev/null || true && \builtin export BUN_OPTIONS="--smol${BUN_OPTIONS:+ $BUN_OPTIONS}" && \builtin shopt -u extglob failglob 2>/dev/null || true && { \builtin unalias -- 'which'; \builtin unset -f -- 'which'; } >/dev/null 2>&1 || true && { \buil …
root       708  0.0  0.0   4476  2060 ?        S    20:10   0:00 /bin/bash -c source /root/.claude/shell-snapshots/snapshot-bash-1796846914790-r56qpn.sh 2>/dev/null || true && \builtin export BUN_OPTIONS="--smol${BUN_OPTIONS:+ $BUN_OPTIONS}" && \builtin shopt -u extglob failglob 2>/dev/null || true && { \builtin unalias -- 'which'; \builtin unset -f -- 'which'; } >/dev/null 2>&1 || true && { \buil …
```

</details>

<details><summary>⚙️ <b>ToolSearch</b> — ToolSearch: select:Monitor</summary>


</details>

Mathlib is still downloading. I'll commit what's done in the meantime.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git status --short && git commit -q -m "Set up repository: Lean 4/Mathlib project, sources, tools

- lean/: Lake project pinned to Mathlib; Ramsey number definitions and
  statements of Theorems 1.1 and 1.2 (proofs are sorry for now)
- sources/: the paper (v2), v1 (for Appendix D), Gupta-Ndiaye-Norin-Wei,
  paper summary with dependency map
- tools/: setup/build/update scripts, paper text extraction, progress report

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git log --oneline
```

**Output**

```
A  .gitignore
A  README.md
A  lean/ExponentialRamsey.lean
A  lean/ExponentialRamsey/Basic.lean
A  lean/ExponentialRamsey/MainResults.lean
A  lean/lake-manifest.json
A  lean/lakefile.toml
A  lean/lean-toolchain
A  sources/CGMS-2303.09521v2.pdf
A  sources/README.md
A  sources/arXiv-2303.09521v1.pdf
A  sources/arXiv-2407.19026.pdf
A  sources/paper_summary.md
A  tools/build.sh
A  tools/extract_paper_text.sh
A  tools/fetch_references.sh
A  tools/progress.py
A  tools/setup_lean.sh
A  tools/update_mathlib.sh
718b321 Set up repository: Lean 4/Mathlib project, sources, tools
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
until [ -s /tmp/claude-0/s/256485473242/scratchpad/lake.log ] && ! pgrep -f "cache get" >/dev/null && ! pgrep -f "lake update" >/dev/null; do sleep 10; done; cat /tmp/claude-0/s/256485473242/scratchpad/lake.log
```

**Output**

```
Command running in background with ID: bqk1p9q8u. Output is being written to: /tmp/claude-0/-home-user-Final-Project/3aa0b9ee-a918-5bef-a37c-c0170f258077/tasks/bqk1p9q8u.output. You will be notified when it completes. To check interim output, use Read on that file path.
```

</details>

I'm waiting for the Mathlib download to finish; I'll build and check the Lean files when it does.

## 🧑 You  <sub>2026-12-09 20:13 UTC</sub>

Walk me through what you've done so far.

## 🤖 Claude  <sub>2026-12-09 20:13 UTC</sub>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cat /tmp/claude-0/s/256485473242/scratchpad/lake.log; du -sh /home/user/Final_Project/lean/.lake 2>/dev/null; pgrep -fa "lake|cache" | grep -v pgrep | cut -c1-120 | head
```

**Output**

```
478M	/home/user/Final_Project/lean/.lake
62 [kworker/R-xfs_mru_cache]
707 /bin/bash -c source /root/.claude/shell-snapshots/snapshot-bash-1796846914790-r56qpn.sh 2>/dev/null || true && \buil
708 /bin/bash -c source /root/.claude/shell-snapshots/snapshot-bash-1796846914790-r56qpn.sh 2>/dev/null || true && \buil
709 /root/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lake update
2811 /home/user/Final_Project/lean/.lake/packages/mathlib/.lake/build/bin/cache get
2994 curl --request GET --parallel --silent --show-error --location --proto-redir =https --max-redirs 5 --connect-timeou
```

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

## 🧑 You  <sub>2026-12-09 20:18 UTC</sub>

Are you still running tasks in the background? Can I shut off my computer?

## 🤖 Claude  <sub>2026-12-09 20:18 UTC</sub>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git push -u origin claude/sleepy-dijkstra-d8uukf 2>&1 | tail -2; pgrep -f "cache get" >/dev/null && echo "cache still downloading"
```

**Output**

```
* [new branch]      claude/sleepy-dijkstra-d8uukf -> claude/sleepy-dijkstra-d8uukf
branch 'claude/sleepy-dijkstra-d8uukf' set up to track 'origin/claude/sleepy-dijkstra-d8uukf'.
cache still downloading
```

</details>

<details><summary>⚙️ <b>WrapUp</b> — WrapUp: </summary>


**Output**

```
Recorded. Write your closing message now, as the last thing you say this turn.
```

</details>

Yes, you can shut off your computer. Nothing is running on it: this session runs in a cloud container, and the only background task is the Mathlib download, which runs in that container.

So nothing gets lost, I just pushed everything to GitHub on the branch `claude/sleepy-dijkstra-d8uukf`. That includes the summary, the three folders, the scripts and the Lean files.

- **If the container stays up:** the download will finish, and I'll build and check the Lean files when you next send a message.
- **If the cloud reclaims the container while it's idle:** you lose only the downloaded files. Running `tools/setup_lean.sh` in a new session downloads them again (it takes a few minutes).

The Lean files haven't been compiled yet, so checking that they build is the first thing to do next time.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && du -sh .lake ~/.cache/mathlib 2>/dev/null; ls ~/.cache/mathlib | wc -l; cat /tmp/claude-0/s/256485473242/scratchpad/lake.log; pgrep -fa "cache get|curl" | cut -c1-100
```

**Output**

```
478M	.lake
1.2M	/root/.cache/mathlib
1
```

</details>

The Mathlib download ran out its one-hour time limit and downloaded nothing, so something is blocking it. Running it in the foreground to see the error:

<details><summary>⚙️ <b>Bash</b> — Ran a command ❌</summary>

```bash
export PATH=$HOME/.elan/bin:$PATH && timeout 120 lake exe cache get 2>&1 | tail -15
```

**Output**

```
Exit code 143
Terminated

[agent-proxy] While this command ran, 423 connections through the agent proxy failed:
- cache.mathlib.org:443 — connect_rejected, HTTP 403 (the egress proxy refused the connection; a refusal most often means that the host is not allowed for this session, but HTTP 408, 429 or 5xx means that the proxy was busy or failed) ×20
(oldest 403 not shown)
Use the Read tool on /root/.ccr/README.md for per-tool fixes.
```

</details>

The Mathlib build cache is served from `cache.mathlib.org`, a host I didn't anticipate, and the network policy blocks it. Adding it to this project's environment:

<details><summary>⚙️ <b>mcp__claude-code-remote__get_environment</b> — get environment</summary>

```json
{}
```

**Output**

```
{"environment_id":"env_01F9KP8gJzX6HKoRku7Gvc3C","name":"final_project (Lean + Mathlib)","description":"Created by Claude: Lean formalization project: needs the Lean toolchain, Mathlib from GitHub, its build cache, and arXiv.","scope":"personal","applies_to":"my personal environment: all of my future sessions that use it, not only this one","network":{"type":"limited","allow_mcp_servers":true,"all …
```

</details>

<details><summary>⚙️ <b>mcp__claude-code-remote__update_environment</b> — update environment</summary>

```json
{
 "environment_name": "final_project (Lean + Mathlib)",
 "applies_to": "my personal environment: all of my future sessions that use it, not only this one",
 "reason": "Allow cache.mathlib.org, which serves Mathlib's prebuilt files.",
 "add_allowed_hosts": [
  "cache.mathlib.org"
 ]
}
```

**Output**

```
{"environment_id":"env_01F9KP8gJzX6HKoRku7Gvc3C","name":"final_project (Lean + Mathlib)","scope":"personal","updated":true,"added_allowed_hosts":["cache.mathlib.org"],"network_before":{"type":"limited","allow_mcp_servers":true,"allow_package_managers":true,"allowed_hosts":["release.lean-lang.org","reservoir.lean-lang.org","github.com","codeload.github.com","objects.githubusercontent.com","release- …
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && export PATH=$HOME/.elan/bin:$PATH && ls .lake/packages 2>/dev/null | head -3; timeout 1500 lake exe cache get 2>&1 | tail -6
```

**Output**

```
Cli
LeanSearchClient
Qq
Using cache from origin: (some leanprover-community/mathlib4)
Attempting to download 9189 file(s) from leanprover-community/mathlib4 cache at https://cache.mathlib.org/mathlib4-master
Downloaded: 1 file(s) [attempted 1/9189 = 0%, 31 KB/s][KDownloaded: 36 file(s) [attempted 36/9189 = 0%, 19 KB/s][KDownloaded: 106 file(s) [attempted 106/9189 = 1%, 758 KB/s][KDownloaded: 171 file(s) [attempted 171/9189 = 1%, 133 KB/s][KDownloaded: 248 file(s) [attempted 248/9189 = 2%, 632 KB/s][KDownloaded: 311 file(s) [attempted 311/9189 = 3%, 422 KB/s][KDownloaded: 354 file(s) [atte …
Still decompressing downloaded files...
Decompressed 9189 file(s)
Already decompressed 9189 file(s)
```

</details>

Mathlib downloaded. Now building the project:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH=$HOME/.elan/bin:$PATH && timeout 1200 lake build 2>&1 | tail -25
```

**Output**

```
⚠ [18404/18409] Ran ExponentialRamsey.Basic:irArts
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
⚠ [18405/18409] Built ExponentialRamsey.MainResults (1.0s)
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/MainResults.lean:12:8: declaration uses `sorry`
warning: ExponentialRamsey/MainResults.lean:18:8: declaration uses `sorry`
⚠ [18406/18409] Ran ExponentialRamsey.MainResults:irArts
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
⚠ [18407/18409] Built ExponentialRamsey (1.9s)
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
⚠ [18408/18409] Ran ExponentialRamsey:irArts
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
Build completed successfully (18409 jobs).
```

</details>

## 🧑 You  <sub>2026-12-09 21:40 UTC</sub>

*(sent while Claude was working)*

Alright, is everything set up now?

## 🤖 Claude  <sub>2026-12-09 21:40 UTC</sub>

Yes, almost: the project builds successfully. Running the last checks, then committing.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && python3 tools/progress.py; cd lean && export PATH=$HOME/.elan/bin:$PATH && lake build 2>&1 | grep -E "error|sorry" | sort -u
```

**Output**

```
lean/ExponentialRamsey/Basic.lean: 1 sorry
lean/ExponentialRamsey/MainResults.lean: 2 sorry

Total sorry: 3

[ ] Erdős–Szekeres bound (1)               ramseyProp_choose  (lean/ExponentialRamsey/Basic.lean)
[x] Erdős–Szekeres bound (1), number form  ramsey_le_choose  (lean/ExponentialRamsey/Basic.lean)
[ ] Theorem 1.1                            diagonal_ramsey  (lean/ExponentialRamsey/MainResults.lean)
[ ] Theorem 1.2                            off_diagonal_ramsey  (lean/ExponentialRamsey/MainResults.lean)

1/4 tagged results sorry-free
warning: ExponentialRamsey/Basic.lean:32:8: declaration uses `sorry`
warning: ExponentialRamsey/MainResults.lean:12:8: declaration uses `sorry`
warning: ExponentialRamsey/MainResults.lean:18:8: declaration uses `sorry`
```

</details>

Expected result: three `sorry` placeholders and no errors. Updating the README's list of required hosts, then committing and pushing:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && sed -i 's/and the Mathlib cache hosts./and `cache.mathlib.org` (Mathlib build cache)./' README.md && sed -i 's/^- `lean\/ExponentialRamsey\/Basic.lean`/- Builds cleanly against the pinned Mathlib (3 `sorry`s, no errors).\n- `lean\/ExponentialRamsey\/Basic.lean`/' README.md && git add -A && git commit -q -m "Verify Lean build; document Mathlib cache host

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf 2>&1 | tail -1; git log --oneline | head -2; sed -n '/Network/,$p' README.md
```

**Output**

```
58844e7 Verify Lean build; document Mathlib cache host
718b321 Set up repository: Lean 4/Mathlib project, sources, tools
Network hosts this needs: `releases.lean-lang.org`, `github.com`, `raw.githubusercontent.com`
and `cache.mathlib.org` (Mathlib build cache).

## Status

- Builds cleanly against the pinned Mathlib (3 `sorry`s, no errors).
- `lean/ExponentialRamsey/Basic.lean`: Ramsey numbers `R(k, ℓ)` for 2-colourings of `K_n`. The
  Erdős–Szekeres bound is stated but not proved yet (`sorry`).
- `lean/ExponentialRamsey/MainResults.lean`: Theorems 1.1 and 1.2 are stated but not proved yet (`sorry`).
```

</details>

One more step: I'll save a setup script to the project's environment, so future sessions start with Lean and Mathlib already installed. First, testing it from the directory where it will run:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user && cat > /tmp/claude-0/s/256485473242/scratchpad/setup.sh <<'EOF'
#!/bin/bash
set -e
if [ ! -x "$HOME/.elan/bin/elan" ]; then
  curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | bash -s -- -y --default-toolchain none
fi
export PATH="$HOME/.elan/bin:$PATH"
if [ -d Final_Project/lean ]; then
  cd Final_Project/lean
  elan toolchain install "$(cat lean-toolchain)"
  elan default "$(cat lean-toolchain)"
  lake exe cache get
fi
EOF
bash /tmp/claude-0/s/256485473242/scratchpad/setup.sh 2>&1 | tail -3; echo exit=$?
```

**Output**

```
Using cache from origin: (some leanprover-community/mathlib4)
No files to download
Already decompressed 9189 file(s)
exit=0
Shell cwd was reset to /home/user/Final_Project
```

</details>

<details><summary>⚙️ <b>mcp__claude-code-remote__update_environment</b> — update environment</summary>

```json
{
 "environment_name": "final_project (Lean + Mathlib)",
 "applies_to": "my personal environment: all of my future sessions that use it, not only this one",
 "reason": "Pre-install the Lean toolchain and Mathlib cache so new sessions can build right away.",
 "script_change": "adds a setup script",
 "setup_script": "#!/bin/bash\nset -e\nif [ ! -x \"$HOME/.elan/bin/elan\" ]; then\n  curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | bash -s -- -y --default-toolchain none\nfi\nexport PATH=\"$HOME/.elan/bin:$PATH\"\nif [ -d Final_Project/lean ]; then\n  cd Final_Project/lean\n  elan toolchain install \"$(cat lean-toolchain)\"\n  elan default \"$(cat lean-toolchai …
}
```

**Output**

```
{"environment_id":"env_01F9KP8gJzX6HKoRku7Gvc3C","name":"final_project (Lean + Mathlib)","scope":"personal","updated":true,"setup_script_replaced":true,"note":"Saved to the environment. The setup script runs the next time a container is built fresh, not on a normal resume; to use the change now, run its commands in this session, from the directory the script starts in, and tell the user it is unpr …
```

</details>

## 🧑 You  <sub>2026-12-09 21:41 UTC</sub>

*(sent while Claude was working)*

can I give you permission to update environments at will?

## 🤖 Claude  <sub>2026-12-09 21:41 UTC</sub>

<details><summary>⚙️ <b>WrapUp</b> — WrapUp: </summary>


**Output**

```
Recorded. Write your closing message now, as the last thing you say this turn.
```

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

## 🧑 You  <sub>2026-12-09 21:43 UTC</sub>

Alright. Where can I find the lean file? I'd like to edit it/see changes

## 🤖 Claude  <sub>2026-12-09 21:43 UTC</sub>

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

## 🧑 You  <sub>2026-12-09 21:44 UTC</sub>

Give instructions to open the folder & push changes in vs code. I already have github installed on there

## 🤖 Claude  <sub>2026-12-09 21:44 UTC</sub>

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

## 🧑 You  <sub>2026-12-10 21:00 UTC</sub>

Lets pick up where we left off. Summarize whats been done so far

## 🤖 Claude  <sub>2026-12-10 21:00 UTC</sub>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git fetch -q origin claude/sleepy-dijkstra-d8uukf && git status -sb | head -3 && git log --oneline HEAD..FETCH_HEAD; git log --oneline -3; ls ~/.elan/bin/lake lean/.lake/packages 2>&1 | head -3
```

**Output**

```
## claude/sleepy-dijkstra-d8uukf...origin/claude/sleepy-dijkstra-d8uukf
58844e7 Verify Lean build; document Mathlib cache host
718b321 Set up repository: Lean 4/Mathlib project, sources, tools
/root/.elan/bin/lake

lean/.lake/packages:
```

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

## 🧑 You  <sub>2026-12-10 21:09 UTC</sub>

I'd like you to organize your work in the following way: first, present all relevant definitions and state the theorem clearly. Then, prove the theorem. The proof can be as long as you want. Do you understand?

## 🤖 Claude  <sub>2026-12-10 21:09 UTC</sub>

<details><summary>⚙️ <b>mcp__memory__memory_write</b> — memory write</summary>

```json
{
 "path": "/repos/2f103bcc28984d2189ad8c32dcae8d64/feedback_definitions_then_proof.md",
 "if_version": "new",
 "content": "---\nname: feedback-definitions-then-proof\ndescription: User wants formalization work organized as: definitions and a clear theorem statement first, then the proof (any length)\ntype: feedback\nscope: person\n---\n\nOrganize formalization work in two phases: first present all relevant definitions and state the theorem clearly; only then prove it. The proof may be as long as needed.\n …
}
```

**Output**

```
Not yet saved: memory checks this save while the turn goes on, and until that check has passed memory_list and memory_read may not show the note. If the note is not saved in the end, memory is meant to say so at the start of a later turn; it does not always. Once the check has ended (it may outlast this turn), memory_list, read to its last page, shows whether a note stands at this path. (This is s …
```

</details>

<details><summary>⚙️ <b>WrapUp</b> — WrapUp: </summary>


**Output**

```
Recorded. Write your closing message now, as the last thing you say this turn, and end it with your question in one short sentence: a client without the box still sees it.
```

</details>

Yes, I understand. For each theorem we tackle, the work comes in two phases:

1. **Definitions and statement.** I'll present every definition the theorem depends on, in Lean and in plain mathematics, and state the theorem precisely. You can check that the Lean statement really says what the paper says before any proof work starts. This matters because a proof of a wrongly stated theorem is worthless.
2. **Proof.** Only then do I write the proof, at whatever length and with whatever supporting lemmas it needs, until no `sorry` is left.

I'll stop after phase 1 so you can review the statement before I start proving. I've saved this to memory so later sessions follow it too.

There are two reasonable places to start:
- **The Erdős–Szekeres bound** R(k, ℓ) ≤ C(k+ℓ, ℓ). It's short and self-contained, it's a good first full cycle, and the main theorem depends on it.
- **Theorem 1.1 directly.** Phase 1 means setting up the Book Algorithm's definitions and the full statement. Phase 2 is the ~17,000-line effort that Mehta's Lean 3 formalization took, which we'd build up from many smaller lemmas.

Which theorem should we start with?

## 🧑 You  <sub>2026-12-10 21:11 UTC</sub>

No need to stop after phase 1, just follow my suggestions. I'd like you to prove Theorem 1.1 and Theorem 1.2 as similarly to the paper as possible. Come back to me after you've proven both fully.

## 🤖 Claude  <sub>2026-12-10 21:11 UTC</sub>

This is a big undertaking, so here is what to expect up front. Theorem 1.1 alone took Bhavik Mehta about 17,500 lines of Lean 3. Theorem 1.2 has, as far as I know, never been formalized in Lean. I'll follow the paper's structure section by section, build bottom-up, commit and push as each piece compiles, and report back when both are done or if something blocks me.

Restoring Mathlib first:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && export PATH=$HOME/.elan/bin:$PATH && timeout 1500 lake exe cache get 2>&1 | tail -2 && timeout 1200 lake build 2>&1 | tail -2
```

**Output**

```
No files to download
Already decompressed 9189 file(s)
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
Build completed successfully (18409 jobs).
```

</details>

Mathlib is ready and the build passes. Updating my memory note with your clarification (no pause after the statement phase):

<details><summary>⚙️ <b>mcp__memory__memory_read</b> — memory read</summary>

```json
{
 "path": "/repos/2f103bcc28984d2189ad8c32dcae8d64/feedback_definitions_then_proof.md"
}
```

**Output**

```
[updated: 2026-12-10T21:09:38.946875+00:00] [size: 983 of 32768 bytes — 31785 free] [version: 92d1e9b00333]
---
name: feedback-definitions-then-proof
description: "User wants formalization work organized as: definitions and a clear theorem statement first, then the proof (any length)"
type: feedback
scope: person
repo_key: "2f103bcc28984d2189ad8c32dcae8d64"
saved_on: "2026-12-10"
source_session: "e4271431-18c8-4f23-9b8a-1ea7935f54a2"
provenance: learned
server_last_writer: "repo_class=installed_private"
---

Organize formalization work in two phases: first present all relevant definitions and state the theorem clearly; only then prove it. The proof may be as long as needed.

**Why:** The user asked for this structure explicitly (2026-12-10) for their Lean class project formalizing the CGMS diagonal Ramsey paper ([[project-cgms-lean-formalization]]).

**How to apply:** For each result, write and present the definitions and the statement first (in Lean, explained in plain math), then write the proof. Don't mix proof work into the statement phase or shorten proofs for brevity.
```

</details>

<details><summary>⚙️ <b>mcp__memory__memory_str_replace</b> — memory str replace</summary>

```json
{
 "path": "/repos/2f103bcc28984d2189ad8c32dcae8d64/feedback_definitions_then_proof.md",
 "if_version": "92d1e9b00333",
 "old_str": "Don't mix proof work into the statement phase or shorten proofs for brevity.",
 "new_str": "Don't mix proof work into the statement phase or shorten proofs for brevity. Do NOT pause for review after the statement phase: the user said to just follow this order and keep going. Follow the paper's proofs as closely as possible."
}
```

**Output**

```
Not yet saved: memory is still checking this change. Until the check passes, the note stays as it was and memory_read shows the old text and the old version token. If the change is not saved in the end, memory is meant to say so at the start of a later turn, but that word does not always come. Once the check has ended (it may outlast this turn), memory_read shows whether the change is in the note. …
```

</details>

Now planning the architecture. Mehta's Lean 3 code is the best existing guide to encoding the Book Algorithm, so I'll study its core definitions first.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && (ls sources/external/exponential-ramsey >/dev/null 2>&1 || tools/fetch_references.sh) && cd sources/external/exponential-ramsey/src && grep -nE "^(noncomputable )?(def|structure|lemma|theorem|inductive|class) " basic.lean | head -120
```

**Output**

```
22:lemma cast_card_sdiff {α R : Type*} [add_group_with_one R] [decidable_eq α] {s t : finset α}
28:def col_density [decidable_eq V] [decidable_eq K] (χ : top_edge_labelling V K) (k : K)
32:lemma col_density_comm [decidable_eq V] [decidable_eq K] (χ : top_edge_labelling V K) (k : K)
37:lemma col_density_nonneg [decidable_eq V] [decidable_eq K] {χ : top_edge_labelling V K} {k : K}
42:lemma col_density_le_one [decidable_eq V] [decidable_eq K] {χ : top_edge_labelling V K} {k : K}
50:lemma col_density_empty_left [decidable_eq V] [decidable_eq K] {χ : top_edge_labelling V K} {k : K}
54:lemma col_density_empty_right [decidable_eq V] [decidable_eq K] {χ : top_edge_labelling V K} {k : K}
62:def col_neighbors [fintype V] [decidable_eq V] [decidable_eq K] (χ : top_edge_labelling V K)
77:lemma mem_col_neighbors [decidable_eq K] {χ : top_edge_labelling V K} {x y : V} {k : K} :
81:lemma mem_col_neighbors' [decidable_eq K] {χ : top_edge_labelling V K} {x y : V} {k : K} :
85:lemma mem_col_neighbors_comm [decidable_eq K] {χ : top_edge_labelling V K} {x y : V} {k : K} :
89:lemma not_mem_col_neighbors [decidable_eq K] {χ : top_edge_labelling V K} {x : V} {k : K} :
94:lemma interedges_card_eq_sum {V : Type*} [decidable_eq V] [fintype V] {G : simple_graph V}
114:lemma col_density_eq_sum {K : Type*} [fintype V] [decidable_eq K] {χ : top_edge_labelling V K}
131:noncomputable def pair_weight (χ : top_edge_labelling V (fin 2)) (X Y : finset V) (x y : V) : ℝ :=
140:noncomputable def weight (χ : top_edge_labelling V (fin 2)) (X Y : finset V) (x : V) : ℝ :=
146:noncomputable def q_function (k : ℕ) (p₀ : ℝ) (h : ℕ) : ℝ :=
149:lemma q_function_zero {k : ℕ} {p₀ : ℝ} : q_function k p₀ 0 = p₀ :=
152:lemma q_function_one {k : ℕ} {p₀ : ℝ} : q_function k p₀ 1 = p₀ + k ^ (- 1 / 4 : ℝ) / k :=
155:lemma q_increasing {k h₁ h₂ : ℕ} {p₀ : ℝ} (h : h₁ ≤ h₂) :
164:lemma q_function_weak_lower {k : ℕ} {p₀ : ℝ} {h : ℕ} :
176:lemma q_function_above (p₀ c : ℝ) {k : ℕ} (hk : k ≠ 0) :
188:noncomputable def height (k : ℕ) (p₀ p : ℝ) : ℕ :=
191:lemma one_le_height {k : ℕ} {p₀ p : ℝ} : 1 ≤ height k p₀ p :=
201:noncomputable def α_function (k : ℕ) (h : ℕ) : ℝ :=
204:lemma α_function_eq_q_diff {k : ℕ} {p₀ : ℝ} {h : ℕ} :
219:structure book_config (χ : top_edge_labelling V (fin 2)) :=
235:def p (C : book_config χ) : ℝ := red_density χ C.X C.Y
242:def start (X : finset V) : book_config χ :=
252:def red_step_basic (C : book_config χ) (x : V) (hx : x ∈ C.X) : book_config χ :=
292:lemma red_step_basic_X {C : book_config χ} {x : V} (hx : x ∈ C.X) :
295:lemma red_step_basic_Y {C : book_config χ} {x : V} (hx : x ∈ C.X) :
298:lemma red_step_basic_A {C : book_config χ} {x : V} (hx : x ∈ C.X) :
301:lemma red_step_basic_B {C : book_config χ} {x : V} (hx : x ∈ C.X) :
309:def big_blue_step_basic (C : book_config χ) (S T : finset V) (hS : S ⊆ C.X) (hT : T ⊆ C.X)
335:def density_boost_step_basic (C : book_config χ) (x : V) (hx : x ∈ C.X) : book_config χ :=
371:lemma density_boost_step_basic_X {C : book_config χ} {x : V} (hx : x ∈ C.X) :
374:lemma density_boost_step_basic_Y {C : book_config χ} {x : V} (hx : x ∈ C.X) :
377:lemma density_boost_step_basic_A {C : book_config χ} {x : V} (hx : x ∈ C.X) :
380:lemma density_boost_step_basic_B {C : book_config χ} {x : V} (hx : x ∈ C.X) :
… (80 more lines)
```

</details>

Mehta's encoding is a sensible base. Before deciding whether to reuse his definitions, I'll check what Mathlib 4 already provides (Ramsey numbers, edge labellings, binary entropy and similar).

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean/.lake/packages/mathlib && grep -rlE "EdgeLabelling|ramseyNumber|RamseyNumber" Mathlib | head; grep -rln "binEntropy" Mathlib | head -3; ls Mathlib/Combinatorics/SimpleGraph | head -80
```

**Output**

```
Mathlib/Analysis/SpecialFunctions/BinaryEntropy.lean
Acyclic.lean
AdjMatrix.lean
Basic.lean
Bipartite.lean
Cayley.lean
Circulant.lean
Clique.lean
Coloring
CompleteMultipartite.lean
Connectivity
Copy.lean
CycleGraph.lean
Dart.lean
DegreeSum.lean
DeleteEdges.lean
Density.lean
Diam.lean
Ends
Extremal
Finite.lean
Finsubgraph.lean
FiveWheelLike.lean
Girth.lean
Hall.lean
Hamiltonian
Hamiltonian.lean
Hasse.lean
IncMatrix.lean
Init.lean
LapMatrix.lean
LineGraph.lean
Maps.lean
Matching.lean
Metric.lean
Operations.lean
Partition.lean
Paths.lean
Prod.lean
Regularity
… (11 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/sources/external/exponential-ramsey/src && find prereq -name "*.lean" | xargs wc -l | sort -n; wc -l *.lean | sort -n
```

**Output**

```
17 prereq/mathlib/data/nat/choose/central.lean
    19 prereq/mathlib/algebra/big_operators/ring.lean
    24 prereq/mathlib/analysis/special_functions/log/base.lean
    25 prereq/mathlib/data/nat/choose/sum.lean
    25 prereq/mathlib/data/nat/factorial/basic.lean
    25 prereq/ramsey_prereq.lean
    28 prereq/mathlib/combinatorics/simple_graph/clique.lean
    30 prereq/mathlib/algebra/order/monoid/lemmas.lean
    30 prereq/mathlib/data/nat/choose/basic.lean
    32 prereq/mathlib/analysis/calculus/mean_value.lean
    33 prereq/mathlib/analysis/calculus/iterated_deriv.lean
    36 prereq/mathlib/combinatorics/simple_graph/degree_sum.lean
    56 prereq/mathlib/number_theory/legendre_symbol/quadratic_char/basic.lean
    59 prereq/mathlib/data/fin/vec_notation.lean
    62 prereq/mathlib/information_theory/binary_entropy.lean
   152 prereq/mathlib/combinatorics/simple_graph/basic.lean
   236 prereq/mathlib/analysis/special_functions/explicit_stirling.lean
   238 prereq/mathlib/analysis/calculus/taylor.lean
   311 prereq/constructive.lean
   402 prereq/ramsey_small.lean
   691 prereq/graph_probability.lean
  1109 prereq/ramsey.lean
  3640 total
    84 main_results.lean
    95 log2_estimates.lean
   245 section12.lean
   367 log_small.lean
   844 section10.lean
   968 section8.lean
  1079 section4.lean
  1108 necessary_log_estimates.lean
  1186 section6.lean
  1195 basic.lean
  1199 section11.lean
  1403 section5.lean
  1908 section7.lean
  2189 section9.lean
 13870 total
```

</details>

I'll track the work as tasks, since it spans many paper sections.

<details><summary>⚙️ <b>ToolSearch</b> — ToolSearch: select:TaskCreate,TaskUpdate,TaskList</summary>


</details>

<details><summary>⚙️ <b>TaskCreate</b> — TaskCreate: Ramsey numbers, colourings as graphs, book algorithm defs (Section 3), statements of Thm 1.1/1.2 and all intermediate re</summary>


**Output**

```
Task #1 created successfully: Phase 1: definitions and statements
```

</details>

<details><summary>⚙️ <b>TaskCreate</b> — TaskCreate: Transfer lemmas, monotonicity, symmetry, Erdős–Szekeres bound (1), Lemma 5.6 lower bound via random colouring.</summary>


**Output**

```
Task #2 created successfully: Ramsey basics + Erdős–Szekeres
```

</details>

<details><summary>⚙️ <b>TaskCreate</b> — TaskCreate: Big blue steps, density boost, |Y| bound, |X| bound, Zigzag lemma.</summary>


**Output**

```
Task #3 created successfully: Book Algorithm analysis (Sections 4-8)
```

</details>

<details><summary>⚙️ <b>TaskCreate</b> — TaskCreate: Off-diagonal Thm 9.1, 10.1; Thm 11.1; numeric Lemma 12.3; conclude Thm 1.1.</summary>


**Output**

```
Task #4 created successfully: Theorem 1.1 (Sections 9-12, Appendix A)
```

</details>

<details><summary>⚙️ <b>TaskCreate</b> — TaskCreate: Thm 13.1/13.2/13.9, Lemma 14.2/14.3, Thm 14.1 and Thm 1.2.</summary>


**Output**

```
Task #5 created successfully: Theorem 1.2 (Sections 13-14, Appendices B-C)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean/.lake/packages/mathlib && grep -nE "theorem (IsNClique\.insert|isNClique_insert|IsNClique\.map|isNClique_empty|IsNClique\.mono|isNClique_zero|IsNClique\.card_eq|cliqueFree_iff|not_cliqueFree_iff|IsClique\.map|isClique_map|IsNClique\.comap)|theorem (comap_compl|compl_comap)" -r Mathlib/Combinatorics/SimpleGraph/ | head -30
```

**Output**

```
Mathlib/Combinatorics/SimpleGraph/Clique.lean:122:protected theorem IsClique.map (h : G.IsClique s) {f : α ↪ β} : (G.map f).IsClique (f '' s) := by
Mathlib/Combinatorics/SimpleGraph/Clique.lean:140:theorem isClique_map_iff_of_nontrivial {f : α ↪ β} {t : Set β} (ht : t.Nontrivial) :
Mathlib/Combinatorics/SimpleGraph/Clique.lean:153:theorem isClique_map_iff {f : α ↪ β} {t : Set β} :
Mathlib/Combinatorics/SimpleGraph/Clique.lean:159:@[simp] theorem isClique_map_image_iff {f : α ↪ β} :
Mathlib/Combinatorics/SimpleGraph/Clique.lean:172:theorem isClique_map_finset_iff_of_nontrivial (ht : t.Nontrivial) :
Mathlib/Combinatorics/SimpleGraph/Clique.lean:183:theorem isClique_map_finset_iff :
Mathlib/Combinatorics/SimpleGraph/Clique.lean:259:theorem IsNClique.mono (h : G ≤ H) : G.IsNClique n s → H.IsNClique n s := by
Mathlib/Combinatorics/SimpleGraph/Clique.lean:263:protected theorem IsNClique.map (h : G.IsNClique n s) {f : α ↪ β} :
Mathlib/Combinatorics/SimpleGraph/Clique.lean:285:theorem isNClique_zero : G.IsNClique 0 s ↔ s = ∅ := by
Mathlib/Combinatorics/SimpleGraph/Clique.lean:296:protected theorem IsNClique.insert (hs : G.IsNClique n s) (h : ∀ b ∈ s, G.Adj a b) :
Mathlib/Combinatorics/SimpleGraph/Clique.lean:395:theorem not_cliqueFree_iff_top_isContained (n : ℕ) : ¬G.CliqueFree n ↔ completeGraph (Fin n) ⊑ G :=
Mathlib/Combinatorics/SimpleGraph/Clique.lean:398:theorem cliqueFree_iff_free_top_fin : G.CliqueFree n ↔ (completeGraph (Fin n)).Free G :=
Mathlib/Combinatorics/SimpleGraph/Clique.lean:403:theorem cliqueFree_iff_isEmpty_copy_top_fin {n : ℕ} :
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 255,300p Mathlib/Combinatorics/SimpleGraph/Clique.lean; grep -n "def CliqueFree\|isNClique_iff\b\|theorem isNClique_iff" Mathlib/Combinatorics/SimpleGraph/Clique.lean | head
```

**Output**

```
@[simp]
lemma isNClique_singleton : G.IsNClique n {a} ↔ n = 1 := by simp [isNClique_iff, eq_comm]

theorem IsNClique.mono (h : G ≤ H) : G.IsNClique n s → H.IsNClique n s := by
  simp_rw [isNClique_iff]
  exact And.imp_left (IsClique.mono h)

protected theorem IsNClique.map (h : G.IsNClique n s) {f : α ↪ β} :
    (G.map f).IsNClique n (s.map f) :=
  ⟨by rw [coe_map]; exact h.isClique.map, (card_map _).trans h.card_eq⟩

theorem isNClique_map_iff (hn : 1 < n) {t : Finset β} {f : α ↪ β} :
    (G.map f).IsNClique n t ↔ ∃ s : Finset α, G.IsNClique n s ∧ s.map f = t := by
  rw [isNClique_iff, isClique_map_finset_iff, or_and_right,
    or_iff_right (by rintro ⟨h', rfl⟩; exact h'.not_gt hn)]
  constructor
  · rintro ⟨⟨s, hs, rfl⟩, rfl⟩
    simp [isNClique_iff, hs]
  rintro ⟨s, hs, rfl⟩
  simp [hs.card_eq, hs.isClique]

@[simp]
theorem isNClique_bot_iff : (⊥ : SimpleGraph α).IsNClique n s ↔ n ≤ 1 ∧ #s = n := by
  rw [isNClique_iff, isClique_bot_iff]
  refine and_congr_left ?_
  rintro rfl
  exact card_le_one.symm

@[simp]
theorem isNClique_zero : G.IsNClique 0 s ↔ s = ∅ := by
  simp only [isNClique_iff, Finset.card_eq_zero, and_iff_right_iff_imp]; rintro rfl; simp

@[simp]
theorem isNClique_one : G.IsNClique 1 s ↔ ∃ a, s = {a} := by
  simp only [isNClique_iff, card_eq_one, and_iff_right_iff_imp]; rintro ⟨a, rfl⟩; simp

section DecidableEq

variable [DecidableEq α]

… (15 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -rnE "theorem (comap_compl|compl_comap|map_comap_le|comap_map_eq|IsClique\.comap|isClique_comap)|lemma (comap_compl|compl_comap)" Mathlib/Combinatorics/SimpleGraph/ | head; grep -rn "theorem exists_subset_card_eq\|theorem exists_smaller_set" Mathlib/Data/Finset/ | head -3
```

**Output**

```
Mathlib/Combinatorics/SimpleGraph/Maps.lean:173:theorem comap_map_eq (f : V ↪ W) (G : SimpleGraph V) : (G.map f).comap f = G := by
Mathlib/Combinatorics/SimpleGraph/Maps.lean:212:theorem map_comap_le (f : V → W) (G : SimpleGraph W) : (G.comap f).map f ≤ G :=
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -rnE "(theorem|lemma) exists_(subset_card_eq|smaller_set)" Mathlib/ | head -5; grep -rn "theorem succ_sub_one\|theorem choose_succ_succ'" Mathlib/Data/Nat/Choose/Basic.lean | head
```

**Output**

```
Mathlib/Data/Finset/Card.lean:679:lemma exists_subset_card_eq (hns : n ≤ #s) : ∃ t ⊆ s, #t = n := by
Mathlib/Data/Fintype/EquivFin.lean:553:theorem exists_subset_card_eq (α : Type*) [Infinite α] (n : ℕ) : ∃ s : Finset α, #s = n :=
Mathlib/Data/Set/Card.lean:1278:lemma exists_subset_card_eq {n : ℕ} (hns : n ≤ s.ncard) : ∃ t ⊆ s, t.ncard = n := by
67:theorem choose_succ_succ' (n k : ℕ) : choose (n + 1) (k + 1) = choose n k + choose n (k + 1) :=
```

</details>

Writing the Ramsey foundations: cliques inside a vertex set, transfer between vertex types, monotonicity, symmetry, and the Erdős–Szekeres bound.

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Basic.lean</summary>

```lean
/-
# Ramsey numbers: definitions and basic facts

A red/blue colouring of the edges of the complete graph on a vertex type `V` is encoded as a
simple graph `G` on `V`: the **red** edges are the edges of `G`, the **blue** edges are the edges
of the complement `Gᶜ`. A red `K_k` is a `k`-clique of `G`, a blue `K_ℓ` is an `ℓ`-clique of `Gᶜ`.

Main contents:
* `HasClique G k X`: the vertex set `X` contains a `k`-clique of `G`.
* `RamseyProp n k ℓ`, `ramsey k ℓ` (= `R(k, ℓ)`), `diagRamsey k` (= `R(k)`).
* `ramseyProp_choose`: the Erdős–Szekeres bound, equation (1) of the paper.
* Transfer lemmas: a set of at least `R(k, ℓ)` vertices in any colouring contains a red `K_k`
  or a blue `K_ℓ` (`hasClique_of_ramsey_le`).
-/
import Mathlib

namespace ExponentialRamsey

open SimpleGraph Finset

section HasClique

variable {V : Type*} [DecidableEq V]

/-- `HasClique G k X`: the set `X` contains a `k`-clique of `G`. -/
def HasClique (G : SimpleGraph V) (k : ℕ) (X : Finset V) : Prop :=
  ∃ s ⊆ X, G.IsNClique k s

variable {G H : SimpleGraph V} {k : ℕ} {X Y : Finset V}

theorem HasClique.mono_set (h : HasClique G k X) (hXY : X ⊆ Y) : HasClique G k Y :=
  let ⟨s, hs, hc⟩ := h; ⟨s, hs.trans hXY, hc⟩

theorem HasClique.mono_graph (h : HasClique G k X) (hGH : G ≤ H) : HasClique H k X :=
  let ⟨s, hs, hc⟩ := h; ⟨s, hs, hc.mono hGH⟩

theorem hasClique_zero (G : SimpleGraph V) (X : Finset V) : HasClique G 0 X :=
  ⟨∅, Finset.empty_subset _, by simp⟩

/-- Cliques of smaller size: a `k`-clique contains an `m`-clique for `m ≤ k`. -/
theorem HasClique.of_le {m : ℕ} (h : HasClique G k X) (hm : m ≤ k) : HasClique G m X := by
  obtain ⟨s, hs, hc⟩ := h
  obtain ⟨t, hts, htc⟩ := Finset.exists_subset_card_eq (hc.card_eq.symm ▸ hm : m ≤ #s)
  exact ⟨t, hts.trans hs, ⟨hc.isClique.subset (by simpa using hts), htc⟩⟩

/-- Extending a clique of the common neighbourhood of `x` by `x`. -/
theorem HasClique.insert {x : V} (h : HasClique G k (X.filter (G.Adj x)))
    (hx : x ∈ Y) (hXY : X ⊆ Y) : HasClique G (k + 1) Y := by
  obtain ⟨s, hs, hc⟩ := h
  refine ⟨insert x s, ?_, hc.insert fun b hb => (Finset.mem_filter.1 (hs hb)).2⟩
  exact Finset.insert_subset hx (hs.trans ((Finset.filter_subset _ _).trans hXY))

theorem hasClique_iff_not_cliqueFree [Fintype V] :
    HasClique G k Finset.univ ↔ ¬ G.CliqueFree k := by
  simp [HasClique, CliqueFree]

end HasClique

/-- `RamseyProp n k ℓ`: every red/blue colouring of `E(K_n)` contains a red `K_k` or a
blue `K_ℓ`. -/
… (182 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && export PATH=$HOME/.elan/bin:$PATH && time lake env lean ExponentialRamsey/Basic.lean 2>&1 | head -60
```

**Output**

```
ExponentialRamsey/Basic.lean:31:0: warning: automatically included section variable(s) unused in theorem `ExponentialRamsey.HasClique.mono_set`:
  [DecidableEq V]
consider restructuring your `variable` declarations so that the variables are not in scope or explicitly omit them:
  omit [DecidableEq V] in theorem ...

Note: This linter can be disabled with `set_option linter.unusedSectionVars false`
ExponentialRamsey/Basic.lean:34:0: warning: automatically included section variable(s) unused in theorem `ExponentialRamsey.HasClique.mono_graph`:
  [DecidableEq V]
consider restructuring your `variable` declarations so that the variables are not in scope or explicitly omit them:
  omit [DecidableEq V] in theorem ...

Note: This linter can be disabled with `set_option linter.unusedSectionVars false`
ExponentialRamsey/Basic.lean:37:0: warning: automatically included section variable(s) unused in theorem `ExponentialRamsey.hasClique_zero`:
  [DecidableEq V]
consider restructuring your `variable` declarations so that the variables are not in scope or explicitly omit them:
  omit [DecidableEq V] in theorem ...

Note: This linter can be disabled with `set_option linter.unusedSectionVars false`
ExponentialRamsey/Basic.lean:41:0: warning: automatically included section variable(s) unused in theorem `ExponentialRamsey.HasClique.of_le`:
  [DecidableEq V]
consider restructuring your `variable` declarations so that the variables are not in scope or explicitly omit them:
  omit [DecidableEq V] in theorem ...

Note: This linter can be disabled with `set_option linter.unusedSectionVars false`
ExponentialRamsey/Basic.lean:47:53: error(lean.synthInstanceFailed): failed to synthesize instance of type class
  DecidablePred (G.Adj x)

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
ExponentialRamsey/Basic.lean:50:49: error(lean.synthInstanceFailed): failed to synthesize instance of type class
  DecidablePred (G.Adj ?m.44)

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
ExponentialRamsey/Basic.lean:53:0: warning: automatically included section variable(s) unused in theorem `ExponentialRamsey.hasClique_iff_not_cliqueFree`:
  [DecidableEq V]
consider restructuring your `variable` declarations so that the variables are not in scope or explicitly omit them:
  omit [DecidableEq V] in theorem ...

Note: This linter can be disabled with `set_option linter.unusedSectionVars false`
ExponentialRamsey/Basic.lean:76:0: warning: automatically included section variable(s) unused in theorem `ExponentialRamsey.compl_comap_of_injective`:
  [DecidableEq V]
… (24 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean/.lake/packages/mathlib && grep -rn "filter_card_add_filter_neg_card_eq_card\|card_filter_add_card_filter_not\|lemma card_filter_add_card_filter" Mathlib/Data/Finset/ Mathlib/Algebra/BigOperators | head -5
```

**Output**

```
Mathlib/Data/Finset/Card.lean:662:theorem card_filter_add_card_filter_not
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -n 660,666p .lake/packages/mathlib/Mathlib/Data/Finset/Card.lean && python3 - <<'EOF'
p='ExponentialRamsey/Basic.lean'; s=open(p).read()
s=s.replace("Finset.filter_card_add_filter_neg_card_eq_card","Finset.card_filter_add_card_filter_not")
s=s.replace("push_neg at hcon","push Not at hcon")
s=s.replace("""theorem HasClique.insert {x : V}""","""theorem HasClique.insert [DecidableRel G.Adj] {x : V}""")
s=s.replace("""  rcases h Gᶜ with h | h
  · exact Or.inr (by simpa using h)
  · exact Or.inl h""","""  rcases h Gᶜ with h | h
  · exact Or.inr h
  · exact Or.inl (by simpa using h)""")
open(p,'w').write(s)
p='lakefile.toml'; s=open(p).read()
s=s.replace("maxSynthPendingDepth = 3","maxSynthPendingDepth = 3\nlinter.unusedSectionVars = false")
open(p,'w').write(s)
EOF
export PATH=$HOME/.elan/bin:$PATH && time lake env lean -DlinterunusedSectionVars=false ExponentialRamsey/Basic.lean 2>&1 | grep -v "^  \|^consider\|^Note\|^$" | head -40
```

**Output**

```
end Lattice

theorem card_filter_add_card_filter_not
    (p : α → Prop) [DecidablePred p] [∀ x, Decidable (¬p x)] :
    #(s.filter p) + #(s.filter fun a ↦ ¬ p a) = #s := by
  classical
  rw [← card_union_of_disjoint (disjoint_filter_filter_not _ _ _), filter_union_filter_not_eq]
<input>:1:0: error: invalid -D parameter, unknown configuration option 'linterunusedSectionVars'
If the option is defined in a library, use '-Dweak.linterunusedSectionVars' to set it conditionally

real	0m2.148s
user	0m1.463s
sys	0m0.701s
```

</details>

I'll compile through `lake build`, which applies the project's options. Adding a small helper script for that:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && cat > tools/check.sh <<'EOF'
#!/usr/bin/env bash
# Build one module (or the whole library) and print only errors and sorry warnings.
# Usage: tools/check.sh [ExponentialRamsey.Basic]
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export PATH="$HOME/.elan/bin:$PATH"
cd "$ROOT/lean"
lake build "$@" 2>&1 | grep -vE "module system|^⚠|^✔|^info:" \
  | grep -E -A12 "error|sorry|Build completed|failed" | head -${MAXLINES:-80}
EOF
chmod +x tools/check.sh && time tools/check.sh ExponentialRamsey.Basic
```

**Output**

```
error: ExponentialRamsey/Basic.lean:50:17: Application type mismatch: The argument
  x
has type
  V
of sort `Type u_1` but is expected to have type
  HasClique G k (filter (G.Adj ?m.39) X)
of sort `Prop` in the application
  insert x
Some required targets logged failures:
- ExponentialRamsey.Basic
error: build failed

real	0m5.103s
user	0m5.241s
sys	0m2.143s
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -i 's/  refine ⟨insert x s, ?_, hc.insert fun b hb/  refine ⟨_root_.insert x s, ?_, hc.insert fun b hb/' lean/ExponentialRamsey/Basic.lean && tools/check.sh ExponentialRamsey.Basic
```

**Output**

```
error: ExponentialRamsey/Basic.lean:50:10: Unknown identifier `_root_.insert`
Some required targets logged failures:
- ExponentialRamsey.Basic
error: build failed
[This command modified 1 file you've previously read: lean/ExponentialRamsey/Basic.lean. Call Read before editing.]
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -i 's/_root_.insert x s/(Insert.insert x s : Finset V)/' lean/ExponentialRamsey/Basic.lean && tools/check.sh ExponentialRamsey.Basic
```

**Output**

```
Build completed successfully (18404 jobs).
[This command modified 1 file you've previously read: lean/ExponentialRamsey/Basic.lean. Call Read before editing.]
```

</details>

The Ramsey foundations and the Erdős–Szekeres bound are proved with no `sorry`. Now I'll read Sections 6–8 in full before designing the algorithm encoding.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 742,1000p /tmp/claude-0/s/256485473242/scratchpad/paper.txt 2>/dev/null || (cd /home/user/Final_Project && tools/extract_paper_text.sh sources/CGMS-2303.09521v2.pdf /tmp/claude-0/s/256485473242/scratchpad/paper.txt && sed -n 742,1000p /tmp/claude-0/s/256485473242/scratchpad/paper.txt)
```

**Output**

```
6. Bounding the size of Y
  Our aim in this section is to prove the following lemma, which bounds the size of the set
Y in terms of the initial density p0 of red edges between X and Y , and the number of red
and density-boost steps that occur during the algorithm.

Lemma 6.1.
                                      |Y | ⩾ 2o(k) ps+t
                                                    0   · |Y0 |.

  Recall that Y is only updated in red and density-boost steps, when it is replaced by
NR (xi ) ∩ Y . Lemma 6.1 is therefore an almost immediate consequence of the following
lemma, which states that at every step of the algorithm, the density of red edges between
the sets X and Y is not much smaller than it is at the start.
                                                 17
Lemma 6.2. For every j ∈ [m],
                                              pj ⩾ p0 − 3ε.                            (21)

  In order to prove Lemma 6.2, we will consider pairs of consecutive steps that decrease the
density and take place below p0 , so define
                              
                          Z = i ∈ R ∪ B ∪ S : pi < pi−2 ⩽ p0 .                          (22)
Note that the steps of the algorithm alternate between the sets D and R ∪ B ∪ S, so the
steps of Z capture the entire decrease below p0 . We will prove the following bound.

Lemma 6.3.                              X               
                                               pi−2 − pi ⩽ 2ε.
                                        i∈Z

  We will deduce Lemma 6.3 from the following simple bounds on the change in p caused
by the various types of step of the algorithm.

Lemma 6.4.                      
                                
                                     pi−1 − αh(pi−1 )        if i ∈ R,
                                
                        pi ⩾        pi−2 − ε−1/2 αh(pi−2 )    if i ∈ B,
                                
                                
                                              pi−1            if i ∈ S ∪ D.
                                
… (218 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 1000,1246p /tmp/claude-0/s/256485473242/scratchpad/paper.txt
```

**Output**

```
since ε = k −1/4 and |B| ⩽ ℓ3/4 ⩽ k 3/4 . Combining the inequalities above, it follows that
                     m
                     X
                               h(pi ) − h(pi−1 ) ⩾ ε−1/4 · |S \ S ∗ | − 2t − o(k),
                                                
                     i=1

and together with (29) and the bound t ⩽ k, this implies (28).                                  □
  We can now bound the decrease in the size of X during density-boost steps.
Proof of Lemma 7.4. Recall from Step 5 of the algorithm and (9) that if i ∈ S, then
                Xi = NB (xi ) ∩ Xi−1           and        |NB (xi ) ∩ Xi−1 | = βi |Xi−1 |,
and therefore
                                           Y |Xi |      Y
                                                      =    βi .
                                           i∈S
                                               |Xi−1 | i∈S
To deal with the immoderate steps, we use Lemmas 5.3 and 7.5 to deduce that
                     Y 1                                  
                                 2|S\S ∗ |
                              ⩽k           ⩽ exp 6ε k log k = 2o(k) ,
                                                   1/4

                         ∗
                           βi
                         i∈S\S

where S ∗ was defined in (26), and in the last step we used the fact that ε = k −1/4 .
  For the moderate steps, recall from (25) the definition of β, and observe that
                            Y 1                      |S ∗ |
                                         1 X 1                       ∗
                                    ⩽     ∗
                                                              = β −|S | ,
                           i∈S ∗
                                 βi     |S | i∈S ∗ βi
                                                     22
by the AM-GM inequality. Combining these bounds, and recalling that |S ∗ | ⩽ s, we obtain
                                              ∗
                            Y
                               βi ⩾ 2o(k) β |S | ⩾ 2o(k) β s ,
                                   i∈S
… (206 more lines)
```

</details>

Sections 6–7 are clear. Before designing my own encoding of the algorithm, I'll check how Mehta's version handles the stopping condition and step indexing:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/sources/external/exponential-ramsey/src && sed -n 215,260p basic.lean; sed -n 380,420p basic.lean; sed -n 545,680p basic.lean
```

**Output**

```
/--
the quadruple of sets X,Y,A,B that we keep track of in the book algorithm, bundled with the
properties which are needed for it
-/
structure book_config (χ : top_edge_labelling V (fin 2)) :=
  (X Y A B : finset V)
  (hXY : disjoint X Y)
  (hXA : disjoint X A)
  (hXB : disjoint X B)
  (hYA : disjoint Y A)
  (hYB : disjoint Y B)
  (hAB : disjoint A B)
  (red_A : χ.monochromatic_of A 0)
  (red_XYA : χ.monochromatic_between (X ∪ Y) A 0)
  (blue_B : χ.monochromatic_of B 1)
  (blue_XB : χ.monochromatic_between X B 1)

namespace book_config

/-- Define `p` from the paper at a given configuration. -/
def p (C : book_config χ) : ℝ := red_density χ C.X C.Y

section

variable [fintype V]

/-- Given a vertex set `X`, construct the initial configuration where `X` is as given. -/
def start (X : finset V) : book_config χ :=
begin
  refine ⟨X, Xᶜ, ∅, ∅, disjoint_compl_right, _, _, _, _, _, _, _, _, _⟩,
  all_goals { simp }
end

-- todo: this instance shouldn't need fintype; just use everything empty
instance : inhabited (book_config χ) := ⟨start ∅⟩

/-- Take a red step for the book algorithm, given `x ∈ X`. -/
def red_step_basic (C : book_config χ) (x : V) (hx : x ∈ C.X) : book_config χ :=
{ X := red_neighbors χ x ∩ C.X, Y := red_neighbors χ x ∩ C.Y, A := insert x C.A, B := C.B,
  hXY := disjoint_of_subset_left (inter_subset_right _ _) (C.hXY.inf_right' _),
… (182 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git ls-remote https://github.com/b-mehta/exponential-ramsey | head; curl -s "https://api.github.com/search/repositories?q=exponential+ramsey+lean" | grep -E '"full_name"|"description"' | head -20
```

**Output**

```
2cdad383b3235eff3a8e039566b8a600c1b8949b	HEAD
2cdad383b3235eff3a8e039566b8a600c1b8949b	refs/heads/main
      "full_name": "Egly443/CGMS",
      "description": "An exponential improvement for diagonal Ramsey numbers (Campos–Griffiths–Morris–Sahasrabudhe), formalised in Lean 4 with Mathlib",
      "full_name": "BeaconLight-Research/palomar-erdos-78",
      "description": "Palomar-compliant Lean 4 / Mathlib formalization of Erdős's 1947 non-constructive exponential lower bound for diagonal Ramsey numbers (Erdős Problem 78)",
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean/.lake/packages/mathlib && grep -rn "instance.*Compl.*[Dd]ecidable\|adjDecidable" Mathlib/Combinatorics/SimpleGraph/Basic.lean | head -5; grep -rn "theorem exists_max_image\|theorem exists_maximal" Mathlib/Order/Finset/ Mathlib/Data/Finset/ 2>/dev/null | head -3; grep -rln "theorem exists_max_image" Mathlib | head -2
```

**Output**

```
378:instance Bot.adjDecidable : DecidableRel (⊥ : SimpleGraph V).Adj :=
381:instance Sup.adjDecidable : DecidableRel (G ⊔ H).Adj :=
384:instance Inf.adjDecidable : DecidableRel (G ⊓ H).Adj :=
387:instance Sdiff.adjDecidable : DecidableRel (G \ H).Adj :=
392:instance Top.adjDecidable : DecidableRel (⊤ : SimpleGraph V).Adj :=
Mathlib/Data/Finset/Max.lean:386:theorem exists_max_image (s : Finset β) (f : β → α) (h : s.Nonempty) :
Mathlib/Data/Finset/Max.lean
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 375,400p Mathlib/Combinatorics/SimpleGraph/Basic.lean
```

**Output**

```
variable (V) (H : SimpleGraph V) [DecidableRel G.Adj] [DecidableRel H.Adj]

instance Bot.adjDecidable : DecidableRel (⊥ : SimpleGraph V).Adj :=
  inferInstanceAs <| DecidableRel fun _ _ => False

instance Sup.adjDecidable : DecidableRel (G ⊔ H).Adj :=
  inferInstanceAs <| DecidableRel fun v w => G.Adj v w ∨ H.Adj v w

instance Inf.adjDecidable : DecidableRel (G ⊓ H).Adj :=
  inferInstanceAs <| DecidableRel fun v w => G.Adj v w ∧ H.Adj v w

instance Sdiff.adjDecidable : DecidableRel (G \ H).Adj :=
  inferInstanceAs <| DecidableRel fun v w => G.Adj v w ∧ ¬H.Adj v w

variable [DecidableEq V]

instance Top.adjDecidable : DecidableRel (⊤ : SimpleGraph V).Adj :=
  inferInstanceAs <| DecidableRel fun v w => v ≠ w

instance Compl.adjDecidable : DecidableRel (Gᶜ.Adj) :=
  inferInstanceAs <| DecidableRel fun v w => v ≠ w ∧ ¬G.Adj v w

end Decidable

end Order
```

</details>

<details><summary>⚙️ <b>TaskUpdate</b> — TaskUpdate: </summary>


**Output**

```
Updated task #2 status
```

</details>

<details><summary>⚙️ <b>TaskUpdate</b> — TaskUpdate: </summary>


**Output**

```
Updated task #1 status
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Defs.lean</summary>

```lean
/-
# Section 3: The Book Algorithm (definitions)

We fix a red/blue colouring of `E(K_n)`, encoded as a simple graph `G` on a finite type `V`
(red edges = edges of `G`, blue edges = edges of `Gᶜ`).

Notation of the paper and its counterpart here:
* `N_R(x) ∩ S`                     ↦ `redNbhd G x S`
* `N_B(x) ∩ S`                     ↦ `blueNbhd G x S`
* `e_R(X, Y)`                      ↦ `redEdges G X Y`
* `p = e_R(X,Y) / (|X||Y|)`        ↦ `redDensity G X Y`
* `ε = k^{-1/4}`                   ↦ `eps k`
* `q_h = p₀ + ((1+ε)^h - 1)/k`     ↦ `qh k p₀ h`                       (equation (6))
* `h(p)`                           ↦ `height k p₀ p`
* `α_h = ε (1+ε)^{h-1} / k`        ↦ `alpha k h`                        (equation (7))
* `ω(x, y)`, `ω(x)`                ↦ `pairWeight G X Y x y`, `weight G X Y x`   ((4), (5))
* the quadruple `(X, Y, A, B)`     ↦ `Config G`
* the algorithm                    ↦ `algOpt`, with states `state i`, `0 ≤ i ≤ m`.

Indexing follows the paper: the state after step `i` is `state i` (so `X_i = (state i).X`),
step `i ∈ [m]` turns `state (i-1)` into `state i`, and the degree regularisation steps are
exactly the odd steps. The algorithm stops (before any step) as soon as
`|X| ≤ R(k, ℓ^{3/4})` or `p ≤ 1/k`.
-/
import ExponentialRamsey.Basic

namespace ExponentialRamsey

open Finset Real

section Neighbourhoods

variable {V : Type*} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]

/-- `N_R(x) ∩ S`: the red neighbours of `x` in `S`. -/
def redNbhd (x : V) (S : Finset V) : Finset V := S.filter (G.Adj x)

/-- `N_B(x) ∩ S`: the blue neighbours of `x` in `S`. -/
def blueNbhd (x : V) (S : Finset V) : Finset V := S.filter (Gᶜ.Adj x)

/-- `e_R(X, Y)`: the number of red edges between `X` and `Y` (counted as ordered pairs
`(x, y) ∈ X × Y`, which is the paper's convention for disjoint `X`, `Y`). -/
def redEdges (X Y : Finset V) : ℕ := ∑ x ∈ X, #(redNbhd G x Y)

/-- The density of red edges between `X` and `Y`. -/
noncomputable def redDensity (X Y : Finset V) : ℝ := redEdges G X Y / (#X * #Y)

variable {G}

@[simp] theorem mem_redNbhd {x y : V} {S : Finset V} : y ∈ redNbhd G x S ↔ y ∈ S ∧ G.Adj x y :=
  Finset.mem_filter

@[simp] theorem mem_blueNbhd {x y : V} {S : Finset V} :
    y ∈ blueNbhd G x S ↔ y ∈ S ∧ Gᶜ.Adj x y :=
  Finset.mem_filter

theorem redNbhd_subset {x : V} {S : Finset V} : redNbhd G x S ⊆ S := Finset.filter_subset _ _

theorem blueNbhd_subset {x : V} {S : Finset V} : blueNbhd G x S ⊆ S := Finset.filter_subset _ _

… (362 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && sed -i 's/C.mainStep k ℓ µ ini.p C)/C.mainStep k ℓ µ ini.p)/' lean/ExponentialRamsey/Book/Defs.lean && tools/check.sh ExponentialRamsey.Book.Defs
```

**Output**

```
error: ExponentialRamsey/Book/Defs.lean:216:11: Application type mismatch: The argument
  disjoint_right.mp C.hXA ?m.204
has type
  ?m.203 ∉ C.X
but is expected to have type
  x ∉ C.A
in the application
  And.intro (disjoint_right.mp C.hXA ?m.204)
error: ExponentialRamsey/Book/Defs.lean:249:19: Invalid field `union`: The environment does not contain `Function.union`, so it is not possible to project the field `union` from an expression
  C.blueB
of type
  ?m.176 ∈ ↑C.B → ∀ ⦃y : V⦄, y ∈ ↑C.B → ?m.176 ≠ y → Gᶜ.Adj ?m.176 y
error: ExponentialRamsey/Book/Defs.lean:250:10: No goals to be solved
error: ExponentialRamsey/Book/Defs.lean:272:31: expected token
error: ExponentialRamsey/Book/Defs.lean:279:25: expected token
error: ExponentialRamsey/Book/Defs.lean:288:30: expected token
error: ExponentialRamsey/Book/Defs.lean:298:27: expected token
error: ExponentialRamsey/Book/Defs.lean:304:21: expected token
error: ExponentialRamsey/Book/Defs.lean:308:21: expected token
error: ExponentialRamsey/Book/Defs.lean:313:28: expected token
error: ExponentialRamsey/Book/Defs.lean:317:22: expected token
error: ExponentialRamsey/Book/Defs.lean:329:31: expected token
error: ExponentialRamsey/Book/Defs.lean:335:30: expected token
error: ExponentialRamsey/Book/Defs.lean:340:30: expected token
error: ExponentialRamsey/Book/Defs.lean:344:24: expected token
error: ExponentialRamsey/Book/Defs.lean:351:33: expected token
error: ExponentialRamsey/Book/Defs.lean:354:38: expected token
error: ExponentialRamsey/Book/Defs.lean:358:27: expected token
error: ExponentialRamsey/Book/Defs.lean:362:27: expected token
error: ExponentialRamsey/Book/Defs.lean:389:38: expected token
error: ExponentialRamsey/Book/Defs.lean:415:36: expected token
Some required targets logged failures:
- ExponentialRamsey.Book.Defs
error: build failed
[This command modified 1 file you've previously read: lean/ExponentialRamsey/Book/Defs.lean. Call Read before editing.]
```

</details>

Two fixes: I typed the micro sign `µ` instead of the Greek letter `μ` (Lean rejects the micro sign in identifiers), and two invariant proofs need different lemmas.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -i 's/µ/μ/g' ExponentialRamsey/Book/Defs.lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Defs.lean'; s=open(p).read()
s=s.replace("""    exact ⟨Finset.disjoint_right.1 C.hXA hx, C.hAB⟩
  redA := C.redA
  redXYA := fun a ha v hv =>
    C.redXYA a ha v (Finset.union_subset_union blueNbhd_subset redNbhd_subset hv)""","""    exact ⟨Finset.disjoint_left.1 C.hXA hx, C.hAB⟩
  redA := C.redA
  redXYA := fun a ha v hv =>
    C.redXYA a ha v (Finset.union_subset_union blueNbhd_subset redNbhd_subset hv)""")
s=s.replace("""    rw [Finset.coe_union]
    refine C.blueB.union blueS ?_
    intro b hb s hs _
    exact C.blueXB b hb s (hS hs)""","""    rw [Finset.coe_union, SimpleGraph.isClique_iff, Set.pairwise_union]
    exact ⟨C.blueB, blueS, fun b hb s hs _ =>
      ⟨C.blueXB b hb s (hS hs), (C.blueXB b hb s (hS hs)).symm⟩⟩""")
open(p,'w').write(s)
EOF
cd .. && tools/check.sh ExponentialRamsey.Book.Defs
```

**Output**

```
Build completed successfully (18406 jobs).
[This command modified 1 file you've previously read: lean/ExponentialRamsey/Book/Defs.lean. Call Read before editing.]
```

</details>

Definitions compile. Now reading the rest of Section 8 (the Zigzag Lemma) and Sections 9–10 in full:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 1317,1420p /tmp/claude-0/s/256485473242/scratchpad/paper.txt
```

**Output**

```
Claim 8.2.
                             X X ∆i (h)                         X 1 − βi
                                              ⩾ 1 − ε1/2                   .
                              h⩾1 i∈S
                                         αh                      i∈S ∗
                                                                       β i


Proof of Claim 8.2. Observe that ∆i (h) ⩾ 0 for every i ∈ S and every h ⩾ 1, by Lemma 5.3.
It will therefore suffice to show that
                                                             
                                X ∆i (h)
                                                 1/2
                                                      1 − βi
                                         ⩾ 1−ε                                       (39)
                                h⩾1
                                     α h                 β i


for every i ∈ S ∗ . To prove (39), recall that if i ∈ S ∗ , then h(pi ) − h(pi−1 ) ⩽ ε−1/4 , that
                                                               
                                     ∆i                  1 − βi
                                             ⩾ (1 − ε)            ,                               (40)
                                   αh(pi−1 )                βi
by Lemma 5.2, and that ∆i (h) = 0 for every h > h(pi ) ⩾ h(pi−1 ). By (37), it follows that
                                                                                    
       X ∆i (h)       ∆i              h(pi−1 )−h(pi )     ∆i            1/2
                                                                             1 − βi
                  ⩾          = (1 + ε)                ·           ⩾ 1−ε                ,
       h⩾1
              αh     αh(pi )                            αh(pi−1 )               βi

as claimed, where in the first two steps we used the fact that αh = ε(1 + ε)h−1 /k for every
h ⩾ 1, and in the last step we used (40) and the bound h(pi−1 ) − h(pi ) ⩾ −ε−1/4 . □

  We will next deal with the red steps, where the argument is even simpler.

Claim 8.3.
                                   X X ∆i (h)
                                                       ⩾ −(1 + ε)2 t.                            (41)
… (64 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 1520,1733p /tmp/claude-0/s/256485473242/scratchpad/paper.txt
```

**Output**

```
Stirling’s formula.

Fact 9.4. Fix 0 < γ ⩽ 1/2. Then
                                 
                               k+ℓ
                                    = 2o(k) γ −ℓ (1 − γ)−k
                                ℓ
                             ℓ
for every k, ℓ ∈ N with γ = k+ℓ .

Proof of Lemma 9.3. Observe that the algorithm continues until |X| ⩽ R(k, ℓ3/4 ) = 2o(k) ,
since we have p ⩾ 1/4 throughout the algorithm, by Lemma 6.2. In order to prove the
lemma, it will therefore suffice to bound the size of the set X from below in terms of t. By
Lemma 7.1, applied with µ = γ, we have
                                                       s
                                        o(k) ℓ       t β
                                 |X| ⩾ 2 γ (1 − γ)          n.
                                                        γ
  12We will use Lemma 9.3 again in Section 10, and our choices of γ and δ are partly motivated by this

later application. We remark that any constant lower bound on p0 would suffice.
                                                   31
By Fact 9.4 and our choice of n, it follows that
                                                s
                                −δk        −k+t β
                              e (1 − γ)             ⩽ 2o(k) .
                                                 γ
Recall that β ⩽ γ, and observe that therefore s ⩽ βt/(1 − γ) + O(k 1−c ), by Lemma 8.5.
Using the bound (1 − γ)−1 ⩾ eγ , recalling that t ⩽ k, and taking logs, it follows that
                                                   
                                   βt          1−c
                                                        γ
                   γ(k − t) ⩽            +O k         log + δk + o(k),
                                  1−γ                    β
and therefore, since β ⩾ 1/k 2 , by Lemma 5.3, we obtain
                                            
                                          βt       γ
                          γ(k − t) ⩽           log + δk + o(k).                                       (49)
                                         1−γ       β
Now, note that the right-hand side of (49) is maximised with β = γ/e. Plugging this value
… (174 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 1752,1870p /tmp/claude-0/s/256485473242/scratchpad/paper.txt
```

**Output**

```
Lemma 10.2. Let k, ℓ ∈ N be sufficiently large integers with 1/10 ⩽ γ ⩽ 1/5, where γ = k+ℓ .
If                                                   
                                         −k/200 k + ℓ
                                   n⩾e                  ,                              (53)
                                                   ℓ
then every red-blue colouring of E(Kn ) in which the density of red edges is at least 1 − γ
contains either a red Kk or a blue Kℓ .

   To prove Lemma 10.2, we again apply the Book Algorithm with µ = γ. To be precise,
let n ∈ N satisfy (53), and let χ be a red-blue colouring of E(Kn ) that contains no red Kk
or blue Kℓ , and in which the density of red edges is at least 1 − γ. Choose disjoint sets of
vertices X and Y with |X|, |Y | ⩾ ⌊n/2⌋ and
                                      eR (X, Y )
                                                 ⩾ 1 − γ − η,                                      (54)
                                       |X||Y |
and apply the Book Algorithm to the pair (X, Y ). As usual, we write t = |R| and s = |S|,
where R and S are the sets of indices of the red and density-boost steps.
  15Note that the bound γ ⩽ 1/5 corresponds to ℓ ⩽ k/4, and that δk = (1 − γ)ℓ/40 ⩾ ℓ/50, so (2) follows

from Theorem 10.1.
                                                  35
Proof of Lemma 10.2. It will suffice to show that
                                             
                                      k−t+ℓ
                             |Y | ⩾              ⩾ R(k − t, ℓ)
                                          ℓ
at the end of the algorithm. Since p0 ⩾ 1 − γ ⩾ 1/2, by Lemma 9.3 we have t ⩾ 2k/3.
Moreover, by Lemma 9.5 (applied with η = 0) and our bounds (53) and (54) on n and p0 ,
we have                                                 2        
                            −δk+o(k)
                                         γt/(1−γ)      γt    k−t+ℓ
                   |Y | ⩾ e          1−γ           exp                ,          (55)
                                                         2k     ℓ
where δ = 1/200. To bound the right-hand side of (55), define ξ = ξ(γ) by
                                         1/(1−γ)
                                     1−γ          = e−1/3+ξ ,
and observe that
                                                γt2
                                                   
                                   γt/(1−γ)
… (79 more lines)
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Run.lean</summary>

```lean
/-
# Section 3: running the Book Algorithm

We show that the algorithm terminates, and set up the notation used in Sections 4–8:
* `finalStep` = `m`, the number of steps;
* `state i` = the configuration after step `i` (`X_i = (state i).X`, `p_i = (state i).p`);
* the sets of indices `redSteps` = `R`, `bigBlueSteps` = `B`, `densitySteps` = `S`,
  `degSteps` = `D`, which partition `[m] = {1, …, m}`;
* the central vertex `x_i` and `β_i = |N_B(x_i) ∩ X_{i-1}| / |X_{i-1}|`, equation (9).
-/
import ExponentialRamsey.Book.Defs

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

section Progress

/-- A threshold used in the stopping condition is at most the other one. -/
theorem ceil_rpow_two_thirds_le (ℓ : ℕ) :
    ⌈(ℓ : ℝ) ^ (2 / 3 : ℝ)⌉₊ ≤ ⌈(ℓ : ℝ) ^ (3 / 4 : ℝ)⌉₊ := by
  apply Nat.ceil_mono
  rcases Nat.eq_zero_or_pos ℓ with rfl | hℓ
  · simp
  · exact Real.rpow_le_rpow_of_exponent_le (by exact_mod_cast hℓ) (by norm_num)

theorem one_le_ramsey {k m : ℕ} (hk : 1 ≤ k) (hm : 1 ≤ m) : 1 ≤ ramsey k m := by
  rw [Nat.one_le_iff_ne_zero, Ne, ← Nat.le_zero, ramsey_le_iff]
  intro h
  rcases h ⊥ with h | h
  · exact h (fun s _ => by
      have := Finset.card_le_univ s; simp at this; omega)
  · exact h (fun s _ => by
      have := Finset.card_le_univ s; simp at this; omega)

/-- If the algorithm has not stopped and no big blue step is taken, there is a candidate for
the central vertex. -/
theorem candidates_nonempty {k ℓ : ℕ} {μ : ℝ} {C : Config G} (hC : ¬ C.Stops k ℓ)
    (hB : ¬ ramsey k ⌈(ℓ : ℝ) ^ (2 / 3 : ℝ)⌉₊ ≤ C.numBigBlue μ) :
    (C.candidates μ).Nonempty := by
  classical
  rw [Stops, not_or, not_le] at hC
  rw [not_le] at hB
  have hlt : C.numBigBlue μ < #C.X :=
    hB.trans_le ((ramsey_mono_right (ceil_rpow_two_thirds_le ℓ)).trans hC.1.le)
  by_contra hne
  rw [Finset.not_nonempty_iff_eq_empty] at hne
  apply hlt.not_ge
  unfold numBigBlue
  apply Finset.card_le_card
  intro x hx
  rw [Finset.mem_filter]
  refine ⟨hx, ?_⟩
  by_contra hlt'
  have : x ∈ C.candidates μ := mem_candidates.2 ⟨hx, (not_le.1 hlt').le⟩
  simp [hne] at this

/-- In a big blue step the book has a nonempty spine (assuming `μ ≥ 0`). -/
… (415 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
tools/check.sh ExponentialRamsey.Book.Run
```

**Output**

```
error: ExponentialRamsey/Book/Run.lean:34:51: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  b ≥ 1
  a ≥ 1
where
 a := ↑k
 b := ↑m
error: ExponentialRamsey/Book/Run.lean:36:51: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  b ≥ 1
  a ≥ 1
where
 a := ↑k
 b := ↑m
warning: ExponentialRamsey/Book/Run.lean:67:10: This simp argument is unused:
  not_mem_blueNbhd_self

Hint: Omit it from the simp argument list.
  [apply] simp

--
error: ExponentialRamsey/Book/Run.lean:349:18: Unknown identifier `i`

Note: It is not possible to treat `i` as an implicitly bound variable here because the `autoImplicit` option is set to `false`.
error: ExponentialRamsey/Book/Run.lean:350:20: Unknown identifier `i`
error: ExponentialRamsey/Book/Run.lean:350:74: Unknown identifier `i`
error: ExponentialRamsey/Book/Run.lean:351:60: Unknown identifier `i`
error: ExponentialRamsey/Book/Run.lean:352:49: Unknown identifier `i`
warning: ExponentialRamsey/Book/Run.lean:356:2: this tactic is never executed

Note: This linter can be disabled with `set_option linter.unreachableTactic false`
warning: ExponentialRamsey/Book/Run.lean:356:2: Unused tactic linter: `classical
unfold redSteps RedCond
simp` is never executed.

Note: This linter can be disabled with `set_option linter.unusedTactic false`
warning: ExponentialRamsey/Book/Run.lean:362:2: this tactic is never executed

Note: This linter can be disabled with `set_option linter.unreachableTactic false`
warning: ExponentialRamsey/Book/Run.lean:362:2: Unused tactic linter: `classical
… (27 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Run.lean'; s=open(p).read()
old="""  · exact h (fun s _ => by
      have := Finset.card_le_univ s; simp at this; omega)"""
new="""  · exact h (fun s hs => by
      have := Finset.card_le_univ s; rw [hs.card_eq] at this; simp at this; omega)"""
s=s.replace(old,new)
s=s.replace("def RedCond (hi : i ∈","def RedCond {i : ℕ} (hi : i ∈")
s=s.replace("  · simp [not_mem_blueNbhd_self]\n","  · simp\n")
open(p,'w').write(s)
EOF
cd .. && tools/check.sh ExponentialRamsey.Book.Run
```

**Output**

```
error: ExponentialRamsey/Book/Run.lean:456:82: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  if RedCond h then ?m.157 else ?m.158
in the target expression
  (if
        (state k ℓ μ ini (i - 1)).p - alpha k (height k ini.p (state k ℓ μ ini (i - 1)).p) ≤
          redDensity G (redNbhd G (centralVertex μ (state k ℓ μ ini (i - 1)) ⋯) (state k ℓ μ ini (i - 1)).X)
            (redNbhd G (centralVertex μ (state k ℓ μ ini (i - 1)) ⋯) (state k ℓ μ ini (i - 1)).Y) then
      (state k ℓ μ ini (i - 1)).redStep (centralVertex μ (state k ℓ μ ini (i - 1)) ⋯) ⋯
    else (state k ℓ μ ini (i - 1)).densityStep (centralVertex μ (state k ℓ μ ini (i - 1)) ⋯) ⋯) =
    (state k ℓ μ ini (i - 1)).redStep (centralX ⋯) ⋯

V : Type u_1
inst✝¹ : DecidableEq V
--
error: ExponentialRamsey/Book/Run.lean:466:82: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  if RedCond h then ?m.157 else ?m.158
in the target expression
  (if
        (state k ℓ μ ini (i - 1)).p - alpha k (height k ini.p (state k ℓ μ ini (i - 1)).p) ≤
          redDensity G (redNbhd G (centralVertex μ (state k ℓ μ ini (i - 1)) ⋯) (state k ℓ μ ini (i - 1)).X)
            (redNbhd G (centralVertex μ (state k ℓ μ ini (i - 1)) ⋯) (state k ℓ μ ini (i - 1)).Y) then
      (state k ℓ μ ini (i - 1)).redStep (centralVertex μ (state k ℓ μ ini (i - 1)) ⋯) ⋯
    else (state k ℓ μ ini (i - 1)).densityStep (centralVertex μ (state k ℓ μ ini (i - 1)) ⋯) ⋯) =
    (state k ℓ μ ini (i - 1)).densityStep (centralX ⋯) ⋯

V : Type u_1
inst✝¹ : DecidableEq V
--
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Run.lean'; s=open(p).read()
s=s.replace(", if_pos hc]\n  rfl","]\n  exact if_pos hc")
s=s.replace(", if_neg hc]\n  rfl","]\n  exact if_neg hc")
open(p,'w').write(s)
EOF
cd .. && tools/check.sh ExponentialRamsey.Book.Run
```

**Output**

```
Build completed successfully (18408 jobs).
```

</details>

The run infrastructure compiles. Committing, then moving to Section 4 (big blue steps).

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cat > lean/ExponentialRamsey.lean <<'EOF'
import ExponentialRamsey.Basic
import ExponentialRamsey.Book.Defs
import ExponentialRamsey.Book.Run
import ExponentialRamsey.MainResults
EOF
git add -A && git commit -q -m "Prove Erdős–Szekeres bound; define the Book Algorithm and its run

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf && git log --oneline | head -1
```

**Output**

```
d043688 Prove Erdős–Szekeres bound; define the Book Algorithm and its run
```

</details>

Now Section 4. Lemma 4.1 needs a convexity (Jensen) argument for binomial coefficients. Here is how Mehta handled it:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/sources/external/exponential-ramsey/src && grep -nE "^(lemma|theorem|noncomputable def|def) " section4.lean | head -60
```

**Output**

```
13:lemma convex_on.mul {f g : ℝ → ℝ} {s : set ℝ} (hf : convex_on ℝ s f) (hg : convex_on ℝ s g)
31:lemma monotone_on.mul {s : set ℝ} {f g : ℝ → ℝ} (hf : monotone_on f s) (hg : monotone_on g s)
36:lemma convex_on_sub_const {s : set ℝ} {c : ℝ} (hs : convex ℝ s) : convex_on ℝ s (λ x, x - c) :=
39:lemma convex.union {s t : set ℝ} (hs : convex ℝ s) (ht : convex ℝ t)
55:lemma convex_on_univ_max {k : ℝ} : convex_on ℝ set.univ (max k) :=
68:lemma convex_on.congr' {s : set ℝ} {f g : ℝ → ℝ} (hf : convex_on ℝ s f) (h : s.eq_on f g) :
78:def desc_factorial {α : Type*} [has_one α] [has_mul α] [has_sub α] [has_nat_cast α] (x : α) : ℕ → α
82:lemma desc_factorial_nonneg {x : ℝ} : ∀ {k : ℕ}, (k : ℝ) - 1 ≤ x → 0 ≤ desc_factorial x k
87:lemma desc_factorial_nat (n : ℕ) : ∀ (k : ℕ), desc_factorial n k = n.desc_factorial k
91:lemma desc_factorial_cast_nat (n : ℕ) : ∀ (k : ℕ), desc_factorial (n : ℝ) k = n.desc_factorial k
101:lemma desc_factorial_monotone_on : ∀ k, monotone_on (λ x : ℝ, desc_factorial x k) (set.Ici (k - 1))
122:lemma desc_factorial_convex : ∀ k : ℕ, convex_on ℝ (set.Ici ((k : ℝ) - 1)) (λ x, desc_factorial x k)
146:lemma my_convex {k : ℝ} {f : ℝ → ℝ} (hf : convex_on ℝ (set.Ici k) f)
173:noncomputable def my_desc_factorial (x : ℝ) (k : ℕ) : ℝ :=
176:lemma my_desc_factorial_eq_on {k : ℕ} :
185:lemma my_desc_factorial_eq_nat_desc_factorial {n k : ℕ} :
195:lemma my_desc_factorial_convex_on_Ici (k : ℕ) :
199:lemma my_desc_factorial_convex {k : ℕ} (hk : k ≠ 0):
214:noncomputable def my_generalized_binomial (x : ℝ) (k : ℕ) : ℝ :=
217:lemma my_generalized_binomial_nat (n k : ℕ) :
225:lemma my_generalized_binomial_convex {k : ℕ} (hk : k ≠ 0) :
231:lemma my_thing {α : Type*} {s : finset α} (f : α → ℕ) (b : ℕ) (hb : b ≠ 0) :
254:lemma b_le_sigma_mul_m {m b : ℕ} {σ : ℝ} (hb : (b : ℝ) ≤ σ * m / 2) (hσ : 0 ≤ σ) :
257:lemma cast_b_le_cast_m {m b : ℕ} {σ : ℝ} (hb : (b : ℝ) ≤ σ * m / 2)
261:lemma b_le_m {m b : ℕ} {σ : ℝ} (hb : (b : ℝ) ≤ σ * m / 2)
265:lemma four_two_aux_aux {m b : ℕ} {σ : ℝ} (hb : (b : ℝ) ≤ σ * m / 2) (hσ : 0 < σ) :
283:lemma four_two_aux {m b : ℕ} {σ : ℝ} :
292:lemma four_two_aux' {m b : ℕ} {σ : ℝ} (hb : (b : ℝ) ≤ σ * m / 2) (hσ₀ : 0 < σ) (hσ₁ : σ ≤ 1) :
309:lemma four_two_aux'' {m b i : ℕ} {σ : ℝ} (hb : (b : ℝ) ≤ σ * m / 2) (hσ₀ : 0 ≤ σ) (hσ₁ : σ ≤ 1)
327:lemma exp_thing {x : ℝ} (hx₀ : 0 ≤ x) (hx₁ : x ≤ 1 / 2) :
347:lemma four_two_aux''' {m b i : ℕ} {σ : ℝ} (hb : (b : ℝ) ≤ σ * m / 2) (hσ₀ : 0 ≤ σ)
361:lemma four_two_aux'''' {m b : ℕ} {σ : ℝ} (hb : (b : ℝ) ≤ σ * m / 2) (hσ₀ : 0 ≤ σ) (hσ₁ : σ ≤ 1) :
374:lemma four_two_left {m b : ℕ} {σ : ℝ} (hb : (b : ℝ) ≤ σ * m / 2) (hσ₀ : 0 < σ) (hσ₁ : σ ≤ 1) :
396:lemma four_one_part_one [fintype V] (μ : ℝ) (l k : ℕ) (C : book_config χ)
424:lemma col_density_mul [fintype V] {k : fin 2} {A B : finset V} :
434:lemma col_density_mul_mul [fintype V] {k : fin 2} {A B : finset V} :
445:lemma four_one_part_two [fintype V] (μ : ℝ) {l : ℕ} {C : book_config χ} {U : finset V}
469:lemma four_one_part_three (μ : ℝ) {k l : ℕ} {C : book_config χ} {U : finset V}
518:lemma ceil_lt_two_mul {x : ℝ} (hx : 1 / 2 < x) : (⌈x⌉₊ : ℝ) < 2 * x :=
534:lemma ceil_le_two_mul {x : ℝ} (hx : 1 / 2 ≤ x) : (⌈x⌉₊ : ℝ) ≤ 2 * x :=
… (20 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean/.lake/packages/mathlib && grep -rln "descPochhammer" Mathlib | head; grep -rn "convex" Mathlib/RingTheory/Polynomial/Pochhammer.lean | head
```

**Output**

```
Mathlib/Analysis/SpecialFunctions/Pow/Deriv.lean
Mathlib/Analysis/SpecialFunctions/Pochhammer.lean
Mathlib/Analysis/Distribution/TemperateGrowth.lean
Mathlib/Analysis/Analytic/Binomial.lean
Mathlib/Data/Nat/Factorial/Basic.lean
Mathlib/RingTheory/Binomial.lean
Mathlib/RingTheory/LaurentSeries.lean
Mathlib/RingTheory/Polynomial/Pochhammer.lean
Mathlib/LinearAlgebra/Vandermonde.lean
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean/.lake/packages/mathlib && grep -rn "descPochhammer\|choose" Mathlib/Analysis/Convex/Mul.lean Mathlib/Analysis/Convex/SpecificFunctions/Pow.lean 2>/dev/null| head; grep -rln "descPochhammer.*[Cc]onvex\|[Cc]onvex.*descPochhammer\|convexOn_choose\|choose.*ConvexOn" Mathlib | head
```

**Output**

```
Mathlib/Analysis/SpecialFunctions/Pochhammer.lean
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -nE "^(theorem|lemma)" Mathlib/Analysis/SpecialFunctions/Pochhammer.lean | head -30; sed -n 1,30p Mathlib/Analysis/SpecialFunctions/Pochhammer.lean
```

**Output**

```
41:theorem differentiable_descPochhammer_eval : Differentiable 𝕜 (descPochhammer 𝕜 n).eval := by
45:theorem continuous_descPochhammer_eval : Continuous (descPochhammer 𝕜 n).eval :=
48:lemma deriv_descPochhammer_eval_eq_sum_prod_range_erase (n : ℕ) (k : 𝕜) :
54:lemma monotoneOn_deriv_descPochhammer_eval (n : ℕ) :
69:theorem convexOn_descPochhammer_eval (n : ℕ) :
95:theorem descPochhammer_eval_le_sum_descFactorial
109:theorem descPochhammer_eval_div_factorial_le_sum_choose
/-
Copyright (c) 2025 Mitchell Horner. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mitchell Horner
-/
module

public import Mathlib.Analysis.Convex.Deriv
public import Mathlib.RingTheory.Polynomial.Pochhammer

import Mathlib.Algebra.BigOperators.Field
import Mathlib.Analysis.Convex.Piecewise

/-!
# Pochhammer polynomials

This file proves analysis theorems for Pochhammer polynomials.

## Main statements

* `Differentiable.descPochhammer_eval` is the proof that the descending Pochhammer polynomial
  `descPochhammer ℝ n` is differentiable.

* `ConvexOn.descPochhammer_eval` is the proof that the descending Pochhammer polynomial
  `descPochhammer ℝ n` is convex on `[n-1, ∞)`.

* `descPochhammer_eval_le_sum_descFactorial` is a special case of **Jensen's inequality**
  for `Nat.descFactorial`.

* `descPochhammer_eval_div_factorial_le_sum_choose` is a special case of **Jensen's inequality**
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 66,130p Mathlib/Analysis/SpecialFunctions/Pochhammer.lean
```

**Output**

```
exact ha.le.trans' (mod_cast Nat.le_pred_of_lt hj.2)

/-- `descPochhammer ℝ n` is convex on `[n-1, ∞)`. -/
theorem convexOn_descPochhammer_eval (n : ℕ) :
    ConvexOn ℝ (Set.Ici (n - 1 : ℝ)) (descPochhammer ℝ n).eval := by
  rcases n.eq_zero_or_pos with h_eq | _
  · simp [h_eq, convexOn_const, convex_Ici]
  · apply MonotoneOn.convexOn_of_deriv (convex_Ici (n - 1 : ℝ))
      continuous_descPochhammer_eval.continuousOn
      differentiable_descPochhammer_eval.differentiableOn
    rw [interior_Ici]
    exact monotoneOn_deriv_descPochhammer_eval n

private lemma piecewise_Ici_descPochhammer_eval_zero_eq_descFactorial (k n : ℕ) :
    (Set.Ici (n - 1 : ℝ)).piecewise (descPochhammer ℝ n).eval 0 k
      = k.descFactorial n := by
  rw [Set.piecewise, descPochhammer_eval_eq_descFactorial, ite_eq_left_iff, Set.mem_Ici, not_le,
    eq_comm, Pi.zero_apply, Nat.cast_eq_zero, Nat.descFactorial_eq_zero_iff_lt, ← @Nat.cast_lt ℝ]
  exact (sub_lt_self (n : ℝ) zero_lt_one).trans'

private lemma convexOn_piecewise_Ici_descPochhammer_eval_zero (hn : n ≠ 0) :
    ConvexOn ℝ Set.univ ((Set.Ici (n - 1 : ℝ)).piecewise (descPochhammer ℝ n).eval 0) := by
  rw [← Nat.pos_iff_ne_zero] at hn
  apply convexOn_univ_piecewise_Ici_of_monotoneOn_Ici_antitoneOn_Iic
    (convexOn_descPochhammer_eval n) (convexOn_const 0 (convex_Iic (n - 1 : ℝ)))
    (monotoneOn_descPochhammer_eval n) antitoneOn_const
  simpa [← Nat.cast_pred hn] using descPochhammer_eval_natCast_of_lt (Nat.sub_one_lt_of_lt hn)

/-- Special case of **Jensen's inequality** for `Nat.descFactorial`. -/
theorem descPochhammer_eval_le_sum_descFactorial
    {ι : Type*} {t : Finset ι} (p : ι → ℕ) (w : ι → ℝ)
    (h₀ : ∀ i ∈ t, 0 ≤ w i) (h₁ : ∑ i ∈ t, w i = 1) (h_avg : n - 1 ≤ ∑ i ∈ t, w i * p i) :
    (descPochhammer ℝ n).eval (∑ i ∈ t, w i * p i)
      ≤ ∑ i ∈ t, w i * (p i).descFactorial n := by
  rcases eq_or_ne n 0 with rfl | hn
  · simp [h₁]
  let f : ℝ → ℝ := (Set.Ici (n - 1 : ℝ)).piecewise (descPochhammer ℝ n).eval 0
  suffices h_jensen : f (∑ i ∈ t, w i • p i) ≤ ∑ i ∈ t, w i • f (p i) by
    simpa only [smul_eq_mul, f, Set.piecewise_eq_of_mem (Set.Ici (n - 1 : ℝ)) _ _ h_avg,
      piecewise_Ici_descPochhammer_eval_zero_eq_descFactorial] using h_jensen
… (16 more lines)
```

</details>

Mathlib already contains the exact Jensen inequality for binomial coefficients that Lemma 4.1 needs (`descPochhammer_eval_div_factorial_le_sum_choose`). Checking a few more names:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -n "theorem descPochhammer_eval_eq_prod_range\|theorem descPochhammer_eval_eq_descFactorial\|theorem cast_choose_eq_descPochhammer_div\|theorem descFactorial_eq_prod_range\|prod_range" Mathlib/RingTheory/Polynomial/Pochhammer.lean Mathlib/Data/Nat/Factorial/*.lean Mathlib/Data/Nat/Choose/Cast.lean 2>/dev/null | head; grep -rn "theorem exists_le_of_sum_le\|theorem exists_lt_of_sum_lt\|lemma ex …
```

**Output**

```
Mathlib/RingTheory/Polynomial/Pochhammer.lean:400:theorem descPochhammer_eval_eq_descFactorial (n k : ℕ) :
Mathlib/RingTheory/Polynomial/Pochhammer.lean:463:lemma descPochhammer_eval_eq_prod_range {R : Type*} [CommRing R] (n : ℕ) (r : R) :
Mathlib/RingTheory/Polynomial/Pochhammer.lean:467:  | succ n ih => simp [descPochhammer_succ_right, ih, ← Finset.prod_range_succ]
Mathlib/RingTheory/Polynomial/Pochhammer.lean:535:theorem cast_choose_eq_descPochhammer_div (a b : ℕ) :
Mathlib/Data/Nat/Factorial/BigOperators.lean:45:theorem factorial_eq_prod_range_add_one : ∀ n, (n)! = ∏ i ∈ range n, (i + 1)
Mathlib/Data/Nat/Factorial/BigOperators.lean:47:  | n + 1 => by rw [factorial, prod_range_succ_comm, factorial_eq_prod_range_add_one n]
Mathlib/Data/Nat/Factorial/BigOperators.lean:50:theorem _root_.Finset.prod_range_add_one_eq_factorial (n : ℕ) : ∏ i ∈ range n, (i + 1) = (n)! :=
Mathlib/Data/Nat/Factorial/BigOperators.lean:51:  factorial_eq_prod_range_add_one _ |>.symm
Mathlib/Data/Nat/Factorial/BigOperators.lean:53:theorem ascFactorial_eq_prod_range (n : ℕ) : ∀ k, n.ascFactorial k = ∏ i ∈ range k, (n + i)
Mathlib/Data/Nat/Factorial/BigOperators.lean:55:  | k + 1 => by rw [ascFactorial, prod_range_succ_comm, ascFactorial_eq_prod_range n k]
203:theorem powersetCard_mono {n} {s t : Finset α} (h : s ⊆ t) : powersetCard n s ⊆ powersetCard n t :=
244:theorem powersetCard_zero (s : Finset α) : s.powersetCard 0 = {∅} := by
256:theorem powersetCard_one (s : Finset α) :
277:theorem powersetCard_eq_filter {n} {s : Finset α} :
282:theorem powersetCard_succ_insert [DecidableEq α] {x : α} {s : Finset α} (h : x ∉ s) (n : ℕ) :
295:theorem powersetCard_self (s : Finset α) : powersetCard s.card s = {s} := by
334:theorem powersetCard_sup [DecidableEq α] (u : Finset α) (n : ℕ) (hn : n < u.card) :
369:theorem powersetCard_map {β : Type*} (f : α ↪ β) (n : ℕ) (s : Finset α) :
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 463,466p Mathlib/RingTheory/Polynomial/Pochhammer.lean; sed -n 535,538p Mathlib/RingTheory/Polynomial/Pochhammer.lean; grep -rn "theorem card_powersetCard\|theorem exists_le_card_fiber\|theorem exists_lt_card_fiber" Mathlib/ | head; grep -rn "theorem exists_le_of_sum_le\|theorem exists_lt_of_sum_lt" Mathlib/ | head
```

**Output**

```
lemma descPochhammer_eval_eq_prod_range {R : Type*} [CommRing R] (n : ℕ) (r : R) :
    (descPochhammer R n).eval r = ∏ j ∈ Finset.range n, (r - j) := by
  induction n with
  | zero => simp
theorem cast_choose_eq_descPochhammer_div (a b : ℕ) :
    (a.choose b : K) = (descPochhammer K b).eval ↑a / b ! := by
  rw [eq_div_iff_mul_eq (cast_ne_zero.2 b.factorial_ne_zero : (b ! : K) ≠ 0), ← cast_mul,
    mul_comm, ← descFactorial_eq_factorial_mul_choose, descPochhammer_eval_eq_descFactorial]
Mathlib/Combinatorics/Pigeonhole.lean:218:theorem exists_lt_card_fiber_of_nsmul_lt_card_of_maps_to (hf : ∀ a ∈ s, f a ∈ t)
Mathlib/Combinatorics/Pigeonhole.lean:230:theorem exists_lt_card_fiber_of_mul_lt_card_of_maps_to (hf : ∀ a ∈ s, f a ∈ t)
Mathlib/Combinatorics/Pigeonhole.lean:257:theorem exists_le_card_fiber_of_nsmul_le_card_of_maps_to (hf : ∀ a ∈ s, f a ∈ t) (ht : t.Nonempty)
Mathlib/Combinatorics/Pigeonhole.lean:266:theorem exists_le_card_fiber_of_mul_le_card_of_maps_to (hf : ∀ a ∈ s, f a ∈ t) (ht : t.Nonempty)
Mathlib/Combinatorics/Pigeonhole.lean:373:theorem exists_lt_card_fiber_of_nsmul_lt_card (hb : card β • b < card α) :
Mathlib/Combinatorics/Pigeonhole.lean:386:theorem exists_lt_card_fiber_of_mul_lt_card (hn : card β * n < card α) :
Mathlib/Combinatorics/Pigeonhole.lean:414:theorem exists_le_card_fiber_of_nsmul_le_card [Nonempty β] (hb : card β • b ≤ card α) :
Mathlib/Combinatorics/Pigeonhole.lean:424:theorem exists_le_card_fiber_of_mul_le_card [Nonempty β] (hn : card β * n ≤ card α) :
Mathlib/Data/Multiset/Powerset.lean:272:theorem card_powersetCard (n : ℕ) (s : Multiset α) :
Mathlib/Data/Finset/Powerset.lean:209:theorem card_powersetCard (n : ℕ) (s : Finset α) :
Mathlib/Basic/ENNReal/BigOperators.lean:134:theorem exists_le_of_sum_le {s : Finset α} (hs : s.Nonempty) {f g : α → ℝ≥0∞}
Mathlib/Data/ENat/BigOperators.lean:92:theorem exists_le_of_sum_le {s : Finset α} (hs : s.Nonempty) {f g : α → ℕ∞}
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Sec4.lean</summary>

```lean
/-
# Section 4: Big blue steps

* `fact_4_2`: the lower bound in Fact 4.2, `σ^b C(a,b) exp(-b²/(σa)) ≤ C(σa, b)`.
* `exists_blueBook_of_clique`: the core of the proof of Lemma 4.1 (averaging over random
  `b`-subsets `S` of a blue clique `U`, using convexity).
* `lemma_4_1`: Lemma 4.1 in explicit form (the numerical conditions, which hold for large `ℓ`,
  are hypotheses here and are checked in `Book/Asymptotics.lean`).
-/
import ExponentialRamsey.Book.Run

namespace ExponentialRamsey

open Finset Real

/-! ### Fact 4.2 -/

/-- The generalised binomial coefficient `C(x, b) = x(x-1)⋯(x-b+1)/b!` for real `x`. -/
noncomputable def gbinom (x : ℝ) (b : ℕ) : ℝ := (descPochhammer ℝ b).eval x / b.factorial

theorem gbinom_natCast (a b : ℕ) : gbinom a b = a.choose b := by
  rw [gbinom, Nat.cast_choose_eq_descPochhammer_div]

theorem gbinom_eq_prod (x : ℝ) (b : ℕ) :
    gbinom x b = (∏ j ∈ range b, (x - j)) / b.factorial := by
  rw [gbinom, descPochhammer_eval_eq_prod_range]

/-- `e^{-2x} ≤ 1 - x` for `0 ≤ x ≤ 1/2`. -/
theorem exp_neg_two_mul_le {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1 / 2) : exp (-2 * x) ≤ 1 - x := by
  have hpos : 0 < 1 + 2 * x := by linarith
  have h : 1 + 2 * x ≤ exp (2 * x) := by linarith [add_one_le_exp (2 * x)]
  have h2 : exp (-2 * x) ≤ 1 / (1 + 2 * x) := by
    rw [show -2 * x = -(2 * x) by ring, exp_neg, ← one_div]
    exact one_div_le_one_div_of_le hpos h
  refine h2.trans ?_
  rw [div_le_iff₀ hpos]
  nlinarith

/-- [paper: Fact 4.2] (lower bound) If `b ≤ σa/2` then
`σ^b C(a,b) exp(-b²/(σa)) ≤ C(σa, b)`. -/
theorem fact_4_2 {a b : ℕ} {σ : ℝ} (hσ0 : 0 < σ) (hσ1 : σ ≤ 1) (hb : (b : ℝ) ≤ σ * a / 2) :
    σ ^ b * a.choose b * exp (-(b : ℝ) ^ 2 / (σ * a)) ≤ gbinom (σ * a) b := by
  rcases Nat.eq_zero_or_pos b with rfl | hbpos
  · simp [gbinom_eq_prod]
  have ha : (0 : ℝ) < a := by
    have : (0 : ℝ) < b := by exact_mod_cast hbpos
    by_contra h
    push Not at h
    nlinarith
  have hσa : 0 < σ * a := mul_pos hσ0 ha
  rw [← gbinom_natCast, gbinom_eq_prod, gbinom_eq_prod]
  -- compare the products factor by factor
  have hfac : ∀ j ∈ range b,
      σ * ((a : ℝ) - j) * exp (-2 * j / (σ * a)) ≤ σ * a - j := by
    intro j hj
    rw [Finset.mem_range] at hj
    have hjb : (j : ℝ) < b := by exact_mod_cast hj
    have hx0 : 0 ≤ (j : ℝ) / (σ * a) := by positivity
    have hx1 : (j : ℝ) / (σ * a) ≤ 1 / 2 := by
      rw [div_le_iff₀ hσa]; linarith
… (259 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && MAXLINES=150 tools/check.sh ExponentialRamsey.Book.Sec4
```

**Output**

```
error: ExponentialRamsey/Book/Sec4.lean:80:16: Function expected at
  prod_le_prod hnonneg
but this term has type
  ∏ i ∈ range b, 0 ≤ ∏ i ∈ range b, σ * (↑a - ↑i) * rexp (-2 * ↑i / (σ * ↑a))

Note: Expected a function because this term is being applied to the argument
  hfac
error: ExponentialRamsey/Book/Sec4.lean:42:76: unsolved goals
case inr
a b : ℕ
σ : ℝ
hσ0 : 0 < σ
hσ1 : σ ≤ 1
hb : ↑b ≤ σ * ↑a / 2
hbpos : b > 0
ha : 0 < ↑a
hσa : 0 < σ * ↑a
hfac : ∀ j ∈ range b, σ * (↑a - ↑j) * rexp (-2 * ↑j / (σ * ↑a)) ≤ σ * ↑a - ↑j
hnonneg : ∀ j ∈ range b, 0 ≤ σ * (↑a - ↑j) * rexp (-2 * ↑j / (σ * ↑a))
⊢ σ ^ b * ((∏ j ∈ range b, (↑a - ↑j)) / ↑b.factorial) * rexp (-↑b ^ 2 / (σ * ↑a)) ≤
--
error: ExponentialRamsey/Book/Sec4.lean:144:28: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  (#?s).choose ?n
in the target expression
  #({i ∈ powersetCard b U | ∀ s ∈ i, Gᶜ.Adj s v}) = (∑ i ∈ U, if Gᶜ.Adj i v then 1 else 0).choose b

V : Type u_1
inst✝¹ : DecidableEq V
G : SimpleGraph V
inst✝ : DecidableRel G.Adj
U X' : Finset V
b : ℕ
v : V
x✝ : v ∈ X'
--
error: ExponentialRamsey/Book/Sec4.lean:199:6: linarith failed to find a contradiction
V : Type u_1
inst✝¹ : DecidableEq V
G : SimpleGraph V
inst✝ : DecidableRel G.Adj
… (22 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command ❌</summary>

```bash
cd /home/user/Final_Project/lean/.lake/packages/mathlib && grep -n "theorem prod_le_prod\b\|theorem prod_le_prod " -r Mathlib/Algebra/Order/BigOperators/Ring/Finset.lean | head -3; sed -n "$(grep -n 'theorem prod_le_prod ' Mathlib/Algebra/Order/BigOperators/Ring/Finset.lean | head -1 | cut -d: -f1),+4p" Mathlib/Algebra/Order/BigOperators/Ring/Finset.lean
```

**Output**

```
Exit code 1
sed: -e expression #1, char 1: unknown command: `,'
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean/.lake/packages/mathlib && grep -rn "lemma prod_le_prod\b\|theorem prod_le_prod\b\|lemma prod_le_prod \|theorem prod_le_prod " Mathlib/Algebra/Order/BigOperators/ | head -5
```

**Output**

```
Mathlib/Algebra/Order/BigOperators/GroupWithZero/Finset.lean:41:lemma prod_le_prod₀ (h0 : ∀ i ∈ s, 0 ≤ f i) (h1 : ∀ i ∈ s, f i ≤ g i) :
Mathlib/Algebra/Order/BigOperators/Group/Finset.lean:121:theorem prod_le_prod [MulLeftMono N] (h : ∀ i ∈ s, f i ≤ g i) : ∏ i ∈ s, f i ≤ ∏ i ∈ s, g i :=
Mathlib/Algebra/Order/BigOperators/Group/List.lean:73:lemma prod_le_prod [Preorder M] [MulRightMono M]
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec4.lean'; s=open(p).read()
s=s.replace("have hprod := Finset.prod_le_prod hnonneg hfac","have hprod := Finset.prod_le_prod₀ hnonneg hfac")
s=s.replace("""  simp_rw [commonBlue, Finset.card_filter]
  rw [Finset.sum_comm]""","""  have h1 : ∀ S : Finset V, #(commonBlue G S X') =
      ∑ v ∈ X', if (∀ s ∈ S, Gᶜ.Adj s v) then 1 else 0 := fun S => Finset.card_filter _ _
  simp_rw [h1]
  rw [Finset.sum_comm]""")
# ha hypothesis
s=s.replace("""    (hσ₀ : 0 < σ₀) (hσ₀μ : σ₀ ≤ μ - a / #X) (hb : (b : ℝ) ≤ σ₀ * a / 2)
    (hXa : a < #X) :
    ∃ S T,""","""    (hσ₀ : 0 < σ₀) (hσ₀μ : σ₀ ≤ μ - a / #X) (hb : (b : ℝ) ≤ σ₀ * a / 2)
    (hXa : a < #X) (ha0 : 0 < a) :
    ∃ S T,""")
i=s.index("  have ha : (0 : ℝ) < a := by\n    have : (0 : ℝ) < σ₀ * a / 2 * 2")
j=s.index("  -- Total number of blue edges")
s=s[:i]+"  have ha : (0 : ℝ) < a := by exact_mod_cast ha0\n"+s[j:]
s=s.replace("have hJ := jensen_choose G X' hX'ne d b","have hJ := jensen_choose X' hX'ne d b")
s=s.replace("""    (hσ₀ : 0 < σ₀) (hσ₀μ : σ₀ ≤ μ - a / #X) (hb : (b : ℝ) ≤ σ₀ * a / 2) (hXa : a < #X)
    (hnum""","""    (hσ₀ : 0 < σ₀) (hσ₀μ : σ₀ ≤ μ - a / #X) (hb : (b : ℝ) ≤ σ₀ * a / 2) (hXa : a < #X)
    (ha0 : 0 < a) (hnum""")
s=s.replace("(fun u hu => (Finset.mem_filter.1 (hUW hu)).2) hσ₀ hσ₀μ hb hXa\n","(fun u hu => (Finset.mem_filter.1 (hUW hu)).2) hσ₀ hσ₀μ hb hXa ha0\n")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=150 tools/check.sh ExponentialRamsey.Book.Sec4
```

**Output**

```
error: ExponentialRamsey/Book/Sec4.lean:94:6: linarith failed to find a contradiction
case inr.h1
a b : ℕ
σ : ℝ
hσ0 : 0 < σ
hσ1 : σ ≤ 1
hb : ↑b ≤ σ * ↑a / 2
hbpos : b > 0
ha : 0 < ↑a
hσa : 0 < σ * ↑a
hfac : ∀ j ∈ range b, σ * (↑a - ↑j) * rexp (-2 * ↑j / (σ * ↑a)) ≤ σ * ↑a - ↑j
hnonneg : ∀ j ∈ range b, 0 ≤ σ * (↑a - ↑j) * rexp (-2 * ↑j / (σ * ↑a))
hprod : (σ ^ b * ∏ x ∈ range b, (↑a - ↑x)) * rexp (∑ x ∈ range b, -2 * ↑x / (σ * ↑a)) ≤ ∏ i ∈ range b, (σ * ↑a - ↑i)
--
failed
error: ExponentialRamsey/Book/Sec4.lean:152:23: Type mismatch
  mem_filter.mpr ⟨hSU hx, ?m.140⟩
has type
  x ∈ filter ?m.131 U
but is expected to have type
  x ∈ U ∧ Gᶜ.Adj x v
error: ExponentialRamsey/Book/Sec4.lean:152:52: Application type mismatch: The argument
  h x hx
has type
  Gᶜ.Adj x v
but is expected to have type
  ?m.131 x
in the application
  ⟨hSU hx, h x hx⟩
error: ExponentialRamsey/Book/Sec4.lean:155:39: Application type mismatch: The argument
  hS hx
has type
  x ∈ U ∧ Gᶜ.Adj x v
but is expected to have type
  v ∈ filter (Gᶜ.Adj x) (?m.183 x hx)
in the application
  mem_filter.mp (hS hx)
error: ExponentialRamsey/Book/Sec4.lean:200:6: No goals to be solved
Some required targets logged failures:
- ExponentialRamsey.Book.Sec4
… (1 more lines)
```

</details>

<details><summary>⚙️ <b>Read</b> — Read lean/ExponentialRamsey/Book/Sec4.lean</summary>


**Output**

```
84	    rw [← Finset.sum_div, ← Finset.mul_sum]
85	    have := Finset.sum_range_id_mul_two b
86	    have h' : (∑ j ∈ range b, (j : ℝ)) * 2 = b * (b - 1) := by
87	      rw [← Nat.cast_sum]
88	      rcases Nat.eq_zero_or_pos b with h | h
89	      · simp [h]
90	      have : ((∑ i ∈ range b, i) * 2 : ℕ) = b * (b - 1) := this
91	      have hcast : (((∑ i ∈ range b, i) * 2 : ℕ) : ℝ) = ((b * (b - 1) : ℕ) : ℝ) := by
92	        rw [this]
93	      push_cast [Nat.cast_sub (show 1 ≤ b from h)] at hcast
94	      linarith
95	    rw [show (-2 : ℝ) * ∑ j ∈ range b, (j : ℝ) = -((∑ j ∈ range b, (j : ℝ)) * 2) by ring, h']
96	  rw [hsum] at hprod
97	  have hexp : exp (-(b : ℝ) ^ 2 / (σ * a)) ≤ exp (-((b : ℝ) * (b - 1)) / (σ * a)) := by
98	    apply exp_le_exp.2
99	    apply div_le_div_of_nonneg_right _ hσa.le
100	    nlinarith
101	  have hfact : (0 : ℝ) < b.factorial := by exact_mod_cast Nat.factorial_pos b
102	  have hP : 0 ≤ ∏ j ∈ range b, ((a : ℝ) - j) := by
103	    apply Finset.prod_nonneg
```

</details>

Still on Section 4 (Lemma 4.1 and the binomial estimate): fixing the last few compile errors.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec4.lean'; s=open(p).read()
s=s.replace("""    have h' : (∑ j ∈ range b, (j : ℝ)) * 2 = b * (b - 1) := by
      rw [← Nat.cast_sum]
      rcases""","""    have h' : (∑ j ∈ range b, (j : ℝ)) * 2 = b * (b - 1) := by
      rcases""")
s=s.replace("""  simp only [Finset.mem_filter, Finset.mem_powersetCard, Finset.subset_iff]
  constructor
  · rintro ⟨⟨hSU, hS⟩, h⟩
    exact ⟨fun x hx => Finset.mem_filter.2 ⟨hSU hx, h x hx⟩, hS⟩
  · rintro ⟨hS, hc⟩
    exact ⟨⟨fun x hx => (Finset.mem_filter.1 (hS hx)).1, hc⟩,
      fun x hx => (Finset.mem_filter.1 (hS hx)).2⟩""","""  simp only [Finset.mem_filter, Finset.mem_powersetCard, Finset.subset_iff]
  constructor
  · rintro ⟨⟨hSU, hS⟩, h⟩
    exact ⟨fun x hx => ⟨hSU hx, h x hx⟩, hS⟩
  · rintro ⟨hS, hc⟩
    exact ⟨⟨fun x hx => (hS hx).1, hc⟩, fun x hx => (hS hx).2⟩""")
open(p,'w').write(s)
EOF
sed -n 190,202p ExponentialRamsey/Book/Sec4.lean
```

**Output**

```
set d : V → ℕ := fun v => #(U.filter fun u => Gᶜ.Adj u v) with hd
  have ha : (0 : ℝ) < a := by exact_mod_cast ha0
  -- Total number of blue edges between `U` and `X'`
  have hsum_d : (a : ℝ) * (μ * #X - a) ≤ ∑ v ∈ X', (d v : ℝ) := by
    have h1 : ∑ v ∈ X', (d v : ℝ) = ∑ u ∈ U, (#(blueNbhd G u X') : ℝ) := by
      simp_rw [hd, blueNbhd, Finset.card_filter]
      push_cast
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun v _ => ?_
      rfl
    rw [h1]
    have h2 : ∀ u ∈ U, μ * #X - a ≤ (#(blueNbhd G u X') : ℝ) := by
      intro u hu
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec4.lean'; s=open(p).read()
s=s.replace("""      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun v _ => ?_
      rfl
    rw [h1]""","""      rw [Finset.sum_comm]
    rw [h1]""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=150 tools/check.sh ExponentialRamsey.Book.Sec4
```

**Output**

```
Build completed successfully (18410 jobs).
```

</details>

Section 4's core is proved: Fact 4.2 and Lemma 4.1 in explicit form. Next is the step-counting bookkeeping: Lemma 4.3 and Observation 4.4, which track how A and B grow.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean/.lake/packages/mathlib && grep -rn "card_lt_of_cliqueFree\|theorem IsClique.card_le_of_cliqueFree\|cliqueFree_iff" Mathlib/Combinatorics/SimpleGraph/Clique.lean | head -5
```

**Output**

```
395:theorem not_cliqueFree_iff_top_isContained (n : ℕ) : ¬G.CliqueFree n ↔ completeGraph (Fin n) ⊑ G :=
398:theorem cliqueFree_iff_free_top_fin : G.CliqueFree n ↔ (completeGraph (Fin n)).Free G :=
399:  not_cliqueFree_iff_top_isContained n |>.not_right
401:alias ⟨CliqueFree.free_top_fin, _⟩ := cliqueFree_iff_free_top_fin
403:theorem cliqueFree_iff_isEmpty_copy_top_fin {n : ℕ} :
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Count.lean</summary>

```lean
/-
# Section 4: counting the steps

* how `|A|` and `|B|` grow during the algorithm;
* [paper: Observation 4.4] `|R| ≤ k`, `|B| + |S| ≤ ℓ`, `|D| ≤ k + ℓ + 1`;
* [paper: Lemma 4.3] `|B| ≤ ℓ^{3/4}`, given that every big blue step adds at least `ℓ^{1/4}`
  vertices to `B` (which is what Lemma 4.1 provides).
-/
import ExponentialRamsey.Book.Sec4

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

/-- A clique in a `K_k`-free graph has fewer than `k` vertices. -/
theorem card_lt_of_cliqueFree {k : ℕ} (hG : G.CliqueFree k) {s : Finset V}
    (hs : G.IsClique (s : Set V)) : #s < k := by
  by_contra h
  push Not at h
  obtain ⟨t, -, ht⟩ := (show HasClique G #s s from ⟨s, subset_rfl, ⟨hs, rfl⟩⟩).of_le h
  exact hG t ht

/-- A general accumulation principle: if a quantity `f` grows by at least `c i` in every step
`i ∈ T`, and never decreases, then `∑_{i ∈ T} c i + f 0 ≤ f m`. -/
theorem sum_le_of_accumulate (f c : ℕ → ℕ) (T : Finset ℕ) (m : ℕ) (hT : T ⊆ Icc 1 m)
    (hstep : ∀ i ∈ Icc 1 m, f (i - 1) + (if i ∈ T then c i else 0) ≤ f i) :
    ∑ i ∈ T, c i + f 0 ≤ f m := by
  classical
  have key : ∀ n ≤ m, ∑ i ∈ T.filter (· ≤ n), c i + f 0 ≤ f n := by
    intro n
    induction n with
    | zero =>
      intro _
      have : T.filter (· ≤ 0) = ∅ := by
        ext i
        simp only [Finset.mem_filter, Finset.notMem_empty, iff_false, not_and, nonpos_iff_eq_zero]
        intro hi h0
        have := Finset.mem_Icc.1 (hT hi)
        omega
      simp [this]
    | succ n ih =>
      intro hn
      have h1 := ih (by omega)
      have h2 := hstep (n + 1) (Finset.mem_Icc.2 ⟨by omega, hn⟩)
      simp only [Nat.add_sub_cancel] at h2
      have hsplit : T.filter (· ≤ n + 1) =
          if n + 1 ∈ T then insert (n + 1) (T.filter (· ≤ n)) else T.filter (· ≤ n) := by
        ext i
        split_ifs with h
        · simp only [Finset.mem_filter, Finset.mem_insert]
          constructor
          · rintro ⟨hi, hle⟩
            rcases Nat.lt_or_ge i (n + 1) with h' | h'
            · exact Or.inr ⟨hi, by omega⟩
            · exact Or.inl (by omega)
          · rintro (rfl | ⟨hi, hle⟩)
            · exact ⟨h, le_rfl⟩
            · exact ⟨hi, by omega⟩
… (246 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && MAXLINES=150 tools/check.sh ExponentialRamsey.Book.Count
```

**Output**

```
error: ExponentialRamsey/Book/Count.lean:34:11: unsolved goals
case zero
f c : ℕ → ℕ
T : Finset ℕ
m : ℕ
hT : T ⊆ Icc 1 m
hstep : ∀ i ∈ Icc 1 m, (f (i - 1) + if i ∈ T then c i else 0) ≤ f i
a✝ : 0 ≤ m
this : {x ∈ T | x ≤ 0} = ∅
⊢ 0 ∈ T → c 0 = 0
warning: ExponentialRamsey/Book/Count.lean:42:12: This simp argument is unused:
  this

--
error: ExponentialRamsey/Book/Count.lean:164:2: Type mismatch: After simplification, term
  this
 has type
  @LE.le ℕ instLENat (#(redSteps k ℓ μ ini) + #(state k ℓ μ ini 0).A) #(state k ℓ μ ini (finalStep k ℓ μ ini)).A
but is expected to have type
  @LE.le ℕ instLENat (#(redSteps k ℓ μ ini) + #ini.A) #(state k ℓ μ ini (finalStep k ℓ μ ini)).A
warning: ExponentialRamsey/Book/Count.lean:190:14: `if_neg` has been deprecated: Use `ite_eq_right` instead

Hint: Replace the deprecated name:
  i̵f̵_̵n̵e̵g̵i̲t̲e̲_̲e̲q̲_̲r̲i̲g̲h̲t̲
warning: ExponentialRamsey/Book/Count.lean:190:27: `if_neg` has been deprecated: Use `ite_eq_right` instead

Hint: Replace the deprecated name:
--
error: ExponentialRamsey/Book/Count.lean:192:2: Type mismatch: After simplification, term
  this
 has type
  @LE.le ℕ instLENat
    (∑ i ∈ bigBlueSteps k ℓ μ ini ∪ densitySteps k ℓ μ ini, addedB k ℓ μ ini i + #(state k ℓ μ ini 0).B)
    #(state k ℓ μ ini (finalStep k ℓ μ ini)).B
but is expected to have type
  @LE.le ℕ instLENat (∑ i ∈ bigBlueSteps k ℓ μ ini ∪ densitySteps k ℓ μ ini, addedB k ℓ μ ini i + #ini.B)
    #(state k ℓ μ ini (finalStep k ℓ μ ini)).B
warning: ExponentialRamsey/Book/Count.lean:209:23: `if_pos` has been deprecated: Use `ite_eq_left` instead

Hint: Replace the deprecated name:
… (17 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Count.lean'; s=open(p).read()
s=s.replace("""        have := Finset.mem_Icc.1 (hT hi)
        omega
      simp [this]""","""        have := Finset.mem_Icc.1 (hT hi)
        omega
      rw [this, Finset.sum_empty, zero_add]""")
s=s.replace("""    (fun i hi => card_A_step hi)
  simpa using this""","""    (fun i hi => card_A_step hi)
  simpa [state_zero] using this""")
s=s.replace("""        omega)
  simpa using this""","""        omega)
  simpa [state_zero] using this""")
s=s.replace("""  · subst hℓ
    have : b * #(bigBlueSteps k 0 μ ini) = 0 := by omega
    rcases Nat.mul_eq_zero.1 this with h | h
    · simp at hbℓ; norm_num [h] at hbℓ; exact absurd hbℓ (by norm_num)
    · simp [h]""","""  · subst hℓ; omega""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=150 tools/check.sh ExponentialRamsey.Book.Count
```

**Output**

```
Build completed successfully (18412 jobs).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -i 's/^import ExponentialRamsey.Book.Run$/import ExponentialRamsey.Book.Run\nimport ExponentialRamsey.Book.Sec4\nimport ExponentialRamsey.Book.Count/' lean/ExponentialRamsey.lean && git add -A && git commit -q -m "Section 4: Fact 4.2, Lemma 4.1, Lemma 4.3, Observation 4.4

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; git log --oneline | head -1
```

**Output**

```
6c4dab7 Section 4: Fact 4.2, Lemma 4.1, Lemma 4.3, Observation 4.4
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Height.lean</summary>

```lean
/-
# The parameters `ε`, `q_h`, `α_h` and the height `h(p)`

Basic properties of the quantities defined in (6) and (7), and Observation 5.7.
-/
import ExponentialRamsey.Book.Defs

namespace ExponentialRamsey

open Real

section Eps

variable {k : ℕ}

theorem eps_pos (hk : 1 ≤ k) : 0 < eps k :=
  Real.rpow_pos_of_pos (by exact_mod_cast hk) _

theorem eps_le_one (hk : 1 ≤ k) : eps k ≤ 1 :=
  Real.rpow_le_one_of_one_le_of_nonpos (by exact_mod_cast hk) (by norm_num)

theorem eps_nonneg : 0 ≤ eps k := Real.rpow_nonneg (Nat.cast_nonneg _) _

/-- `ε^{1/2} = k^{-1/8}`. -/
theorem eps_rpow_half : eps k ^ (1 / 2 : ℝ) = (k : ℝ) ^ (-(1 / 8 : ℝ)) := by
  rw [eps, ← Real.rpow_mul (Nat.cast_nonneg _)]; norm_num

/-- `ε^{-1/2} = k^{1/8}`. -/
theorem eps_rpow_neg_half : eps k ^ (-(1 / 2 : ℝ)) = (k : ℝ) ^ (1 / 8 : ℝ) := by
  rw [eps, ← Real.rpow_mul (Nat.cast_nonneg _)]; norm_num

theorem eps_rpow_neg_half_mul_rpow_half (hk : 1 ≤ k) :
    eps k ^ (-(1 / 2 : ℝ)) * eps k ^ (1 / 2 : ℝ) = 1 := by
  rw [← Real.rpow_add (eps_pos hk)]; norm_num

theorem eps_rpow_neg_half_mul_self (hk : 1 ≤ k) :
    eps k ^ (-(1 / 2 : ℝ)) * eps k = eps k ^ (1 / 2 : ℝ) := by
  conv_lhs => rw [show eps k = eps k ^ (1 : ℝ) by simp]
  rw [← Real.rpow_add (eps_pos hk)]; norm_num

end Eps

section Q

variable {k : ℕ} {p₀ : ℝ}

theorem qh_zero : qh k p₀ 0 = p₀ := by simp [qh]

theorem qh_succ_sub (h : ℕ) : qh k p₀ (h + 1) - qh k p₀ h = alpha k (h + 1) := by
  simp only [qh, alpha, Nat.add_sub_cancel, pow_succ]
  ring

theorem qh_sub_pred {h : ℕ} (hh : 1 ≤ h) : qh k p₀ h - qh k p₀ (h - 1) = alpha k h := by
  obtain ⟨h, rfl⟩ := Nat.exists_eq_add_of_le hh
  rw [add_comm, Nat.add_sub_cancel, qh_succ_sub]

theorem alpha_pos (hk : 1 ≤ k) (h : ℕ) : 0 < alpha k h := by
  have := eps_pos hk
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  unfold alpha; positivity
… (197 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=150 tools/check.sh ExponentialRamsey.Book.Height
```

**Output**

```
error: ExponentialRamsey/Book/Height.lean:39:6: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  eps k ^ ?y * eps k ^ ?z
in the target expression
  (eps k ^ 1) ^ (-(1 / 2)) * eps k ^ 1 = eps k ^ (1 / 2)

k : ℕ
hk : 1 ≤ k
⊢ (eps k ^ 1) ^ (-(1 / 2)) * eps k ^ 1 = eps k ^ (1 / 2)
warning: ExponentialRamsey/Book/Height.lean:69:26: Variable name `hh` is not explicitly referenced.

Hint: The binding can be removed (if unused) or named `_` (if used implicitly). Alternatively, prefix the name with `_` to silence this warning:
  [apply] _hh

--
error: ExponentialRamsey/Book/Height.lean:82:2: No goals to be solved
error: ExponentialRamsey/Book/Height.lean:100:2: No goals to be solved
warning: ExponentialRamsey/Book/Height.lean:138:14: `dif_pos` has been deprecated: Use `dite_eq_left` instead

Hint: Replace the deprecated name:
  d̵i̵f̵_̵p̵o̵s̵d̲i̲t̲e̲_̲e̲q̲_̲l̲e̲f̲t̲
error: ExponentialRamsey/Book/Height.lean:139:2: No goals to be solved
error: ExponentialRamsey/Book/Height.lean:158:46: Application type mismatch: The argument
  hp
has type
  p ≤ qh k p₀ (h + 1)
but is expected to have type
  ?m.54 ?m.57
in the application
  Nat.find_min' ?m.56 hp
error: ExponentialRamsey/Book/Height.lean:217:13: Unknown constant `Real.exp_le_one_div_one_sub_of_lt_one`
error: ExponentialRamsey/Book/Height.lean:213:92: unsolved goals
x : ℝ
h0 : 0 ≤ x
h1 : x ≤ 1
hy : x / 2 < 1
⊢ rexp (x / 2) ≤ 1 + x
Some required targets logged failures:
- ExponentialRamsey.Book.Height
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean/.lake/packages/mathlib && grep -rn "theorem exp_bound_div_one_sub_of_interval\|lemma exp_bound_div_one_sub_of_interval\|theorem exp_le_one_div\|one_sub_div_le_exp\|lemma exp_le_inv_one_sub" Mathlib/Analysis/SpecialFunctions/ Mathlib/Analysis/Complex/ 2>/dev/null | head
```

**Output**

```
Mathlib/Analysis/Complex/Exponential.lean:629:theorem exp_bound_div_one_sub_of_interval' {x : ℝ} (h1 : 0 < x) (h2 : x < 1) :
Mathlib/Analysis/Complex/Exponential.lean:646:theorem exp_bound_div_one_sub_of_interval {x : ℝ} (h1 : 0 ≤ x) (h2 : x < 1) :
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -n 646,648p .lake/packages/mathlib/Mathlib/Analysis/Complex/Exponential.lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Height.lean'; s=open(p).read()
s=s.replace("""  conv_lhs => rw [show eps k = eps k ^ (1 : ℝ) by simp]
  rw [← Real.rpow_add (eps_pos hk)]; norm_num""","""  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  rw [eps_rpow_neg_half, eps_rpow_half, eps, ← Real.rpow_add hk']; norm_num""")
s=s.replace("""  simp only [alpha, qh]
  field_simp
  ring
""","""  simp only [alpha, qh]
  field_simp
""")
s=s.replace("""  rw [show h + j - 1 = (h - 1) + j by omega, pow_add]
  ring
""","""  rw [show h + j - 1 = (h - 1) + j by omega, pow_add]
""")
s=s.replace("""  rw [height, dif_pos (exists_le_qh hk p)]
  congr 1
""","""  rw [height, dif_pos (exists_le_qh hk p)]
""")
s=s.replace("""  obtain ⟨h, rfl⟩ := Nat.exists_eq_add_of_le hh
  rw [add_comm] at hp ⊢
  exact Nat.add_le_add_right (Nat.find_min' _ hp) 1""","""  obtain ⟨h, rfl⟩ := Nat.exists_eq_add_of_le hh
  rw [add_comm] at hp
  have := Nat.find_min' (exists_le_qh (p₀ := p₀) hk p) hp
  omega""")
s=s.replace("""  have h2 := Real.exp_le_one_div_one_sub_of_lt_one hy  -- may need fallback
  refine h2.trans ?_""","""  have h2 := Real.exp_bound_div_one_sub_of_interval (by linarith : 0 ≤ x / 2) hy
  refine h2.trans ?_""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=150 tools/check.sh ExponentialRamsey.Book.Height
```

**Output**

```
theorem exp_bound_div_one_sub_of_interval {x : ℝ} (h1 : 0 ≤ x) (h2 : x < 1) :
    Real.exp x ≤ 1 / (1 - x) := by
  rcases eq_or_lt_of_le h1 with (rfl | h1)
error: ExponentialRamsey/Book/Height.lean:70:58: unsolved goals
k : ℕ
p₀ : ℝ
h : ℕ
hh : 1 ≤ h
hk : 1 ≤ k
hk' : ↑k ≠ 0
⊢ eps k * (1 + eps k) ^ (h - 1) = eps k * (↑k * p₀ + ((1 + eps k) ^ (h - 1) - 1) - ↑k * p₀ + 1)
error: ExponentialRamsey/Book/Height.lean:81:2: No goals to be solved
error: ExponentialRamsey/Book/Height.lean:88:53: unsolved goals
k h : ℕ
hh : 1 ≤ h
j : ℕ
⊢ eps k * ((1 + eps k) ^ (h - 1) * (1 + eps k) ^ j) / ↑k = (1 + eps k) ^ j * (eps k * (1 + eps k) ^ (h - 1) / ↑k)
error: ExponentialRamsey/Book/Height.lean:98:2: No goals to be solved
warning: ExponentialRamsey/Book/Height.lean:136:14: `dif_pos` has been deprecated: Use `dite_eq_left` instead

Hint: Replace the deprecated name:
  d̵i̵f̵_̵p̵o̵s̵d̲i̲t̲e̲_̲e̲q̲_̲l̲e̲f̲t̲
Some required targets logged failures:
- ExponentialRamsey.Book.Height
error: build failed
```

</details>

<details><summary>⚙️ <b>Read</b> — Read lean/ExponentialRamsey/Book/Height.lean</summary>


**Output**

```
66	theorem alpha_one : alpha k 1 = eps k / k := by simp [alpha]
67	
68	/-- `α_h = ε (q_{h-1} - q_0 + 1/k)`, used in Observation 5.7. -/
69	theorem alpha_eq {h : ℕ} (hh : 1 ≤ h) (hk : 1 ≤ k) :
70	    alpha k h = eps k * (qh k p₀ (h - 1) - p₀ + 1 / k) := by
71	  have hk' : (k : ℝ) ≠ 0 := by positivity
72	  simp only [alpha, qh]
73	  field_simp
74	
75	theorem alpha_mono (hk : 1 ≤ k) {h h' : ℕ} (hhh : h ≤ h') : alpha k h ≤ alpha k h' := by
76	  unfold alpha
77	  have := eps_pos hk
78	  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
79	  gcongr
80	  · linarith
81	  · omega
82	
83	theorem alpha_le_alpha_succ (hk : 1 ≤ k) (h : ℕ) : alpha k h ≤ alpha k (h + 1) :=
84	  alpha_mono hk (Nat.le_succ h)
85	
86	/-- `α_{h+j} = (1+ε)^j α_h` for `h ≥ 1`. -/
87	theorem alpha_add {h : ℕ} (hh : 1 ≤ h) (j : ℕ) :
88	    alpha k (h + j) = (1 + eps k) ^ j * alpha k h := by
89	  unfold alpha
90	  rw [show h + j - 1 = (h - 1) + j by omega, pow_add]
91	
92	theorem qh_mono (hk : 1 ≤ k) {h h' : ℕ} (hhh : h ≤ h') : qh k p₀ h ≤ qh k p₀ h' := by
93	  unfold qh
94	  have := eps_pos hk
95	  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
96	  gcongr
97	  · linarith
98	  · exact hhh
99	
100	theorem strictMono_qh (hk : 1 ≤ k) : StrictMono (qh k p₀) := by
```

</details>

Working through compile errors in the height-function lemmas (Observation 5.7); nearly there.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Height.lean'; s=open(p).read()
s=s.replace("""  simp only [alpha, qh]
  field_simp

theorem alpha_mono""","""  simp only [alpha, qh]
  field_simp
  ring

theorem alpha_mono""")
s=s.replace("""  gcongr
  · linarith
  · omega

theorem alpha_le_alpha_succ""","""  gcongr
  linarith

theorem alpha_le_alpha_succ""")
s=s.replace("""  rw [show h + j - 1 = (h - 1) + j by omega, pow_add]

theorem qh_mono""","""  rw [show h + j - 1 = (h - 1) + j by omega, pow_add]
  ring

theorem qh_mono""")
s=s.replace("""  gcongr
  · linarith
  · exact hhh

theorem strictMono_qh""","""  gcongr
  linarith

theorem strictMono_qh""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=150 tools/check.sh ExponentialRamsey.Book.Height
```

**Output**

```
Build completed successfully (18408 jobs).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean/.lake/packages/mathlib && grep -rn "theorem sq_sum_le_card_mul_sum_sq\|lemma sq_sum_le_card_mul_sum_sq\|theorem inner_mul_le_norm_mul_norm" Mathlib/ | head -3
```

**Output**

```
Mathlib/Algebra/Order/Chebyshev.lean:140:theorem sq_sum_le_card_mul_sum_sq : (∑ i ∈ s, f i) ^ 2 ≤ #s * ∑ i ∈ s, f i ^ 2 := by
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Density.lean</summary>

```lean
/-
# Red densities and weights

Basic facts about `p = e_R(X,Y)/(|X||Y|)` and the weights `ω`, including
* [paper: Observation 5.5] `∑_{x,y ∈ X} ω(x, y) ≥ 0`;
* `|ω(x, y)| ≤ 1`;
* the weight bound behind Lemma 5.4 (`weight_ge_of_max`);
* the computation in the proof of Lemma 5.1 (`lemma_5_1`).
-/
import ExponentialRamsey.Book.Height

namespace ExponentialRamsey

open Finset Real

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

section Basic

theorem redEdges_le (X Y : Finset V) : redEdges G X Y ≤ #X * #Y := by
  unfold redEdges
  calc ∑ x ∈ X, #(redNbhd G x Y) ≤ ∑ x ∈ X, #Y :=
        Finset.sum_le_sum fun x _ => Finset.card_le_card redNbhd_subset
    _ = #X * #Y := by rw [Finset.sum_const, smul_eq_mul]

theorem redDensity_nonneg (X Y : Finset V) : 0 ≤ redDensity G X Y := by
  unfold redDensity; positivity

theorem redDensity_le_one (X Y : Finset V) : redDensity G X Y ≤ 1 := by
  unfold redDensity
  rcases Nat.eq_zero_or_pos (#X * #Y) with h | h
  · have : ((#X : ℝ) * #Y) = 0 := by exact_mod_cast h
    rw [this, div_zero]; norm_num
  · rw [div_le_one (by exact_mod_cast h)]
    exact_mod_cast redEdges_le X Y

theorem redEdges_eq_density_mul {X Y : Finset V} (hX : X.Nonempty) (hY : Y.Nonempty) :
    (redEdges G X Y : ℝ) = redDensity G X Y * #X * #Y := by
  have hX' : (0 : ℝ) < #X := by exact_mod_cast hX.card_pos
  have hY' : (0 : ℝ) < #Y := by exact_mod_cast hY.card_pos
  unfold redDensity
  field_simp

/-- If every vertex of `X` has at least `c|Y|` red neighbours in `Y`, the density is `≥ c`. -/
theorem le_redDensity_of_forall {X Y : Finset V} {c : ℝ} (hX : X.Nonempty)
    (h : ∀ x ∈ X, c * #Y ≤ (#(redNbhd G x Y) : ℝ)) : c ≤ redDensity G X Y := by
  rcases Y.eq_empty_or_nonempty with rfl | hY
  · -- `Y = ∅`: then `c ≤ 0`
    obtain ⟨x, hx⟩ := hX
    have := h x hx
    simp only [Finset.card_empty, Nat.cast_zero, mul_zero] at this
    simp only [redDensity, Finset.card_empty, Nat.cast_zero, mul_zero, div_zero]
    have h0 : #(redNbhd G x ∅) = 0 := by simp [redNbhd]
    rw [h0] at this; simp at this
    by_contra hc; push Not at hc
    -- no constraint on `c` from `Y = ∅`; use `c * 0 ≤ 0` trivially fails to bound `c`
    exact absurd this (by norm_num)
  have hX' : (0 : ℝ) < #X := by exact_mod_cast hX.card_pos
  have hY' : (0 : ℝ) < #Y := by exact_mod_cast hY.card_pos
  unfold redDensity redEdges
… (31 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Density.lean'; s=open(p).read()
i=s.index("theorem le_redDensity_of_forall")
j=s.index("  have hX' : (0 : ℝ) < #X := by exact_mod_cast hX.card_pos\n  have hY' : (0 : ℝ) < #Y := by exact_mod_cast hY.card_pos\n  unfold redDensity redEdges")
s=s[:i]+"""theorem le_redDensity_of_forall {X Y : Finset V} {c : ℝ} (hX : X.Nonempty) (hY : Y.Nonempty)
    (h : ∀ x ∈ X, c * #Y ≤ (#(redNbhd G x Y) : ℝ)) : c ≤ redDensity G X Y := by
"""+s[j:]
open(p,'w').write(s)
EOF
cd .. && MAXLINES=60 tools/check.sh ExponentialRamsey.Book.Density
```

**Output**

```
error: ExponentialRamsey/Book/Density.lean:66:86: unsolved goals
V : Type u_1
inst✝¹ : DecidableEq V
G : SimpleGraph V
inst✝ : DecidableRel G.Adj
X Y : Finset V
x y z : V
⊢ z ∈ Y → G.Adj x z → G.Adj y z → z ∈ Y
error: ExponentialRamsey/Book/Density.lean:73:26: Application type mismatch: The argument
  rfl
has type
  ?m.251 = ?m.251
but is expected to have type
  X = Y
in the application
  sum_congr rfl
Some required targets logged failures:
- ExponentialRamsey.Book.Density
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Density.lean'; s=open(p).read()
s=s.replace("""      ext z; simp [redNbhd, and_assoc]""","""      ext z; simp only [redNbhd, Finset.mem_inter, Finset.mem_filter]; tauto""")
i=s.index("  simp_rw [h1]\n  rw [Finset.sum_comm]")
j=s.index("end Weights")
s=s[:i]+"""  simp_rw [h1]
  set f : V → V → ℕ := fun x z => if G.Adj x z then 1 else 0 with hf
  calc ∑ x ∈ X, ∑ y ∈ X, ∑ z ∈ Y, f x z * f y z
      = ∑ x ∈ X, ∑ z ∈ Y, ∑ y ∈ X, f x z * f y z :=
        Finset.sum_congr rfl fun x _ => Finset.sum_comm
    _ = ∑ z ∈ Y, ∑ x ∈ X, ∑ y ∈ X, f x z * f y z := Finset.sum_comm
    _ = ∑ z ∈ Y, (∑ x ∈ X, f x z) * (∑ y ∈ X, f y z) := by simp_rw [Finset.sum_mul_sum]
    _ = _ := by simp_rw [Finset.card_filter, sq, hf]

"""+s[j:]
open(p,'w').write(s)
EOF
cd .. && MAXLINES=60 tools/check.sh ExponentialRamsey.Book.Density
```

**Output**

```
Build completed successfully (18410 jobs).
```

</details>

The basic density lemmas compile. Now Observation 5.5, the weight bounds, and the main computation of Lemma 5.1, in standalone form:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Density.lean'; s=open(p).read()
j=s.index("end Weights")
s=s[:j]+r'''/-- `e_R(X, Y) = ∑_{z ∈ Y} |N_R(z) ∩ X|`. -/
theorem redEdges_eq_sum_right (X Y : Finset V) :
    redEdges G X Y = ∑ z ∈ Y, #(X.filter fun x => G.Adj x z) := by
  unfold redEdges redNbhd
  simp_rw [Finset.card_filter]
  exact Finset.sum_comm

/-- [paper: Observation 5.5] `∑_{x,y ∈ X} ω(x, y) ≥ 0`. -/
theorem obs_5_5 (X Y : Finset V) : 0 ≤ ∑ x ∈ X, ∑ y ∈ X, pairWeight G X Y x y := by
  rcases Y.eq_empty_or_nonempty with rfl | hY
  · simp [pairWeight]
  rcases X.eq_empty_or_nonempty with rfl | hX
  · simp
  have hY' : (0 : ℝ) < #Y := by exact_mod_cast hY.card_pos
  have hX' : (0 : ℝ) < #X := by exact_mod_cast hX.card_pos
  unfold pairWeight
  simp_rw [← Finset.sum_div]
  apply div_nonneg _ hY'.le
  simp_rw [Finset.sum_sub_distrib]
  rw [sub_nonneg]
  have h1 : ∑ x ∈ X, ∑ y ∈ X, (#(redNbhd G x Y ∩ redNbhd G y Y) : ℝ) =
      ∑ z ∈ Y, (#(X.filter fun x => G.Adj x z) : ℝ) ^ 2 := by
    exact_mod_cast sum_sum_card_inter X Y
  have h2 : ∑ x ∈ X, ∑ _y ∈ X, redDensity G X Y * (#(redNbhd G x Y) : ℝ) =
      redDensity G X Y * #X * redEdges G X Y := by
    simp_rw [Finset.sum_const, nsmul_eq_mul, redEdges, Nat.cast_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun x _ => by ring
  rw [h1, h2]
  -- Cauchy–Schwarz
  have hCS := sq_sum_le_card_mul_sum_sq (s := Y)
    (f := fun z => (#(X.filter fun x => G.Adj x z) : ℝ))
  have he : ∑ z ∈ Y, (#(X.filter fun x => G.Adj x z) : ℝ) = redEdges G X Y := by
    exact_mod_cast (redEdges_eq_sum_right X Y).symm
  rw [he] at hCS
  have hp : redDensity G X Y * #X * redEdges G X Y = (redEdges G X Y : ℝ) ^ 2 / #Y := by
    unfold redDensity; field_simp
  rw [hp, div_le_iff₀ hY', mul_comm]
… (252 more lines)
```

**Output**

```
error: ExponentialRamsey/Book/Density.lean:265:16: typeclass instance problem is stuck
  DecidableRel (SimpleGraph.Adj ?m.531)

Note: Lean will not try to resolve this typeclass instance problem because the third type argument to `DecidableRel` contains metavariables. This argument must be fully determined before Lean will try to resolve the typeclass.

Hint: Adding type annotations and supplying implicit arguments to functions can give Lean more information for typeclass resolution. For example, if you have a variable `x` that you intend to be a `Nat`, but Lean reports it as having an unresolved type like `?m`, replacing `x` with `(x : Nat)` can get typeclass resolution un-stuck.
error: ExponentialRamsey/Book/Density.lean:296:55: linarith failed to find a contradiction
V : Type u_1
inst✝¹ : DecidableEq V
G : SimpleGraph V
inst✝ : DecidableRel G.Adj
X Y : Finset V
x : V
hx : x ∈ X
hY : Y.Nonempty
k : ℕ
α ε : ℝ
hk : 1 ≤ k
hα0 : 4 / ↑k ^ 4 < α
--
failed
error: ExponentialRamsey/Book/Density.lean:305:8: linarith failed to find a contradiction
V : Type u_1
inst✝¹ : DecidableEq V
G : SimpleGraph V
inst✝ : DecidableRel G.Adj
X Y : Finset V
x : V
hx : x ∈ X
hY : Y.Nonempty
k : ℕ
α ε : ℝ
hk : 1 ≤ k
hα0 : 4 / ↑k ^ 4 < α
--
failed
error: ExponentialRamsey/Book/Density.lean:308:48: linarith failed to find a contradiction
V : Type u_1
inst✝¹ : DecidableEq V
G : SimpleGraph V
… (41 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -i 's/  have hab : a + b + 1 = n := card_redNbhd_add_card_blueNbhd hx/  have hab : a + b + 1 = n := card_redNbhd_add_card_blueNbhd (G := G) hx/' ExponentialRamsey/Book/Density.lean && cd .. && MAXLINES=120 tools/check.sh ExponentialRamsey.Book.Density 2>&1 | grep -v "^V :\|^inst\|^G :\|^X Y\|^x :\|^hx\|^hY\|^k :\|^α ε\|^hk :"
```

**Output**

```
error: ExponentialRamsey/Book/Density.lean:265:16: typeclass instance problem is stuck
  DecidableRel (SimpleGraph.Adj ?m.530)

Note: Lean will not try to resolve this typeclass instance problem because the third type argument to `DecidableRel` contains metavariables. This argument must be fully determined before Lean will try to resolve the typeclass.

Hint: Adding type annotations and supplying implicit arguments to functions can give Lean more information for typeclass resolution. For example, if you have a variable `x` that you intend to be a `Nat`, but Lean reports it as having an unresolved type like `?m`, replacing `x` with `(x : Nat)` can get typeclass resolution un-stuck.
error: ExponentialRamsey/Book/Density.lean:296:55: linarith failed to find a contradiction
hα0 : 4 / ↑k ^ 4 < α
--
failed
error: ExponentialRamsey/Book/Density.lean:305:8: linarith failed to find a contradiction
hα0 : 4 / ↑k ^ 4 < α
--
failed
error: ExponentialRamsey/Book/Density.lean:308:48: linarith failed to find a contradiction
hα0 : 4 / ↑k ^ 4 < α
--
failed
error: ExponentialRamsey/Book/Density.lean:310:4: linarith failed to find a contradiction
hα0 : 4 / ↑k ^ 4 < α
--
failed
error: ExponentialRamsey/Book/Density.lean:247:57: unsolved goals
hα0 : 4 / ↑k ^ 4 < α
--
error: build failed
[This command modified 1 file you've previously read: lean/ExponentialRamsey/Book/Density.lean. Call Read before editing.]
```

</details>

<details><summary>⚙️ <b>Read</b> — Read lean/ExponentialRamsey/Book/Density.lean</summary>


**Output**

```
258	  have hnR : (n : ℝ) = a + b + 1 := by rw [← hab]; push_cast; ring
259	  have hapos : 0 < a := by omega
260	  have haR : (0 : ℝ) < a := by exact_mod_cast hapos
261	  -- weights over the two neighbourhoods
262	  set SR := ∑ y ∈ redNbhd G x X, pairWeight G X Y x y with hSR
263	  set SB := ∑ y ∈ blueNbhd G x X, pairWeight G X Y x y with hSB
264	  have hw_split : weight G X Y x = SR + SB := by
265	    rw [weight, erase_eq_redNbhd_union_blueNbhd,
266	      Finset.sum_union (disjoint_redNbhd_blueNbhd X x)]
267	  -- the red step fails: `SR < -α a r / |Y|`
268	  have hSR_lt : SR * #Y < -α * a * r := by
269	    have he := redEdges_redNbhd (X := X) hY x (redNbhd G x X)
270	    rw [← hSR] at he
271	    have hd : redDensity G (redNbhd G x X) (redNbhd G x Y) = (p * a * r + SR * #Y) / (a * r) := by
272	      rw [redDensity, he]
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -i 's/    rw \[weight, erase_eq_redNbhd_union_blueNbhd,$/    rw [weight, erase_eq_redNbhd_union_blueNbhd (G := G),/; s/      Finset.sum_union (disjoint_redNbhd_blueNbhd X x)\]/      Finset.sum_union (disjoint_redNbhd_blueNbhd (G := G) X x)]/' ExponentialRamsey/Book/Density.lean && cd .. && MAXLINES=200 tools/check.sh ExponentialRamsey.Book.Density 2>&1 | gre …
```

**Output**

```
error: ExponentialRamsey/Book/Density.lean:269:15: typeclass instance problem is stuck
  DecidableRel (SimpleGraph.Adj ?m.568)

Note: Lean will not try to resolve this typeclass instance problem because the third type argument to `DecidableRel` contains metavariables. This argument must be fully determined before Lean will try to resolve the typeclass.

Hint: Adding type annotations and supplying implicit arguments to functions can give Lean more information for typeclass resolution. For example, if you have a variable `x` that you intend to be a `Nat`, but Lean reports it as having an unresolved type like `?m`, replacing `x` with `(x : Nat)` can get typeclass resolution un-stuck.
error: ExponentialRamsey/Book/Density.lean:296:55: linarith failed to find a contradiction
hα0 : 4 / ↑k ^ 4 < α
--
failed
error: ExponentialRamsey/Book/Density.lean:305:8: linarith failed to find a contradiction
hα0 : 4 / ↑k ^ 4 < α
--
failed
error: ExponentialRamsey/Book/Density.lean:308:48: linarith failed to find a contradiction
hα0 : 4 / ↑k ^ 4 < α
--
failed
error: ExponentialRamsey/Book/Density.lean:310:4: linarith failed to find a contradiction
hα0 : 4 / ↑k ^ 4 < α
--
failed
error: ExponentialRamsey/Book/Density.lean:247:57: unsolved goals
hα0 : 4 / ↑k ^ 4 < α
--
error: build failed
[This command modified 1 file you've previously read: lean/ExponentialRamsey/Book/Density.lean. Call Read before editing.]
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -i 's/redEdges_redNbhd (X := X)/redEdges_redNbhd (G := G) (X := X)/g' ExponentialRamsey/Book/Density.lean && cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Book.Density 2>&1 | grep -v "^V :\|^inst\|^G :\|^X Y\|^x :\|^hx\|^hY\|^k :\|^α ε\|^hk :" | head -150
```

**Output**

```
error: ExponentialRamsey/Book/Density.lean:296:55: linarith failed to find a contradiction
hα0 : 4 / ↑k ^ 4 < α
--
failed
error: ExponentialRamsey/Book/Density.lean:305:8: linarith failed to find a contradiction
hα0 : 4 / ↑k ^ 4 < α
--
failed
error: ExponentialRamsey/Book/Density.lean:308:48: linarith failed to find a contradiction
hα0 : 4 / ↑k ^ 4 < α
--
failed
error: ExponentialRamsey/Book/Density.lean:310:4: linarith failed to find a contradiction
hα0 : 4 / ↑k ^ 4 < α
--
failed
error: ExponentialRamsey/Book/Density.lean:350:61: linarith failed to find a contradiction
hα0 : 4 / ↑k ^ 4 < α
--
failed
error: ExponentialRamsey/Book/Density.lean:362:4: (deterministic) timeout at `isDefEq`, maximum number of heartbeats (200000) has been reached

Note: Use `set_option maxHeartbeats <num>` to set the limit.

Hint: Additional diagnostic information may be available using the `set_option diagnostics true` command.
error: ExponentialRamsey/Book/Density.lean:232:0: (deterministic) timeout at `whnf`, maximum number of heartbeats (200000) has been reached

Note: Use `set_option maxHeartbeats <num>` to set the limit.

Hint: Additional diagnostic information may be available using the `set_option diagnostics true` command.
Some required targets logged failures:
- ExponentialRamsey.Book.Density
error: build failed
[This command modified 1 file you've previously read: lean/ExponentialRamsey/Book/Density.lean. Call Read before editing.]
```

</details>

<details><summary>⚙️ <b>Read</b> — Read lean/ExponentialRamsey/Book/Density.lean</summary>


**Output**

```
286	  -- `b > 0`
287	  have hbpos : 0 < b := by
288	    by_contra hb0
289	    have hb0' : b = 0 := by omega
290	    have hSB0 : SB = 0 := by
291	      rw [hSB, show blueNbhd G x X = ∅ from Finset.card_eq_zero.1 hb0', Finset.sum_empty]
292	    rw [hSB0, zero_mul] at hSB_gt
293	    -- `α a r ≥ α (n-1) |Y| / (2k) > n |Y| / k^5`
294	    have haeq : (a : ℝ) = n - 1 := by rw [hnR, hb0']; push_cast; ring
295	    have h1 : α * a * r ≥ α * (n - 1) * (#Y / (2 * k)) := by
296	      rw [haeq]; apply mul_le_mul_of_nonneg_left hNRY; nlinarith
297	    have h2 : α * (n - 1) * (#Y / (2 * k)) > n / k ^ 5 * #Y := by
298	      have hn1 : (n : ℝ) / 2 ≤ n - 1 := by linarith [show (3 : ℝ) ≤ n by exact_mod_cast hX3]
299	      have : α * (n / 2) * (#Y / (2 * k)) > n / k ^ 5 * #Y := by
300	        have h3 : α > 4 / k ^ 4 := hα0
301	        have : α * (n / 2) * (#Y / (2 * k)) = α * (n * #Y) / (4 * k) := by ring
302	        rw [this, gt_iff_lt, div_mul_eq_mul_div, div_lt_div_iff₀ hk5 (by positivity)]
303	        have : (4 / (k : ℝ) ^ 4) * (n * #Y) * (k ^ 5) = 4 * k * (n * #Y) := by
304	          field_simp
305	        nlinarith [mul_pos hnpos hY']
306	      have : α * (n / 2) * (#Y / (2 * k)) ≤ α * (n - 1) * (#Y / (2 * k)) := by
307	        apply mul_le_mul_of_nonneg_right _ (by positivity)
308	        exact mul_le_mul_of_nonneg_left hn1 (by linarith)
309	      linarith
310	    nlinarith
311	  have hbR0 : (0 : ℝ) < b := by exact_mod_cast hbpos
312	  refine ⟨hbpos, ?_⟩
313	  -- the density between `N_B(x) ∩ X` and `N_R(x) ∩ Y`
314	  have he := redEdges_redNbhd (G := G) (X := X) hY x (blueNbhd G x X)
315	  rw [← hSB] at he
316	  have hd : redDensity G (blueNbhd G x X) (redNbhd G x Y) = (p * b * r + SB * #Y) / (b * r) := by
317	    rw [redDensity, he]
318	  rw [hd, le_div_iff₀ (by positivity)]
319	  -- Set β = b / n
320	  have hβeq : (1 - (b : ℝ) / n) / (b / n) = (n - b) / b := by
321	    field_simp
322	  rw [hβeq]
323	  -- Goal: (p + (1-ε) (n-b)/b α) * (b r) ≤ p b r + SB |Y|
324	  -- We have SB |Y| > w |Y| + α a r ≥ -n|Y|/k^5 + α a r, and a = n - b - 1.
325	  have hmain : (1 - ε) * ((n - b) / b) * α * (b * r) ≤ SB * #Y := by
… (43 more lines)
```

</details>

Still on Lemma 5.1 (the density-boost computation). The arithmetic is too heavy for automatic tactics, so I'm writing it out as explicit inequality steps.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Density.lean'; s=open(p).read()
s=s.replace("""  have hbR : (b : ℝ) ≤ n / 2 := by""","""  have hαpos : 0 < α := lt_trans (by positivity) hα0
  have hbR : (b : ℝ) ≤ n / 2 := by""")
s=s.replace("""      rw [haeq]; apply mul_le_mul_of_nonneg_left hNRY; nlinarith""","""      rw [haeq]; apply mul_le_mul_of_nonneg_left hNRY
      exact mul_nonneg hαpos.le (by linarith [show (3 : ℝ) ≤ n by exact_mod_cast hX3])""")
s=s.replace("""        rw [this, gt_iff_lt, div_mul_eq_mul_div, div_lt_div_iff₀ hk5 (by positivity)]
        have : (4 / (k : ℝ) ^ 4) * (n * #Y) * (k ^ 5) = 4 * k * (n * #Y) := by
          field_simp
        nlinarith [mul_pos hnpos hY']""","""        rw [this, gt_iff_lt, div_mul_eq_mul_div, div_lt_div_iff₀ hk5 (by positivity)]
        have hαk : 4 * (k : ℝ) < α * k ^ 5 := by
          have h4 := mul_lt_mul_of_pos_right h3 hk5
          have : 4 / (k : ℝ) ^ 4 * k ^ 5 = 4 * k := by field_simp
          linarith
        have hnY := mul_pos hnpos hY'
        calc (n : ℝ) * #Y * (4 * k) = (n * #Y) * (4 * k) := by ring
          _ < (n * #Y) * (α * k ^ 5) := mul_lt_mul_of_pos_left hαk hnY
          _ = α * (n * #Y) * k ^ 5 := by ring""")
s=s.replace("""        exact mul_le_mul_of_nonneg_left hn1 (by linarith)
      linarith
    nlinarith""","""        exact mul_le_mul_of_nonneg_left hn1 hαpos.le
      linarith
    have hneg : -(n : ℝ) / k ^ 5 * #Y = -(n / k ^ 5 * #Y) := by ring
    linarith""")
s=s.replace("""      exact mul_le_mul_of_nonneg_left hnb (mul_nonneg hε (by linarith))""","""      exact mul_le_mul_of_nonneg_left hnb (mul_nonneg hε hαpos.le)""")
s=s.replace("""    have haeq : (a : ℝ) = n - b - 1 := by linarith
    rw [haeq] at hSB_gt
    nlinarith
  nlinarith""","""    have haeq : (a : ℝ) = n - b - 1 := by linarith
    rw [haeq] at hSB_gt
    set T := (n : ℝ) * r / k ^ 4 with hT
    have e1 : -(2 * n * r) / (k : ℝ) ^ 4 = -2 * T := by rw [hT]; ring
    have e2 : 3 * n * r / (k : ℝ) ^ 4 = 3 * T := by rw [hT]; ring
    have e3 : α * (n - b - 1) * r = α * (n - b) * r - α * r := by ring
    have e4 : (1 - ε) * (n - b) * α * r = α * (n - b) * r - ε * α * (n - b) * r := by ring
    rw [e1] at h1
    rw [e2] at h2
    rw [e3] at hSB_gt
    rw [e4]
    linarith
… (7 more lines)
```

**Output**

```
Build completed successfully (18410 jobs).
```

</details>

Lemma 5.1's computation compiles. Committing, then the Erdős lower bound R(m, m) > 2^{m/2}, by counting graphs and a union bound. It is needed for Lemma 5.6.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Height function, Observation 5.5/5.7, Lemma 5.1 core computation

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; cd lean/.lake/packages/mathlib && grep -rn "theorem card_sym2\|lemma card_sym2\|card_filter_not_isDiag\|theorem card_edgeFinset_top_eq_card_choose_two\|fromEdgeSet_adj\|theorem card_powerset" Mathlib/Data/Finset/Sym.lean Mathlib/Combinatorics/SimpleGraph/*.lean Mathlib/Data …
```

**Output**

```
Mathlib/Data/Finset/Sym.lean:129:theorem card_sym2 (s : Finset α) : s.sym2.card = Nat.choose (s.card + 1) 2 := by
Mathlib/Combinatorics/SimpleGraph/Basic.lean:672:theorem fromEdgeSet_adj : (fromEdgeSet s).Adj v w ↔ s(v, w) ∈ s ∧ v ≠ w :=
Mathlib/Combinatorics/SimpleGraph/Basic.lean:675:-- Note: we need to make sure `fromEdgeSet_adj` and this lemma are confluent.
Mathlib/Combinatorics/SimpleGraph/Basic.lean:700:  simp only [fromEdgeSet_adj, Set.mem_empty_iff_false, false_and, bot_adj]
Mathlib/Combinatorics/SimpleGraph/Basic.lean:707:  simp only [fromEdgeSet_adj, Set.mem_univ, true_and, top_adj]
Mathlib/Combinatorics/SimpleGraph/Basic.lean:713:  simp only [fromEdgeSet_adj, Set.mem_inter_iff, Ne, inf_adj]
Mathlib/Combinatorics/SimpleGraph/Finite.lean:139:theorem card_edgeFinset_top_eq_card_choose_two [DecidableEq V] :
Mathlib/Combinatorics/SimpleGraph/Operations.lean:147:  rw [edge, fromEdgeSet_adj, Set.mem_singleton_iff, Sym2.eq_iff]
Mathlib/Data/Finset/Powerset.lean:100:theorem card_powerset (s : Finset α) : card (powerset s) = 2 ^ card s :=
Mathlib/Data/Finset/Powerset.lean:209:theorem card_powersetCard (n : ℕ) (s : Finset α) :
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -rn "theorem choose_le_pow_div\|theorem choose_le_pow\b\|theorem mem_sym2_iff\|theorem diag_mem_sym2\|theorem sym2_mono\|theorem isDiag_iff_proj_eq" Mathlib/Combinatorics/Choose/Bounds.lean Mathlib/Data/Finset/Sym.lean Mathlib/Data/Sym/Sym2.lean | head
```

**Output**

```
grep: Mathlib/Combinatorics/Choose/Bounds.lean: No such file or directory
Mathlib/Data/Finset/Sym.lean:53:theorem mem_sym2_iff {m : Sym2 α} : m ∈ s.sym2 ↔ ∀ a ∈ m, a ∈ s := by
Mathlib/Data/Finset/Sym.lean:93:theorem sym2_mono (h : s ⊆ t) : s.sym2 ⊆ t.sym2 := by
Mathlib/Data/Finset/Sym.lean:148:theorem diag_mem_sym2_mem_iff : (∀ b, b ∈ Sym2.diag a → b ∈ s) ↔ a ∈ s := by
Mathlib/Data/Finset/Sym.lean:152:theorem diag_mem_sym2_iff : Sym2.diag a ∈ s.sym2 ↔ a ∈ s := by simp [diag_mem_sym2_mem_iff]
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -rln "choose_le_pow_div" Mathlib | head -3; grep -rn "theorem choose_le_pow_div\|lemma choose_le_pow_div" Mathlib | head -2; grep -rn "theorem card_image_of_injOn\|theorem powerset_mono" Mathlib/Data/Finset/*.lean | head -3
```

**Output**

```
Mathlib/Data/Nat/Choose/Bounds.lean
Mathlib/Data/Nat/Choose/Bounds.lean:36:theorem choose_le_pow_div (r n : ℕ) : (n.choose r : α) ≤ (n ^ r : α) / r ! := by
Mathlib/Data/Finset/Card.lean:239:theorem card_image_of_injOn [DecidableEq β] (H : Set.InjOn f s) : #(s.image f) = #s := by
Mathlib/Data/Finset/Powerset.lean:54:theorem powerset_mono {s t : Finset α} : powerset s ⊆ powerset t ↔ s ⊆ t :=
```

</details>

The session restarted, and three files changed on disk. Checking whether that was you or a reset:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git status --short && git log --oneline -3 && git fetch -q origin claude/sleepy-dijkstra-d8uukf && git log --oneline HEAD..FETCH_HEAD; git diff --stat
```

**Output**

```
b0c01dd Height function, Observation 5.5/5.7, Lemma 5.1 core computation
6c4dab7 Section 4: Fact 4.2, Lemma 4.1, Lemma 4.3, Observation 4.4
d043688 Prove Erdős–Szekeres bound; define the Book Algorithm and its run
```

</details>

Nothing changed: the working tree matches my last commit, so those notices were restart artifacts. Checking that Mathlib survived the restart, then continuing with the Erdős lower bound.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
ls lean/.lake/packages/ | head -3; export PATH=$HOME/.elan/bin:$PATH; which lake; tools/check.sh ExponentialRamsey.Book.Density 2>&1 | tail -2
```

**Output**

```
Cli
LeanSearchClient
Qq
/root/.elan/bin/lake
Build completed successfully (18410 jobs).
```

</details>

Environment intact. Writing the Erdős lower bound:

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Prelim/ErdosLower.lean</summary>

```lean
/-
# Erdős's lower bound `R(m, m) > 2^{m/2}`

Used (in place of the biased random colouring in the paper) to prove Lemma 5.6. We count
colourings of `E(K_n)`, encoded as subsets `E` of the edge set `U` of `K_n` (red edges = `E`),
and apply a union bound over the `m`-subsets of the vertices.
-/
import ExponentialRamsey.Basic

namespace ExponentialRamsey

open Finset

section Counting

variable {α : Type*} [DecidableEq α]

/-- The subsets of `U` containing `F` are in bijection with the subsets of `U \ F`. -/
theorem card_filter_powerset_superset {U F : Finset α} (hF : F ⊆ U) :
    #(U.powerset.filter fun E => F ⊆ E) = 2 ^ (#U - #F) := by
  have h : U.powerset.filter (fun E => F ⊆ E) = (U \ F).powerset.image (· ∪ F) := by
    ext E
    simp only [Finset.mem_filter, Finset.mem_powerset, Finset.mem_image]
    constructor
    · rintro ⟨hEU, hFE⟩
      refine ⟨E \ F, Finset.sdiff_subset_sdiff hEU subset_rfl, Finset.sdiff_union_of_subset hFE⟩
    · rintro ⟨E', hE', rfl⟩
      exact ⟨Finset.union_subset (hE'.trans Finset.sdiff_subset) hF, Finset.subset_union_right⟩
  rw [h, Finset.card_image_of_injOn, Finset.card_powerset, Finset.card_sdiff_of_subset hF]
  intro A hA B hB hAB
  simp only [Finset.coe_powerset, Set.mem_preimage, Set.mem_powerset_iff, Finset.coe_subset]
    at hA hB
  have hA' : Disjoint A F := Finset.disjoint_of_subset_left hA Finset.sdiff_disjoint
  have hB' : Disjoint B F := Finset.disjoint_of_subset_left hB Finset.sdiff_disjoint
  have := congrArg (· \ F) hAB
  simp only at this
  rwa [Finset.union_sdiff_cancel_right hA', Finset.union_sdiff_cancel_right hB'] at this

/-- The subsets of `U` disjoint from `F` are exactly the subsets of `U \ F`. -/
theorem card_filter_powerset_disjoint {U F : Finset α} (hF : F ⊆ U) :
    #(U.powerset.filter fun E => Disjoint F E) = 2 ^ (#U - #F) := by
  have h : U.powerset.filter (fun E => Disjoint F E) = (U \ F).powerset := by
    ext E
    simp only [Finset.mem_filter, Finset.mem_powerset, Finset.subset_sdiff]
    tauto
  rw [h, Finset.card_powerset, Finset.card_sdiff_of_subset hF]

end Counting

section Edges

variable {n : ℕ}

/-- The edges of `K_n`: the non-diagonal elements of `Sym2 (Fin n)`. -/
def allEdges (n : ℕ) : Finset (Sym2 (Fin n)) := Finset.univ.filter fun e => ¬ e.IsDiag

/-- The edges inside a vertex set `S`. -/
def edgesIn (S : Finset (Fin n)) : Finset (Sym2 (Fin n)) := S.sym2.filter fun e => ¬ e.IsDiag

theorem edgesIn_subset (S : Finset (Fin n)) : edgesIn S ⊆ allEdges n := by
… (188 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=150 tools/check.sh ExponentialRamsey.Prelim.ErdosLower
```

**Output**

```
error: ExponentialRamsey/Prelim/ErdosLower.lean:72:6: Invalid alternative name `h`: Expected `mk`
error: ExponentialRamsey/Prelim/ErdosLower.lean:71:6: Alternative `mk` has not been provided
error: ExponentialRamsey/Prelim/ErdosLower.lean:78:10: Unknown constant `Sym2.mem_diag_iff`
error: ExponentialRamsey/Prelim/ErdosLower.lean:84:2: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  c ≥ 0
  b ≥ 0
  b - c ≤ -1
  a ≥ 0
where
 a := ↑(#S)
 b := ↑((#S).choose (Nat.succ 1))
 c := ↑((#S).choose 2)
error: ExponentialRamsey/Prelim/ErdosLower.lean:96:4: Invalid alternative name `h`: Expected `mk`
error: ExponentialRamsey/Prelim/ErdosLower.lean:95:4: Alternative `mk` has not been provided
error: ExponentialRamsey/Prelim/ErdosLower.lean:119:4: Invalid alternative name `h`: Expected `mk`
error: ExponentialRamsey/Prelim/ErdosLower.lean:118:4: Alternative `mk` has not been provided
error: ExponentialRamsey/Prelim/ErdosLower.lean:167:6: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  f ≥ 0
  e - f ≥ 1
  d ≥ 0
  c ≥ 3
  b ≥ 0
  a ≥ 0
  a - b ≥ 0
where
 a := ↑(∑ a ∈ powersetCard m univ, #({E ∈ U.powerset | edgesIn a ⊆ E} ∪ {E ∈ U.powerset | Disjoint (edgesIn a) E}))
 b := ↑(#((powersetCard m univ).biUnion fun S ↦
      {E ∈ U.powerset | edgesIn S ⊆ E} ∪ {E ∈ U.powerset | Disjoint (edgesIn S) E}))
--
error: ExponentialRamsey/Prelim/ErdosLower.lean:181:6: No goals to be solved
error: ExponentialRamsey/Prelim/ErdosLower.lean:202:43: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  2 * 2 ^ (↑m * ↑m / 2)
in the target expression
  2 ^ (↑m * ↑m / 2) * 2 = 2 ^ (↑m * (↑m - 1) / 2 + (↑m / 2 + 1))

m n : ℕ
hm : 3 ≤ m
hn : ↑n ≤ 2 ^ (↑m / 2)
… (7 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Prelim/ErdosLower.lean'; s=open(p).read()
s=s.replace("induction e using Sym2.ind with\n      | h a b =>","induction e using Sym2.ind with\n      | _ a b =>")
s=s.replace("induction e using Sym2.ind with\n    | h a b =>","induction e using Sym2.ind with\n    | _ a b =>")
s=s.replace("""      rw [Sym2.mem_diag_iff] at hb
      rw [hb]; exact ha""","""      rcases Sym2.mem_iff.1 hb with rfl | rfl <;> exact ha""")
s=s.replace("""  rw [hdiag, Finset.card_image_of_injective _ Sym2.diag_injective, Finset.card_sym2,
    Nat.choose_succ_succ, Nat.choose_one_right] at h1
  unfold edgesIn
  omega""","""  have h2 : (#S + 1).choose 2 = #S + (#S).choose 2 := by
    rw [show (2 : ℕ) = 1 + 1 from rfl, Nat.choose_succ_succ', Nat.choose_one_right]
  rw [hdiag, Finset.card_image_of_injective _ Sym2.diag_injective, Finset.card_sym2, h2] at h1
  unfold edgesIn
  omega""")
s=s.replace("""        card_filter_powerset_disjoint (edgesIn_subset S), hc]
      omega""","""        card_filter_powerset_disjoint (edgesIn_subset S), hc]
      exact (two_mul _).symm.le""")
s=s.replace("""    have hU : #U = n.choose 2 := by
      have := card_edgesIn (Finset.univ : Finset (Fin n))
      rw [Finset.card_univ, Fintype.card_fin] at this
      rw [← this]
      congr 1
      ext e
      simp [U, allEdges, edgesIn]""","""    have hU : #U = n.choose 2 := by
      have hUe : U = edgesIn (Finset.univ : Finset (Fin n)) := by
        ext e; simp [U, allEdges, edgesIn]
      rw [hUe, card_edgesIn, Finset.card_univ, Fintype.card_fin]""")
s=s.replace("""        rw [← Real.rpow_add (by norm_num), show (2 : ℝ) * 2 ^ ((m : ℝ) * m / 2) = 2 ^ ((m : ℝ) * m / 2) * 2 ^ (1 : ℝ) by
          rw [Real.rpow_one]; ring]
        rw [mul_comm, ← Real.rpow_add (by norm_num)]; ring_nf""","""        rw [← Real.rpow_add (by norm_num), show (2 : ℝ) ^ ((m : ℝ) * m / 2) * 2 =
          2 ^ ((m : ℝ) * m / 2 + 1) by rw [Real.rpow_add (by norm_num), Real.rpow_one]]
        congr 1; ring""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=150 tools/check.sh ExponentialRamsey.Prelim.ErdosLower
```

**Output**

```
Build completed successfully (18406 jobs).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Erdős lower bound R(m,m) > 2^(m/2)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; echo ok
```

**Output**

```
ok
```

</details>

<details><summary>⚙️ <b>TaskUpdate</b> — TaskUpdate: </summary>


**Output**

```
Updated task #2 status
```

</details>

<details><summary>⚙️ <b>TaskUpdate</b> — TaskUpdate: </summary>


**Output**

```
Updated task #3 status
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Context.lean</summary>

```lean
/-
# The standing assumptions of Sections 4–8

The paper assumes (10): `0 < µ₀ ≤ µ ≤ 1/2 ≤ p₀` (or, by footnote 9, just `p₀ ≥ µ₀`), that `k` and
`ℓ` are sufficiently large, and that `χ` has no red `K_k` and no blue `K_ℓ`. In every application
of the Book Algorithm in the paper we also have `ℓ ≥ µ₀ k`; we include this assumption.

"Sufficiently large" is made precise by `Numeric µ₀ k ℓ`: a list of explicit numerical
inequalities, each of which holds for all large `k` and all `ℓ ∈ [µ₀k, k]`
(`eventually_numeric`, proved in `Book/NumericProof.lean`). Every lemma in Sections 4–8 assumes
`Context µ₀ k ℓ µ ini`, which bundles `Numeric µ₀ k ℓ` with the other assumptions.
-/
import ExponentialRamsey.Book.Count
import ExponentialRamsey.Book.Density

namespace ExponentialRamsey

open Real

/-- `⌈ℓ^{1/4}⌉`, the size of the books found in Lemma 4.1 (the paper's `b`). -/
noncomputable def ell14 (ℓ : ℕ) : ℕ := ⌈(ℓ : ℝ) ^ (1 / 4 : ℝ)⌉₊

/-- `⌈ℓ^{2/3}⌉`, the threshold for big blue steps (the paper's `a`). -/
noncomputable def ell23 (ℓ : ℕ) : ℕ := ⌈(ℓ : ℝ) ^ (2 / 3 : ℝ)⌉₊

/-- `⌈ℓ^{3/4}⌉`, the threshold in the stopping condition. -/
noncomputable def ell34 (ℓ : ℕ) : ℕ := ⌈(ℓ : ℝ) ^ (3 / 4 : ℝ)⌉₊

/-- The numerical inequalities used in Sections 4–8. All of them hold when `k` is large and
`µ₀ k ≤ ℓ ≤ k`. -/
structure Numeric (μ₀ : ℝ) (k ℓ : ℕ) : Prop where
  k_ge : 256 ≤ k
  inv_k_le : 1 / (k : ℝ) ≤ μ₀
  eps_half : eps k ^ (1 / 2 : ℝ) ≤ 1 / 2
  alpha_lower : 4 / (k : ℝ) ^ 4 < eps k / k
  eps_alpha : 6 / (k : ℝ) ^ 4 ≤ eps k * (eps k / k)
  beta_lower : 1 / (k : ℝ) ^ 2 ≤ eps k / k / 4
  /-- [paper: Lemma 5.6] `R(k, ℓ^{3/4}) ≥ k^6 R(k, ℓ^{2/3})`. -/
  ramsey_ratio : (k : ℝ) ^ 6 * ramsey k (ell23 ℓ) ≤ ramsey k (ell34 ℓ)
  /-- The numerical conditions in Lemma 4.1. -/
  lemma41 : ∀ μ : ℝ, μ₀ ≤ μ → μ ≤ 1 / 2 → ∀ n : ℕ, ramsey k (ell34 ℓ) < n →
    0 < μ - ell23 ℓ / n ∧ (ell14 ℓ : ℝ) ≤ (μ - ell23 ℓ / n) * ell23 ℓ / 2 ∧ ell23 ℓ < n ∧
      0 < ell23 ℓ ∧
      μ ^ ell14 ℓ * n / 2 ≤ (μ - ell23 ℓ / n) ^ ell14 ℓ *
        exp (-(ell14 ℓ : ℝ) ^ 2 / ((μ - ell23 ℓ / n) * ell23 ℓ)) * (n - ell23 ℓ)

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

/-- The standing assumptions of Sections 4–8. -/
structure Context (μ₀ : ℝ) (k ℓ : ℕ) (μ : ℝ) (ini : Config G) : Prop where
  num : Numeric μ₀ k ℓ
  red : G.CliqueFree k
  blue : Gᶜ.CliqueFree ℓ
  μ₀_pos : 0 < μ₀
  μ₀_le : μ₀ ≤ μ
  μ_le : μ ≤ 1 / 2
  p₀_ge : μ₀ ≤ ini.p
  ℓ_le : ℓ ≤ k
  ℓ_ge : μ₀ * k ≤ ℓ

… (36 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=60 tools/check.sh ExponentialRamsey.Book.Context
```

**Output**

```
Build completed successfully (18418 jobs).
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Sec5.lean</summary>

```lean
/-
# Sections 4–5 at the level of the algorithm

* `card_getBook_ge`: [paper: Lemma 4.1] applied in every big blue step, so `|S| ≥ ℓ^{1/4}`;
* `card_bigBlueSteps_le`: [paper: Lemma 4.3] `|B| ≤ ℓ^{3/4}`;
* `obs_5_8`: [paper: Observation 5.8];
* `weight_centralX_ge`: [paper: Lemma 5.4];
* `lemma_5_2`, `lemma_5_3`: [paper: Lemmas 5.2, 5.3].
-/
import ExponentialRamsey.Book.Context

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
variable {μ₀ : ℝ} {k ℓ : ℕ} {μ : ℝ} {ini : Config G}

section Indices

theorem two_le_of_mem_mainSteps {i : ℕ} (hi : i ∈ mainSteps k ℓ μ ini) : 2 ≤ i := by
  obtain ⟨h1, -, ⟨j, rfl⟩⟩ := mem_mainSteps.1 hi; omega

theorem le_finalStep_of_mem_mainSteps {i : ℕ} (hi : i ∈ mainSteps k ℓ μ ini) :
    i ≤ finalStep k ℓ μ ini := (mem_mainSteps.1 hi).2.1

theorem sub_one_mem_degSteps {i : ℕ} (hi : i ∈ mainSteps k ℓ μ ini) :
    i - 1 ∈ degSteps k ℓ μ ini := by
  obtain ⟨h1, h2, ⟨j, rfl⟩⟩ := mem_mainSteps.1 hi
  exact mem_degSteps.2 ⟨by omega, by omega, ⟨j - 1, by omega⟩⟩

/-- Before the last step the algorithm has not stopped: `|X_i| > R(k, ℓ^{3/4})` and
`p_i > 1/k`. -/
theorem card_X_gt_of_lt {i : ℕ} (hi : i < finalStep k ℓ μ ini) :
    ramsey k (ell34 ℓ) < #(state k ℓ μ ini i).X := by
  have := not_stops_of_lt_finalStep hi
  rw [Stops, not_or, not_le] at this
  exact this.1

theorem p_gt_of_lt {i : ℕ} (hi : i < finalStep k ℓ μ ini) :
    1 / (k : ℝ) < (state k ℓ μ ini i).p := by
  have := not_stops_of_lt_finalStep hi
  rw [Stops, not_or, not_le] at this
  exact this.2

theorem Y_nonempty_of_p_pos {C : Config G} (h : 0 < C.p) : C.Y.Nonempty := by
  rw [Finset.nonempty_iff_ne_empty]
  rintro hY
  simp [Config.p, redDensity, hY] at h

theorem X_nonempty_of_p_pos {C : Config G} (h : 0 < C.p) : C.X.Nonempty := by
  rw [Finset.nonempty_iff_ne_empty]
  rintro hX
  simp [Config.p, redDensity, hX, redEdges] at h

end Indices

namespace Context

variable (C : Context μ₀ k ℓ μ ini)
… (289 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=200 tools/check.sh ExponentialRamsey.Book.Sec5 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :" | head -120
```

**Output**

```
error: ExponentialRamsey/Book/Sec5.lean:44:2: Type mismatch
  this.right
has type
  ¬(state k ℓ μ ini i).p ≤ 1 / ↑k
but is expected to have type
  1 / ↑k < (state k ℓ μ ini i).p
warning: ExponentialRamsey/Book/Sec5.lean:47:6: `Finset.nonempty_iff_ne_empty` has been deprecated: Use `Finset.ne_empty_iff_nonempty` instead

Note: The updated constant has a different type:
  ∀ {α : Type u_1} {s : Finset α}, s ≠ ∅ ↔ s.Nonempty
  ∀ {α : Type u_1} {s : Finset α}, s.Nonempty ↔ s ≠ ∅
warning: ExponentialRamsey/Book/Sec5.lean:52:6: `Finset.nonempty_iff_ne_empty` has been deprecated: Use `Finset.ne_empty_iff_nonempty` instead
--
error: ExponentialRamsey/Book/Sec5.lean:78:92: unsolved goals
μ : ℝ
p : ℝ
hp : 1 / ↑k ≤ p
hε : 0 < eps k
--
error: ExponentialRamsey/Book/Sec5.lean:94:92: unsolved goals
μ : ℝ
p : ℝ
hp1 : p ≤ 1
hε : 0 < eps k
--
error: ExponentialRamsey/Book/Sec5.lean:154:90: unsolved goals
μ : ℝ
i : ℕ
hi : i ∈ bigBlueSteps k ℓ μ ini
hmain : i ∈ mainSteps k ℓ μ ini
--
error: ExponentialRamsey/Book/Sec5.lean:202:48: linarith failed to find a contradiction
μ : ℝ
i : ℕ
hi : i ∈ redOrDensitySteps k ℓ μ ini
hmain : i ∈ mainSteps k ℓ μ ini
--
failed
error: ExponentialRamsey/Book/Sec5.lean:273:13: Tactic `unfold` failed to unfold `ell23` in
  ?m.342 ≠ 0
… (36 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && export PATH=$HOME/.elan/bin:$PATH && lake build ExponentialRamsey.Book.Sec5 2>&1 | grep -A40 "Sec5.lean:78:92\|Sec5.lean:154:90\|Sec5.lean:202:48" | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :" | grep "⊢\|error\|^h" | head -60
```

**Output**

```
error: ExponentialRamsey/Book/Sec5.lean:78:92: unsolved goals
hp : 1 / ↑k ≤ p
hε : 0 < eps k
h : p < ini.p
⊢ ?m.179 ≤ ?m.180
error: ExponentialRamsey/Book/Sec5.lean:94:92: unsolved goals
hp1 : p ≤ 1
hε : 0 < eps k
hε4 : eps k ≤ 1 / 4
h : p < ini.p
⊢ ?m.244 ≤ ?m.245
error: ExponentialRamsey/Book/Sec5.lean:154:90: unsolved goals
hi : i ∈ bigBlueSteps k ℓ μ ini
hmain : i ∈ mainSteps k ℓ μ ini
hlt : i - 1 < finalStep k ℓ μ ini
hX : ramsey k (ell34 ℓ) < #(state k ℓ μ ini (i - 1)).X
hσ : 0 < μ - ↑(ell23 ℓ) / ↑(#X)
hb : ↑(ell14 ℓ) ≤ (μ - ↑(ell23 ℓ) / ↑(#X)) * ↑(ell23 ℓ) / 2
hXa : ell23 ℓ < #X
ha : 0 < ell23 ℓ
hnum :
⊢ ell23 ℓ = ⌈↑ℓ ^ (2 / 3)⌉₊
error: ExponentialRamsey/Book/Sec5.lean:202:48: linarith failed to find a contradiction
hi : i ∈ redOrDensitySteps k ℓ μ ini
hmain : i ∈ mainSteps k ℓ μ ini
hlt : i - 1 < finalStep k ℓ μ ini
hcand : cand ⊆ S.X
hN : #(S.X \ cand) ≤ numBigBlue μ S
hnb : numBigBlue μ S < ramsey k (ell23 ℓ)
hX : ramsey k (ell34 ℓ) < #(state k ℓ μ ini (i - 1)).X
hratio : ↑k ^ 6 * ↑(ramsey k (ell23 ℓ)) ≤ ↑(ramsey k (ell34 ℓ))
hk6 : 1 ≤ ↑k ^ 6
hR23 : ↑(ramsey k (ell23 ℓ)) * ↑k ^ 6 < ↑(#S.X)
hNR : ↑(#(S.X \ cand)) + 1 ≤ ↑(ramsey k (ell23 ℓ))
⊢ False
error: ExponentialRamsey/Book/Sec5.lean:273:13: Tactic `unfold` failed to unfold `ell23` in
error: ExponentialRamsey/Book/Sec5.lean:295:36: linarith failed to find a contradiction
hi : i ∈ densitySteps k ℓ μ ini
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec5.lean'; s=open(p).read()
s=s.replace("""  rw [Stops, not_or, not_le] at this
  exact this.2""","""  rw [Stops, not_or, not_le] at this
  exact not_le.1 this.2""")
s=s.replace("exact qh_mono C.one_le_k (by norm_num))","exact qh_mono C.one_le_k (show (0 : ℕ) ≤ 1 by norm_num))")
s=s.replace("""    unfold numBigBlue at this
    convert this using 3""","""    unfold numBigBlue at this
    convert this using 3 <;> rfl""")
s=s.replace("""  have h2N : 2 * #(S.X \\ cand) ≤ #S.X := by
    have : (2 * #(S.X \\ cand) : ℝ) ≤ #S.X := by nlinarith""","""  have h2N : 2 * #(S.X \\ cand) ≤ #S.X := by
    have hk6' : (2 : ℝ) ≤ (k : ℝ) ^ 6 := by
      have : (2 : ℝ) ≤ k := by exact_mod_cast (le_trans (by norm_num) C.num.k_ge)
      nlinarith [pow_le_pow_right₀ (show (1 : ℝ) ≤ k by linarith) (show 1 ≤ 6 by norm_num)]
    have hRk : 2 * (ramsey k (ell23 ℓ) : ℝ) ≤ ramsey k (ell23 ℓ) * k ^ 6 := by
      have : (0 : ℝ) ≤ ramsey k (ell23 ℓ) := Nat.cast_nonneg _
      nlinarith
    have : (2 * #(S.X \\ cand) : ℝ) ≤ #S.X := by linarith""")
s=s.replace("""    have := one_le_ramsey C.one_le_k (Nat.one_le_iff_ne_zero.2 (by""","""    have := one_le_ramsey (m := ell23 ℓ) C.one_le_k (Nat.one_le_iff_ne_zero.2 (by""")
s=s.replace("""    have h2 : (ramsey k (ell34 ℓ) : ℝ) < #S.X := by exact_mod_cast hX
    nlinarith [show (0 : ℝ) ≤ (k : ℝ) ^ 6 by positivity]""","""    have h2 : (ramsey k (ell34 ℓ) : ℝ) < #S.X := by exact_mod_cast hX
    have h3 : (k : ℝ) ^ 6 ≤ (k : ℝ) ^ 6 * ramsey k (ell23 ℓ) :=
      le_mul_of_one_le_right (by positivity) hR1
    linarith""")
# move p_le_one, p_nonneg out
blk="""theorem p_le_one (D : Config G) : D.p ≤ 1 := redDensity_le_one _ _

theorem p_nonneg (D : Config G) : 0 ≤ D.p := redDensity_nonneg _ _

"""
s=s.replace(blk,"")
s=s.replace("""end Indices
""","""theorem p_le_one (D : Config G) : D.p ≤ 1 := redDensity_le_one _ _

theorem p_nonneg (D : Config G) : 0 ≤ D.p := redDensity_nonneg _ _

end Indices
""")
s=s.replace("Finset.nonempty_iff_ne_empty","← Finset.ne_empty_iff_nonempty")
open(p,'w').write(s)
… (2 more lines)
```

**Output**

```
error: ExponentialRamsey/Book/Sec5.lean:82:66: Type mismatch
  qh_mono (one_le_k C)
    (have this :=
      Mathlib.Meta.NormNum.isNat_le_true (Mathlib.Meta.NormNum.isNat_ofNat ℕ (Eq.refl 0))
        (Mathlib.Meta.NormNum.isNat_ofNat ℕ (Eq.refl 1)) (Eq.refl true);
    this)
has type
  qh k ?m.169 0 ≤ qh k ?m.169 1
but is expected to have type
  qh k ini.p 0 ≤ qh k (qh k ini.p 0) 1
error: ExponentialRamsey/Book/Sec5.lean:98:66: Type mismatch
  qh_mono (one_le_k C)
    (have this :=
      Mathlib.Meta.NormNum.isNat_le_true (Mathlib.Meta.NormNum.isNat_ofNat ℕ (Eq.refl 0))
        (Mathlib.Meta.NormNum.isNat_ofNat ℕ (Eq.refl 1)) (Eq.refl true);
    this)
has type
  qh k ?m.234 0 ≤ qh k ?m.234 1
but is expected to have type
  qh k ini.p 0 ≤ qh k (qh k ini.p 0) 1
warning: ExponentialRamsey/Book/Sec5.lean:161:25: Used `tac1 <;> tac2` where `(tac1; tac2)` would suffice

Note: This linter can be disabled with `set_option linter.unnecessarySeqFocus false`
--
error: ExponentialRamsey/Book/Sec5.lean:303:36: linarith failed to find a contradiction
μ : ℝ
i : ℕ
hi : i ∈ densitySteps k ℓ μ ini
hRS : i ∈ redOrDensitySteps k ℓ μ ini
--
failed
error: ExponentialRamsey/Book/Sec5.lean:323:4: linarith failed to find a contradiction
case refine_2
μ : ℝ
i : ℕ
hi : i ∈ densitySteps k ℓ μ ini
--
failed
error: ExponentialRamsey/Book/Sec5.lean:352:39: unsolved goals
case c0
… (5 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec5.lean'; s=open(p).read()
s=s.replace("exact h.le.trans (by rw [← qh_zero (k := k) (p₀ := ini.p)]; exact qh_mono C.one_le_k (show (0 : ℕ) ≤ 1 by norm_num))","""exact h.le.trans (by
        have := qh_mono (p₀ := ini.p) C.one_le_k (show (0 : ℕ) ≤ 1 by norm_num)
        rwa [qh_zero] at this)""")
open(p,'w').write(s)
EOF
sed -n 296,306p ExponentialRamsey/Book/Sec5.lean; sed -n 318,330p ExponentialRamsey/Book/Sec5.lean; sed -n 350,358p ExponentialRamsey/Book/Sec5.lean
```

**Output**

```
have : (3 : ℝ) ≤ #S.X := by
      have : (3 : ℝ) ≤ (k : ℝ) ^ 5 := by
        have := C.num.k_ge
        have : (256 : ℝ) ≤ k := by exact_mod_cast this
        nlinarith [pow_le_pow_right₀ hk1 (show 1 ≤ 5 by norm_num)]
      linarith
    exact_mod_cast this
  have hβ : 2 * #(blueNbhd G x S.X) ≤ #S.X := by
    have h1 := C.beta_le hRS
    have h2 := C.μ_le
    unfold beta at h1
  obtain ⟨hb, hdens⟩ := lemma_5_1 hx hY C.one_le_k (C.not_redCond_of_mem_densitySteps hi) hβ
    (C.weight_centralX_ge hRS) (C.card_redNbhd_ge hmain hx) hX5 hX3 hα0 hα C.eps_pos.le hεα
  have hstate : state k ℓ μ ini i = S.densityStep x hx := state_of_mem_densitySteps hi
  refine ⟨?_, ?_⟩
  · unfold beta; have : (0 : ℝ) < #(blueNbhd G x S.X) := by exact_mod_cast hb
    positivity
  · rw [hstate]
    show _ ≤ redDensity G (blueNbhd G x S.X) (redNbhd G x S.Y) - S.p
    unfold beta
    linarith

/-- [paper: Lemma 5.3] If `i ∈ S` then `p_i ≥ p_{i-1}` and `β_i ≥ 1/k²`. -/
theorem lemma_5_3 {i : ℕ} (hi : i ∈ densitySteps k ℓ μ ini) :
    have e : (1 - eps k) * ((1 - β) / β) * α = (1 - eps k) * (1 - β) * α / β := by ring
    rw [e, div_le_one hb] at hle; exact hle
  have h4 : eps k / k / 4 ≤ (1 - eps k) * (1 - β) * α := by
    have h1 : (1 / 2 : ℝ) ≤ 1 - eps k := by linarith
    have h2 : (1 / 2 : ℝ) ≤ 1 - β := by linarith
    calc eps k / k / 4 = (1 / 2) * (1 / 2) * (eps k / k) := by ring
      _ ≤ (1 - eps k) * (1 - β) * α := by gcongr
  linarith [C.num.beta_lower]
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec5.lean'; s=open(p).read()
s=s.replace("""        have : (256 : ℝ) ≤ k := by exact_mod_cast this
        nlinarith [pow_le_pow_right₀ hk1 (show 1 ≤ 5 by norm_num)]""","""        have : (256 : ℝ) ≤ k := by exact_mod_cast this
        have := le_self_pow₀ hk1 (show 5 ≠ 0 by norm_num)
        linarith""")
s=s.replace("""    show _ ≤ redDensity G (blueNbhd G x S.X) (redNbhd G x S.Y) - S.p
    unfold beta
    linarith""","""    show _ ≤ redDensity G (blueNbhd G x S.X) (redNbhd G x S.Y) - S.p
    have hSp : S.p = redDensity G S.X S.Y := rfl
    unfold beta
    rw [hSp]
    linarith""")
s=s.replace("""    calc eps k / k / 4 = (1 / 2) * (1 / 2) * (eps k / k) := by ring
      _ ≤ (1 - eps k) * (1 - β) * α := by gcongr""","""    have hεk : 0 ≤ eps k / k := by have := C.eps_pos; have := C.k_pos; positivity
    calc eps k / k / 4 = (1 / 2) * (1 / 2) * (eps k / k) := by ring
      _ ≤ (1 - eps k) * (1 - β) * α :=
          mul_le_mul (mul_le_mul h1 h2 (by norm_num) (by linarith)) hαl hεk
            (mul_nonneg (by linarith) (by linarith))""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=200 tools/check.sh ExponentialRamsey.Book.Sec5 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :" | head -60
```

**Output**

```
error: ExponentialRamsey/Book/Sec5.lean:308:36: linarith failed to find a contradiction
μ : ℝ
i : ℕ
hi : i ∈ densitySteps k ℓ μ ini
hRS : i ∈ redOrDensitySteps k ℓ μ ini
--
failed
error: ExponentialRamsey/Book/Sec5.lean:330:4: linarith failed to find a contradiction
case refine_2
μ : ℝ
i : ℕ
hi : i ∈ densitySteps k ℓ μ ini
--
failed
Some required targets logged failures:
- ExponentialRamsey.Book.Sec5
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -n 300,312p ExponentialRamsey/Book/Sec5.lean; export PATH=$HOME/.elan/bin:$PATH; lake build ExponentialRamsey.Book.Sec5 2>&1 | grep -A70 "330:4" | grep "^h\|⊢" | tail -12
```

**Output**

```
have := le_self_pow₀ hk1 (show 5 ≠ 0 by norm_num)
        linarith
      linarith
    exact_mod_cast this
  have hβ : 2 * #(blueNbhd G x S.X) ≤ #S.X := by
    have h1 := C.beta_le hRS
    have h2 := C.μ_le
    unfold beta at h1
    have hXp : (0 : ℝ) < #S.X := by linarith
    rw [div_le_iff₀ hXp] at h1
    have : (2 * #(blueNbhd G x S.X) : ℝ) ≤ #S.X := by nlinarith
    exact_mod_cast this
  have hp := p_le_one S
hX3 : 3 ≤ #S.X
hβ : 2 * #(blueNbhd G x S.X) ≤ #S.X
hp : S.p ≤ 1
hα : alpha k (height k ini.p S.p) ≤ 1
hαl : eps k / ↑k ≤ alpha k (height k ini.p S.p)
hα0 : 4 / ↑k ^ 4 < alpha k (height k ini.p S.p)
hεα : 6 / ↑k ^ 4 ≤ eps k * alpha k (height k ini.p S.p)
hb : 0 < #(blueNbhd G x S.X)
hdens :
hstate : state k ℓ μ ini i = S.densityStep x hx
hSp : S.p = redDensity G S.X S.Y
⊢ False
```

</details>

Fixing the last two arithmetic steps of Lemma 5.2:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec5.lean'; s=open(p).read()
s=s.replace("""    unfold beta at h1
    have hXp : (0 : ℝ) < #S.X := by linarith""","""    unfold beta at h1
    have hXp : (0 : ℝ) < #S.X := lt_of_le_of_lt (by positivity) hX6""")
s=s.replace("""    have hSp : S.p = redDensity G S.X S.Y := rfl
    unfold beta
    rw [hSp]
    linarith""","""    unfold beta
    rw [le_sub_iff_add_le, add_comm]
    exact hdens""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=200 tools/check.sh ExponentialRamsey.Book.Sec5 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :" | head -60
```

**Output**

```
Build completed successfully (18420 jobs).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Sections 4-5 at algorithm level: Lemmas 4.1 (per step), 4.3, 5.2, 5.3, 5.4, Obs 5.8

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; echo ok
```

**Output**

```
ok
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Context.lean'; s=open(p).read()
s=s.replace("""  eps_half : eps k ^ (1 / 2 : ℝ) ≤ 1 / 2
""","""  eps_half : eps k ^ (1 / 2 : ℝ) ≤ 1 / 2
  eps_third : eps k ^ (1 / 2 : ℝ) ≤ 1 / 3
  two_sqrt_eps_le : 2 * eps k ^ (1 / 2 : ℝ) ≤ μ₀
""")
open(p,'w').write(s)
EOF
echo done
```

**Output**

```
done
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Sec6.lean</summary>

```lean
/-
# Section 6: Bounding the size of `Y`

* `degStep_density`: removing low-degree vertices boosts the density (used in Lemma 6.4 and
  Observation 7.7);
* `lemma_6_4_*`: [paper: Lemma 6.4];
* `lemma_6_5_*`: [paper: Lemma 6.5];
* `lemma_6_3`: [paper: Lemma 6.3];
* `lemma_6_2`: [paper: Lemma 6.2] `p_j ≥ p₀ - 3ε`;
* `lemma_6_1`: [paper: Lemma 6.1] `|Y_m| ≥ (p₀ - 2ε^{1/2})^{s+t} |Y₀|`.
-/
import ExponentialRamsey.Book.Sec5

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

section General

theorem redEdges_union {A B Y : Finset V} (h : Disjoint A B) :
    redEdges G (A ∪ B) Y = redEdges G A Y + redEdges G B Y := by
  unfold redEdges; rw [Finset.sum_union h]

/-- Removing from `X` the vertices with fewer than `(p - ξ)|Y|` red neighbours in `Y`: the
remaining set `X'` is nonempty and has density at least `p + |X \ X'| ξ / |X'|`. -/
theorem degStep_density {X X' Y : Finset V} (hX : X.Nonempty) (hY : Y.Nonempty) {ξ : ℝ}
    (hξ : 0 ≤ ξ)
    (hX' : ∀ x, x ∈ X' ↔ x ∈ X ∧ (redDensity G X Y - ξ) * #Y ≤ (#(redNbhd G x Y) : ℝ)) :
    X'.Nonempty ∧
      redDensity G X Y + #(X \ X') * ξ / #X' ≤ redDensity G X' Y := by
  set p := redDensity G X Y
  have hsub : X' ⊆ X := fun x hx => ((hX' x).1 hx).1
  have hXR : (0 : ℝ) < #X := by exact_mod_cast hX.card_pos
  have hYR : (0 : ℝ) < #Y := by exact_mod_cast hY.card_pos
  have hsplit : (redEdges G X Y : ℝ) = redEdges G X' Y + redEdges G (X \ X') Y := by
    rw [← Nat.cast_add, ← redEdges_union Finset.disjoint_sdiff, Finset.union_sdiff_of_subset hsub]
  have hlow : (redEdges G (X \ X') Y : ℝ) ≤ #(X \ X') * ((p - ξ) * #Y) := by
    unfold redEdges
    push_cast
    rw [← nsmul_eq_mul, ← Finset.sum_const]
    refine Finset.sum_le_sum fun x hx => ?_
    rw [Finset.mem_sdiff] at hx
    by_contra h
    exact hx.2 ((hX' x).2 ⟨hx.1, (not_le.1 h).le⟩)
  have he : (redEdges G X Y : ℝ) = p * #X * #Y := redEdges_eq_density_mul hX hY
  have hcard : (#X : ℝ) = #X' + #(X \ X') := by
    rw [← Nat.cast_add, Finset.card_sdiff_of_subset hsub, Nat.add_sub_cancel' (Finset.card_le_card hsub)]
  have hX'ne : X'.Nonempty := by
    by_contra hne
    rw [Finset.not_nonempty_iff_eq_empty] at hne
    have h0 : redEdges G X' Y = 0 := by simp [hne, redEdges]
    rw [hne] at hcard
    simp only [Finset.card_empty, Nat.cast_zero, zero_add, Finset.sdiff_empty] at hcard
    rw [hne, Finset.sdiff_empty] at hlow
    rw [h0, Nat.cast_zero, zero_add, hne, Finset.sdiff_empty] at hsplit
    have : p * #X * #Y ≤ #X * ((p - ξ) * #Y) := by linarith
    have : ξ * (#X * #Y) ≤ 0 := by nlinarith
    have hpos : 0 < (#X : ℝ) * #Y := by positivity
… (473 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && MAXLINES=300 tools/check.sh ExponentialRamsey.Book.Sec6 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :\|^μ :" | head -150
```

**Output**

```
error: ExponentialRamsey/Book/Sec6.lean:150:61: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  d ≥ 1
  c ≥ 0
  b ≥ 0
  b - c ≥ 1
  a ≥ 0
  a - d ≥ 0
where
 a := ↑(finalStep k ℓ μ ini)
 b := ↑(#(state k ℓ μ ini (i - 1)).X)
 c := ↑(ramsey k (ell34 ℓ))
 d := ↑i
--
error: ExponentialRamsey/Book/Sec6.lean:262:6: linarith failed to find a contradiction
case inr.inl
hε : 0 < eps k
hk : 0 < ↑k
--
failed
warning: ExponentialRamsey/Book/Sec6.lean:266:10: `if_pos` has been deprecated: Use `ite_eq_left` instead

Hint: Replace the deprecated name:
  i̵f̵_̵p̵o̵s̵i̲t̲e̲_̲e̲q̲_̲l̲e̲f̲t̲
warning: ExponentialRamsey/Book/Sec6.lean:266:20: `if_neg` has been deprecated: Use `ite_eq_right` instead

Hint: Replace the deprecated name:
  i̵f̵_̵n̵e̵g̵i̲t̲e̲_̲e̲q̲_̲r̲i̲g̲h̲t̲
error: ExponentialRamsey/Book/Sec6.lean:266:32: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  ?a + 0
in the target expression
  (state k ℓ μ ini (i - 1 - 1)).p - (state k ℓ μ ini i).p ≤ eps k / ↑k + ↑0

case inr.inr.inl
--
error: ExponentialRamsey/Book/Sec6.lean:284:51: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  ∑ a ∈ ?m.630, if ?p a then ?f a else 0
in the target expression
  ∑ a ∈ setZ k ℓ μ ini with a ∈ R, eps k / ↑k + ∑ x ∈ setZ k ℓ μ ini, ↑(if x ∈ B then 1 / k else 0) ≤ 2 * eps k

… (36 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec6.lean'; s=open(p).read()
s=s.replace("""  have hX : S.X.Nonempty := by
    have := card_X_gt_of_lt hlt; exact Finset.card_pos.1 (by omega)""","""  have hX : S.X.Nonempty :=
    Finset.card_pos.1 (lt_of_le_of_lt (Nat.zero_le _) (card_X_gt_of_lt hlt))""")
s=s.replace("(if i ∈ R then eps k / k else 0) + (if i ∈ B then 1 / k else 0)","(if i ∈ R then eps k / k else 0) + (if i ∈ B then 1 / (k : ℝ) else 0)")
s=s.replace("""  | succ n ih =>
    intro hn
    have ih := ih (by omega)
    set j := 2 * n""","""  | succ n ih =>
    intro hn
    have hε := C.eps_pos
    have ih := ih (by omega)
    set j := 2 * n""")
s=s.replace("""  have h2 : ini.p - 2 * eps k ^ (1 / 2 : ℝ) ≤ (1 - eps k ^ (1 / 2 : ℝ)) * (ini.p - 3 * eps k) := by
    rw [hεs]; nlinarith""","""  have h2 : ini.p - 2 * eps k ^ (1 / 2 : ℝ) ≤ (1 - eps k ^ (1 / 2 : ℝ)) * (ini.p - 3 * eps k) := by
    rw [hεs]
    set t := eps k ^ (1 / 2 : ℝ)
    have ha : 0 ≤ t * (2 - 3 * t - ini.p) := mul_nonneg hs0 (by linarith)
    have hb : 0 ≤ t ^ 3 := pow_nonneg hs0 3
    nlinarith""")
s=s.replace("""        intro hi h0; have := Finset.mem_Icc.1 (hT hi); omega
      simp [this, hf0]""","""        intro hi h0; have := Finset.mem_Icc.1 (hT hi); omega
      rw [this, Finset.card_empty, pow_zero, one_mul]; exact ⟨le_rfl, hf0⟩""")
# move prod_accumulate
i=s.index("/-- A multiplicative accumulation principle. -/")
j=s.index("/-- [paper: Lemma 6.1]")
blk=s[i:j]
s=s[:i]+s[j:]
s=s.replace("end General\n", blk+"end General\n")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Book.Sec6 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :\|^μ :" | head -100
```

**Output**

```
error: ExponentialRamsey/Book/Sec6.lean:331:8: linarith failed to find a contradiction
case neg
hε : 0 < eps k
hk : 0 < ↑k
--
failed
error: ExponentialRamsey/Book/Sec6.lean:343:23: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  d ≥ 0
  c ≥ 0
  c - d ≥ 1
  b ≥ 0
  b - c ≥ 1
  a ≥ 0
  a - b ≥ 0
where
 a := ↑(#R)
 b := ↑(#({x ∈ setZ k ℓ μ ini | x ∈ R}))
 c := ↑k
--
error: ExponentialRamsey/Book/Sec6.lean:507:4: linarith failed to find a contradiction
i : ℕ
hi : i ∈ redOrDensitySteps k ℓ μ ini
hmain : i ∈ mainSteps k ℓ μ ini
--
failed
Some required targets logged failures:
- ExponentialRamsey.Book.Sec6
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -n 318,346p ExponentialRamsey/Book/Sec6.lean; sed -n 495,508p ExponentialRamsey/Book/Sec6.lean; export PATH=$HOME/.elan/bin:$PATH; lake build ExponentialRamsey.Book.Sec6 2>&1 | grep -A60 "331:8" | grep "^h\|⊢" | head -30
```

**Output**

```
disjoint_bigBlueSteps_redOrDensitySteps hb (redSteps_subset h)
      rw [if_pos h, if_neg hnB, add_zero]
      have h1 := C.lemma_6_4_red h
      set p' := (state k ℓ μ ini (i - 1)).p
      by_cases hh : height k ini.p p' = 1
      · rw [hh, alpha_one] at h1; linarith
      · have h2 : 2 ≤ height k ini.p p' := by have := one_le_height (k := k) (p₀ := ini.p) (p := p'); omega
        have hq : qh k ini.p 1 < p' := (lt_height_iff C.one_le_k le_rfl).1 (by omega)
        have hq0 : ini.p ≤ p' := by
          have := qh_mono (p₀ := ini.p) C.one_le_k (show (0 : ℕ) ≤ 1 by norm_num)
          rw [qh_zero] at this; linarith
        have h3 := (obs_5_7 (p₀ := ini.p) C.one_le_k hq0).2
        have hε1 : eps k ≤ 1 := by linarith [C.eps_le_quarter]
        nlinarith
    · -- density-boost: impossible in `Z`
      exfalso
      have := C.lemma_6_4_density h
      linarith
  refine (Finset.sum_le_sum hbound).trans ?_
  rw [Finset.sum_add_distrib, ← Finset.sum_filter, ← Finset.sum_filter, Finset.sum_const,
    Finset.sum_const, nsmul_eq_mul, nsmul_eq_mul]
  have hR : (#((setZ k ℓ μ ini).filter (· ∈ R)) : ℝ) ≤ k := by
    have : #((setZ k ℓ μ ini).filter (· ∈ R)) ≤ #R := Finset.card_le_card (fun i hi =>
      (Finset.mem_filter.1 hi).2)
    have h2 := card_redSteps_lt (k := k) (ℓ := ℓ) (μ := μ) (ini := ini) C.red
    exact_mod_cast (by omega : #((setZ k ℓ μ ini).filter (· ∈ R)) ≤ k)
  have hB : (#((setZ k ℓ μ ini).filter (· ∈ B)) : ℝ) ≤ (ℓ : ℝ) ^ (3 / 4 : ℝ) := by
    have : #((setZ k ℓ μ ini).filter (· ∈ B)) ≤ #B := Finset.card_le_card (fun i hi =>
      (Finset.mem_filter.1 hi).2)
    rw [← Real.rpow_natCast, ← Real.rpow_mul C.eps_pos.le]; norm_num
  have hp1 : ini.p ≤ 1 := p_le_one ini
  have hp0 := C.p₀_pos
  -- `(1 - √ε)(p₀ - 3ε) ≥ p₀ - 2√ε`
  have h1 : (1 - eps k ^ (1 / 2 : ℝ)) * (ini.p - 3 * eps k) ≤
      (1 - eps k ^ (1 / 2 : ℝ)) * (state k ℓ μ ini (i - 1 - 1)).p :=
    mul_le_mul_of_nonneg_left h62 (by linarith)
  have h2 : ini.p - 2 * eps k ^ (1 / 2 : ℝ) ≤ (1 - eps k ^ (1 / 2 : ℝ)) * (ini.p - 3 * eps k) := by
    rw [hεs]
    set t := eps k ^ (1 / 2 : ℝ)
    have ha : 0 ≤ t * (2 - 3 * t - ini.p) := mul_nonneg hs0 (by linarith)
… (22 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec6.lean'; s=open(p).read()
s=s.replace("""        have hε1 : eps k ≤ 1 := by linarith [C.eps_le_quarter]
        nlinarith""","""        have hε1 : eps k ≤ 1 := by linarith [C.eps_le_quarter]
        have e : eps k * (p' - ini.p + 1 / k) = eps k * (p' - ini.p) + eps k / k := by ring
        have hm : 0 ≤ (1 - eps k) * (p' - ini.p) := mul_nonneg (by linarith) (by linarith)
        nlinarith""")
s=s.replace("""    exact_mod_cast (by omega : #((setZ k ℓ μ ini).filter (· ∈ R)) ≤ k)""","""    exact_mod_cast (this.trans h2.le)""")
open(p,'w').write(s)
EOF
export PATH=$HOME/.elan/bin:$PATH; lake build ExponentialRamsey.Book.Sec6 2>&1 | grep -B2 -A60 "error" | grep "error\|^h[0-9a-zA-Z]* :\|⊢" | head -40
```

**Output**

```
error: ExponentialRamsey/Book/Sec6.lean:509:4: linarith failed to find a contradiction
hi : i ∈ redOrDensitySteps k ℓ μ ini
hmain : i ∈ mainSteps k ℓ μ ini
hD : i - 1 ∈ degSteps k ℓ μ ini
hlt : i - 1 ≤ finalStep k ℓ μ ini
hlt2 : i - 1 - 1 ≤ finalStep k ℓ μ ini
hY : #(state k ℓ μ ini i).Y = #(redNbhd G (centralX hi) (state k ℓ μ ini (i - 1)).Y)
h62 : ini.p - 3 * eps k ≤ (state k ℓ μ ini (i - 1 - 1)).p
hp1 : ini.p ≤ 1
hp0 : 0 < ini.p
h58 :
hs : t ≤ 1 / 3
hs0 : 0 ≤ t
h1 : (1 - t) * (ini.p - 3 * eps k) ≤ (1 - t) * (state k ℓ μ ini (i - 1 - 1)).p
ha : 0 ≤ t * (2 - 3 * t - ini.p)
hb : 0 ≤ t ^ 3
⊢ False
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec6.lean'; s=open(p).read()
s=s.replace("""    rw [hεs]
    set t := eps k ^ (1 / 2 : ℝ)
    have ha : 0 ≤ t * (2 - 3 * t - ini.p) := mul_nonneg hs0 (by linarith)
    have hb : 0 ≤ t ^ 3 := pow_nonneg hs0 3
    nlinarith""","""    have ht2 := hεs
    generalize eps k ^ (1 / 2 : ℝ) = t at ht2 hs hs0 ⊢
    rw [ht2]
    have ha : 0 ≤ t * (2 - 3 * t - ini.p) := mul_nonneg hs0 (by linarith)
    have hb : 0 ≤ t ^ 3 := pow_nonneg hs0 3
    nlinarith""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=100 tools/check.sh ExponentialRamsey.Book.Sec6 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :\|^μ :" | head -60
```

**Output**

```
Build completed successfully (18422 jobs).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Section 6: Lemmas 6.1-6.4, Observation 7.7

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; grep -rn "theorem one_add_mul_self_le_rpow_one_add\|theorem rpow_le_rpow_of_exponent_le\|theorem floor_le\b" lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Pow/*.lean lean/.lake/packages/mathlib/Mathlib/Analysis/Convex/SpecificFunctions/*.lean | head
```

**Output**

```
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Pow/NNReal.lean:332:@[gcongr] theorem rpow_le_rpow_of_exponent_le {x : ℝ≥0} {y z : ℝ} (hx : 1 ≤ x) (hyz : y ≤ z) :
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Pow/NNReal.lean:851:@[gcongr] theorem rpow_le_rpow_of_exponent_le {x : ℝ≥0∞} {y z : ℝ} (hx : 1 ≤ x) (hyz : y ≤ z) :
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Pow/Real.lean:613:theorem rpow_le_rpow_of_exponent_le (hx : 1 ≤ x) (hyz : y ≤ z) : x ^ y ≤ x ^ z := by
lean/.lake/packages/mathlib/Mathlib/Analysis/Convex/SpecificFunctions/Basic.lean:130:theorem one_add_mul_self_le_rpow_one_add {s : ℝ} (hs : -1 ≤ s) {p : ℝ} (hp : 1 ≤ p) :
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Sec65.lean</summary>

```lean
/-
# Lemma 6.5: how the height changes

* `lemma_6_5_red`:     `h(p_i) ≥ h(p_{i-1}) - 2`                 for `i ∈ R`;
* `lemma_6_5_mono`:    `h(p_i) ≥ h(p_{i-1})`                     for `i ∈ S ∪ D`;
* `lemma_6_5_blue`:    `h(p_i) ≥ h(p_{i-2}) - 2ε^{-1/2} - 1`     for `i ∈ B`.

(The paper states the last bound without the `- 1`; it treats `ε^{-1/2}` as an integer. The
weaker bound is all that is needed.)
-/
import ExponentialRamsey.Book.Sec6

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

section Heights

variable {k : ℕ} {p₀ : ℝ}

/-- `q_{h-1} - α_h ≥ q_{h-3}` for `h ≥ 4` (when `ε (1 + ε) ≤ 1`). -/
theorem qh_sub_alpha_ge (hk : 1 ≤ k) (hε : eps k * (1 + eps k) ≤ 1) {h : ℕ} (hh : 4 ≤ h) :
    qh k p₀ (h - 3) ≤ qh k p₀ (h - 1) - alpha k h := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hh
  -- write `h = (j + 2) + 2`, where `j + 2 ≥ 1`
  have e1 : qh k p₀ (4 + j - 1) - qh k p₀ (4 + j - 1 - 1) = alpha k (4 + j - 1) :=
    qh_sub_pred (by omega)
  have e2 : qh k p₀ (4 + j - 1 - 1) - qh k p₀ (4 + j - 3) = alpha k (4 + j - 2) := by
    have := qh_sub_pred (k := k) (p₀ := p₀) (h := 4 + j - 2) (by omega)
    rwa [show 4 + j - 2 - 1 = 4 + j - 3 by omega, show 4 + j - 2 = 4 + j - 1 - 1 by omega] at this
  have a1 : alpha k (4 + j - 1) = (1 + eps k) * alpha k (4 + j - 2) := by
    rw [show 4 + j - 1 = (4 + j - 2) + 1 by omega, alpha_add (by omega), pow_one]
  have a2 : alpha k (4 + j) = (1 + eps k) ^ 2 * alpha k (4 + j - 2) := by
    rw [show 4 + j = (4 + j - 2) + 2 by omega, alpha_add (by omega)]
    congr 2; omega
  have hpos := alpha_nonneg (k := k) (4 + j - 2)
  have hε0 := eps_nonneg (k := k)
  rw [show 4 + j - 2 = 4 + j - 1 - 1 by omega] at e2 a1 a2 hpos
  have : (1 + eps k) ^ 2 * alpha k (4 + j - 1 - 1) ≤
      (1 + eps k) * alpha k (4 + j - 1 - 1) + alpha k (4 + j - 1 - 1) := by
    have : (1 + eps k) ^ 2 ≤ (1 + eps k) + 1 := by nlinarith
    nlinarith
  linarith

end Heights

namespace Context

variable {μ₀ : ℝ} {k ℓ : ℕ} {μ : ℝ} {ini : Config G} (C : Context μ₀ k ℓ μ ini)
include C

theorem eps_mul_one_add_le : eps k * (1 + eps k) ≤ 1 := by
  have := C.eps_le_quarter; have := C.eps_pos; nlinarith

/-- [paper: Lemma 6.5] (red steps) `h(p_{i-1}) ≤ h(p_i) + 2` for `i ∈ R`. -/
theorem lemma_6_5_red {i : ℕ} (hi : i ∈ redSteps k ℓ μ ini) :
    height k ini.p (state k ℓ μ ini (i - 1)).p ≤ height k ini.p (state k ℓ μ ini i).p + 2 := by
  set h := height k ini.p (state k ℓ μ ini (i - 1)).p
… (106 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=100 tools/check.sh ExponentialRamsey.Book.Sec65 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :\|^μ :" | head -70
```

**Output**

```
error: ExponentialRamsey/Book/Sec65.lean:37:13: No goals to be solved
error: ExponentialRamsey/Book/Sec65.lean:149:10: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  K * (eps k * (1 + eps k) ^ (h - 1))
in the target expression
  ini.p * ↑k + ((1 + eps k) ^ (h - 1) - 1) - eps k * (1 + eps k) ^ (h - 1) * K =
    ini.p * ↑k + ((1 + eps k) ^ (h - 1) * (1 - eps k ^ (1 / 2)) - 1)

--
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec65.lean'; s=open(p).read()
s=s.replace("""    rw [show 4 + j = (4 + j - 2) + 2 by omega, alpha_add (by omega)]
    congr 2; omega""","""    rw [show 4 + j = (4 + j - 2) + 2 by omega, alpha_add (by omega)]""")
s=s.replace("""      field_simp
      rw [show K * (eps k * (1 + eps k) ^ (h - 1)) = (K * eps k) * (1 + eps k) ^ (h - 1) by ring,
        this]
      ring""","""      field_simp
      rw [show eps k * (1 + eps k) ^ (h - 1) * K = (K * eps k) * (1 + eps k) ^ (h - 1) by ring,
        this]
      ring""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=100 tools/check.sh ExponentialRamsey.Book.Sec65 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :\|^μ :" | head -70
```

**Output**

```
error: ExponentialRamsey/Book/Sec65.lean:35:71: unsolved goals
k : ℕ
p₀ : ℝ
hk : 1 ≤ k
hε : eps k * (1 + eps k) ≤ 1
j : ℕ
hh : 4 ≤ 4 + j
e1 : qh k p₀ (4 + j - 1) - qh k p₀ (4 + j - 1 - 1) = alpha k (4 + j - 1)
e2 : qh k p₀ (4 + j - 1 - 1) - qh k p₀ (4 + j - 3) = alpha k (4 + j - 2)
a1 : alpha k (4 + j - 1) = (1 + eps k) * alpha k (4 + j - 2)
⊢ (1 + eps k) ^ 2 * alpha k (4 + j - 2) = (1 + eps k) ^ 2 * alpha k (4 + j - 2 + 2 - 2)
Some required targets logged failures:
- ExponentialRamsey.Book.Sec65
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec65.lean'; s=open(p).read()
s=s.replace("""    rw [show 4 + j = (4 + j - 2) + 2 by omega, alpha_add (by omega)]
  have hpos""","""    rw [show 4 + j = (4 + j - 2) + 2 by omega, alpha_add (by omega),
      show 4 + j - 2 + 2 - 2 = 4 + j - 2 by omega]
  have hpos""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=100 tools/check.sh ExponentialRamsey.Book.Sec65 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :\|^μ :" | head -70
```

**Output**

```
Build completed successfully (18424 jobs).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Lemma 6.5 (height changes)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; grep -n "theorem sum_Icc_succ_top\|theorem Icc_insert_succ_right" -r lean/.lake/packages/mathlib/Mathlib/Algebra/BigOperators/Intervals.lean lean/.lake/packages/mathlib/Mathlib/Order/Interval/Finset/Nat.lean | head
```

**Output**

```
(Bash completed with no output)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean/.lake/packages/mathlib && grep -rn "sum_Icc_succ_top\|prod_Icc_succ_top\|Icc_insert_succ_right" Mathlib --include=*.lean | head -5
```

**Output**

```
Mathlib/NumberTheory/Chebyshev.lean:592:    simp only [le_add_iff_nonneg_left, _root_.zero_le, sum_Icc_succ_top, ih, c]
Mathlib/Algebra/BigOperators/Intervals.lean:78:theorem prod_Icc_succ_top {a b : ℕ} (hab : a ≤ b + 1) (f : ℕ → M) :
Mathlib/Algebra/Ring/GeomSum.lean:341:  | succ m ih => grind [sum_range_succ, sum_Icc_succ_top]
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Sec7a.lean</summary>

```lean
/-
# Section 7, part 1: large jumps in the height are rare

* `sum_height_le`: equations (29), (30), (32): `∑_{i ∈ R ∪ S} (h(p_i) - h(p_{i-2})) ≤ o(k)`;
* `card_jumps_le`: the common argument behind Lemmas 7.5 and 7.10;
* `lemma_7_5`: [paper: Lemma 7.5] `|S \ S*| ≤ 3 ε^{1/4} k`;
* `lemma_7_10`: [paper: Lemma 7.10].
-/
import ExponentialRamsey.Book.Sec65

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

/-- Telescoping: `∑_{i=1}^{n} (f i - f (i-1)) = f n - f 0`. -/
theorem sum_Icc_sub (f : ℕ → ℝ) : ∀ n : ℕ, ∑ i ∈ Icc 1 n, (f i - f (i - 1)) = f n - f 0 := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_Icc_succ_top (by omega), ih, Nat.add_sub_cancel]; ring

variable {μ₀ : ℝ} {k ℓ : ℕ} {μ : ℝ} {ini : Config G}

/-- `h_i = h(p_i)`, as a real number. -/
noncomputable def hgt (k ℓ : ℕ) (μ : ℝ) (ini : Config G) (i : ℕ) : ℝ :=
  height k ini.p (state k ℓ μ ini i).p

/-- The set `S*` of moderate density-boost steps, (26). -/
noncomputable def moderateSteps (k ℓ : ℕ) (μ : ℝ) (ini : Config G) : Finset ℕ := by
  classical
  exact (densitySteps k ℓ μ ini).filter fun i =>
    hgt k ℓ μ ini i - hgt k ℓ μ ini (i - 1) ≤ eps k ^ (-(1 / 4 : ℝ))

theorem mem_moderateSteps {i : ℕ} : i ∈ moderateSteps k ℓ μ ini ↔
    i ∈ densitySteps k ℓ μ ini ∧ hgt k ℓ μ ini i - hgt k ℓ μ ini (i - 1) ≤ eps k ^ (-(1 / 4 : ℝ)) := by
  classical
  unfold moderateSteps; rw [Finset.mem_filter]

theorem moderateSteps_subset : moderateSteps k ℓ μ ini ⊆ densitySteps k ℓ μ ini :=
  fun _ hi => (mem_moderateSteps.1 hi).1

namespace Context

variable (C : Context μ₀ k ℓ μ ini)
include C

theorem hgt_mono_deg {i : ℕ} (hi : i ∈ degSteps k ℓ μ ini) :
    hgt k ℓ μ ini (i - 1) ≤ hgt k ℓ μ ini i := by
  unfold hgt; exact_mod_cast C.lemma_6_5_deg hi

/-- The sum of the height changes over pairs of steps `(i - 1, i)` with `i ∈ R ∪ B ∪ S` is at
most the total change `h(p_m) - h(p_0)`, by (30). -/
theorem sum_main_hgt_le :
    ∑ i ∈ mainSteps k ℓ μ ini, (hgt k ℓ μ ini i - hgt k ℓ μ ini (i - 1 - 1)) ≤
      hgt k ℓ μ ini (finalStep k ℓ μ ini) - hgt k ℓ μ ini 0 := by
  classical
  set f := hgt k ℓ μ ini
… (172 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Context.lean'; s=open(p).read()
s=s.replace("""  beta_lower : 1 / (k : ℝ) ^ 2 ≤ eps k / k / 4
""","""  beta_lower : 1 / (k : ℝ) ^ 2 ≤ eps k / k / 4
  /-- Used in Lemmas 7.5 and 7.10. -/
  jump_bound : 2 * k + 2 * Real.log k / eps k +
    (2 * eps k ^ (-(1 / 2 : ℝ)) + 1) * (k : ℝ) ^ (3 / 4 : ℝ) ≤ 3 * k
""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=100 tools/check.sh ExponentialRamsey.Book.Sec7a 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :\|^μ :" | head -70
```

**Output**

```
error: ExponentialRamsey/Book/Sec7a.lean:122:33: Unknown identifier `hR`
warning: ExponentialRamsey/Book/Sec7a.lean:198:6: `if_neg` has been deprecated: Use `ite_eq_right` instead

Hint: Replace the deprecated name:
  i̵f̵_̵n̵e̵g̵i̲t̲e̲_̲e̲q̲_̲r̲i̲g̲h̲t̲
Some required targets logged failures:
- ExponentialRamsey.Book.Sec7a
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec7a.lean'; s=open(p).read()
s=s.replace("""    split_ifs with hiT hR
    · simpa [hR] using hjump i hiT
    · simpa [hR] using hjump i hiT
    · -- `i ∈ R \\ T`""","""    by_cases hiT : i ∈ T
    · rw [if_pos hiT]; exact hjump i hiT
    rw [if_neg hiT, zero_sub]
    split_ifs with hR
    · -- `i ∈ R \\ T`""")
s=s.replace("""      unfold hgt at h2 ⊢
      have : (height k ini.p (state k ℓ μ ini (i - 1)).p : ℝ) ≤
          height k ini.p (state k ℓ μ ini i).p + 2 := by exact_mod_cast h1
      linarith
    · -- `i ∈ S \\ T`""","""      unfold hgt at h2 ⊢
      have : (height k ini.p (state k ℓ μ ini (i - 1)).p : ℝ) ≤
          height k ini.p (state k ℓ μ ini i).p + 2 := by exact_mod_cast h1
      linarith
    · -- `i ∈ S \\ T`
      rw [neg_zero]""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=100 tools/check.sh ExponentialRamsey.Book.Sec7a 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :\|^μ :\|deprecated\|Hint\|i̵" | head -70
```

**Output**

```
Build completed successfully (18426 jobs).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Lemmas 7.5, 7.10 (height jumps)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; cd lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Context.lean'; s=open(p).read()
s=s.replace("""  /-- Used in Lemmas 7.5 and 7.10. -/""","""  /-- Used in Lemma 7.8. -/
  n78 : 2 / (k : ℝ) ^ 2 ≤ eps k ^ (1 / 2 : ℝ) / k
  /-- Used in Lemma 7.9. -/
  n79 : (1 + eps k) ^ (eps k ^ (-(1 / 4 : ℝ)) + 1) ≤ 1 + 2 * eps k ^ (3 / 4 : ℝ)
  /-- Used in Lemma 7.11. -/
  n711a : (1 + eps k) ^ (⌈eps k ^ (-(1 / 4 : ℝ))⌉₊ + 1) ≤ 2
  n711b : eps k ^ (1 / 2 : ℝ) * (1 + eps k) ^ (⌈eps k ^ (-(1 / 4 : ℝ))⌉₊ +
    ⌈2 * eps k ^ (-(1 / 2 : ℝ))⌉₊) * (k : ℝ) ^ (3 / 4 : ℝ) / k ≤ eps k
  n711c : 1 ≤ eps k ^ (1 / 4 : ℝ) * k
  /-- Used in Lemmas 7.5 and 7.10. -/""")
open(p,'w').write(s)
EOF
echo ok
```

**Output**

```
ok
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Sec7b.lean</summary>

```lean
/-
# Section 7, part 2: degree regularisation steps

* `lemma_7_8`:  [paper: Lemma 7.8]  `|X_i| ≥ |X_{i-1}| / k²` for `i ∈ D`;
* `lemma_7_9`:  [paper: Lemma 7.9];
* `lemma_7_11`: [paper: Lemma 7.11];
* `lemma_7_12`: [paper: Lemma 7.12].
-/
import ExponentialRamsey.Book.Sec7a

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
variable {μ₀ : ℝ} {k ℓ : ℕ} {μ : ℝ} {ini : Config G}

/-- For a quantity `f` which does not decrease in degree regularisation steps,
`∑_{i ∈ R ∪ B ∪ S} (f i - f (i - 2)) ≤ f m - f 0`. -/
theorem sum_main_le (f : ℕ → ℝ)
    (hf : ∀ i ∈ degSteps k ℓ μ ini, f (i - 1) ≤ f i) :
    ∑ i ∈ mainSteps k ℓ μ ini, (f i - f (i - 1 - 1)) ≤ f (finalStep k ℓ μ ini) - f 0 := by
  classical
  have hsplit : ∀ i, f i - f (i - 1 - 1) = (f i - f (i - 1)) + (f (i - 1) - f (i - 1 - 1)) := by
    intro i; ring
  simp_rw [hsplit]
  rw [Finset.sum_add_distrib]
  have h2 : ∑ i ∈ mainSteps k ℓ μ ini, (f (i - 1) - f (i - 1 - 1)) ≤
      ∑ j ∈ degSteps k ℓ μ ini, (f j - f (j - 1)) := by
    have hinj : Set.InjOn (· - 1) (mainSteps k ℓ μ ini : Set ℕ) := by
      intro a ha b hb hab
      have := two_le_of_mem_mainSteps ha; have := two_le_of_mem_mainSteps hb
      simp only at hab; omega
    rw [← Finset.sum_image (f := fun j => f j - f (j - 1)) hinj]
    apply Finset.sum_le_sum_of_subset_of_nonneg
    · intro j hj
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hj
      exact sub_one_mem_degSteps hi
    · intro j hj _
      have := hf j hj; linarith
  have htot := sum_Icc_sub f (finalStep k ℓ μ ini)
  rw [← degSteps_union_mainSteps, Finset.sum_union disjoint_degSteps_mainSteps] at htot
  linarith

namespace Context

variable (C : Context μ₀ k ℓ μ ini)
include C

/-- [paper: Lemma 7.8] `|X_i| ≥ |X_{i-1}| / k²` for `i ∈ D`. -/
theorem lemma_7_8 {i : ℕ} (hi : i ∈ degSteps k ℓ μ ini) :
    (#(state k ℓ μ ini (i - 1)).X : ℝ) ≤ (k : ℝ) ^ 2 * #(state k ℓ μ ini i).X := by
  obtain ⟨hne, h⟩ := C.obs_7_7 hi
  set Xp := (state k ℓ μ ini (i - 1)).X
  set Xi := (state k ℓ μ ini i).X
  have hsub : Xi ⊆ Xp := by
    rw [state_of_mem_degSteps hi]; exact degKeep_subset
  have hXi : (0 : ℝ) < #Xi := by exact_mod_cast hne.card_pos
  have hk := C.k_pos
  have hε := C.eps_pos
… (380 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && MAXLINES=200 tools/check.sh ExponentialRamsey.Book.Sec7b 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :\|^μ :\|deprecated\|Hint\|i̵\|^$" | grep -B1 -A25 "error" | head -150
```

**Output**

```
error: ExponentialRamsey/Book/Sec7b.lean:57:8: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  state k ℓ μ ini i
in the target expression
  Xi ⊆ Xp
--
error: ExponentialRamsey/Book/Sec7b.lean:83:24: Tactic `rewrite` failed: Did not find an occurrence of the pattern in the current goal
i : ℕ
hi : i ∈ degSteps k ℓ μ ini
--
error: ExponentialRamsey/Book/Sec7b.lean:102:8: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  state k ℓ μ ini i
in the target expression
  Xi ⊆ Xp
--
error: ExponentialRamsey/Book/Sec7b.lean:155:34: Application type mismatch: The argument
  le_of_not_gt fun a ↦
    Mathlib.Tactic.Linarith.lt_irrefl
      (Eq.mp
        (congrArg (fun _a ↦ _a < 0)
          (Mathlib.Tactic.Ring.of_eq
            (Mathlib.Tactic.Ring.Common.add_congr
              (Mathlib.Tactic.Ring.Common.sub_congr
                (Mathlib.Tactic.Ring.Common.mul_congr
                  (Mathlib.Tactic.Ring.Common.mul_congr
                    (Mathlib.Tactic.Ring.cast_pos (Mathlib.Meta.NormNum.isNat_ofNat ℝ Nat.cast_one))
                    (Mathlib.Tactic.Ring.Common.atom_pf (↑(#(Xp \ Xi))) rfl
                      (Eq.mpr
--
error: ExponentialRamsey/Book/Sec7b.lean:342:59: unsolved goals
T : Finset ℕ :=
  {i ∈ redOrDensitySteps k ℓ μ ini |
    (state k ℓ μ ini (i - 1 - 1)).p + eps k ^ (-(1 / 4)) * alpha k 1 ≤ (state k ℓ μ ini (i - 1)).p ∧
--
error: ExponentialRamsey/Book/Sec7b.lean:350:8: Tactic `rewrite` failed: Did not find an occurrence of the pattern in the current goal
T : Finset ℕ :=
  {i ∈ redOrDensitySteps k ℓ μ ini |
--
error: ExponentialRamsey/Book/Sec7b.lean:390:37: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  state k ℓ μ ini (i - 1)
in the target expression
… (3 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec6.lean'; s=open(p).read()
s=s.replace("""theorem lt_finalStep_of_mem_degSteps""","""omit C in
theorem X_subset_of_mem_degSteps {i : ℕ} (hi : i ∈ degSteps k ℓ μ ini) :
    (state k ℓ μ ini i).X ⊆ (state k ℓ μ ini (i - 1)).X := by
  rw [state_of_mem_degSteps hi]; exact degKeep_subset

theorem lt_finalStep_of_mem_degSteps""")
open(p,'w').write(s)
p='ExponentialRamsey/Book/Sec7b.lean'; s=open(p).read()
s=s.replace("""  have hsub : Xi ⊆ Xp := by
    rw [state_of_mem_degSteps hi]; exact degKeep_subset""","""  have hsub : Xi ⊆ Xp := X_subset_of_mem_degSteps hi""")
s=s.replace("""      have hsub' : Xi ⊆ Xp := by rw [state_of_mem_degSteps hD]; exact degKeep_subset""","""      have hsub' : Xi ⊆ Xp := X_subset_of_mem_degSteps hD""")
s=s.replace("""  have : (#(Xp \\ Xi) : ℝ) ≤ (k : ℝ) ^ 2 / 2 * #Xi := by
    rw [mul_div_assoc', le_div_iff₀ (by norm_num : (0 : ℝ) < 2)] at *
    have := hdiff
    rw [mul_div_assoc', div_le_iff₀ (by positivity)] at this
    nlinarith
  nlinarith""","""  have : (#(Xp \\ Xi) : ℝ) ≤ (k : ℝ) ^ 2 / 2 * #Xi := by
    have e : (#(Xp \\ Xi) : ℝ) = #(Xp \\ Xi) * (2 / (k : ℝ) ^ 2) * ((k : ℝ) ^ 2 / 2) := by
      field_simp
    rw [e]
    have := mul_le_mul_of_nonneg_right hdiff (show 0 ≤ (k : ℝ) ^ 2 / 2 by positivity)
    linarith
  nlinarith""")
s=s.replace("""    rw [e] at h3
    have := le_of_mul_le_mul_left (by linarith : (#(Xp \\ Xi) : ℝ) * (eps k ^ (-(1 / 2 : ℝ)) *
      alpha k h) ≤ (eps k ^ (-(1 / 2 : ℝ)) * alpha k h) * (2 * eps k ^ (1 / 4 : ℝ) * #Xi)) hK
    linarith""","""    rw [e] at h3
    have h3' : (eps k ^ (-(1 / 2 : ℝ)) * alpha k h) * #(Xp \\ Xi) ≤
        (eps k ^ (-(1 / 2 : ℝ)) * alpha k h) * (2 * eps k ^ (1 / 4 : ℝ) * #Xi) := by linarith
    exact le_of_mul_le_mul_left h3' hK""")
s=s.replace("""  have h3 : 3 * eps k / J = 3 * eps k ^ (1 / 4 : ℝ) * k := by
    rw [hJeq]
    have : eps k = eps k ^ (3 / 4 : ℝ) * eps k ^ (1 / 4 : ℝ) := by
      rw [← Real.rpow_add hε]; norm_num
    conv_lhs => rw [this]
    have : 0 < eps k ^ (3 / 4 : ℝ) := Real.rpow_pos_of_pos hε _
    field_simp
  have hT1 : (#T : ℝ) ≤ 1 + 3 * eps k / J := by
… (19 more lines)
```

**Output**

```
(Bash completed with no output)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
tools/check.sh ExponentialRamsey.Book.Sec7b 2>&1 | tail -3
```

**Output**

```
Build completed successfully (18428 jobs).
```

</details>

Lemmas 7.8, 7.9, 7.11 and 7.12 compile. Committing, then the products in Section 7: Lemmas 7.2, 7.3, 7.4 (via AM–GM), 7.6, and Lemma 7.1 itself.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Lemmas 7.8, 7.9, 7.11, 7.12

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; grep -rn "theorem geom_mean_le_arith_mean_weighted\|theorem inner_le_nnorm\|theorem prod_pow_le\|theorem geom_mean_le_arith_mean\b\|theorem inv_prod_le\|theorem geom_mean_le_arith_mean " lean/.lake/packages/mathlib/Mathlib/Analysis/MeanInequalities.lean | head
```

**Output**

```
128:theorem geom_mean_le_arith_mean_weighted (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i)
151:theorem geom_mean_le_arith_mean {ι : Type*} (s : Finset ι) (w : ι → ℝ) (z : ι → ℝ)
356:theorem geom_mean_le_arith_mean_weighted (w z : ι → ℝ≥0) (hw' : ∑ i ∈ s, w i = 1) :
443:theorem geom_mean_le_arith_mean_weighted (w : ι → ℝ≥0) (z : ι → ℝ≥0∞) (hw : ∑ i ∈ s, w i = 1) :
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 125,175p lean/.lake/packages/mathlib/Mathlib/Analysis/MeanInequalities.lean
```

**Output**

```
/-- **AM-GM inequality**: The geometric mean is less than or equal to the arithmetic mean, weighted
version for real-valued nonnegative functions. -/
theorem geom_mean_le_arith_mean_weighted (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i)
    (hw' : ∑ i ∈ s, w i = 1) (hz : ∀ i ∈ s, 0 ≤ z i) :
    ∏ i ∈ s, z i ^ w i ≤ ∑ i ∈ s, w i * z i := by
  -- If some number `z i` equals zero and has non-zero weight, then LHS is 0 and RHS is nonnegative.
  by_cases! A : ∃ i ∈ s, z i = 0 ∧ w i ≠ 0
  · rcases A with ⟨i, his, hzi, hwi⟩
    rw [prod_eq_zero his]
    · exact sum_nonneg fun j hj => mul_nonneg (hw j hj) (hz j hj)
    · rw [hzi]
      exact zero_rpow hwi
  -- If all numbers `z i` with non-zero weight are positive, then we apply Jensen's inequality
  -- for `exp` and numbers `log (z i)` with weights `w i`.
  · have := convexOn_exp.map_sum_le hw hw' fun i _ => Set.mem_univ <| log (z i)
    simp only [exp_sum, smul_eq_mul, mul_comm (w _) (log _)] at this
    convert this using 1 <;> [apply prod_congr rfl; apply sum_congr rfl] <;> intro i hi
    · rcases eq_or_lt_of_le (hz i hi) with hz | hz
      · simp [A i hi hz.symm]
      · exact rpow_def_of_pos hz _
    · rcases eq_or_lt_of_le (hz i hi) with hz | hz
      · simp [A i hi hz.symm]
      · rw [exp_log hz]

/-- **AM-GM inequality**: The geometric mean is less than or equal to the arithmetic mean. -/
theorem geom_mean_le_arith_mean {ι : Type*} (s : Finset ι) (w : ι → ℝ) (z : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : 0 < ∑ i ∈ s, w i) (hz : ∀ i ∈ s, 0 ≤ z i) :
    (∏ i ∈ s, z i ^ w i) ^ (∑ i ∈ s, w i)⁻¹ ≤ (∑ i ∈ s, w i * z i) / (∑ i ∈ s, w i) := by
  convert geom_mean_le_arith_mean_weighted s (fun i => (w i) / ∑ i ∈ s, w i) z ?_ ?_ hz
  · rw [← finsetProd_rpow _ _ (fun i hi => rpow_nonneg (hz _ hi) _) _]
    refine Finset.prod_congr rfl (fun _ ih => ?_)
    rw [div_eq_mul_inv, rpow_mul (hz _ ih)]
  · simp_rw [div_eq_mul_inv, mul_assoc, mul_comm, ← mul_assoc, ← Finset.sum_mul, mul_comm]
  · exact fun _ hi => div_nonneg (hw _ hi) (le_of_lt hw')
  · simp_rw [div_eq_mul_inv, ← Finset.sum_mul]
    exact mul_inv_cancel₀ (by linarith)

theorem geom_mean_weighted_of_constant (w z : ι → ℝ) (x : ℝ) (hw : ∀ i ∈ s, 0 ≤ w i)
    (hw' : ∑ i ∈ s, w i = 1) (hz : ∀ i ∈ s, 0 ≤ z i) (hx : ∀ i ∈ s, w i ≠ 0 → z i = x) :
    ∏ i ∈ s, z i ^ w i = x :=
… (10 more lines)
```

</details>

Mathlib has the weighted AM–GM inequality. Writing the product part of Section 7:

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Sec7c.lean</summary>

```lean
/-
# Section 7, part 3: the lower bound on `|X|`

* `betaAvg` = `β`, defined in (25);
* `lemma_7_1`: [paper: Lemma 7.1]
  `|X_m| ≥ E(k) µ^ℓ (1 - µ)^t (β/µ)^s |X_0|`, with an explicit error factor `E(k) = 2^{-o(k)}`
  (`errX`), obtained from Lemmas 7.2, 7.3, 7.4 and 7.6.
-/
import ExponentialRamsey.Book.Sec7b

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
variable {μ₀ : ℝ} {k ℓ : ℕ} {μ : ℝ} {ini : Config G}

/-- AM-GM: `∏ z_i ≤ (∑ z_i / n)^n` for nonnegative `z_i`. -/
theorem prod_le_avg_pow {ι : Type*} (s : Finset ι) (z : ι → ℝ) (hz : ∀ i ∈ s, 0 ≤ z i) :
    ∏ i ∈ s, z i ≤ ((∑ i ∈ s, z i) / #s) ^ #s := by
  rcases s.eq_empty_or_nonempty with rfl | hs
  · simp
  have hn : (0 : ℝ) < #s := by exact_mod_cast hs.card_pos
  have h := Real.geom_mean_le_arith_mean_weighted s (fun _ => 1 / (#s : ℝ)) z
    (fun _ _ => by positivity) (by rw [Finset.sum_const, nsmul_eq_mul]; field_simp) hz
  rw [← Finset.mul_sum, one_div_mul_eq_div] at h
  have h0 : 0 ≤ ∏ i ∈ s, z i ^ (1 / (#s : ℝ)) :=
    Finset.prod_nonneg fun i hi => Real.rpow_nonneg (hz i hi) _
  calc ∏ i ∈ s, z i = (∏ i ∈ s, z i ^ (1 / (#s : ℝ))) ^ #s := by
        rw [← Finset.prod_pow]
        refine Finset.prod_congr rfl fun i hi => ?_
        rw [← Real.rpow_natCast, ← Real.rpow_mul (hz i hi), one_div_mul_cancel hn.ne',
          Real.rpow_one]
    _ ≤ _ := pow_le_pow_left₀ h0 h _

/-- A multiplicative accumulation principle with varying factors. -/
theorem prod_accumulate' (f c : ℕ → ℝ) (m : ℕ) (hc : ∀ i ∈ Icc 1 m, 0 ≤ c i) (hf0 : 0 ≤ f 0)
    (hstep : ∀ i ∈ Icc 1 m, c i * f (i - 1) ≤ f i) :
    (∏ i ∈ Icc 1 m, c i) * f 0 ≤ f m := by
  have key : ∀ n ≤ m, (∏ i ∈ Icc 1 n, c i) * f 0 ≤ f n ∧ 0 ≤ f n := by
    intro n
    induction n with
    | zero => intro _; simp [hf0]
    | succ n ih =>
      intro hn
      obtain ⟨h1, h2⟩ := ih (by omega)
      have h3 := hstep (n + 1) (Finset.mem_Icc.2 ⟨by omega, hn⟩)
      have h4 := hc (n + 1) (Finset.mem_Icc.2 ⟨by omega, hn⟩)
      simp only [Nat.add_sub_cancel] at h3
      rw [Finset.prod_Icc_succ_top (by omega)]
      refine ⟨?_, le_trans (mul_nonneg h4 h2) h3⟩
      calc (∏ i ∈ Icc 1 n, c i) * c (n + 1) * f 0 = c (n + 1) * ((∏ i ∈ Icc 1 n, c i) * f 0) := by
            ring
        _ ≤ c (n + 1) * f n := mul_le_mul_of_nonneg_left h1 h4
        _ ≤ f (n + 1) := h3
  exact (key m le_rfl).1

/-- The parameter `β` of (25): `1/β` is the average of `1/β_i` over the moderate density-boost
steps (and `β = µ` if there are none). -/
noncomputable def betaAvg (k ℓ : ℕ) (μ : ℝ) (ini : Config G) : ℝ := by
… (109 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=200 tools/check.sh ExponentialRamsey.Book.Sec7c 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :\|^μ :\|deprecated\|Hint\|i̵\|^$" | grep -B1 -A25 "error" | head -100
```

**Output**

```
error: ExponentialRamsey/Book/Sec7c.lean:123:10: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  1 / beta ⋯ ≤ ↑k ^ 2
in the target expression
  1 / ↑k ^ 2 ≤ beta ⋯
--
error: ExponentialRamsey/Book/Sec7c.lean:132:16: unsolved goals
M : Finset ℕ := moderateSteps k ℓ μ ini
h : M.Nonempty
hM : 0 < ↑(#M)
--
error: ExponentialRamsey/Book/Sec7c.lean:148:8: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  M
in the target expression
  betaAvg k ℓ μ ini ^ #(moderateSteps k ℓ μ ini) ≤ ∏ i ∈ (moderateSteps k ℓ μ ini).attach, beta ⋯
case inl
--
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec7c.lean'; s=open(p).read()
s=s.replace("""      rw [one_div_le (hb) hk] at h1 ⊢
      · rw [one_div_le hb hk]; exact h1""","""      exact (one_div_le hb hk).2 h1""")
s=s.replace("""        ≤ 1 / (k : ℝ) ^ 2 * (#M * (k : ℝ) ^ 2) := mul_le_mul_of_nonneg_left hsum (by positivity)
      _ = #M := by field_simp""","""        ≤ 1 / (k : ℝ) ^ 2 * (#M * (k : ℝ) ^ 2) := mul_le_mul_of_nonneg_left hsum (by positivity)
      _ = #M := by rw [mul_comm, mul_assoc, mul_one_div_cancel hk.ne', mul_one]""")
s=s.replace("""  classical
  set M := moderateSteps k ℓ μ ini
  rcases M.eq_empty_or_nonempty with h | h
  · rw [h]; simp
  set b""","""  classical
  rcases (moderateSteps k ℓ μ ini).eq_empty_or_nonempty with h | h
  · rw [h]; simp
  set M := moderateSteps k ℓ μ ini
  set b""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=200 tools/check.sh ExponentialRamsey.Book.Sec7c 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :\|^μ :\|deprecated\|Hint\|i̵\|^$" | grep -B1 -A25 "error" | head -60
```

**Output**

```
error: ExponentialRamsey/Book/Sec7c.lean:146:8: Tactic `rewrite` failed: motive is not type correct:
  fun _a ↦ betaAvg k ℓ μ ini ^ #_a ≤ ∏ i ∈ _a.attach, beta ⋯
Error: Application type mismatch: The argument
  i.property
has type
  ↑i ∈ _a
but is expected to have type
  ↑i ∈ moderateSteps k ℓ μ ini
in the application
  moderateSteps_subset i.property
Explanation: The rewrite tactic rewrites an expression 'e' using an equality 'a = b' by the following process. First, it looks for all 'a' in 'e'. Second, it tries to abstract these occurrences of 'a' to create a function 'm := fun _a => ...', called the *motive*, with the property that 'm a' is definitionally equal to 'e'. Third, we observe that 'congrArg' implies that 'm a = m b', which can be u …
--
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec7c.lean'; s=open(p).read()
s=s.replace("""  rcases (moderateSteps k ℓ μ ini).eq_empty_or_nonempty with h | h
  · rw [h]; simp
""","""  rcases (moderateSteps k ℓ μ ini).eq_empty_or_nonempty with h | h
  · rw [Finset.card_eq_zero.2 h, pow_zero]
    apply le_of_eq; symm
    apply Finset.prod_eq_one
    intro i _
    exact absurd i.2 (by rw [h]; simp)
""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=200 tools/check.sh ExponentialRamsey.Book.Sec7c 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :\|^μ :\|deprecated\|Hint\|i̵\|^$" | grep -B1 -A25 "error\|Build" | head -40
```

**Output**

```
error: ExponentialRamsey/Book/Sec7c.lean:150:29: Tactic `rewrite` failed: motive is not type correct:
  fun _a ↦ ↑i ∉ _a
Error: Application type mismatch: The argument
  i
has type
  ↥(moderateSteps k ℓ μ ini)
but is expected to have type
  ↥_a
in the application
  ↑i
Explanation: The rewrite tactic rewrites an expression 'e' using an equality 'a = b' by the following process. First, it looks for all 'a' in 'e'. Second, it tries to abstract these occurrences of 'a' to create a function 'm := fun _a => ...', called the *motive*, with the property that 'm a' is definitionally equal to 'e'. Third, we observe that 'congrArg' implies that 'm a = m b', which can be u …
--
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec7c.lean'; s=open(p).read()
s=s.replace("""    exact absurd i.2 (by rw [h]; simp)""","""    have := i.2
    simp only [h, Finset.notMem_empty] at this""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=200 tools/check.sh ExponentialRamsey.Book.Sec7c 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :\|^μ :\|deprecated\|Hint\|i̵\|^$" | grep -B1 -A25 "error\|Build" | head -40
```

**Output**

```
Build completed successfully (18430 jobs).
```

</details>

The AM–GM step (Π_{S*} β_i ≥ β^{|S*|}) and the basic properties of β compile. Now the assembly of Lemma 7.1:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Section 7: beta, AM-GM for moderate steps

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; cd lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Context.lean'; s=open(p).read()
s=s.replace("""  /-- Used in Lemmas 7.5 and 7.10. -/""","""  /-- Used in Lemma 7.6. -/
  two_eps_quarter : 2 * eps k ^ (1 / 4 : ℝ) ≤ 1
  /-- Used in Lemmas 7.5 and 7.10. -/""")
open(p,'w').write(s)
EOF
grep -n "theorem rpow_le_rpow_of_exponent_ge\b\|theorem rpow_le_rpow_of_exponent_ge " .lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Pow/Real.lean | head -3
```

**Output**

```
639:theorem rpow_le_rpow_of_exponent_ge (hx0 : 0 < x) (hx1 : x ≤ 1) (hyz : z ≤ y) : x ^ y ≤ x ^ z := by
723:theorem rpow_le_rpow_of_exponent_ge' (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (hz : 0 ≤ z) (hyz : z ≤ y) :
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Sec7d.lean</summary>

```lean
/-
# Section 7, part 4: Lemma 7.1

`lemma_7_1`: `|X_m| ≥ E(k) µ^ℓ (1 - µ)^t (β/µ)^s |X_0|`, where `E(k) = errX k` collects the
losses of Lemmas 7.2 (red steps), 7.3 (big blue steps), 7.4 (density-boost steps) and
7.6 (degree regularisation steps).
-/
import ExponentialRamsey.Book.Sec7c

namespace ExponentialRamsey

open Finset Real Config

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
variable {μ₀ : ℝ} {k ℓ : ℕ} {μ : ℝ} {ini : Config G}

/-- The error factor in Lemma 7.1 (a function of `k` only), which is `2^{-o(k)}`. -/
noncomputable def errX (k : ℕ) : ℝ :=
  (1 - 1 / (k : ℝ)) ^ k * (2 : ℝ) ^ (-(k : ℝ) ^ (3 / 4 : ℝ)) *
    ((k : ℝ) ^ 2) ^ (-(3 * eps k ^ (1 / 4 : ℝ) * k)) *
    (1 - 2 * eps k ^ (1 / 4 : ℝ)) ^ (2 * k + 1) *
    ((k : ℝ) ^ 2) ^ (-(7 * eps k ^ (1 / 4 : ℝ) * k + (k : ℝ) ^ (3 / 4 : ℝ) + 1))

/-- The factor by which `|X|` shrinks (at most) in step `i`. -/
noncomputable def cX (k ℓ : ℕ) (μ : ℝ) (ini : Config G) (i : ℕ) : ℝ := by
  classical
  exact if i ∈ degSteps k ℓ μ ini then
      (if (1 - 2 * eps k ^ (1 / 4 : ℝ)) * #(state k ℓ μ ini (i - 1)).X ≤ #(state k ℓ μ ini i).X
        then 1 - 2 * eps k ^ (1 / 4 : ℝ) else 1 / (k : ℝ) ^ 2)
    else if i ∈ bigBlueSteps k ℓ μ ini then
      μ ^ #(getBook G μ (state k ℓ μ ini (i - 1)).X).1 / 2
    else if i ∈ redSteps k ℓ μ ini then (1 - μ) * (1 - 1 / (k : ℝ))
    else if h : i ∈ densitySteps k ℓ μ ini then beta (densitySteps_subset h)
    else 1

namespace Context

variable (C : Context μ₀ k ℓ μ ini)
include C

theorem k6_lt_card_X {i : ℕ} (hi : i < finalStep k ℓ μ ini) :
    (k : ℝ) ^ 6 < #(state k ℓ μ ini i).X := by
  have hX := card_X_gt_of_lt hi
  have hR1 : (1 : ℝ) ≤ ramsey k (ell23 ℓ) := by
    have := one_le_ramsey (m := ell23 ℓ) C.one_le_k (Nat.one_le_iff_ne_zero.2 (by
      unfold ell23; rw [Ne, Nat.ceil_eq_zero, not_le]
      exact Real.rpow_pos_of_pos (by exact_mod_cast C.one_le_ℓ) _))
    exact_mod_cast this
  have h1 := C.num.ramsey_ratio
  have h2 : (ramsey k (ell34 ℓ) : ℝ) < #(state k ℓ μ ini i).X := by exact_mod_cast hX
  have h3 : (k : ℝ) ^ 6 ≤ (k : ℝ) ^ 6 * ramsey k (ell23 ℓ) :=
    le_mul_of_one_le_right (by have := C.k_pos; positivity) hR1
  linarith

theorem one_sub_two_eps_nonneg : 0 ≤ 1 - 2 * eps k ^ (1 / 4 : ℝ) := by
  linarith [C.num.two_eps_quarter]

/-- Each step shrinks `X` by a factor of at most `cX i`. -/
theorem cX_step {i : ℕ} (hi : i ∈ Icc 1 (finalStep k ℓ μ ini)) :
    0 ≤ cX k ℓ μ ini i ∧
… (352 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && MAXLINES=300 tools/check.sh ExponentialRamsey.Book.Sec7d 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :\|^μ :\|deprecated\|Hint\|i̵\|^$" | grep -B1 -A25 "error\|Build" | head -120
```

**Output**

```
error: ExponentialRamsey/Book/Sec7d.lean:111:6: linarith failed to find a contradiction
i : ℕ
hi : i ∈ Icc 1 (finalStep k ℓ μ ini)
hk : 0 < ↑k
--
failed
--
error: ExponentialRamsey/Book/Sec7d.lean:226:12: failed to synthesize instance of type class
  MulLeftMono ℝ
error: ExponentialRamsey/Book/Sec7d.lean:226:47: not a positivity goal
error: ExponentialRamsey/Book/Sec7d.lean:227:12: Tactic `introN` failed: There are no additional binders or `let` bindings in the goal to introduce
hk : 0 < ↑k
hk1 : 1 ≤ ↑k
--
error: ExponentialRamsey/Book/Sec7d.lean:232:57: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  ?m.696⁻¹ ^ ?y
in the target expression
  (↑k ^ ↑2) ^ (-(3 * eps k ^ 4⁻¹ * ↑k)) ≤ (1 / ↑k ^ ↑2) ^ #(densitySteps k ℓ μ ini \ moderateSteps k ℓ μ ini)
--
error: ExponentialRamsey/Book/Sec7d.lean:314:38: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  ?m.1420⁻¹ ^ ?y
in the target expression
  (↑k ^ ↑2) ^ (-(7 * eps k ^ 4⁻¹ * ↑k + ↑k ^ (3 / 4) + 1)) ≤ (1 / ↑k ^ ↑2) ^ nB
--
error: ExponentialRamsey/Book/Sec7d.lean:400:34: failed to prove positivity/nonnegativity/nonzeroness
error: ExponentialRamsey/Book/Sec7d.lean:402:33: failed to prove positivity/nonnegativity/nonzeroness
Some required targets logged failures:
- ExponentialRamsey.Book.Sec7d
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec7d.lean'; s=open(p).read()
s=s.replace("""    have hXk : (k : ℝ) ≤ (1 - μ) * #X := by
      have : (k : ℝ) ≤ (k : ℝ) ^ 6 := by
        have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast C.one_le_k
        exact le_self_pow₀ hk1 (by norm_num)
      nlinarith""","""    have hXk : (k : ℝ) ≤ (1 - μ) * #X := by
      have hk2 : (2 : ℝ) ≤ k := by exact_mod_cast le_trans (by norm_num) C.num.k_ge
      have h6 : (k : ℝ) ^ 2 ≤ (k : ℝ) ^ 6 := pow_le_pow_right₀ (by linarith) (by norm_num)
      have h2k : 2 * (k : ℝ) ≤ (k : ℝ) ^ 2 := by nlinarith
      have hX0 : (0 : ℝ) ≤ #X := Nat.cast_nonneg _
      have : (1 / 2 : ℝ) * #X ≤ (1 - μ) * #X := mul_le_mul_of_nonneg_right (by linarith) hX0
      linarith""")
s=s.replace("""      apply Finset.prod_le_prod (fun _ _ => by positivity)
      intro i hi""","""      apply Finset.prod_le_prod₀ (fun _ _ => by positivity)
      intro i hi""")
s=s.replace("""    refine le_trans ?_ h1
    rw [Finset.prod_const, one_div, ← Real.rpow_natCast, Real.inv_rpow (by positivity),
      ← Real.rpow_neg (by positivity)]
    apply Real.rpow_le_rpow_of_exponent_le (by nlinarith)
    have := C.lemma_7_5
    linarith""","""    refine le_trans ?_ h1
    rw [Finset.prod_const]
    apply rpow_neg_le_one_div_pow (by nlinarith)
    have := C.lemma_7_5
    linarith""")
s=s.replace("""    rw [one_div, ← Real.rpow_natCast, Real.inv_rpow (by positivity),
      ← Real.rpow_neg (by positivity)]
    apply Real.rpow_le_rpow_of_exponent_le (by nlinarith)
    linarith
  exact mul_le_mul h1 h2""","""    apply rpow_neg_le_one_div_pow (by nlinarith)
    linarith
  exact mul_le_mul h1 h2""")
s=s.replace("""namespace Context

variable (C : Context μ₀ k ℓ μ ini)
include C

theorem k6_lt_card_X""","""theorem rpow_neg_le_one_div_pow {a : ℝ} (ha : 1 ≤ a) {n : ℕ} {x : ℝ} (hx : (n : ℝ) ≤ x) :
    a ^ (-x) ≤ (1 / a) ^ n := by
… (31 more lines)
```

**Output**

```
Build completed successfully (18432 jobs).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Section 7 complete: Lemma 7.1 (lower bound on |X|)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; cd lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Context.lean'; s=open(p).read()
s=s.replace("""  /-- Used in Lemma 7.6. -/""","""  /-- Used in Claim 8.2. -/
  n82 : (1 - eps k ^ (1 / 2 : ℝ)) * (1 + eps k) ^ (eps k ^ (-(1 / 4 : ℝ))) ≤ 1 - eps k
  /-- Used in Claim 8.4. -/
  n84 : (1 + eps k) ^ (2 * eps k ^ (-(1 / 2 : ℝ)) + 1) ≤ 2
  /-- Used in Lemma 7.6. -/""")
open(p,'w').write(s)
EOF
echo ok
```

**Output**

```
ok
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Sec8.lean</summary>

```lean
/-
# Section 8: The Zigzag Lemma

We follow the proof in the paper: `clip k p₀ h p` is the paper's `p(h)` of (35), and
`W i = ∑_{h ≥ 1} Δ_i(h) / α_h` (the inner sum of (38)).

* `zigzag_upper`: equation (38);
* `W_density_ge` (Claim 8.2), `W_red_ge` (Claim 8.3), `W_blue_ge` (Claim 8.4);
* `lemma_8_1`: [paper: Lemma 8.1, the Zigzag Lemma];
* `lemma_8_5`: [paper: Lemma 8.5] `s ≤ β t / (1 - β) + o(k)`.
-/
import ExponentialRamsey.Book.Sec7d

namespace ExponentialRamsey

open Finset Real Config

section Clip

variable {k : ℕ} {p₀ : ℝ}

/-- `p(h)` from (35): `p(1) = min{p, q₁}` and, for `h ≥ 2`, `p` clamped to `[q_{h-1}, q_h]`. -/
noncomputable def clip (k : ℕ) (p₀ : ℝ) (h : ℕ) (p : ℝ) : ℝ :=
  if h ≤ 1 then min p (qh k p₀ 1) else max (qh k p₀ (h - 1)) (min p (qh k p₀ h))

theorem clip_mono (hk : 1 ≤ k) (h : ℕ) {p p' : ℝ} (hp : p ≤ p') :
    clip k p₀ h p ≤ clip k p₀ h p' := by
  unfold clip; split_ifs
  · exact min_le_min_right _ hp
  · exact max_le_max le_rfl (min_le_min_right _ hp)

/-- The telescoping decomposition (37): `∑_{h=1}^N (p(h) - q_{h-1}) + q₀ = min{p, q_N}`. -/
theorem sum_clip (hk : 1 ≤ k) (p : ℝ) : ∀ N : ℕ, 1 ≤ N →
    ∑ h ∈ Icc 1 N, (clip k p₀ h p - qh k p₀ (h - 1)) + p₀ = min p (qh k p₀ N) := by
  intro N hN
  induction N, hN using Nat.le_induction with
  | base => simp [clip, qh_zero]
  | succ N hN ih =>
    rw [Finset.sum_Icc_succ_top (by omega), add_right_comm, ih]
    simp only [clip, show ¬ (N + 1 ≤ 1) by omega, if_false, Nat.add_sub_cancel]
    have hq := qh_mono (p₀ := p₀) hk (Nat.le_succ N)
    rcases le_total p (qh k p₀ N) with h | h
    · rw [min_eq_left h, min_eq_left (h.trans hq), max_eq_left (by
        exact min_le_left _ _ |>.trans h)]; ring
    · rw [min_eq_right h]
      rw [max_eq_right (le_min h hq)]; ring

/-- `∑_{h=1}^N (p'(h) - p(h)) = p' - p` when `p, p' ≤ q_N`. -/
theorem sum_clip_sub (hk : 1 ≤ k) {N : ℕ} (hN : 1 ≤ N) {p p' : ℝ} (hp : p ≤ qh k p₀ N)
    (hp' : p' ≤ qh k p₀ N) :
    ∑ h ∈ Icc 1 N, (clip k p₀ h p' - clip k p₀ h p) = p' - p := by
  have h1 := sum_clip (p₀ := p₀) hk p N hN
  have h2 := sum_clip (p₀ := p₀) hk p' N hN
  rw [min_eq_left hp] at h1
  rw [min_eq_left hp'] at h2
  have : ∑ h ∈ Icc 1 N, (clip k p₀ h p' - clip k p₀ h p) =
      ∑ h ∈ Icc 1 N, (clip k p₀ h p' - qh k p₀ (h - 1)) -
        ∑ h ∈ Icc 1 N, (clip k p₀ h p - qh k p₀ (h - 1)) := by
    rw [← Finset.sum_sub_distrib]; congr 1; ext h; ring
  rw [this]; linarith
… (464 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && MAXLINES=300 tools/check.sh ExponentialRamsey.Book.Sec8 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :\|^μ :\|deprecated\|Hint\|i̵\|^$" | grep -B1 -A25 "error\|Build" | head -150
```

**Output**

```
error: ExponentialRamsey/Book/Sec8.lean:44:8: Type mismatch
  LE.le.trans (min_le_left p ?m.118) h
has type
  min p ?m.118 ≤ qh k p₀ N
but is expected to have type
  p ≤ qh k p₀ N
warning: ExponentialRamsey/Book/Sec8.lean:71:23: Variable name `hk` is not explicitly referenced.
--
error: ExponentialRamsey/Book/Sec8.lean:132:10: Function expected at
  div_le_div_of_nonpos_of_le ?m.157 hΔ
but this term has type
  0 / ?m.155 ≤ (clip k p₀ h p' - clip k p₀ h p) / ?m.155
Note: Expected a function because this term is being applied to the argument
  (alpha_mono hk hlt)
error: ExponentialRamsey/Book/Sec8.lean:132:37: Application type mismatch: The argument
  alpha_pos hk h₀
has type
  0 < alpha k h₀
but is expected to have type
  ?m.155 ≤ 0
in the application
  div_le_div_of_nonpos_of_le (alpha_pos hk h₀)
error: ExponentialRamsey/Book/Sec8.lean:274:42: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  f ≥ 3
  0 ≤ e ≤ 1
  d ≥ 1
  d - f ≤ -3
  c ≥ 0
  b ≥ 0
  b - c ≥ -2
  a ≥ 1
where
 a := ↑k
 b := ↑(height k ini.p (state k ℓ μ ini i).p)
--
error: ExponentialRamsey/Book/Sec8.lean:276:26: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  f ≥ 3
  e ≥ 1
… (38 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec8.lean'; s=open(p).read()
s=s.replace("""    · rw [min_eq_left h, min_eq_left (h.trans hq), max_eq_left (by
        exact min_le_left _ _ |>.trans h)]; ring""","""    · rw [min_eq_left h, min_eq_left (h.trans hq), max_eq_left ((min_le_left p _).trans h)]
      ring""")
s=s.replace("""  · push Not at hlt
    exact div_le_div_of_nonpos_of_le (alpha_pos hk h₀) hΔ (alpha_mono hk hlt)""","""  · push Not at hlt
    rw [div_le_div_iff₀ (alpha_pos hk h₀) (alpha_pos hk h)]
    exact mul_le_mul_of_nonpos_left (alpha_mono hk hlt) hΔ""")
s=s.replace("""  have hlow : ∀ j, 1 ≤ j → j < h0 → qh k ini.p j ≤ pi := by
    intro j hj hjh
    have h2 : 2 ≤ height k ini.p pi := by omega
    have := qh_height_sub_one_lt (p₀ := ini.p) (p := pi) hk h2
    exact (qh_mono hk (by omega)).trans this.le""","""  have hlow : ∀ j, 1 ≤ j → j < h0 → qh k ini.p j ≤ pi := by
    intro j hj hjh
    have hj2 : j < h - 2 := by
      have := hjh; simp only [h0, lt_max_iff] at this; omega
    have h2 : 2 ≤ height k ini.p pi := by omega
    have := qh_height_sub_one_lt (p₀ := ini.p) (p := pi) hk h2
    exact (qh_mono hk (by omega)).trans this.le""")
s=s.replace("""    rw [← alpha_add (le_max_left _ _)]
    exact alpha_mono hk (by omega)""","""    rw [← alpha_add (le_max_left _ _)]
    have : h ≤ h0 + 2 := by have := le_max_right 1 (h - 2); omega
    exact alpha_mono hk this""")
s=s.replace("Σ'","Sg")
s=s.replace("""      rw [← Finset.card_attach (s := moderateSteps k ℓ μ ini), Nat.cast_id]
      rw [show ((#(moderateSteps k ℓ μ ini).attach : ℕ) : ℝ) =
        ∑ _i ∈ (moderateSteps k ℓ μ ini).attach, (1 : ℝ) by simp, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      have := C.beta_pos_of_mem (moderateSteps_subset i.2)
      field_simp""","""      have hc : ∀ i ∈ (moderateSteps k ℓ μ ini).attach,
          (1 - beta (densitySteps_subset (moderateSteps_subset i.2))) /
            beta (densitySteps_subset (moderateSteps_subset i.2)) =
          1 / beta (densitySteps_subset (moderateSteps_subset i.2)) - 1 := by
        intro i _
        have := C.beta_pos_of_mem (moderateSteps_subset i.2)
        field_simp
      rw [Finset.sum_congr rfl hc, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_attach,
        nsmul_eq_mul, mul_one]""")
open(p,'w').write(s)
… (2 more lines)
```

**Output**

```
error: ExponentialRamsey/Book/Sec8.lean:43:51: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  max (qh k p₀ N) (min p ?m.116)
in the target expression
  p + (max (qh k p₀ N) p - qh k p₀ N) = p
case succ.inl
k : ℕ
p₀ : ℝ
hk : 1 ≤ k
p : ℝ
N✝ N : ℕ
hN : 1 ≤ N
ih : ∑ h ∈ Icc 1 N, (clip k p₀ h p - qh k p₀ (h - 1)) + p₀ = min p (qh k p₀ N)
--
error: ExponentialRamsey/Book/Sec8.lean:277:42: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  f ≥ 3
  0 ≤ e ≤ 1
  d ≥ 1
  d - f ≤ -3
  c ≥ 0
  b ≥ 0
  b - c ≥ -2
  a ≥ 1
where
 a := ↑k
 b := ↑(height k ini.p (state k ℓ μ ini i).p)
--
error: ExponentialRamsey/Book/Sec8.lean:279:26: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  f ≥ 3
  e ≥ 1
  d ≥ 1
  d - e ≥ 1
  d - f ≤ -3
  c ≥ 0
  b ≥ 0
  b - c ≥ -2
  a ≥ 1
where
 a := ↑k
… (15 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec8.lean'; s=open(p).read()
s=s.replace("""    · rw [min_eq_left h, min_eq_left (h.trans hq), max_eq_left ((min_le_left p _).trans h)]
      ring""","""    · rw [min_eq_left h, min_eq_left (h.trans hq), max_eq_left h]
      ring""")
s=s.replace("""  set h0 := max 1 (h - 2)
  have h65 := C.lemma_6_5_red hi""","""  set h0 := max 1 (h - 2)
  have h65 : h ≤ height k ini.p pi + 2 := C.lemma_6_5_red hi""")
s=s.replace("Σ1","S1")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Book.Sec8 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :\|^μ :\|deprecated\|Hint\|i̵\|^$" | grep -B1 -A25 "error\|Build" | head -100
```

**Output**

```
error: ExponentialRamsey/Book/Sec8.lean:511:26: mod_cast has type
  (0 : ℕ) < #(moderateSteps k ℓ μ ini)
but is expected to have type
  (0 : ℝ) < M
Some required targets logged failures:
- ExponentialRamsey.Book.Sec8
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Sec8.lean'; s=open(p).read()
s=s.replace("""    have hM : 0 < M := by exact_mod_cast h.card_pos""","""    have hM : 0 < M := by
      show (0 : ℝ) < (#(moderateSteps k ℓ μ ini) : ℝ); exact_mod_cast h.card_pos""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Book.Sec8 2>&1 | grep -v "^V :\|^inst\|^G :\|^μ₀\|^k ℓ\|^ini\|^C :\|^μ :\|deprecated\|Hint\|i̵\|^$" | grep -B1 -A25 "error\|Build" | head -60
```

**Output**

```
Build completed successfully (18434 jobs).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -i 's/^import ExponentialRamsey.Book.Count$/import ExponentialRamsey.Book.Count\nimport ExponentialRamsey.Book.Sec8/' lean/ExponentialRamsey.lean && cat lean/ExponentialRamsey.lean && git add -A && git commit -q -m "Section 8: Zigzag Lemma (8.1) and Lemma 8.5; Sections 4-8 complete modulo numerics

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; grep -rn "theorem isLittleO_log_rpow_atTop\|theorem abs_exp_sub_one_sub_id_le\|theorem one_sub_mul_le_pow\|theorem add_pow_le_pow_mul_pow_of_sq_le_sq\|theorem tendsto_rpow_neg_atTop\|theorem exp_one_lt_d9" lean/.lake/packages/mathlib/Mathlib --include=*.lean | head
```

**Output**

```
import ExponentialRamsey.Basic
import ExponentialRamsey.Book.Defs
import ExponentialRamsey.Book.Run
import ExponentialRamsey.Book.Sec4
import ExponentialRamsey.Book.Count
import ExponentialRamsey.Book.Sec8
import ExponentialRamsey.MainResults
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Pow/Asymptotics.lean:46:theorem tendsto_rpow_neg_atTop {y : ℝ} (hy : 0 < y) : Tendsto (fun x : ℝ => x ^ (-y)) atTop (𝓝 0) :=
lean/.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Pow/Asymptotics.lean:353:theorem isLittleO_log_rpow_atTop {r : ℝ} (hr : 0 < r) : log =o[atTop] fun x => x ^ r :=
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/Exponential.lean:566:theorem abs_exp_sub_one_sub_id_le {x : ℝ} (hx : |x| ≤ 1) : |exp x - 1 - x| ≤ x ^ 2 := by
lean/.lake/packages/mathlib/Mathlib/Analysis/Complex/ExponentialBounds.lean:40:theorem exp_one_lt_d9 : exp 1 < 2.7182818286 :=
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/NumericProof.lean</summary>

```lean
/-
# The numerical conditions hold for large `k`

`eventually_numeric`: for every `µ₀ > 0`, all the conditions in `Numeric µ₀ k ℓ` hold for all
sufficiently large `k` and all `ℓ` with `µ₀ k ≤ ℓ ≤ k`.

Most of the conditions are statements about `ε = k^{-1/4}` being small; we substitute
`u = k^{-1/16}`, so that `ε = u⁴`, and check them for `0 < u ≤ 1/16`.
-/
import ExponentialRamsey.Book.Context
import ExponentialRamsey.Prelim.ErdosLower

namespace ExponentialRamsey

open Real Filter Topology

section ULemmas

/-- `(1 + x)^y ≤ e^{xy}` for `x, y ≥ 0`. -/
theorem one_add_rpow_le_exp {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    (1 + x) ^ y ≤ exp (x * y) := by
  rw [Real.exp_mul]
  exact Real.rpow_le_rpow (by linarith) (by linarith [add_one_le_exp x]) hy

theorem one_add_pow_le_exp {x : ℝ} (hx : 0 ≤ x) (n : ℕ) : (1 + x) ^ n ≤ exp (x * n) := by
  rw [← Real.rpow_natCast]; exact one_add_rpow_le_exp hx (Nat.cast_nonneg _)

theorem exp_half_le_two : exp (1 / 2) ≤ 2 := by
  have h := Real.exp_one_lt_d9
  have : exp (1 / 2) ^ 2 = exp 1 := by rw [← Real.exp_nat_mul]; norm_num
  nlinarith [Real.exp_pos (1 / 2)]

variable {u : ℝ} (hu : 0 < u) (hu' : u ≤ 1 / 16)
include hu hu'

theorem u_n79 : (1 + u ^ 4) ^ (u⁻¹ + 1) ≤ 1 + 2 * u ^ 3 := by
  have hinv : 0 ≤ u⁻¹ + 1 := by positivity
  refine (one_add_rpow_le_exp (by positivity) hinv).trans ?_
  have e : u ^ 4 * (u⁻¹ + 1) = u ^ 3 + u ^ 4 := by field_simp
  rw [e]
  set z := u ^ 3 + u ^ 4
  have hz0 : 0 ≤ z := by positivity
  have hu3 : u ^ 3 ≤ 1 / 16 := by
    calc u ^ 3 ≤ (1 / 16) ^ 3 := pow_le_pow_left₀ hu.le hu' 3
      _ ≤ 1 / 16 := by norm_num
  have hu4 : u ^ 4 ≤ u ^ 3 * (1 / 16) := by
    rw [pow_succ]; exact mul_le_mul_of_nonneg_left hu' (by positivity)
  have hz1 : |z| ≤ 1 := by rw [abs_of_nonneg hz0]; linarith
  have h := Real.abs_exp_sub_one_sub_id_le hz1
  have h2 : exp z ≤ 1 + z + z ^ 2 := by
    have := (abs_le.1 h).2; linarith
  -- `z + z² ≤ 2u³`
  have hz2 : z ^ 2 ≤ (2 * u ^ 3) ^ 2 := pow_le_pow_left₀ hz0 (by linarith) 2
  have hz3 : (2 * u ^ 3) ^ 2 = u ^ 3 * (4 * u ^ 3) := by ring
  have : u ^ 3 * (4 * u ^ 3) ≤ u ^ 3 * (1 / 4) := mul_le_mul_of_nonneg_left (by linarith)
    (by positivity)
  linarith

theorem u_n711a : (1 + u ^ 4) ^ (⌈u⁻¹⌉₊ + 1) ≤ 2 := by
  refine (one_add_pow_le_exp (by positivity) _).trans ?_
… (155 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=300 tools/check.sh ExponentialRamsey.Book.NumericProof 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A25 "error\|Build" | head -120
```

**Output**

```
error: ExponentialRamsey/Book/NumericProof.lean:168:79: unsolved goals
k : ℕ
hk : 1 ≤ k
⊢ uu k ^ (-1) = (uu k)⁻¹
Some required targets logged failures:
- ExponentialRamsey.Book.NumericProof
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/NumericProof.lean'; s=open(p).read()
s=s.replace("""theorem eps_neg_quarter_eq (hk : 1 ≤ k) : eps k ^ (-(1 / 4 : ℝ)) = (uu k)⁻¹ := by
  rw [eps_rpow_eq hk]; norm_num""","""theorem eps_neg_quarter_eq (hk : 1 ≤ k) : eps k ^ (-(1 / 4 : ℝ)) = (uu k)⁻¹ := by
  rw [eps_rpow_eq hk, show 4 * (-(1 / 4 : ℝ)) = -1 by norm_num, Real.rpow_neg_one]""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Book.NumericProof 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A25 "error\|Build" | head -50
```

**Output**

```
Build completed successfully (18422 jobs).
```

</details>

The small-u inequalities compile. Now the main theorem `eventually_numeric`, which covers every field, including Lemma 5.6 (via the Erdős bound) and the conditions of Lemma 4.1:

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/NumericProof2.lean</summary>

```lean
/-
# The numerical conditions hold for large `k` (continued)

* `lemma_5_6`: [paper: Lemma 5.6] `R(k, ℓ^{3/4}) ≥ k^6 R(k, ℓ^{2/3})` for large `k` and
  `µ₀k ≤ ℓ ≤ k` (proved with Erdős's bound `R(m, m) > 2^{m/2}`; the paper uses a random colouring
  with blue density `k^{-1/8}`, which also covers `ℓ = o(k)`).
* `eventually_numeric`: all the conditions in `Numeric µ₀ k ℓ` hold eventually.
-/
import ExponentialRamsey.Book.NumericProof

namespace ExponentialRamsey

open Real Filter Topology

section Lemma56

theorem ell_rpow_le_k {k ℓ : ℕ} (hℓk : ℓ ≤ k) {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r ≤ 1) :
    ⌈(ℓ : ℝ) ^ r⌉₊ ≤ k := by
  rw [Nat.ceil_le]
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · have : ℓ = 0 := by omega
    subst this
    rcases hr0.lt_or_eq with h | h
    · simp [Real.zero_rpow h.ne']
    · subst h; simp
  have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast hk
  calc (ℓ : ℝ) ^ r ≤ (k : ℝ) ^ r := Real.rpow_le_rpow (Nat.cast_nonneg _) (by exact_mod_cast hℓk) hr0
    _ ≤ (k : ℝ) ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le hk1 hr1
    _ = k := Real.rpow_one _

theorem ramsey_le_two_k_pow {k a : ℕ} (hak : a ≤ k) : (ramsey k a : ℝ) ≤ (2 * k : ℝ) ^ a := by
  have h1 : (ramsey k a : ℝ) ≤ (k + a).choose a := by exact_mod_cast ramsey_le_choose k a
  have h2 : ((k + a).choose a : ℝ) ≤ ((k + a : ℕ) : ℝ) ^ a / a.factorial :=
    Nat.choose_le_pow_div a (k + a)
  have h3 : ((k + a : ℕ) : ℝ) ^ a / a.factorial ≤ ((k + a : ℕ) : ℝ) ^ a :=
    div_le_self (by positivity) (by exact_mod_cast Nat.one_le_iff_ne_zero.2 (Nat.factorial_ne_zero a))
  have h4 : ((k + a : ℕ) : ℝ) ^ a ≤ (2 * k : ℝ) ^ a := by
    apply pow_le_pow_left₀ (Nat.cast_nonneg _)
    push_cast; have : (a : ℝ) ≤ k := by exact_mod_cast hak
    linarith
  linarith

/-- [paper: Lemma 5.6] `R(k, ℓ^{3/4}) ≥ k^6 R(k, ℓ^{2/3})` for large `k` and `µ₀ k ≤ ℓ ≤ k`. -/
theorem lemma_5_6 {μ₀ : ℝ} (hμ₀ : 0 < μ₀) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, μ₀ * k ≤ ℓ → ℓ ≤ k →
      (k : ℝ) ^ 6 * ramsey k (ell23 ℓ) ≤ ramsey k (ell34 ℓ) := by
  have hc : 0 < μ₀ ^ (3 / 4 : ℝ) * Real.log 2 / 40 := by
    have := Real.log_pos (by norm_num : (1 : ℝ) < 2)
    have := Real.rpow_pos_of_pos hμ₀ (3 / 4 : ℝ)
    positivity
  have hm3 : ∀ᶠ ℓ : ℕ in atTop, (3 : ℝ) ≤ (ℓ : ℝ) ^ (3 / 4 : ℝ) := eventually_ge_rpow (by norm_num)
  filter_upwards [eventually_of_ell hμ₀ hm3, eventually_ge_atTop 2,
    eventually_log_le_rpow (r := 1 / 12) (by norm_num) hc] with k hm3 hk2 hlog
  intro ℓ hℓ hℓk
  have hk : (2 : ℝ) ≤ k := by exact_mod_cast hk2
  have hk0 : (0 : ℝ) < k := by linarith
  set m := ell34 ℓ
  set a := ell23 ℓ
  have hm : (ℓ : ℝ) ^ (3 / 4 : ℝ) ≤ m := Nat.le_ceil _
  have hm3' : 3 ≤ m := by
… (58 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=300 tools/check.sh ExponentialRamsey.Book.NumericProof2 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | head -120
```

**Output**

```
error: ExponentialRamsey/Book/NumericProof2.lean:25:4: unsolved goals
case inl.inr
hℓk : 0 ≤ 0
hr0 : 0 ≤ 0
hr1 : 0 ≤ 1
⊢ 1 ≤ 0
Some required targets logged failures:
- ExponentialRamsey.Book.NumericProof2
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/NumericProof2.lean'; s=open(p).read()
s=s.replace("""theorem ell_rpow_le_k {k ℓ : ℕ} (hℓk : ℓ ≤ k) {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r ≤ 1) :
    ⌈(ℓ : ℝ) ^ r⌉₊ ≤ k := by
  rw [Nat.ceil_le]
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · have : ℓ = 0 := by omega
    subst this
    rcases hr0.lt_or_eq with h | h
    · simp [Real.zero_rpow h.ne']
    · subst h; simp""","""theorem ell_rpow_le_k {k ℓ : ℕ} (hℓk : ℓ ≤ k) {r : ℝ} (hr0 : 0 < r) (hr1 : r ≤ 1) :
    ⌈(ℓ : ℝ) ^ r⌉₊ ≤ k := by
  rw [Nat.ceil_le]
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · have : ℓ = 0 := by omega
    subst this
    simp [Real.zero_rpow hr0.ne']""")
s=s.replace("Real.rpow_le_rpow (Nat.cast_nonneg _) (by exact_mod_cast hℓk) hr0\n","Real.rpow_le_rpow (Nat.cast_nonneg _) (by exact_mod_cast hℓk) hr0.le\n")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Book.NumericProof2 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | head -80
```

**Output**

```
Build completed successfully (18424 jobs).
```

</details>

Lemma 5.6 is proved. Now the conditions of Lemma 4.1, and the final assembly of `eventually_numeric`:

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/NumericProof3.lean</summary>

```lean
/-
# The numerical conditions hold for large `k` (conclusion)

`eventually_numeric`: for every `µ₀ ∈ (0, 1/2]`, all the conditions in `Numeric µ₀ k ℓ` hold
for all sufficiently large `k` and all `ℓ` with `µ₀ k ≤ ℓ ≤ k`.
-/
import ExponentialRamsey.Book.NumericProof2

namespace ExponentialRamsey

open Real Filter Topology

/-- The numerical conditions of Lemma 4.1. -/
theorem eventually_lemma41 {μ₀ : ℝ} (hμ₀ : 0 < μ₀) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, μ₀ * k ≤ ℓ → ℓ ≤ k →
      ∀ μ : ℝ, μ₀ ≤ μ → μ ≤ 1 / 2 → ∀ n : ℕ, ramsey k (ell34 ℓ) < n →
        0 < μ - ell23 ℓ / n ∧ (ell14 ℓ : ℝ) ≤ (μ - ell23 ℓ / n) * ell23 ℓ / 2 ∧ ell23 ℓ < n ∧
          0 < ell23 ℓ ∧
          μ ^ ell14 ℓ * n / 2 ≤ (μ - ell23 ℓ / n) ^ ell14 ℓ *
            exp (-(ell14 ℓ : ℝ) ^ 2 / ((μ - ell23 ℓ / n) * ell23 ℓ)) * (n - ell23 ℓ) := by
  -- conditions on `ℓ`
  have hA : ∀ᶠ ℓ : ℕ in atTop, (ℓ : ℝ) ^ (1 / 4 : ℝ) + 1 ≤ μ₀ / 4 * (ℓ : ℝ) ^ (2 / 3 : ℝ) := by
    have h1 := eventually_ge_rpow (c := 8 / μ₀) (r := 2 / 3 - 1 / 4) (by norm_num)
    filter_upwards [h1, eventually_ge_atTop 1] with ℓ hℓ hℓ1
    have hℓ1' : (1 : ℝ) ≤ ℓ := by exact_mod_cast hℓ1
    have hℓ0 : (0 : ℝ) < ℓ := by linarith
    have h14 : (1 : ℝ) ≤ (ℓ : ℝ) ^ (1 / 4 : ℝ) := Real.one_le_rpow hℓ1' (by norm_num)
    have e : (ℓ : ℝ) ^ (2 / 3 : ℝ) = (ℓ : ℝ) ^ (1 / 4 : ℝ) * (ℓ : ℝ) ^ (2 / 3 - 1 / 4 : ℝ) := by
      rw [← Real.rpow_add hℓ0]; norm_num
    rw [e]
    have : μ₀ / 4 * ((ℓ : ℝ) ^ (1 / 4 : ℝ) * (8 / μ₀)) = 2 * (ℓ : ℝ) ^ (1 / 4 : ℝ) := by
      field_simp; ring
    have h2 : μ₀ / 4 * ((ℓ : ℝ) ^ (1 / 4 : ℝ) * (8 / μ₀)) ≤
        μ₀ / 4 * ((ℓ : ℝ) ^ (1 / 4 : ℝ) * (ℓ : ℝ) ^ (2 / 3 - 1 / 4 : ℝ)) := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      exact mul_le_mul_of_nonneg_left hℓ (by positivity)
    linarith
  have hB : ∀ᶠ ℓ : ℕ in atTop, 40 / μ₀ ≤ (ℓ : ℝ) ^ (1 / 6 : ℝ) := eventually_ge_rpow (by norm_num)
  have hE : ∀ᶠ k : ℕ in atTop, ((k : ℝ) ^ (1 / 4 : ℝ) + 1) / (μ₀ * k) ≤ 1 / 5 := by
    have h1 := eventually_ge_rpow (c := 10 / μ₀) (r := 3 / 4) (by norm_num)
    filter_upwards [h1, eventually_ge_atTop 1] with k hk hk1
    have hk1' : (1 : ℝ) ≤ k := by exact_mod_cast hk1
    have hk0 : (0 : ℝ) < k := by linarith
    have h14 : (1 : ℝ) ≤ (k : ℝ) ^ (1 / 4 : ℝ) := Real.one_le_rpow hk1' (by norm_num)
    rw [div_le_iff₀ (by positivity)]
    have e : (k : ℝ) = (k : ℝ) ^ (1 / 4 : ℝ) * (k : ℝ) ^ (3 / 4 : ℝ) := by
      rw [← Real.rpow_add hk0]; norm_num
    have : 1 / 5 * (μ₀ * ((k : ℝ) ^ (1 / 4 : ℝ) * (10 / μ₀))) = 2 * (k : ℝ) ^ (1 / 4 : ℝ) := by
      field_simp; ring
    have h2 : 1 / 5 * (μ₀ * ((k : ℝ) ^ (1 / 4 : ℝ) * (10 / μ₀))) ≤
        1 / 5 * (μ₀ * ((k : ℝ) ^ (1 / 4 : ℝ) * (k : ℝ) ^ (3 / 4 : ℝ))) := by
      apply mul_le_mul_of_nonneg_left _ (by norm_num)
      exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hk (by positivity)) hμ₀.le
    rw [← e] at h2
    linarith
  filter_upwards [eventually_of_ell hμ₀ hA, eventually_of_ell hμ₀ hB,
    eventually_of_ell hμ₀ (eventually_ge_atTop 1), lemma_5_6 hμ₀, hE,
    eventually_ge_atTop ⌈2 / μ₀⌉₊, eventually_ge_atTop 5] with
    k hA hB hℓ1 h56 hE hkμ hk5
  intro ℓ hℓ hℓk μ hμ hμ2 n hn
… (258 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=300 tools/check.sh ExponentialRamsey.Book.NumericProof3 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | head -150
```

**Output**

```
error: ExponentialRamsey/Book/NumericProof3.lean:154:44: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  (↑ℓ ^ ?y) ^ ?z
in the target expression
  2 ^ ↑2 * (↑ℓ ^ (1 / 4)) ^ 2 = 4 * ↑ℓ ^ (1 / 2)
μ₀ : ℝ
hμ₀ : 0 < μ₀
hA✝¹ : ∀ᶠ (ℓ : ℕ) in atTop, ↑ℓ ^ (1 / 4) + 1 ≤ μ₀ / 4 * ↑ℓ ^ (2 / 3)
hB✝¹ : ∀ᶠ (ℓ : ℕ) in atTop, 40 / μ₀ ≤ ↑ℓ ^ (1 / 6)
hE✝ : ∀ᶠ (k : ℕ) in atTop, (↑k ^ (1 / 4) + 1) / (μ₀ * ↑k) ≤ 1 / 5
k : ℕ
hA✝ : ∀ (ℓ : ℕ), μ₀ * ↑k ≤ ↑ℓ → ↑ℓ ^ (1 / 4) + 1 ≤ μ₀ / 4 * ↑ℓ ^ (2 / 3)
hB✝ : ∀ (ℓ : ℕ), μ₀ * ↑k ≤ ↑ℓ → 40 / μ₀ ≤ ↑ℓ ^ (1 / 6)
--
error: ExponentialRamsey/Book/NumericProof3.lean:166:10: linarith failed to find a contradiction
μ₀ : ℝ
hμ₀ : 0 < μ₀
hA✝¹ : ∀ᶠ (ℓ : ℕ) in atTop, ↑ℓ ^ (1 / 4) + 1 ≤ μ₀ / 4 * ↑ℓ ^ (2 / 3)
hB✝¹ : ∀ᶠ (ℓ : ℕ) in atTop, 40 / μ₀ ≤ ↑ℓ ^ (1 / 6)
hE✝ : ∀ᶠ (k : ℕ) in atTop, (↑k ^ (1 / 4) + 1) / (μ₀ * ↑k) ≤ 1 / 5
k : ℕ
hA✝ : ∀ (ℓ : ℕ), μ₀ * ↑k ≤ ↑ℓ → ↑ℓ ^ (1 / 4) + 1 ≤ μ₀ / 4 * ↑ℓ ^ (2 / 3)
hB✝ : ∀ (ℓ : ℕ), μ₀ * ↑k ≤ ↑ℓ → 40 / μ₀ ≤ ↑ℓ ^ (1 / 6)
hℓ1✝ : ∀ (ℓ : ℕ), μ₀ * ↑k ≤ ↑ℓ → 1 ≤ ℓ
h56 : ∀ (ℓ : ℕ), μ₀ * ↑k ≤ ↑ℓ → ℓ ≤ k → ↑k ^ 6 * ↑(ramsey k (ell23 ℓ)) ≤ ↑(ramsey k (ell34 ℓ))
hE : (↑k ^ (1 / 4) + 1) / (μ₀ * ↑k) ≤ 1 / 5
hkμ : ⌈2 / μ₀⌉₊ ≤ k
--
failed
error: ExponentialRamsey/Book/NumericProof3.lean:167:8: (deterministic) timeout at `isDefEq`, maximum number of heartbeats (200000) has been reached
Note: Use `set_option maxHeartbeats <num>` to set the limit.
error: ExponentialRamsey/Book/NumericProof3.lean:169:6: (deterministic) timeout at `«tactic execution»`, maximum number of heartbeats (200000) has been reached
Note: Use `set_option maxHeartbeats <num>` to set the limit.
error: ExponentialRamsey/Book/NumericProof3.lean:178:4: (deterministic) timeout at `«tactic execution»`, maximum number of heartbeats (200000) has been reached
Note: Use `set_option maxHeartbeats <num>` to set the limit.
error: ExponentialRamsey/Book/NumericProof3.lean:237:48: linarith failed to find a contradiction
μ₀ : ℝ
hμ₀ : 0 < μ₀
hδ : 0 < min (1 / 16) (μ₀ / 2)
hjump1 : ∀ᶠ (k : ℕ) in atTop, log ↑k ≤ 1 / 4 * ↑k ^ (3 / 4)
hjump2 : ∀ᶠ (k : ℕ) in atTop, 8 ≤ ↑k ^ (1 / 8)
… (36 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/NumericProof3.lean'; s=open(p).read()
s=s.replace("""          rw [mul_pow, ← Real.rpow_natCast, ← Real.rpow_mul hℓ0.le]; norm_num""","""          rw [mul_pow, ← Real.rpow_natCast ((ℓ : ℝ) ^ (1 / 4 : ℝ)) 2, ← Real.rpow_mul hℓ0.le]
          norm_num""")
s=s.replace("""      have hfrac : (b : ℝ) ^ 2 / (σ * a) ≤ 1 / 5 := by
        rw [div_le_iff₀ (by positivity)]
        have : 4 * (ℓ : ℝ) ^ (1 / 2 : ℝ) ≤ 1 / 5 * (μ₀ / 2 * (ℓ : ℝ) ^ (2 / 3 : ℝ)) := by
          rw [e2]
          have : 40 / μ₀ * μ₀ = 40 := by field_simp
          nlinarith
        nlinarith""","""      have h20 : 20 * (ℓ : ℝ) ^ (1 / 2 : ℝ) ≤ μ₀ / 2 * (ℓ : ℝ) ^ (2 / 3 : ℝ) := by
        rw [e2]
        have h1 := mul_le_mul_of_nonneg_left hB (by positivity :
          (0 : ℝ) ≤ μ₀ / 2 * (ℓ : ℝ) ^ (1 / 2 : ℝ))
        have h2 : μ₀ / 2 * (ℓ : ℝ) ^ (1 / 2 : ℝ) * (40 / μ₀) = 20 * (ℓ : ℝ) ^ (1 / 2 : ℝ) := by
          field_simp; ring
        have h3 : μ₀ / 2 * (ℓ : ℝ) ^ (1 / 2 : ℝ) * (ℓ : ℝ) ^ (1 / 6 : ℝ) =
            μ₀ / 2 * ((ℓ : ℝ) ^ (1 / 2 : ℝ) * (ℓ : ℝ) ^ (1 / 6 : ℝ)) := by ring
        linarith
      have hσa0 : 0 < σ * a := by positivity
      have hfrac : (b : ℝ) ^ 2 / (σ * a) ≤ 1 / 5 := by
        rw [div_le_iff₀ hσa0]
        linarith""")
s=s.replace("""  · have : 1 / μ₀ ≤ k := (Nat.le_ceil _).trans (by exact_mod_cast hkμ)
    rw [div_le_iff₀ hk0]; rw [div_le_iff₀ hμ₀] at this; linarith""","""  · have : 1 / μ₀ ≤ k := (Nat.le_ceil _).trans (by exact_mod_cast hkμ)
    rw [div_le_iff₀ hk0]; rw [div_le_iff₀ hμ₀] at this
    calc (1 : ℝ) ≤ k * μ₀ := this
      _ = μ₀ * k := mul_comm _ _""")
s=s.replace("""    rw [div_div, div_div, div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith""","""    rw [div_div, div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith""")
s=s.replace("""  · rw [eps_neg_quarter_eq hk1, eps_eq_uu hk1, eps_three_quarter_eq hk1]
    exact u_n79 hupos hu16""","""  · rw [eps_three_quarter_eq hk1, eps_neg_quarter_eq hk1, eps_eq_uu hk1]
    exact u_n79 hupos hu16""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Book.NumericProof3 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A40 "error\|Build" | grep -v "^hA\|^hB\|^hE\|^h56\|^h41\|^hj\|^hu\|^hk\|^hδ\|^μ₀\|^k :" | head -100
```

**Output**

```
error: ExponentialRamsey/Book/NumericProof3.lean:246:48: linarith failed to find a contradiction
hμ₀ : 0 < μ₀
--
failed
Some required targets logged failures:
- ExponentialRamsey.Book.NumericProof3
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -n 240,250p ExponentialRamsey/Book/NumericProof3.lean
```

**Output**

```
· rw [eps_half_eq hk1]; nlinarith
  · rw [eps_half_eq hk1]
    have : uu k ^ 2 ≤ uu k * (1 / 16) := by nlinarith
    linarith
  · -- `4/k^4 < 1/k² ≤ ε/k`
    have h1 : 4 / (k : ℝ) ^ 4 < 1 / k ^ 2 := by
      rw [div_lt_div_iff₀ hk4 (by positivity)]; nlinarith
    have h2 : 1 / (k : ℝ) ^ 2 ≤ eps k / k := by
      rw [show 1 / (k : ℝ) ^ 2 = (1 / k) / k by ring]
      exact div_le_div_of_nonneg_right hεk hk0.le
    linarith
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
p='ExponentialRamsey/Book/NumericProof3.lean'; s=open(p).read()
s=s.replace("""      rw [div_lt_div_iff₀ hk4 (by positivity)]; nlinarith
    have h2 : 1 / (k : ℝ) ^ 2 ≤ eps k / k := by""","""      rw [div_lt_div_iff₀ hk4 (by positivity)]
      have hk2 : (4 : ℝ) < (k : ℝ) ^ 2 := by nlinarith
      have := mul_pos (by positivity : (0 : ℝ) < (k : ℝ) ^ 2) (by linarith : (0 : ℝ) < (k : ℝ) ^ 2 - 4)
      nlinarith
    have h2 : 1 / (k : ℝ) ^ 2 ≤ eps k / k := by""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Book.NumericProof3 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A40 "error\|Build" | grep -v "^hA\|^hB\|^hE\|^h56\|^h41\|^hj\|^hu\|^hk\|^hδ\|^μ₀\|^k :" | head -60
```

**Output**

```
Build completed successfully (18426 jobs).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -i 's/^import ExponentialRamsey.Book.Sec8$/import ExponentialRamsey.Book.Sec8\nimport ExponentialRamsey.Book.NumericProof3/' lean/ExponentialRamsey.lean && tools/check.sh 2>&1 | tail -3 && python3 tools/progress.py | tail -8 && git add -A && git commit -q -m "Sections 4-8 complete: numerical conditions proved (incl. Lemma 5.6 via Erdős)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; echo pushed
```

**Output**

```
warning: ExponentialRamsey/MainResults.lean:12:8: declaration uses `sorry`
warning: ExponentialRamsey/MainResults.lean:18:8: declaration uses `sorry`
Build completed successfully (18447 jobs).
[x] Claim 8.3                              W_red_ge  (lean/ExponentialRamsey/Book/Sec8.lean)
[x] Claim 8.4                              W_blue_ge  (lean/ExponentialRamsey/Book/Sec8.lean)
[x] Lemma 8.1                              lemma_8_1  (lean/ExponentialRamsey/Book/Sec8.lean)
[x] Lemma 8.5                              lemma_8_5  (lean/ExponentialRamsey/Book/Sec8.lean)
[ ] Theorem 1.1                            diagonal_ramsey  (lean/ExponentialRamsey/MainResults.lean)
[ ] Theorem 1.2                            off_diagonal_ramsey  (lean/ExponentialRamsey/MainResults.lean)

49/51 tagged results sorry-free
pushed
```

</details>

<details><summary>⚙️ <b>TaskUpdate</b> — TaskUpdate: </summary>


**Output**

```
Updated task #3 status
```

</details>

<details><summary>⚙️ <b>TaskUpdate</b> — TaskUpdate: </summary>


**Output**

```
Updated task #4 status
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean/.lake/packages/mathlib && grep -rn "theorem.*factorial.*exp\|theorem.*exp.*factorial\|pow_div_factorial_le_exp\|factorial_le_pow\b" Mathlib/Analysis/SpecialFunctions/Stirling.lean Mathlib/Analysis/SpecialFunctions/Exponential.lean Mathlib/Analysis/Complex/Exponential.lean Mathlib/Data/Nat/Factorial/*.lean 2>/dev/null | head -20; grep -rln "Stirling" Mathlib | head
```

**Output**

```
Mathlib/Analysis/SpecialFunctions/Stirling.lean:254:theorem le_factorial_stirling (n : ℕ) : √(2 * π * n) * (n / exp 1) ^ n ≤ n ! := by
Mathlib/Analysis/Complex/Exponential.lean:53:theorem isCauSeq_exp (z : ℂ) : IsCauSeq (‖·‖) fun n => ∑ m ∈ range n, z ^ m / m.factorial :=
Mathlib/Analysis/Complex/Exponential.lean:286:lemma pow_div_factorial_le_exp (hx : 0 ≤ x) (n : ℕ) : x ^ n / n ! ≤ exp x :=
Mathlib/Analysis/Complex/Exponential.lean:626:theorem exp_approx_start (x a b : ℝ) (h : |exp x - expNear 0 x a| ≤ |x| ^ 0 / Nat.factorial 0 * b) :
Mathlib/Data/Nat/Factorial/Basic.lean:181:lemma factorial_le_pow : ∀ n, n ! ≤ n ^ n
Mathlib/Data/Nat/Factorial/Basic.lean:185:      _ ≤ (n + 1) * n ^ n := Nat.mul_le_mul_left _ n.factorial_le_pow
Mathlib/Combinatorics/Enumerative/Stirling.lean
Mathlib/Analysis/SpecificLimits/Normed.lean
Mathlib/Analysis/SpecialFunctions/Log/Sum.lean
Mathlib/Analysis/SpecialFunctions/Gamma/BohrMollerup.lean
Mathlib/Analysis/SpecialFunctions/Stirling.lean
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -n "^theorem\|^lemma" Mathlib/Analysis/SpecialFunctions/Stirling.lean | head -40
```

**Output**

```
59:theorem stirlingSeq_zero : stirlingSeq 0 = 0 := by
63:theorem stirlingSeq_one : stirlingSeq 1 = exp 1 / √2 := by
66:theorem log_stirlingSeq_formula (n : ℕ) :
75:theorem log_stirlingSeq_sdiff_hasSum (m : ℕ) :
96:theorem log_stirlingSeq'_antitone : Antitone (Real.log ∘ stirlingSeq ∘ succ) :=
102:theorem log_stirlingSeq_sdiff_le (n : ℕ) :
131:theorem log_stirlingSeq_bounded_aux (n : ℕ) :
146:theorem log_stirlingSeq_bounded_by_constant (n : ℕ) :
152:theorem stirlingSeq'_pos (n : ℕ) : 0 < stirlingSeq (n + 1) := by unfold stirlingSeq; positivity
155:theorem stirlingSeq'_bounded_by_pos_constant : ∃ a, 0 < a ∧ ∀ n : ℕ, a ≤ stirlingSeq (n + 1) := by
163:theorem stirlingSeq'_antitone : Antitone (stirlingSeq ∘ succ) := fun n m h =>
167:theorem stirlingSeq_has_pos_limit_a : ∃ a : ℝ, 0 < a ∧ Tendsto stirlingSeq atTop (𝓝 a) := by
180:theorem tendsto_self_div_two_mul_self_add_one :
192:theorem stirlingSeq_pow_four_div_stirlingSeq_pow_two_eq (n : ℕ) (hn : n ≠ 0) :
205:theorem second_wallis_limit (a : ℝ) (hane : a ≠ 0) (ha : Tendsto stirlingSeq atTop (𝓝 a)) :
217:theorem tendsto_stirlingSeq_sqrt_pi : Tendsto stirlingSeq atTop (𝓝 (√π)) := by
224:lemma factorial_isEquivalent_stirling :
239:theorem sqrt_pi_le_stirlingSeq {n : ℕ} (hn : n ≠ 0) : √π ≤ stirlingSeq n :=
254:theorem le_factorial_stirling (n : ℕ) : √(2 * π * n) * (n / exp 1) ^ n ≤ n ! := by
271:theorem le_log_factorial_stirling {n : ℕ} (hn : n ≠ 0) :
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 40,60p Mathlib/Analysis/SpecialFunctions/Stirling.lean; grep -rn "theorem one_sub_inv_le_log_of_pos\|theorem choose_mul_succ_eq\|theorem succ_mul_choose_eq" Mathlib | head
```

**Output**

```
open scoped Topology Real Nat Asymptotics

open Nat hiding log log_pow
open Finset Filter Real

namespace Stirling

/-!
### Part 1
https://proofwiki.org/wiki/Stirling%27s_Formula#Part_1
-/

/-- Define `stirlingSeq n` as $\frac{n!}{\sqrt{2n}(\frac{n}{e})^n}$.
Stirling's formula states that this sequence has limit $\sqrt(π)$.
-/
noncomputable def stirlingSeq (n : ℕ) : ℝ :=
  n ! / (√(2 * n : ℝ) * (n / exp 1) ^ n)

@[simp]
theorem stirlingSeq_zero : stirlingSeq 0 = 0 := by
  rw [stirlingSeq, cast_zero, mul_zero, Real.sqrt_zero, zero_mul, div_zero]
Mathlib/Data/Nat/Choose/Basic.lean:222:theorem choose_mul_succ_eq (n k : ℕ) : n.choose k * (n + 1) = (n + 1).choose k * (n + 1 - k) := by
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -rn "one_sub_inv_le_log\|theorem add_pow_le\|theorem le_log_one_add" Mathlib/Analysis/SpecialFunctions/Log/*.lean | head -5
```

**Output**

```
Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:318:lemma one_sub_inv_le_log_of_pos (hx : 0 < x) : 1 - x⁻¹ ≤ log x := by
Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:327:/-- See `Real.one_sub_inv_le_log_of_pos` for the stronger version when `x ≠ 0`. -/
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Prelim/Binomial.lean</summary>

```lean
/-
# Estimates for binomial coefficients

* `factorial_ge`, `factorial_le`: `(n/e)^n ≤ n! ≤ e n (n/e)^n` (from Stirling);
* `fact_9_4`: [paper: Fact 9.4] (lower bound) `C(k+ℓ, ℓ) ≥ γ^{-ℓ}(1-γ)^{-k} / (e² k ℓ)`;
* `fact_9_6`: [paper: Fact 9.6]
  `C(k+ℓ, ℓ) ≥ (1-γ)^{-t} exp(γt²/(2k) - 1/2) C(k-t+ℓ, ℓ)`;
* `choose_le_entropy`: [paper: Fact 12.1] `C(a, b) ≤ p^{-b} (1-p)^{-(a-b)}` with `p = b/a`.
-/
import Mathlib

namespace ExponentialRamsey

open Real Nat

/-- `(n/e)^n ≤ n!`. -/
theorem factorial_ge (n : ℕ) : ((n : ℝ) / exp 1) ^ n ≤ n ! := by
  have h := Real.pow_div_factorial_le_exp (show (0 : ℝ) ≤ n from Nat.cast_nonneg n) n
  have hf : (0 : ℝ) < n ! := by exact_mod_cast Nat.factorial_pos n
  rw [div_pow, div_le_iff₀ (by positivity), ← Real.exp_nat_mul, mul_comm (n : ℝ) 1, one_mul]
  rw [div_le_iff₀ hf] at h
  linarith

/-- `n! ≤ e √n (n/e)^n` for `n ≥ 1` (Stirling's sequence is decreasing). -/
theorem factorial_le_sqrt {n : ℕ} (hn : 1 ≤ n) :
    (n ! : ℝ) ≤ exp 1 * √n * ((n : ℝ) / exp 1) ^ n := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
  have h := Stirling.stirlingSeq'_antitone (Nat.zero_le m)
  simp only [Function.comp_apply, Nat.succ_eq_add_one, zero_add] at h
  rw [Stirling.stirlingSeq_one] at h
  unfold Stirling.stirlingSeq at h
  have hpos : 0 < √(2 * ((1 + m : ℕ) : ℝ)) * (((1 + m : ℕ) : ℝ) / exp 1) ^ (1 + m) := by
    have : (0 : ℝ) < ((1 + m : ℕ) : ℝ) := by positivity
    positivity
  rw [show m + 1 = 1 + m by ring, div_le_iff₀ hpos] at h
  have hs : √(2 * ((1 + m : ℕ) : ℝ)) = √2 * √((1 + m : ℕ) : ℝ) := by
    rw [Real.sqrt_mul (by norm_num)]
  rw [hs] at h
  have h2 : (0 : ℝ) < √2 := by positivity
  calc ((1 + m) ! : ℝ) ≤ exp 1 / √2 * (√2 * √((1 + m : ℕ) : ℝ) *
      (((1 + m : ℕ) : ℝ) / exp 1) ^ (1 + m)) := h
    _ = exp 1 * √((1 + m : ℕ) : ℝ) * (((1 + m : ℕ) : ℝ) / exp 1) ^ (1 + m) := by
        field_simp

/-- `n! ≤ e n (n/e)^n` for `n ≥ 1`. -/
theorem factorial_le {n : ℕ} (hn : 1 ≤ n) : (n ! : ℝ) ≤ exp 1 * n * ((n : ℝ) / exp 1) ^ n := by
  refine (factorial_le_sqrt hn).trans ?_
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have : √(n : ℝ) ≤ n := by
    rw [Real.sqrt_le_left (by linarith)]; nlinarith
  apply mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left this (exp_pos 1).le)
  positivity

/-- [paper: Fact 9.4] (the lower bound) For `k, ℓ ≥ 1`,
`(k+ℓ)^{k+ℓ} / (ℓ^ℓ k^k) ≤ e² k ℓ C(k+ℓ, ℓ)`; note `γ^{-ℓ} (1-γ)^{-k} = (k+ℓ)^{k+ℓ}/(ℓ^ℓ k^k)`
for `γ = ℓ/(k+ℓ)`. -/
theorem fact_9_4 {k ℓ : ℕ} (hk : 1 ≤ k) (hℓ : 1 ≤ ℓ) :
    ((k + ℓ : ℕ) : ℝ) ^ (k + ℓ) / ((ℓ : ℝ) ^ ℓ * (k : ℝ) ^ k) ≤
      exp 2 * k * ℓ * (k + ℓ).choose ℓ := by
  have hkR : (0 : ℝ) < k := by exact_mod_cast hk
… (157 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && MAXLINES=300 tools/check.sh ExponentialRamsey.Prelim.Binomial 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | head -120
```

**Output**

```
error: ExponentialRamsey/Prelim/Binomial.lean:18:43: Type mismatch
  this
has type
  0 ≤ ↑n
of sort `Prop` but is expected to have type
  ℝ
of sort `Type`
  R̵e̵a̵l̵.̵e̵x̵p̵_̵n̵a̵t̵_̵m̵u̵l̵e̲x̲p̲_̲n̲a̲t̲C̲a̲s̲t̲_̲m̲u̲l̲
error: ExponentialRamsey/Prelim/Binomial.lean:107:42: unsolved goals
x : ℝ
hx : 0 ≤ x
this : 1 - (1 + x)⁻¹ ≤ Real.log (1 + x)
⊢ x = 1 + x - 1
error: ExponentialRamsey/Prelim/Binomial.lean:136:10: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  ↑(k - t)
in the target expression
  ↑((k - (t + 1) + ℓ).choose ℓ) * (↑(k - (t + 1)) + ↑ℓ + 1) = ↑((k - t + ℓ).choose ℓ) * (↑(k - (t + 1)) + 1)
case succ
k ℓ t✝ : ℕ
hk : 1 ≤ k
htk : t✝ ≤ k
hkR : 0 < ↑k
γ : ℝ := ↑ℓ / (↑k + ↑ℓ)
hγ : γ = ↑ℓ / (↑k + ↑ℓ)
hγ0 : 0 ≤ γ
--
error: ExponentialRamsey/Prelim/Binomial.lean:199:16: No goals to be solved
error: ExponentialRamsey/Prelim/Binomial.lean:212:6: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  ↑(a.choose b) * p ^ b * (1 - p) ^ (a - b)
in the target expression
  ↑(a.choose b) * p ^ b * (∑ m ∈ Finset.range (a + 1), p ^ m * (1 - p) ^ (a - m) * ↑(a.choose m) - p) ^ (a - b) ≤
    ∑ m ∈ Finset.range (a + 1), p ^ m * (1 - p) ^ (a - m) * ↑(a.choose m)
case inr
a b : ℕ
p : ℝ
hp0 : 0 ≤ p
hp1 : p ≤ 1
h : a ≥ b
hsum : 1 = ∑ m ∈ Finset.range (a + 1), p ^ m * (1 - p) ^ (a - m) * ↑(a.choose m)
--
… (1 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Prelim/Binomial.lean'; s=open(p).read()
s=s.replace("""  have h := Real.pow_div_factorial_le_exp (show (0 : ℝ) ≤ n from Nat.cast_nonneg n) n""","""  have h := Real.pow_div_factorial_le_exp (n : ℝ) (Nat.cast_nonneg n) n""")
s=s.replace("""  have e : x / (1 + x) = 1 - (1 + x)⁻¹ := by field_simp
  linarith""","""  have e : x / (1 + x) = 1 - (1 + x)⁻¹ := by field_simp; ring
  linarith""")
s=s.replace("""      rw [hcast, hcast'] at hstep""","""      rw [hcast'] at hstep""")
s=s.replace("""            have hkt' : (k : ℝ) - t ≠ 0 := by rw [← hcast]; exact hkt.ne'
            rw [show k - t + ℓ = k - (t + 1) + 1 + ℓ by omega]
            have : ((k - (t + 1) + ℓ).choose ℓ : ℝ) * (k + ℓ - t) =
                ((k - (t + 1) + 1 + ℓ).choose ℓ : ℝ) * (k - t) := by
              rw [← hstep]; ring
            field_simp
            linarith""","""            have hkt' : (k : ℝ) - t ≠ 0 := by rw [← hcast]; exact hkt.ne'
            have : ((k - (t + 1) + ℓ).choose ℓ : ℝ) * (k + ℓ - t) =
                ((k - t + ℓ).choose ℓ : ℝ) * (k - t) := by
              calc ((k - (t + 1) + ℓ).choose ℓ : ℝ) * (k + ℓ - t) =
                    ((k - (t + 1) + ℓ).choose ℓ : ℝ) * (k - t - 1 + ℓ + 1) := by ring
                _ = ((k - t + ℓ).choose ℓ : ℝ) * (k - t - 1 + 1) := hstep
                _ = ((k - t + ℓ).choose ℓ : ℝ) * (k - t) := by ring
            field_simp
            linarith""")
s=s.replace("""  have e : γ * (t * (t - 1) / 2) / k = γ * t ^ 2 / (2 * k) - γ * t / (2 * k) := by
    field_simp; ring""","""  have e : γ * (t * (t - 1) / 2) / k = γ * t ^ 2 / (2 * k) - γ * t / (2 * k) := by
    field_simp""")
s=s.replace("""  have hsum := add_pow p (1 - p) a
  rw [show p + (1 - p) = 1 by ring, one_pow] at hsum
  rw [hsum]
  have hterm : (a.choose b : ℝ) * p ^ b * (1 - p) ^ (a - b) =
      p ^ b * (1 - p) ^ (a - b) * (a.choose b : ℝ) := by ring
  rw [hterm]
  exact Finset.single_le_sum (f := fun m => p ^ m * (1 - p) ^ (a - m) * (a.choose m : ℝ))
    (fun m _ => by have : 0 ≤ 1 - p := by linarith
                   positivity) (Finset.mem_range.2 (by omega))""","""  have hsum : ∑ m ∈ Finset.range (a + 1), p ^ m * (1 - p) ^ (a - m) * (a.choose m : ℝ) = 1 := by
    rw [← add_pow]; simp
  have hterm : (a.choose b : ℝ) * p ^ b * (1 - p) ^ (a - b) =
      p ^ b * (1 - p) ^ (a - b) * (a.choose b : ℝ) := by ring
  rw [hterm, ← hsum]
  have h1p : 0 ≤ 1 - p := by linarith
  exact Finset.single_le_sum (f := fun m => p ^ m * (1 - p) ^ (a - m) * (a.choose m : ℝ))
… (4 more lines)
```

**Output**

```
error: ExponentialRamsey/Prelim/Binomial.lean:156:12: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  ?m.639 / ?m.640 * (?m.641 / ?m.642)
in the target expression
  γ * ↑t / ↑k ≤ γ * ↑t / (↑k + ↑ℓ - ↑t) * ((↑k + ↑ℓ) / ↑k)
k ℓ t✝ : ℕ
hk : 1 ≤ k
htk : t✝ ≤ k
hkR : 0 < ↑k
γ : ℝ := ↑ℓ / (↑k + ↑ℓ)
hγ : γ = ↑ℓ / (↑k + ↑ℓ)
hγ0 : 0 ≤ γ
t : ℕ
--
error: ExponentialRamsey/Prelim/Binomial.lean:204:0: (deterministic) timeout at `whnf`, maximum number of heartbeats (200000) has been reached
Note: Use `set_option maxHeartbeats <num>` to set the limit.
Some required targets logged failures:
- ExponentialRamsey.Prelim.Binomial
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -n 196,206p ExponentialRamsey/Prelim/Binomial.lean
```

**Output**

```
have : γ * t / (2 * k) ≤ 1 / 2 := by
    rw [div_le_iff₀ (by positivity)]
    have : γ * t ≤ 1 * k := mul_le_mul hγ1 htR (Nat.cast_nonneg _) zero_le_one
    linarith
  have e : γ * (t * (t - 1) / 2) / k = γ * t ^ 2 / (2 * k) - γ * t / (2 * k) := by
    field_simp
  rw [e]; linarith

/-- [paper: Fact 12.1] `C(a, b) p^b (1-p)^{a-b} ≤ 1` for `0 ≤ p ≤ 1` (binomial theorem). -/
theorem choose_mul_pow_le_one (a b : ℕ) {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p ≤ 1) :
    (a.choose b : ℝ) * p ^ b * (1 - p) ^ (a - b) ≤ 1 := by
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
p='ExponentialRamsey/Prelim/Binomial.lean'; s=open(p).read()
s=s.replace("""  have hsum : ∑ m ∈ Finset.range (a + 1), p ^ m * (1 - p) ^ (a - m) * (a.choose m : ℝ) = 1 := by
    rw [← add_pow]; simp""","""  have hsum : ∑ m ∈ Finset.range (a + 1), p ^ m * (1 - p) ^ (a - m) * (a.choose m : ℝ) = 1 := by
    have := (add_pow p (1 - p) a).symm
    rw [show p + (1 - p) = 1 by ring, one_pow] at this
    exact this""")
s=s.replace("""        rw [div_mul_div_comm, div_le_div_iff₀ hkR (by positivity)]
        have : (0 : ℝ) ≤ γ * t := by positivity
        have : (k : ℝ) + ℓ - t ≤ k + ℓ := by linarith [show (0 : ℝ) ≤ t from Nat.cast_nonneg t]
        nlinarith""","""        have hγt : (0 : ℝ) ≤ γ * t / k := by positivity
        have h1 : (1 : ℝ) ≤ (k + ℓ) / (k + ℓ - t) := by
          rw [le_div_iff₀ hpos]; linarith [show (0 : ℝ) ≤ t from Nat.cast_nonneg t]
        calc γ * t / k ≤ γ * t / k * ((k + ℓ) / (k + ℓ - t)) := le_mul_of_one_le_right hγt h1
          _ = γ * t / (k + ℓ - t) * ((k + ℓ) / k) := by field_simp""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Prelim.Binomial 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | head -60
```

**Output**

```
error: ExponentialRamsey/Prelim/Binomial.lean:205:0: (deterministic) timeout at `whnf`, maximum number of heartbeats (200000) has been reached
Note: Use `set_option maxHeartbeats <num>` to set the limit.
Some required targets logged failures:
- ExponentialRamsey.Prelim.Binomial
error: build failed
```

</details>

Working on the binomial-coefficient estimates (Facts 9.4, 9.6, 12.1) needed for Sections 9–12; fixing a rewrite that loops.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Prelim/Binomial.lean'; s=open(p).read()
s=s.replace("""  rw [hterm, ← hsum]
  have h1p : 0 ≤ 1 - p := by linarith
  exact Finset.single_le_sum (f := fun m => p ^ m * (1 - p) ^ (a - m) * (a.choose m : ℝ))
    (fun m _ => by positivity) (Finset.mem_range.2 (by omega))""","""  rw [hterm]
  have h1p : 0 ≤ 1 - p := by linarith
  calc p ^ b * (1 - p) ^ (a - b) * (a.choose b : ℝ)
      ≤ ∑ m ∈ Finset.range (a + 1), p ^ m * (1 - p) ^ (a - m) * (a.choose m : ℝ) :=
        Finset.single_le_sum (f := fun m => p ^ m * (1 - p) ^ (a - m) * (a.choose m : ℝ))
          (fun m _ => mul_nonneg (mul_nonneg (pow_nonneg hp0 _) (pow_nonneg h1p _))
            (Nat.cast_nonneg _)) (Finset.mem_range.2 (by omega))
    _ = 1 := hsum""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Prelim.Binomial 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | head -60
```

**Output**

```
Build completed successfully (18404 jobs).
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Final.lean</summary>

```lean
/-
# The output of the Book Algorithm

`book_algorithm`: the summary of Sections 3–8 used in Sections 9–14. If `χ` has no red `K_k`
and no blue `K_ℓ`, and `X, Y` are disjoint with red density `p₀ ≥ µ₀` between them, then running
the Book Algorithm we obtain `t` (red steps), `s` (density-boost steps) and `β` with
* `t < k`, `s < ℓ`, `1/k² ≤ β ≤ µ`;
* [Lemma 8.5] `s ≤ β t / (1 - β) + err85 k`;
* [Lemma 7.1 + the stopping rule] `|X| errX(k) µ^ℓ (1-µ)^t (β/µ)^s ≤ R(k, ℓ^{3/4})`;
* [Lemma 6.1 + the final book] `(p₀ - 2ε^{1/2})^{s+t} |Y| < R(k - t, ℓ)`.
-/
import ExponentialRamsey.Book.Sec8
import ExponentialRamsey.Book.NumericProof3

namespace ExponentialRamsey

open Finset Real Filter Config

universe u

/-- The final book: `A` together with a red `K_{k-t}` in `Y` would give a red `K_k`. -/
theorem final_book_bound {V : Type u} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
    {k ℓ : ℕ} (hred : G.CliqueFree k) (hblue : Gᶜ.CliqueFree ℓ) (C : Config G) {t : ℕ}
    (ht : t ≤ #C.A) : #C.Y < ramsey (k - t) ℓ := by
  classical
  by_contra h
  push Not at h
  rcases hasClique_of_ramsey_le G h with ⟨S, hSY, hS⟩ | ⟨S, -, hS⟩
  · -- `A ∪ S` is a red clique with at least `k` vertices
    have hdisj : Disjoint C.A S := (C.hYA.mono_left hSY).symm
    have hclique : G.IsClique ((C.A ∪ S : Finset V) : Set V) := by
      rw [Finset.coe_union, SimpleGraph.isClique_iff, Set.pairwise_union]
      refine ⟨C.redA, hS.isClique, fun a ha s hs _ => ?_⟩
      have := C.redXYA a ha s (Finset.mem_union_right _ (hSY hs))
      exact ⟨this, this.symm⟩
    have hcard : k ≤ #(C.A ∪ S) := by
      rw [Finset.card_union_of_disjoint hdisj, hS.card_eq]; omega
    exact absurd (card_lt_of_cliqueFree hred hclique) (not_lt.2 hcard)
  · exact hblue S hS

/-- The summary of the Book Algorithm (Sections 3–8). -/
theorem book_algorithm {μ₀ : ℝ} (hμ₀ : 0 < μ₀) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, μ₀ * k ≤ ℓ → ℓ ≤ k → ∀ μ : ℝ, μ₀ ≤ μ → μ ≤ 1 / 2 →
      ∀ {V : Type u} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
        G.CliqueFree k → Gᶜ.CliqueFree ℓ → ∀ X Y : Finset V, Disjoint X Y →
          μ₀ ≤ redDensity G X Y →
          ∃ t s : ℕ, ∃ β : ℝ, t < k ∧ s < ℓ ∧ 1 / (k : ℝ) ^ 2 ≤ β ∧ β ≤ μ ∧
            (s : ℝ) ≤ β / (1 - β) * t + err85 k ∧
            errX k * μ ^ ℓ * (1 - μ) ^ t * (β / μ) ^ s * #X ≤ ramsey k (ell34 ℓ) ∧
            (redDensity G X Y - 2 * eps k ^ (1 / 2 : ℝ)) ^ (s + t) * #Y <
              ramsey (k - t) ℓ := by
  -- `p ≥ p₀ - 3ε > 1/k` throughout
  have hstop : ∀ᶠ k : ℕ in atTop, 3 * eps k + 1 / (k : ℝ) < μ₀ := by
    have h1 : Tendsto (fun k : ℕ => 3 * eps k + 1 / (k : ℝ)) atTop (nhds 0) := by
      have h2 : Tendsto (fun k : ℕ => eps k) atTop (nhds 0) :=
        (tendsto_rpow_neg_atTop (by norm_num : (0 : ℝ) < 1 / 4)).comp tendsto_natCast_atTop_atTop
      have h3 : Tendsto (fun k : ℕ => 1 / (k : ℝ)) atTop (nhds 0) :=
        tendsto_one_div_atTop_nhds_zero_nat
      simpa using (h2.const_mul 3).add h3
    exact h1.eventually (gt_mem_nhds hμ₀)
… (31 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=300 tools/check.sh ExponentialRamsey.Book.Final 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | head -80
```

**Output**

```
error: ExponentialRamsey/Book/Final.lean:48:40: Unknown identifier `err85`
Note: It is not possible to treat `err85` as an implicitly bound variable here because the `autoImplicit` option is set to `false`.
error: ExponentialRamsey/Book/Final.lean:87:39: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  f ≥ 0
  e ≥ 0
  d ≥ 0
  d - f ≥ 1
  c ≥ 0
  c - d - e ≥ 0
  b ≥ 0
  a ≥ 0
  a - b ≥ 0
where
 a := ↑k
--
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Final.lean'; s=open(p).read()
s=s.replace("(s : ℝ) ≤ β / (1 - β) * t + err85 k","(s : ℝ) ≤ β / (1 - β) * t + Context.err85 k")
s=s.replace("  set m := finalStep k ℓ μ ini\n","")
s=s.replace("hC.lemma_6_2 (le_refl m)","hC.lemma_6_2 (le_refl (finalStep k ℓ μ ini))")
s=s.replace("#(state k ℓ μ ini m).X","#(state k ℓ μ ini (finalStep k ℓ μ ini)).X")
s=s.replace("final_book_bound hred hblue (state k ℓ μ ini m)","final_book_bound hred hblue (state k ℓ μ ini (finalStep k ℓ μ ini))")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Book.Final 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | head -60
```

**Output**

```
Build completed successfully (18444 jobs).
```

</details>

The packaged theorem compiles. Committing, then the o(k) estimates:
- errX ≥ e^{−ηk};
- err85 ≤ ηk;
- R(k, ℓ^{3/4}) ≤ e^{ηk};
- (p − 2ε^{1/2})^n ≥ pⁿ e^{−ηk} for n ≤ 2k.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Binomial estimates (Facts 9.4, 9.6, 12.1); packaged Book Algorithm theorem

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; grep -n "noncomputable def errZ\|noncomputable def err85\|^namespace\|^end " lean/ExponentialRamsey/Book/Sec8.lean | head
```

**Output**

```
14:namespace ExponentialRamsey
135:end Clip
147:namespace Context
399:noncomputable def errZ (k : ℕ) : ℝ :=
451:noncomputable def err85 (k : ℕ) : ℝ := errZ k + 3 * eps k ^ (1 / 4 : ℝ) * k
530:end Context
532:end ExponentialRamsey
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Asymptotic.lean</summary>

```lean
/-
# The error terms are `2^{o(k)}`

* `errX_ge`:   `errX k ≥ e^{-ηk}` for large `k`;
* `err85_le`:  `err85 k ≤ ηk` for large `k`;
* `ramsey34_le`: `R(k, ℓ^{3/4}) ≤ e^{ηk}` for large `k` and all `ℓ ≤ k`;
* `pow_sub_eps_ge`: `(p - 2ε^{1/2})^n ≥ p^n e^{-ηk}` for `n ≤ 2k` and `p ≥ µ₀`.
-/
import ExponentialRamsey.Book.Final
import ExponentialRamsey.Prelim.Binomial

namespace ExponentialRamsey

open Real Filter Topology

/-- `c k^r ≤ η k` for large `k`, when `r < 1`. -/
theorem eventually_rpow_le {r : ℝ} (hr : r < 1) (c : ℝ) {η : ℝ} (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, c * (k : ℝ) ^ r ≤ η * k := by
  filter_upwards [eventually_ge_rpow (r := 1 - r) (c := c / η) (by linarith),
    eventually_ge_atTop 1] with k hk hk1
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk1
  have e : (k : ℝ) = (k : ℝ) ^ r * (k : ℝ) ^ (1 - r) := by
    rw [← Real.rpow_add hk0]; norm_num
  have h1 : c ≤ η * (k : ℝ) ^ (1 - r) := by rwa [div_le_iff₀ hη, mul_comm] at hk
  calc c * (k : ℝ) ^ r ≤ η * (k : ℝ) ^ (1 - r) * (k : ℝ) ^ r :=
        mul_le_mul_of_nonneg_right h1 (by positivity)
    _ = η * k := by rw [e]; ring

/-- `log k · c k^r ≤ η k` for large `k`, when `r < 1`. -/
theorem eventually_log_rpow_le {r : ℝ} (hr : r < 1) (c : ℝ) {η : ℝ} (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, c * (k : ℝ) ^ r * Real.log k ≤ η * k := by
  have hs : 0 < (1 - r) / 2 := by linarith
  filter_upwards [eventually_log_le_rpow (r := (1 - r) / 2) (c := 1) hs one_pos,
    eventually_rpow_le (r := r + (1 - r) / 2) (by linarith) (|c|) hη,
    eventually_ge_atTop 1] with k hlog hk hk1
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk1
  have hlog0 : 0 ≤ Real.log k := Real.log_nonneg (by exact_mod_cast hk1)
  calc c * (k : ℝ) ^ r * Real.log k ≤ |c| * (k : ℝ) ^ r * Real.log k := by
        apply mul_le_mul_of_nonneg_right _ hlog0
        exact mul_le_mul_of_nonneg_right (le_abs_self c) (by positivity)
    _ ≤ |c| * (k : ℝ) ^ r * (1 * (k : ℝ) ^ ((1 - r) / 2)) :=
        mul_le_mul_of_nonneg_left hlog (by positivity)
    _ = |c| * (k : ℝ) ^ (r + (1 - r) / 2) := by
        rw [Real.rpow_add hk0]; ring
    _ ≤ η * k := hk

/-- `e^{-2x} ≤ 1 - x` for `0 ≤ x ≤ 1/2` (restated). -/
theorem exp_neg_two_mul_le' {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1 / 2) : exp (-(2 * x)) ≤ 1 - x := by
  have := exp_neg_two_mul_le h0 h1; rwa [neg_mul] at this

theorem errX_ge {η : ℝ} (hη : 0 < η) : ∀ᶠ k : ℕ in atTop, exp (-(η * k)) ≤ errX k := by
  have hη6 : 0 < η / 6 := by linarith
  filter_upwards [eventually_ge_atTop 2, eventually_uu_le (1 / 16) (by norm_num),
    eventually_rpow_le (r := 3 / 4) (by norm_num) (Real.log 2 + 2) hη6,
    eventually_log_rpow_le (r := 15 / 16) (by norm_num) 20 hη6,
    eventually_log_rpow_le (r := 3 / 4) (by norm_num) 2 hη6,
    eventually_rpow_le (r := 15 / 16) (by norm_num) 12 hη6,
    eventually_log_rpow_le (r := 0) (by norm_num) 2 hη6,
    eventually_rpow_le (r := 0) (by norm_num) 2 hη6] with k hk2 hu h1 h2 h3 h4 h5 h6
  have hk1 : 1 ≤ k := by omega
… (179 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=300 tools/check.sh ExponentialRamsey.Book.Asymptotic 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | head -150
```

**Output**

```
Note that `ring` works primarily in *commutative* rings. If you have a noncommutative ring, abelian group or module, consider using `noncomm_ring`, `abel` or `module` instead.
error: ExponentialRamsey/Book/Asymptotic.lean:27:17: unsolved goals
r : ℝ
hr : r < 1
c η : ℝ
hη : 0 < η
k : ℕ
hk : c / η ≤ ↑k ^ (1 - r)
hk1 : 1 ≤ k
hk0 : 0 < ↑k
e : ↑k = ↑k ^ r * ↑k ^ (1 - r)
h1 : c ≤ η * ↑k ^ (1 - r)
⊢ η * (↑k ^ r * ↑k ^ (1 - r)) ^ (1 - r) * (↑k ^ r * ↑k ^ (1 - r)) ^ r = η * ↑k ^ r * ↑k ^ (1 - r)
--
error: ExponentialRamsey/Book/Asymptotic.lean:80:30: unsolved goals
η : ℝ
hη : 0 < η
hη6 : 0 < η / 6
k : ℕ
hk2 : 2 ≤ k
h1 : (log 2 + 2) * ↑k ^ (3 / 4) ≤ η / 6 * ↑k
h2 : 20 * ↑k ^ (15 / 16) * log ↑k ≤ η / 6 * ↑k
h3 : 2 * ↑k ^ (3 / 4) * log ↑k ≤ η / 6 * ↑k
h4 : 12 * ↑k ^ (15 / 16) ≤ η / 6 * ↑k
h5 : 2 * ↑k ^ 0 * log ↑k ≤ η / 6 * ↑k
h6 : 2 * ↑k ^ 0 ≤ η / 6 * ↑k
hk1 : 1 ≤ k
--
error: ExponentialRamsey/Book/Asymptotic.lean:79:96: unsolved goals
η : ℝ
hη : 0 < η
hη6 : 0 < η / 6
k : ℕ
hk2 : 2 ≤ k
h1 : (log 2 + 2) * ↑k ^ (3 / 4) ≤ η / 6 * ↑k
h2 : 20 * ↑k ^ (15 / 16) * log ↑k ≤ η / 6 * ↑k
h3 : 2 * ↑k ^ (3 / 4) * log ↑k ≤ η / 6 * ↑k
h4 : 12 * ↑k ^ (15 / 16) ≤ η / 6 * ↑k
h5 : 2 * ↑k ^ 0 * log ↑k ≤ η / 6 * ↑k
h6 : 2 * ↑k ^ 0 ≤ η / 6 * ↑k
… (50 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Asymptotic.lean'; s=open(p).read()
s=s.replace("""    _ = η * k := by rw [e]; ring""","""    _ = η * k := by
        rw [mul_assoc, ← Real.rpow_add hk0, show (1 - r) + r = (1 : ℝ) by ring, Real.rpow_one]""")
s=s.replace("""  have hk0 : (0 : ℝ) < k := by have : (2 : ℝ) ≤ k := by exact_mod_cast hk2
                                linarith""","""  have hk0 : (0 : ℝ) < k := by
    have : (2 : ℝ) ≤ k := by exact_mod_cast hk2
    linarith""")
# errX_ge final part
i=s.index("  -- the combined exponent")
j=s.index("theorem err85_le")
s=s[:i]+"""  -- the combined exponent
  have e1 : 3 * u * k = 3 * (k : ℝ) ^ (15 / 16 : ℝ) := by rw [mul_assoc, huk]
  have e2 : 7 * u * k = 7 * (k : ℝ) ^ (15 / 16 : ℝ) := by rw [mul_assoc, huk]
  have e3 : 4 * u * (2 * k + 1) ≤ 12 * (k : ℝ) ^ (15 / 16 : ℝ) := by
    have : u ≤ u * k := le_mul_of_one_le_right hupos.le (by linarith)
    have : 4 * u * (2 * k + 1) = 8 * (u * k) + 4 * u := by ring
    rw [this, huk]; nlinarith
  simp only [Real.rpow_zero, mul_one] at h5 h6
  have hE : 2 + (k : ℝ) ^ (3 / 4 : ℝ) * Real.log 2 + 2 * (3 * u * k) * Real.log k +
      4 * u * (2 * k + 1) + 2 * (7 * u * k + (k : ℝ) ^ (3 / 4 : ℝ) + 1) * Real.log k ≤ η * k := by
    rw [e1, e2]
    have hl2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
    have h34 : 0 ≤ (k : ℝ) ^ (3 / 4 : ℝ) := by positivity
    nlinarith
  have hA : exp (-(η * k)) ≤ exp (-2) * exp (-((k : ℝ) ^ (3 / 4 : ℝ) * Real.log 2)) *
      exp (-(2 * (3 * u * k) * Real.log k)) * exp (-(4 * u * (2 * k + 1))) *
        exp (-(2 * (7 * u * k + (k : ℝ) ^ (3 / 4 : ℝ) + 1) * Real.log k)) := by
    simp only [← Real.exp_add]
    apply Real.exp_le_exp.2; linarith
  refine hA.trans ?_
  have hb : 0 ≤ 1 - 2 * u := by linarith
  have p1 : 0 ≤ exp (-2) * exp (-((k : ℝ) ^ (3 / 4 : ℝ) * Real.log 2)) := by positivity
  apply mul_le_mul _ le_rfl (exp_pos _).le (by positivity)
  apply mul_le_mul _ f4 (exp_pos _).le (by positivity)
  apply mul_le_mul_of_nonneg_right _ (exp_pos _).le
  exact mul_le_mul_of_nonneg_right f1 (exp_pos _).le

"""+s[j:]
open(p,'w').write(s)
… (2 more lines)
```

**Output**

```
error: ExponentialRamsey/Book/Asymptotic.lean:81:30: unsolved goals
hk2 : 2 ≤ k
h1 : (log 2 + 2) * ↑k ^ (3 / 4) ≤ η / 6 * ↑k
h2 : 20 * ↑k ^ (15 / 16) * log ↑k ≤ η / 6 * ↑k
h3 : 2 * ↑k ^ (3 / 4) * log ↑k ≤ η / 6 * ↑k
h4 : 12 * ↑k ^ (15 / 16) ≤ η / 6 * ↑k
h5 : 2 * ↑k ^ 0 * log ↑k ≤ η / 6 * ↑k
h6 : 2 * ↑k ^ 0 ≤ η / 6 * ↑k
hk1 : 1 ≤ k
--
error: ExponentialRamsey/Book/Asymptotic.lean:80:96: unsolved goals
hk2 : 2 ≤ k
h1 : (log 2 + 2) * ↑k ^ (3 / 4) ≤ η / 6 * ↑k
h2 : 20 * ↑k ^ (15 / 16) * log ↑k ≤ η / 6 * ↑k
h3 : 2 * ↑k ^ (3 / 4) * log ↑k ≤ η / 6 * ↑k
h4 : 12 * ↑k ^ (15 / 16) ≤ η / 6 * ↑k
h5 : 2 * ↑k ^ 0 * log ↑k ≤ η / 6 * ↑k
h6 : 2 * ↑k ^ 0 ≤ η / 6 * ↑k
hk1 : 1 ≤ k
--
error: ExponentialRamsey/Book/Asymptotic.lean:114:47: failed to prove positivity/nonnegativity/nonzeroness
error: ExponentialRamsey/Book/Asymptotic.lean:115:43: failed to prove positivity/nonnegativity/nonzeroness
error: ExponentialRamsey/Book/Asymptotic.lean:153:52: linarith failed to find a contradiction
hk2 : 2 ≤ k
h1 : 16 * ↑k ^ (7 / 8) ≤ η / 5 * ↑k
h2 : 4 * ↑k ^ (1 / 4) * log ↑k ≤ η / 5 * ↑k
h3 : 4 * ↑k ^ 0 ≤ η / 5 * ↑k
h4 : 3 * ↑k ^ (15 / 16) ≤ η / 5 * ↑k
hk1 : 1 ≤ k
hk0 : 0 < ↑k
hε : 0 < eps k
--
failed
  R̵e̵a̵l̵.̵e̵x̵p̵_̵n̵a̵t̵_̵m̵u̵l̵e̲x̲p̲_̲n̲a̲t̲C̲a̲s̲t̲_̲m̲u̲l̲
Some required targets logged failures:
- ExponentialRamsey.Book.Asymptotic
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -n 76,84p ExponentialRamsey/Book/Asymptotic.lean; sed -n 110,117p ExponentialRamsey/Book/Asymptotic.lean; sed -n 150,155p ExponentialRamsey/Book/Asymptotic.lean; export PATH=$HOME/.elan/bin:$PATH; lake build ExponentialRamsey.Book.Asymptotic 2>&1 | grep -A40 "81:30" | grep "⊢" | head
```

**Output**

```
(by rw [div_le_iff₀ hk0]; linarith)
    calc exp (-2) = exp (-(2 * (1 / (k : ℝ)))) ^ k := by
          rw [← Real.exp_nat_mul]; congr 1; field_simp
      _ ≤ _ := pow_le_pow_left₀ (exp_pos _).le h k
  have f2 : exp (-((k : ℝ) ^ (3 / 4 : ℝ) * Real.log 2)) = (2 : ℝ) ^ (-(k : ℝ) ^ (3 / 4 : ℝ)) := by
    rw [Real.rpow_def_of_pos (by norm_num)]; ring_nf
  have f3 : ∀ x : ℝ, ((k : ℝ) ^ 2) ^ (-x) = exp (-(2 * x * Real.log k)) := by
    intro x
    rw [Real.rpow_def_of_pos (by positivity), Real.log_pow]; ring_nf
    apply Real.exp_le_exp.2; linarith
  refine hA.trans ?_
  have hb : 0 ≤ 1 - 2 * u := by linarith
  have p1 : 0 ≤ exp (-2) * exp (-((k : ℝ) ^ (3 / 4 : ℝ) * Real.log 2)) := by positivity
  apply mul_le_mul _ le_rfl (exp_pos _).le (by positivity)
  apply mul_le_mul _ f4 (exp_pos _).le (by positivity)
  apply mul_le_mul_of_nonneg_right _ (exp_pos _).le
  exact mul_le_mul_of_nonneg_right f1 (exp_pos _).le
  have hrat : (1 + eps k) ^ 2 / (1 - u ^ 2) - 1 ≤ 8 * u ^ 2 := by
    rw [he, sub_le_iff_le_add, div_le_iff₀ hden0]
    nlinarith [pow_pos hupos 2, pow_pos hupos 4, pow_pos hupos 6, pow_pos hupos 8]
  have hlog : 0 ≤ Real.log k := Real.log_nonneg (by linarith)
  have h2' : 2 * Real.log k / eps k = 2 * (k : ℝ) ^ (1 / 4 : ℝ) * Real.log k := by
    rw [div_eq_mul_one_div (2 * Real.log k), hεinv]; ring
⊢ 0 < k
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
p='ExponentialRamsey/Book/Asymptotic.lean'; s=open(p).read()
s=s.replace("""    rw [Real.rpow_def_of_pos (by positivity), Real.log_pow]; ring_nf""","""    rw [Real.rpow_def_of_pos (pow_pos hk0 2), Real.log_pow]; ring_nf""")
s=s.replace("""  refine hA.trans ?_
  have hb : 0 ≤ 1 - 2 * u := by linarith
  have p1 : 0 ≤ exp (-2) * exp (-((k : ℝ) ^ (3 / 4 : ℝ) * Real.log 2)) := by positivity
  apply mul_le_mul _ le_rfl (exp_pos _).le (by positivity)
  apply mul_le_mul _ f4 (exp_pos _).le (by positivity)
  apply mul_le_mul_of_nonneg_right _ (exp_pos _).le
  exact mul_le_mul_of_nonneg_right f1 (exp_pos _).le""","""  refine hA.trans ?_
  have hb : 0 ≤ 1 - 2 * u := by linarith
  have hB1 : 0 ≤ (1 - 1 / (k : ℝ)) ^ k := pow_nonneg (by
    rw [sub_nonneg, div_le_one hk0]; linarith) _
  set E2 := exp (-((k : ℝ) ^ (3 / 4 : ℝ) * Real.log 2))
  set E3 := exp (-(2 * (3 * u * k) * Real.log k))
  set E5 := exp (-(2 * (7 * u * k + (k : ℝ) ^ (3 / 4 : ℝ) + 1) * Real.log k))
  have hE2 : 0 ≤ E2 := (exp_pos _).le
  have hE3 : 0 ≤ E3 := (exp_pos _).le
  have hE5 : 0 ≤ E5 := (exp_pos _).le
  have h' : exp (-2) * E2 * E3 ≤ (1 - 1 / (k : ℝ)) ^ k * E2 * E3 :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right f1 hE2) hE3
  have h'' : exp (-2) * E2 * E3 * exp (-(4 * u * (2 * k + 1))) ≤
      (1 - 1 / (k : ℝ)) ^ k * E2 * E3 * (1 - 2 * u) ^ (2 * k + 1) :=
    mul_le_mul h' f4 (exp_pos _).le (mul_nonneg (mul_nonneg hB1 hE2) hE3)
  exact mul_le_mul_of_nonneg_right h'' hE5""")
s=s.replace("""  have hrat : (1 + eps k) ^ 2 / (1 - u ^ 2) - 1 ≤ 8 * u ^ 2 := by
    rw [he, sub_le_iff_le_add, div_le_iff₀ hden0]
    nlinarith [pow_pos hupos 2, pow_pos hupos 4, pow_pos hupos 6, pow_pos hupos 8]""","""  have hrat : (1 + eps k) ^ 2 / (1 - u ^ 2) - 1 ≤ 8 * u ^ 2 := by
    rw [he, sub_le_iff_le_add, div_le_iff₀ hden0]
    set v := u ^ 2 with hv
    have hv0 : 0 < v := by positivity
    have hv1 : v ≤ 1 / 256 := by
      rw [hv]; have := pow_le_pow_left₀ hupos.le hu 2; linarith [show ((1 : ℝ) / 16) ^ 2 = 1 / 256 by norm_num]
    have h4 : u ^ 4 = v ^ 2 := by rw [hv]; ring
    rw [h4]
    have : 10 * v ^ 2 + v ^ 4 ≤ 7 * v := by nlinarith [pow_pos hv0 2, pow_pos hv0 3, pow_pos hv0 4]
    nlinarith""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Book.Asymptotic 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A40 "error\|Build" | grep -v "^η\|^hη\|^k :\|^r :\|^c η" | head -80
```

**Output**

```
error: ExponentialRamsey/Book/Asymptotic.lean:81:30: unsolved goals
hk2 : 2 ≤ k
h1 : (log 2 + 2) * ↑k ^ (3 / 4) ≤ η / 6 * ↑k
h2 : 20 * ↑k ^ (15 / 16) * log ↑k ≤ η / 6 * ↑k
h3 : 2 * ↑k ^ (3 / 4) * log ↑k ≤ η / 6 * ↑k
h4 : 12 * ↑k ^ (15 / 16) ≤ η / 6 * ↑k
h5 : 2 * ↑k ^ 0 * log ↑k ≤ η / 6 * ↑k
h6 : 2 * ↑k ^ 0 ≤ η / 6 * ↑k
hk1 : 1 ≤ k
--
error: ExponentialRamsey/Book/Asymptotic.lean:80:96: unsolved goals
hk2 : 2 ≤ k
h1 : (log 2 + 2) * ↑k ^ (3 / 4) ≤ η / 6 * ↑k
h2 : 20 * ↑k ^ (15 / 16) * log ↑k ≤ η / 6 * ↑k
h3 : 2 * ↑k ^ (3 / 4) * log ↑k ≤ η / 6 * ↑k
h4 : 12 * ↑k ^ (15 / 16) ≤ η / 6 * ↑k
h5 : 2 * ↑k ^ 0 * log ↑k ≤ η / 6 * ↑k
h6 : 2 * ↑k ^ 0 ≤ η / 6 * ↑k
hk1 : 1 ≤ k
--
error: ExponentialRamsey/Book/Asymptotic.lean:169:52: linarith failed to find a contradiction
hk2 : 2 ≤ k
h1 : 16 * ↑k ^ (7 / 8) ≤ η / 5 * ↑k
h2 : 4 * ↑k ^ (1 / 4) * log ↑k ≤ η / 5 * ↑k
h3 : 4 * ↑k ^ 0 ≤ η / 5 * ↑k
h4 : 3 * ↑k ^ (15 / 16) ≤ η / 5 * ↑k
hk1 : 1 ≤ k
hk0 : 0 < ↑k
hε : 0 < eps k
--
failed
  R̵e̵a̵l̵.̵e̵x̵p̵_̵n̵a̵t̵_̵m̵u̵l̵e̲x̲p̲_̲n̲a̲t̲C̲a̲s̲t̲_̲m̲u̲l̲
Some required targets logged failures:
- ExponentialRamsey.Book.Asymptotic
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -n 78,82p ExponentialRamsey/Book/Asymptotic.lean; sed -n 166,170p ExponentialRamsey/Book/Asymptotic.lean; export PATH=$HOME/.elan/bin:$PATH; lake build ExponentialRamsey.Book.Asymptotic 2>&1 | grep -A45 "81:30\|80:96" | grep "⊢" | head
```

**Output**

```
rw [← Real.exp_nat_mul]; congr 1; field_simp
      _ ≤ _ := pow_le_pow_left₀ (exp_pos _).le h k
  have f2 : exp (-((k : ℝ) ^ (3 / 4 : ℝ) * Real.log 2)) = (2 : ℝ) ^ (-(k : ℝ) ^ (3 / 4 : ℝ)) := by
    rw [Real.rpow_def_of_pos (by norm_num)]; ring_nf
  have f3 : ∀ x : ℝ, ((k : ℝ) ^ 2) ^ (-x) = exp (-(2 * x * Real.log k)) := by
    rw [h4]
    have : 10 * v ^ 2 + v ^ 4 ≤ 7 * v := by nlinarith [pow_pos hv0 2, pow_pos hv0 3, pow_pos hv0 4]
    nlinarith
  have hlog : 0 ≤ Real.log k := Real.log_nonneg (by linarith)
  have h2' : 2 * Real.log k / eps k = 2 * (k : ℝ) ^ (1 / 4 : ℝ) * Real.log k := by
⊢ 0 < k
⊢ rexp (-(rexp (log ↑k * (3 / 4)) * log 2)) = 2 ^ (-rexp (log ↑k * (3 / 4)))
```

</details>

Still proving the o(k) error-term lemmas for Sections 9–12; two small fixes.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
p='ExponentialRamsey/Book/Asymptotic.lean'; s=open(p).read()
s=s.replace("""    rw [Real.rpow_def_of_pos (by norm_num)]; ring_nf
  have f3""","""    rw [Real.rpow_def_of_pos (by norm_num : (0 : ℝ) < 2) (-(k : ℝ) ^ (3 / 4 : ℝ))]
    congr 1; ring
  have f3""")
s=s.replace("""    nlinarith
  have hlog : 0 ≤ Real.log k := Real.log_nonneg (by linarith)""","""    nlinarith
  have hlog : 0 ≤ Real.log k := Real.log_nonneg (by exact_mod_cast hk1)""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Book.Asymptotic 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A40 "error\|Build" | grep -v "^η\|^hη\|^k :\|^r :\|^c η" | head -60
```

**Output**

```
Build completed successfully (18448 jobs).
```

</details>

The o(k) error lemmas compile. Committing. Before formalizing Sections 11 and 12, I'm reading Appendix A, the numerical proof of Lemma 12.3, to judge how hard it will be.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Asymptotic error bounds (errX, err85, R(k,l^{3/4}), Y factor)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; sed -n 2556,2642p /tmp/claude-0/s/256485473242/scratchpad/paper.txt
```

**Output**

```
Appendix A. The proof of Lemma 12.3
  Recall that
                                                                     
                                  5              5               2(x + y)
                  g(x, y) = log2     + x · log2     + y · log2
                                  2              3                  5y
that                                                                  
                                                                   1
                     f (x, y) = f1 (x, y) = x + y + (2 − x) · h
                                                                 2−x
when x < 3/4, and that, for some sufficiently small constant η > 0,
                                                                          
                                                       1        log2 e 1 − x
         f (x, y) = f2 (x, y) = x + y + (2 − x) · h           −                + η,
                                                      2−x         40    2−x
when x ⩾ 3/4. We begin by noting some useful monotonicity properties of f and g.

Observation A.1. For each fixed y ∈ (0, 1), the following hold:
   (a) g is increasing in x on (0, 1).
   (b) f is decreasing in x for x ⩾ 1/2.

Proof. Part (a) is immediate. For part (b), it can be checked that
                                  
       ∂                    2 − 2x               ∂             ∂                log2 (e)
         f1 (x, y) = log2             and          f2 (x, y) =    f1 (x, y) +            ,
      ∂x                     2−x                ∂x             ∂x             40(2 − x)2
                    ∂                                      ∂
and therefore that ∂x f1 (x, y) ⩽ 0 for all x ∈ (0, 1) and ∂x f2 (x, y) ⩽ 0 if x ⩾ 1/2. It follows
that f is decreasing in x for x ⩾ 1/2 since f2 (3/4, y) ⩽ f1 (3/4, y) for all 0 ⩽ y ⩽ 1.        □
  To prove the lemma we will show that the desired inequality holds on the line
                                           3y
                                   x(y) =     + 0.5454,                             (73)
                                            5
and then use Observation A.1 to deduce the same bound for the entire range. Note that
1/2 ⩽ x(y) ⩽ 1 for every 0 ⩽ y ⩽ 3/4. We proceed with the following three simple claims,
which can be easily be checked either by computer or by hand.

Claim A.2. g(x(y), y) < 2 − δ for every 0 ⩽ y ⩽ 3/4.

Proof of Claim A.2. One can check that
… (47 more lines)
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Book/Partition.lean</summary>

```lean
/-
# Choosing the initial sets `X` and `Y`

In Sections 9–13 the paper chooses "disjoint sets of vertices `X` and `Y` with
`|X|, |Y| ≥ ⌊n/2⌋` and `e_R(X,Y)/(|X||Y|) ≥ p`", where `p` is the density of red edges of the
colouring. We prove that such a partition exists by averaging over all `X` of size `⌊n/2⌋`.

`exists_partition`: if `∑_{u ∈ U} |N_R(u) ∩ U| ≥ c |U| (|U| - 1)` (i.e. the red density in `U`
is at least `c`), then `U = X ⊔ Y` with `|X| = ⌊|U|/2⌋` and red density at least `c` between
`X` and `Y`.
-/
import ExponentialRamsey.Book.Defs

namespace ExponentialRamsey

open Finset Real

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

/-- The number of `a`-subsets of `U` containing `x` but not `y` (for `x ≠ y` in `U`). -/
theorem card_powersetCard_mem_not_mem {U : Finset V} {x y : V} (hx : x ∈ U) (hy : y ∈ U)
    (hxy : x ≠ y) {a : ℕ} (ha : 1 ≤ a) :
    #((U.powersetCard a).filter fun X => x ∈ X ∧ y ∉ X) = (#U - 2).choose (a - 1) := by
  have hsub : ((U.erase x).erase y).powersetCard (a - 1) =
      ((U.powersetCard a).filter fun X => x ∈ X ∧ y ∉ X).image (·.erase x) := by
    ext Z
    simp only [Finset.mem_powersetCard, Finset.mem_image, Finset.mem_filter]
    constructor
    · rintro ⟨hZ, hZc⟩
      have hxZ : x ∉ Z := fun h => by
        have := hZ h; simp at this
      refine ⟨insert x Z, ⟨⟨Finset.insert_subset hx (hZ.trans ((Finset.erase_subset _ _).trans
        (Finset.erase_subset _ _))), by rw [Finset.card_insert_of_notMem hxZ]; omega⟩,
        Finset.mem_insert_self _ _, ?_⟩, Finset.erase_insert hxZ⟩
      rw [Finset.mem_insert, not_or]
      exact ⟨hxy.symm, fun h => by have := hZ h; simp at this⟩
    · rintro ⟨X, ⟨⟨hXU, hXc⟩, hxX, hyX⟩, rfl⟩
      refine ⟨?_, by rw [Finset.card_erase_of_mem hxX, hXc]⟩
      intro z hz
      rw [Finset.mem_erase] at hz ⊢
      refine ⟨fun h => hyX (h ▸ hz.2), Finset.mem_erase.2 ⟨hz.1, hXU hz.2⟩⟩
  have hinj : Set.InjOn (·.erase x) (((U.powersetCard a).filter fun X => x ∈ X ∧ y ∉ X) :
      Set (Finset V)) := by
    intro X hX Y hY h
    simp only [Finset.coe_filter, Set.mem_setOf_eq] at hX hY
    have := congrArg (insert x) h
    simp only at this
    rwa [Finset.insert_erase hX.2.1, Finset.insert_erase hY.2.1] at this
  rw [← Finset.card_image_of_injOn hinj, ← hsub, Finset.card_powersetCard,
    Finset.card_erase_of_mem (Finset.mem_erase.2 ⟨hxy.symm, hy⟩), Finset.card_erase_of_mem hx]
  congr 1

/-- Double counting: `∑_{|X| = a} e(X, U \ X) = D · C(|U| - 2, a - 1)`, where
`D = ∑_{u ∈ U} |N_R(u) ∩ U|`. -/
theorem sum_redEdges_compl (U : Finset V) {a : ℕ} (ha : 1 ≤ a) :
    ∑ X ∈ U.powersetCard a, redEdges G X (U \ X) =
      (∑ u ∈ U, #(redNbhd G u U)) * (#U - 2).choose (a - 1) := by
  classical
  -- write both sides as sums over ordered pairs `(x, y)`
  have hL : ∀ X ∈ U.powersetCard a, redEdges G X (U \ X) =
… (115 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=300 tools/check.sh ExponentialRamsey.Book.Partition 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | head -120
```

**Output**

```
error: ExponentialRamsey/Book/Partition.lean:107:13: Unknown constant `Nat.succ_mul_choose_eq`
error: ExponentialRamsey/Book/Partition.lean:102:87: unsolved goals
m b : ℕ
ha : 1 ≤ b + 1
han : b + 1 + 1 ≤ m + 2
⊢ ↑(m.choose b) * (↑(m + 2) * (↑(m + 2) - 1)) = ↑((m + 2).choose (b + 1)) * (↑(b + 1) * (↑(m + 2) - ↑(b + 1)))
Some required targets logged failures:
- ExponentialRamsey.Book.Partition
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean/.lake/packages/mathlib && grep -n "theorem.*succ_mul_choose\|theorem choose_mul_succ_eq\|theorem add_one_mul_choose" Mathlib/Data/Nat/Choose/Basic.lean | head
```

**Output**

```
133:theorem add_one_mul_choose_eq : ∀ n k, (n + 1) * choose n k = choose (n + 1) (k + 1) * (k + 1)
222:theorem choose_mul_succ_eq (n k : ℕ) : n.choose k * (n + 1) = (n + 1).choose k * (n + 1 - k) := by
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Partition.lean'; s=open(p).read()
i=s.index("  simp only [Nat.add_sub_cancel]\n  -- `C(m+2, b+1) (b+1) = (m+2) C(m+1, b)`")
j=s.index("/-- The averaging argument")
s=s[:i]+"""  simp only [Nat.add_sub_cancel]
  have hb : b ≤ m := by omega
  have h1 : (((m + 1 + 1) * (m + 1).choose b : ℕ) : ℝ) = (((m + 1 + 1).choose (b + 1) * (b + 1) : ℕ) : ℝ) := by
    rw [Nat.add_one_mul_choose_eq]
  have h2 : ((m.choose b * (m + 1) : ℕ) : ℝ) = (((m + 1).choose b * (m + 1 - b) : ℕ) : ℝ) := by
    rw [Nat.choose_mul_succ_eq]
  have hc : (((m + 1 - b : ℕ)) : ℝ) = m + 1 - b := by rw [Nat.cast_sub (by omega)]; push_cast; ring
  push_cast at h1 h2 ⊢
  rw [hc] at h2
  rw [show (m : ℝ) + 2 - 1 = m + 1 by ring, show (m : ℝ) + 2 - (b + 1) = m + 1 - b by ring]
  have h1' : ((m + 2).choose (b + 1) : ℝ) * (b + 1) = (m + 2) * (m + 1).choose b := by
    rw [show m + 2 = m + 1 + 1 by ring]; push_cast; linarith
  calc (m.choose b : ℝ) * ((m + 2) * (m + 1)) = (m + 2) * ((m.choose b : ℝ) * (m + 1)) := by ring
    _ = (m + 2) * (((m + 1).choose b : ℝ) * (m + 1 - b)) := by rw [h2]
    _ = ((m + 2).choose (b + 1) : ℝ) * (b + 1) * (m + 1 - b) := by rw [h1']; ring
    _ = _ := by ring

"""+s[j:]
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Book.Partition 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | head -80
```

**Output**

```
Build completed successfully (18408 jobs).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Averaging lemma for the initial partition

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; sed -n '/theorem err85_le/,/^theorem ramsey34_le/p' lean/ExponentialRamsey/Book/Asymptotic.lean | head -80
```

**Output**

```
theorem err85_le {η : ℝ} (hη : 0 < η) : ∀ᶠ k : ℕ in atTop, Context.err85 k ≤ η * k := by
  have hη5 : 0 < η / 5 := by linarith
  filter_upwards [eventually_ge_atTop 2, eventually_uu_le (1 / 16) (by norm_num),
    eventually_rpow_le (r := 7 / 8) (by norm_num) 16 hη5,
    eventually_log_rpow_le (r := 1 / 4) (by norm_num) 4 hη5,
    eventually_rpow_le (r := 0) (by norm_num) 4 hη5,
    eventually_rpow_le (r := 15 / 16) (by norm_num) 3 hη5] with k hk2 hu h1 h2 h3 h4
  have hk1 : 1 ≤ k := by omega
  have hk0 : (0 : ℝ) < k := by
    have : (2 : ℝ) ≤ k := by exact_mod_cast hk2
    linarith
  have hupos := uu_pos hk1
  have hε := ExponentialRamsey.eps_pos hk1
  set u := uu k
  have hs : eps k ^ (1 / 2 : ℝ) = u ^ 2 := eps_half_eq hk1
  have he : eps k = u ^ 4 := eps_eq_uu hk1
  have hq : eps k ^ (1 / 4 : ℝ) = u := eps_quarter_eq hk1
  have hu_def : u = (k : ℝ) ^ (-(1 / 16 : ℝ)) := rfl
  -- `u² k = k^{7/8}`, `u k = k^{15/16}`, `1/ε = k^{1/4}`
  have hu2k : u ^ 2 * k = (k : ℝ) ^ (7 / 8 : ℝ) := by
    rw [hu_def, ← Real.rpow_natCast, ← Real.rpow_mul hk0.le, ← Real.rpow_add_one hk0.ne']; norm_num
  have huk : u * k = (k : ℝ) ^ (15 / 16 : ℝ) := by
    rw [hu_def, ← Real.rpow_add_one hk0.ne']; norm_num
  have hεinv : 1 / eps k = (k : ℝ) ^ (1 / 4 : ℝ) := by
    rw [eps, one_div, ← Real.rpow_neg hk0.le, neg_neg]
  unfold Context.err85 Context.errZ
  rw [hs, hq]
  have hu1 : u ^ 2 ≤ 1 / 2 := by nlinarith
  have hden : 1 / 2 ≤ 1 - u ^ 2 := by linarith
  have hden0 : 0 < 1 - u ^ 2 := by linarith
  -- `(1+ε)²/(1 - u²) - 1 ≤ 8 u²`
  have hrat : (1 + eps k) ^ 2 / (1 - u ^ 2) - 1 ≤ 8 * u ^ 2 := by
    rw [he, sub_le_iff_le_add, div_le_iff₀ hden0]
    set v := u ^ 2 with hv
    have hv0 : 0 < v := by positivity
    have hv1 : v ≤ 1 / 256 := by
      rw [hv]; have := pow_le_pow_left₀ hupos.le hu 2; linarith [show ((1 : ℝ) / 16) ^ 2 = 1 / 256 by norm_num]
    have h4 : u ^ 4 = v ^ 2 := by rw [hv]; ring
    rw [h4]
    have : 10 * v ^ 2 + v ^ 4 ≤ 7 * v := by nlinarith [pow_pos hv0 2, pow_pos hv0 3, pow_pos hv0 4]
… (19 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Asymptotic.lean'; s=open(p).read()
i=s.index("theorem err85_le {η : ℝ}")
j=s.index("theorem ramsey34_le")
blk=s[i:j]
new=blk.replace("theorem err85_le {η : ℝ} (hη : 0 < η) : ∀ᶠ k : ℕ in atTop, Context.err85 k ≤ η * k := by\n  have hη5 : 0 < η / 5 := by linarith\n  filter_upwards [eventually_ge_atTop 2, eventually_uu_le (1 / 16) (by norm_num),\n    eventually_rpow_le (r := 7 / 8) (by norm_num) 16 hη5,\n    eventually_log_rpow_le (r := 1 / 4) (by norm_num) 4 hη5,\n    eventually_rpow_le (r := 0) (by norm_num) 4 hη …
"theorem err85_le_explicit :\n    ∀ᶠ k : ℕ in atTop, Context.err85 k ≤ 20 * (k : ℝ) ^ (15 / 16 : ℝ) * (1 + Real.log k) := by\n  filter_upwards [eventually_ge_atTop 2, eventually_uu_le (1 / 16) (by norm_num)] with k hk2 hu")
new=new.replace("""  simp only [Real.rpow_zero, mul_one] at h3
  have : 3 * u * k = 3 * (k : ℝ) ^ (15 / 16 : ℝ) := by rw [mul_assoc, huk]
  linarith
""","""  have : 3 * u * k = 3 * (k : ℝ) ^ (15 / 16 : ℝ) := by rw [mul_assoc, huk]
  have hk1' : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have p1 : (k : ℝ) ^ (7 / 8 : ℝ) ≤ (k : ℝ) ^ (15 / 16 : ℝ) :=
    Real.rpow_le_rpow_of_exponent_le hk1' (by norm_num)
  have p2 : (k : ℝ) ^ (1 / 4 : ℝ) ≤ (k : ℝ) ^ (15 / 16 : ℝ) :=
    Real.rpow_le_rpow_of_exponent_le hk1' (by norm_num)
  have p3 : (1 : ℝ) ≤ (k : ℝ) ^ (15 / 16 : ℝ) := Real.one_le_rpow hk1' (by norm_num)
  have p4 : (k : ℝ) ^ (1 / 4 : ℝ) * Real.log k ≤ (k : ℝ) ^ (15 / 16 : ℝ) * Real.log k :=
    mul_le_mul_of_nonneg_right p2 hlog
  have p5 : 0 ≤ (k : ℝ) ^ (15 / 16 : ℝ) * Real.log k := by positivity
  nlinarith
""")
s=s[:j]+new+"""
/-- `err85 k · (4 log k + 2) ≤ ηk` for large `k`. -/
theorem err85_mul_log_le {η : ℝ} (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, Context.err85 k * (4 * Real.log k + 2) ≤ η * k := by
  filter_upwards [err85_le_explicit, eventually_ge_atTop 3,
    eventually_log_le_rpow (r := 1 / 64) (c := 1) (by norm_num) one_pos,
    eventually_rpow_le (r := 15 / 16 + 1 / 32) (by norm_num) 320 hη] with k hE hk3 hlog hk
  have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast (show 1 ≤ k by omega)
  have hk0 : (0 : ℝ) < k := by linarith
  have hl0 : 0 ≤ Real.log k := Real.log_nonneg hk1
  have hl1 : 1 ≤ Real.log k := by
    rw [Real.le_log_iff_exp_le hk0]
    have := Real.exp_one_lt_d9
    have : (3 : ℝ) ≤ k := by exact_mod_cast hk3
    linarith
  have hE0 : 0 ≤ Context.err85 k := le_trans (by
    have := Real.rpow_nonneg hk0.le (15 / 16 : ℝ)
    -- `err85 ≥ 0`: it is a sum of nonnegative terms (bounded below by `0` via `hE` not needed)
… (36 more lines)
```

**Output**

```
error: ExponentialRamsey/Book/Asymptotic.lean:275:41: linarith failed to find a contradiction
η : ℝ
hη : 0 < η
k : ℕ
hE : Context.err85 k ≤ 20 * ↑k ^ (15 / 16) * (1 + log ↑k)
hk3 : 3 ≤ k
hlog : log ↑k ≤ 1 * ↑k ^ (1 / 64)
hk : 320 * ↑k ^ (15 / 16 + 1 / 32) ≤ η * ↑k
hk1 : 1 ≤ ↑k
hk0 : 0 < ↑k
hl0 : 0 ≤ log ↑k
hl1 : 1 ≤ log ↑k
hu : 0 < uu k
--
failed
error: ExponentialRamsey/Book/Asymptotic.lean:286:31: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  (↑k ^ ?y) ^ ?z
in the target expression
  log ↑k ^ ↑2 ≤ (↑k ^ 64⁻¹) ^ 2
η : ℝ
hη : 0 < η
k : ℕ
hE : Context.err85 k ≤ 20 * ↑k ^ (15 / 16) * (1 + log ↑k)
hk3 : 3 ≤ k
hlog : log ↑k ≤ 1 * ↑k ^ (1 / 64)
hk : 320 * ↑k ^ (15 / 16 + 1 / 32) ≤ η * ↑k
hk1 : 1 ≤ ↑k
--
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Asymptotic.lean'; s=open(p).read()
i=s.index("  have hE0 : 0 ≤ Context.err85 k := le_trans (by")
j=s.index("  -- `(1 + log k)(4 log k + 2) ≤ 16 (log k)² ≤ 16 k^{1/32}`")
s=s[:i]+s[j:]
s=s.replace("""    have hsq : Real.log k ^ 2 ≤ (k : ℝ) ^ (1 / 32 : ℝ) := by
      have := pow_le_pow_left₀ hl0 (by simpa using hlog) 2
      rw [← Real.rpow_natCast, ← Real.rpow_mul hk0.le] at this
      norm_num at this
      exact this""","""    have hsq : Real.log k ^ 2 ≤ (k : ℝ) ^ (1 / 32 : ℝ) := by
      have h := pow_le_pow_left₀ hl0 (show Real.log k ≤ (k : ℝ) ^ (1 / 64 : ℝ) by linarith) 2
      calc Real.log k ^ 2 ≤ ((k : ℝ) ^ (1 / 64 : ℝ)) ^ 2 := h
        _ = (k : ℝ) ^ (1 / 32 : ℝ) := by
            rw [← Real.rpow_natCast, ← Real.rpow_mul hk0.le]; norm_num""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Book.Asymptotic 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | head -60
```

**Output**

```
Build completed successfully (18448 jobs).
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Diag/Sec11.lean</summary>

```lean
/-
# Section 11: From off-diagonal to diagonal

`sec11`: for every `η > 0` and all large `k` there are `t < k` and `s` with `s ≤ (2/3) t + ηk`
such that (with `µ = 2/5`)
* [paper: Lemma 11.2]
  `log₂ R(k) ≤ k log₂(5/2) + t log₂(5/3) + s log₂(2(s+t)/(5s)) + ηk`;
* [paper: Lemma 11.3] `log₂ R(k) ≤ log₂ R(k, k-t) + s + t + ηk`.

These are the two bounds of [paper: Theorem 11.1], evaluated at the pair `(t, s)` produced by the
Book Algorithm (with `x = t/k`, `y = s/k`).
-/
import ExponentialRamsey.Book.Asymptotic
import ExponentialRamsey.Book.Partition

namespace ExponentialRamsey

open Finset Real Filter

/-- `R(k, k) ≥ k`. -/
theorem le_ramsey_self (k : ℕ) : k ≤ ramsey k k := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · exact Nat.zero_le _
  by_contra h
  push Not at h
  have := (lt_ramsey_iff.1 (show k - 1 < ramsey k k by omega))
  apply this
  rw [← ramsey_le_iff]; omega

/-- The bound `s log(µ/β) ≤ s log(µ(s+t)/s) + E(4 log k + 2)` used in the proof of Lemma 11.2
(this replaces the case analysis via Lemma 8.6 in the paper). -/
theorem s_log_bound {k : ℕ} (hk : 1 ≤ k) {s t E μ β : ℝ} (hs : 0 ≤ s) (ht : 0 ≤ t) (hE : 0 ≤ E)
    (hμ : 0 < μ) (hμ1 : μ ≤ 1) (hμlog : Real.log (1 / μ) ≤ 1)
    (hβ : 1 / (k : ℝ) ^ 2 ≤ β) (hβμ : β ≤ μ) (hβ1 : β < 1)
    (h85 : s ≤ β / (1 - β) * t + E) :
    s * Real.log (μ / β) ≤ s * Real.log (μ * (s + t) / s) + E * (4 * Real.log k + 2) := by
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk
  have hlogk : 0 ≤ Real.log k := Real.log_nonneg hkR
  have hβ0 : 0 < β := lt_of_lt_of_le (by positivity) hβ
  rcases hs.lt_or_eq with hs | hs
  swap
  · subst hs; simp only [zero_mul, zero_add]; positivity
  -- `s - E ≤ β (s + t)`
  have hsE : s - E ≤ β * (s + t) := by
    have h1 : s * (1 - β) ≤ β * t + E * (1 - β) := by
      have := mul_le_mul_of_nonneg_right h85 (by linarith : (0 : ℝ) ≤ 1 - β)
      rw [add_mul, div_mul_eq_mul_div, mul_div_assoc, div_mul_cancel₀ _ (by linarith)] at this
      linarith
    nlinarith
  by_cases h2E : 2 * E ≤ s
  · -- `β ≥ (s - E)/(s + t)`
    have hsE0 : 0 < s - E := by linarith
    have hst : 0 < s + t := by linarith
    have hβ' : (s - E) / (s + t) ≤ β := by rw [div_le_iff₀ hst]; linarith
    have h1 : Real.log (μ / β) ≤ Real.log (μ * (s + t) / (s - E)) := by
      apply Real.log_le_log (by positivity)
      rw [div_le_div_iff₀ hβ0 hsE0]
      have := mul_le_mul_of_nonneg_left hβ' hμ.le
      rw [mul_div_assoc', div_le_iff₀ hst] at this
      linarith
… (61 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=300 tools/check.sh ExponentialRamsey.Diag.Sec11 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | head -100
```

**Output**

```
error: ExponentialRamsey/Diag/Sec11.lean:26:55: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  b ≥ 0
  a ≥ 0
  a - b ≤ 0
where
 a := ↑(ramsey k k)
 b := ↑(k - 1)
error: ExponentialRamsey/Diag/Sec11.lean:47:54: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  ?m.298 / ?m.297 * ?m.297
in the target expression
  s * (1 - β) ≤ β * (t / (1 - β)) * (1 - β) + E * (1 - β)
k : ℕ
hk : 1 ≤ k
s t E μ β : ℝ
hs✝ : 0 ≤ s
ht : 0 ≤ t
hE : 0 ≤ E
hμ : 0 < μ
hμ1 : μ ≤ 1
--
error: ExponentialRamsey/Diag/Sec11.lean:47:76: linarith failed to find a contradiction
k : ℕ
hk : 1 ≤ k
s t E μ β : ℝ
hs✝ : 0 ≤ s
ht : 0 ≤ t
hE : 0 ≤ E
hμ : 0 < μ
hμ1 : μ ≤ 1
hμlog : log (1 / μ) ≤ 1
hβ : 1 / ↑k ^ 2 ≤ β
hβμ : β ≤ μ
hβ1 : β < 1
--
failed
error: ExponentialRamsey/Diag/Sec11.lean:67:48: unsolved goals
k : ℕ
hk : 1 ≤ k
s t E μ β : ℝ
… (26 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Diag/Sec11.lean'; s=open(p).read()
s=s.replace("""  by_contra h
  push Not at h
  have := (lt_ramsey_iff.1 (show k - 1 < ramsey k k by omega))
  apply this
  rw [← ramsey_le_iff]; omega""","""  by_contra h
  push Not at h
  have hR : RamseyProp (k - 1) k k := ramsey_le_iff.1 (by omega)
  rcases hR ⊥ with h' | h'
  · obtain ⟨s, hs⟩ := not_forall_not.1 h'
    have := Finset.card_le_univ s
    rw [hs.card_eq, Fintype.card_fin] at this; omega
  · obtain ⟨s, hs⟩ := not_forall_not.1 h'
    have := Finset.card_le_univ s
    rw [hs.card_eq, Fintype.card_fin] at this; omega""")
s=s.replace("""    have h1 : s * (1 - β) ≤ β * t + E * (1 - β) := by
      have := mul_le_mul_of_nonneg_right h85 (by linarith : (0 : ℝ) ≤ 1 - β)
      rw [add_mul, div_mul_eq_mul_div, mul_div_assoc, div_mul_cancel₀ _ (by linarith)] at this
      linarith""","""    have h1 : s * (1 - β) ≤ β * t + E * (1 - β) := by
      have := mul_le_mul_of_nonneg_right h85 (by linarith : (0 : ℝ) ≤ 1 - β)
      have e : (β / (1 - β) * t + E) * (1 - β) = β * t + E * (1 - β) := by
        have : (1 : ℝ) - β ≠ 0 := by linarith
        field_simp
      linarith""")
s=s.replace("""    have h2 : Real.log (μ * (s + t) / (s - E)) =
        Real.log (μ * (s + t) / s) + Real.log (s / (s - E)) := by
      rw [← Real.log_mul (by positivity) (by positivity)]
      congr 1; field_simp""","""    have h2 : Real.log (μ * (s + t) / (s - E)) =
        Real.log (μ * (s + t) / s) + Real.log (s / (s - E)) := by
      rw [← Real.log_mul (by positivity) (by positivity)]
      congr 1
      rw [div_mul_div_comm, mul_comm (μ * (s + t)) s, mul_div_mul_left _ _ hs.ne']""")
s=s.replace("""      have e : s / (s - E) - 1 = E / (s - E) := by field_simp""","""      have e : s / (s - E) - 1 = E / (s - E) := by
        rw [div_sub_one hsE0.ne']; congr 1; ring""")
s=s.replace("""  rw [div_add_div_same, div_eq_one_iff_eq (by positivity), ← Nat.cast_sum, ← Nat.cast_sum,""","""  rw [← add_div, div_eq_one_iff_eq (by positivity), ← Nat.cast_sum, ← Nat.cast_sum,""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Diag.Sec11 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | head -80
```

**Output**

```
error: ExponentialRamsey/Diag/Sec11.lean:115:52: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  ∑ x ∈ ?s, ↑(?f x)
in the target expression
  ↑(∑ x ∈ X, #(redNbhd G x Y)) + ↑(∑ x ∈ X, #(redNbhd Gᶜ x Y)) = ↑(#X) * ↑(#Y)
V : Type u_1
inst✝¹ : DecidableEq V
G : SimpleGraph V
inst✝ : DecidableRel G.Adj
X Y : Finset V
hXY : Disjoint X Y
hX : X.Nonempty
hY : Y.Nonempty
--
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Diag/Sec11.lean'; s=open(p).read()
i=s.index("  rw [← add_div, div_eq_one_iff_eq (by positivity), ← Nat.cast_sum, ← Nat.cast_sum,")
j=s.index("end ExponentialRamsey")
s=s[:i]+"""  have : ∀ x ∈ X, #(redNbhd G x Y) + #(redNbhd Gᶜ x Y) = #Y := by
    intro x hx
    have h1 : Y.filter (Gᶜ.Adj x) = Y.filter (fun y => ¬ G.Adj x y) := by
      apply Finset.filter_congr
      intro y hy
      rw [SimpleGraph.compl_adj]
      have : x ≠ y := fun h => Finset.disjoint_left.1 hXY hx (h ▸ hy)
      simp [this]
    rw [redNbhd, redNbhd, h1, Finset.card_filter_add_card_filter_not]
  rw [← add_div, div_eq_one_iff_eq (by positivity), ← Nat.cast_add, ← Finset.sum_add_distrib,
    Finset.sum_congr rfl this, Finset.sum_const, smul_eq_mul]
  push_cast; ring

"""+s[j:]
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Diag.Sec11 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | head -60
```

**Output**

```
Build completed successfully (18452 jobs).
```

</details>

The helper lemmas compile. Now the main Section 11 theorem, which runs the algorithm on a colouring witnessing R(k) − 1 and converts its output into the two log₂ bounds:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && cat >> ExponentialRamsey/Diag/Sec11.lean <<'EOF'

namespace ExponentialRamsey

open Finset Real Filter

/-- The diagonal step: running the Book Algorithm (with `µ = 2/5`) on a colouring of `K_n`,
`n = R(k) - 1`, with no monochromatic `K_k` and red density at least `1/2` between two halves. -/
theorem sec11_core {η₁ : ℝ} (hη₁ : 0 < η₁) :
    ∀ᶠ k : ℕ in atTop, ∀ {V : Type} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
      G.CliqueFree k → Gᶜ.CliqueFree k → ∀ X Y : Finset V, Disjoint X Y → 1 / 2 ≤ redDensity G X Y →
      ∃ t s : ℕ, t < k ∧ (s : ℝ) ≤ 2 / 3 * t + η₁ * k ∧
        (2 / 5 : ℝ) ^ k * (3 / 5) ^ t * (2 * (s + t) / (5 * s)) ^ s * #X ≤ exp (4 * η₁ * k) ∧
        (1 / 2 : ℝ) ^ (s + t) * #Y ≤ exp (η₁ * k) * ramsey k (k - t) := by
  filter_upwards [book_algorithm (u := 0) (μ₀ := 2 / 5) (by norm_num), errX_ge hη₁,
    ramsey34_le hη₁, err85_le hη₁, err85_mul_log_le hη₁,
    pow_sub_eps_ge (μ₀ := 1 / 2) (by norm_num) hη₁, eventually_ge_atTop 1] with
    k hbook herrX hR34 hE hElog hpow hk1
  intro V _ G _ hred hblue X Y hXY hp
  have hk : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  obtain ⟨t, s, β, ht, hs, hβ1, hβ2, h85, hXb, hYb⟩ :=
    hbook k (by linarith) le_rfl (2 / 5) le_rfl (by norm_num) G hred hblue X Y hXY (by linarith)
  have hβ0 : 0 < β := lt_of_lt_of_le (by positivity) hβ1
  have hE0 : 0 ≤ Context.err85 k := by
    have := hElog; have : (0 : ℝ) ≤ 4 * Real.log k + 2 := by
      have := Real.log_nonneg hk; linarith
    by_contra hneg; push Not at hneg
    -- if `err85 < 0` the bound `s ≤ ...` would still hold, but we need `err85 ≥ 0`
    exact absurd (Context.errZ_nonneg (C := sorry)) (by sorry)
  refine ⟨t, s, ht, ?_, ?_, ?_⟩
  · -- `s ≤ β/(1-β) t + E ≤ (2/3) t + η₁ k`
    have hfrac : β / (1 - β) ≤ 2 / 3 := by
      rw [div_le_iff₀ (by linarith)]; linarith
    have : β / (1 - β) * t ≤ 2 / 3 * t := mul_le_mul_of_nonneg_right hfrac (Nat.cast_nonneg _)
    linarith
  · sorry
  · sorry

end ExponentialRamsey
EOF
… (1 more lines)
```

**Output**

```
error: ExponentialRamsey/Diag/Sec11.lean:142:33: Invalid argument name `u` for function `book_algorithm`
  • `hμ₀`: u̵h̲μ̲₀̲
error: ExponentialRamsey/Diag/Sec11.lean:149:4: Function expected at
  hbook
but this term has type
  k ∈ ?m.229
Note: Expected a function because this term is being applied to the argument
  k
error: ExponentialRamsey/Diag/Sec11.lean:148:9: Tactic `rcases` failed: `x✝ : ?m.290` is not an inductive datatype
Some required targets logged failures:
- ExponentialRamsey.Diag.Sec11
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Book/Asymptotic.lean'; s=open(p).read()
s=s.replace("""/-- `err85 k · (4 log k + 2) ≤ ηk` for large `k`. -/""","""theorem err85_nonneg : ∀ᶠ k : ℕ in atTop, 0 ≤ Context.err85 k := by
  filter_upwards [eventually_ge_atTop 1, eventually_uu_le (1 / 16) (by norm_num)] with k hk1 hu
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk1
  have hupos := uu_pos hk1
  have hε := ExponentialRamsey.eps_pos hk1
  unfold Context.err85 Context.errZ
  rw [eps_half_eq hk1, eps_quarter_eq hk1]
  have hden : 0 < 1 - uu k ^ 2 := by nlinarith
  have hrat : 0 ≤ (1 + eps k) ^ 2 / (1 - uu k ^ 2) - 1 := by
    rw [sub_nonneg, le_div_iff₀ hden, one_mul]; nlinarith [pow_pos hupos 2]
  have hlog : 0 ≤ Real.log k := Real.log_nonneg (by exact_mod_cast hk1)
  have : 0 ≤ (2 * (k : ℝ) ^ (7 / 8 : ℝ) + 2 * Real.log k / eps k + 2) / (1 - uu k ^ 2) := by
    positivity
  positivity

/-- `err85 k · (4 log k + 2) ≤ ηk` for large `k`. -/""")
open(p,'w').write(s)
p='ExponentialRamsey/Diag/Sec11.lean'; s=open(p).read()
s=s.replace("filter_upwards [book_algorithm (u := 0) (μ₀ := 2 / 5) (by norm_num), errX_ge hη₁,","filter_upwards [book_algorithm.{0} (μ₀ := 2 / 5) (by norm_num), errX_ge hη₁,")
s=s.replace("""    pow_sub_eps_ge (μ₀ := 1 / 2) (by norm_num) hη₁, eventually_ge_atTop 1] with
    k hbook herrX hR34 hE hElog hpow hk1""","""    pow_sub_eps_ge (μ₀ := 1 / 2) (by norm_num) hη₁, eventually_ge_atTop 1, err85_nonneg] with
    k hbook herrX hR34 hE hElog hpow hk1 hE0""")
s=s.replace("""  have hE0 : 0 ≤ Context.err85 k := by
    have := hElog; have : (0 : ℝ) ≤ 4 * Real.log k + 2 := by
      have := Real.log_nonneg hk; linarith
    by_contra hneg; push Not at hneg
    -- if `err85 < 0` the bound `s ≤ ...` would still hold, but we need `err85 ≥ 0`
    exact absurd (Context.errZ_nonneg (C := sorry)) (by sorry)
""","")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Diag.Sec11 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | head -60
```

**Output**

```
warning: ExponentialRamsey/Diag/Sec11.lean:136:8: declaration uses `sorry`
Build completed successfully (18452 jobs).
```

</details>

The skeleton compiles. Correcting the direction of the first bound to (2/5)^k (3/5)^t |X| ≤ e^{4η₁k} (2(s+t)/(5s))^s, as in the paper's (62), then filling in both proofs:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Diag/Sec11.lean'; s=open(p).read()
s=s.replace("""        (2 / 5 : ℝ) ^ k * (3 / 5) ^ t * (2 * (s + t) / (5 * s)) ^ s * #X ≤ exp (4 * η₁ * k) ∧""","""        (2 / 5 : ℝ) ^ k * (3 / 5) ^ t * #X ≤ exp (4 * η₁ * k) * (2 * (s + t) / (5 * s)) ^ s ∧""")
s=s.replace("""  · sorry
  · sorry
""","""  · -- the bound from `|X|`
    have hR := hR34 k le_rfl
    have hmain : errX k * (2 / 5 : ℝ) ^ k * (1 - 2 / 5) ^ t * (β / (2 / 5)) ^ s * #X ≤ exp (η₁ * k) :=
      hXb.trans hR
    have hX0 : (0 : ℝ) ≤ #X := Nat.cast_nonneg _
    -- `(µ/β)^s ≤ (µ(s+t)/s)^s · e^{η₁ k}`
    have hsl := s_log_bound (k := k) hk1 (s := s) (t := t) (E := Context.err85 k) (μ := 2 / 5)
      (β := β) (Nat.cast_nonneg _) (Nat.cast_nonneg _) hE0 (by norm_num) (by norm_num)
      (by rw [show (1 : ℝ) / (2 / 5) = 5 / 2 by norm_num, Real.log_le_iff_le_exp (by norm_num)]
          have := Real.add_one_le_exp (1 : ℝ); linarith)
      hβ1 hβ2 (by linarith) h85
    have hpowβ : ((2 / 5 : ℝ) / β) ^ s ≤ (2 / 5 * (s + t) / s) ^ s * exp (η₁ * k) := by
      rcases Nat.eq_zero_or_pos s with hs0 | hs0
      · subst hs0; simp; exact Real.one_le_exp (by positivity)
      have hsR : (0 : ℝ) < s := by exact_mod_cast hs0
      have hz : 0 < 2 / 5 * ((s : ℝ) + t) / s := by positivity
      rw [← Real.exp_log (show 0 < ((2 / 5 : ℝ) / β) ^ s by positivity),
        ← Real.exp_log (show 0 < (2 / 5 * ((s : ℝ) + t) / s) ^ s by positivity), ← Real.exp_add,
        Real.log_pow, Real.log_pow]
      apply Real.exp_le_exp.2
      linarith
    have hβμ : (β / (2 / 5) : ℝ) ^ s * ((2 / 5 : ℝ) / β) ^ s = 1 := by
      rw [← mul_pow, div_mul_div_comm, mul_comm β, div_self (by positivity), one_pow]
    have h1 : errX k * ((2 / 5 : ℝ) ^ k * (3 / 5) ^ t * #X) ≤ exp (η₁ * k) * ((2 / 5 : ℝ) / β) ^ s := by
      have := mul_le_mul_of_nonneg_right hmain (by positivity : (0 : ℝ) ≤ ((2 / 5 : ℝ) / β) ^ s)
      calc errX k * ((2 / 5 : ℝ) ^ k * (3 / 5) ^ t * #X) =
          errX k * (2 / 5 : ℝ) ^ k * (1 - 2 / 5) ^ t * (β / (2 / 5)) ^ s * #X * ((2 / 5 : ℝ) / β) ^ s := by
            rw [show (1 : ℝ) - 2 / 5 = 3 / 5 by norm_num]
            have : errX k * (2 / 5 : ℝ) ^ k * (3 / 5) ^ t * (β / (2 / 5)) ^ s * #X * ((2 / 5 : ℝ) / β) ^ s =
                errX k * ((2 / 5 : ℝ) ^ k * (3 / 5) ^ t * #X) * ((β / (2 / 5)) ^ s * ((2 / 5 : ℝ) / β) ^ s) := by ring
            rw [this, hβμ, mul_one]
        _ ≤ _ := this
    have h2 : exp (-(η₁ * k)) * ((2 / 5 : ℝ) ^ k * (3 / 5) ^ t * #X) ≤
        exp (η₁ * k) * ((2 / 5 * (s + t) / s) ^ s * exp (η₁ * k)) := by
      calc exp (-(η₁ * k)) * ((2 / 5 : ℝ) ^ k * (3 / 5) ^ t * #X) ≤
… (47 more lines)
```

**Output**

```
error: ExponentialRamsey/Diag/Sec11.lean:166:47: linarith failed to find a contradiction
η₁ : ℝ
hη₁ : 0 < η₁
k : ℕ
hbook :
  ∀ (ℓ : ℕ),
    2 / 5 * ↑k ≤ ↑ℓ →
      ℓ ≤ k →
        ∀ (μ : ℝ),
          2 / 5 ≤ μ →
            μ ≤ 1 / 2 →
              ∀ {V : Type} [DecidableEq V] (G : SimpleGraph V) [inst : DecidableRel G.Adj],
                G.CliqueFree k →
--
failed
error: ExponentialRamsey/Diag/Sec11.lean:170:25: Type mismatch
  one_le_exp (le_of_lt hη₁)
has type
  1 ≤ rexp η₁
but is expected to have type
  0 ≤ η₁ * ↑k
Some required targets logged failures:
- ExponentialRamsey.Diag.Sec11
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Diag/Sec11.lean'; s=open(p).read()
s=s.replace("""          have := Real.add_one_le_exp (1 : ℝ); linarith)""","""          have := Real.exp_one_gt_d9; linarith)""")
s=s.replace("""      · subst hs0; simp; exact Real.one_le_exp (by positivity)""","""      · subst hs0; simp only [pow_zero, one_mul]; exact Real.one_le_exp (by positivity : (0 : ℝ) ≤ η₁ * k)""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Diag.Sec11 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | grep -v "^  \|^hbook" | head -60
```

**Output**

```
Build completed successfully (18452 jobs).
```

</details>

`sec11_core` compiles. Now the final Lemma 11.2/11.3 statement in log₂ form:

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && cat >> ExponentialRamsey/Diag/Sec11.lean <<'EOF'

namespace ExponentialRamsey

open Finset Real Filter

/-- [paper: Lemmas 11.2 and 11.3] (Theorem 11.1 at the pair `(t, s)` from the algorithm,
with `µ = 2/5`). -/
theorem sec11 {η : ℝ} (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, ∃ t s : ℕ, t < k ∧ (s : ℝ) ≤ 2 / 3 * t + η * k ∧
      Real.logb 2 (ramsey k k) ≤ k * Real.logb 2 (5 / 2) + t * Real.logb 2 (5 / 3) +
        s * Real.logb 2 (2 * (s + t) / (5 * s)) + η * k ∧
      Real.logb 2 (ramsey k k) ≤ Real.logb 2 (ramsey k (k - t)) + s + t + η * k := by
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  set η₁ := η * Real.log 2 / 8 with hη₁
  have hη₁0 : 0 < η₁ := by positivity
  filter_upwards [sec11_core hη₁0, eventually_ge_atTop 16,
    eventually_rpow_le (r := 0) (by norm_num) 2 (show 0 < η / 2 by positivity)] with
    k hcore hk16 hk2
  simp only [Real.rpow_zero, mul_one] at hk2
  have hkR : (16 : ℝ) ≤ k := by exact_mod_cast hk16
  set R := ramsey k k with hR
  have hRk : k ≤ R := le_ramsey_self k
  set n := R - 1 with hn
  have hnot : ¬ RamseyProp n k k := lt_ramsey_iff.1 (by omega)
  simp only [RamseyProp, not_forall, not_or, not_not] at hnot
  obtain ⟨G, hG1, hG2⟩ := hnot
  classical
  obtain ⟨X, -, hXc⟩ := Finset.exists_subset_card_eq (s := (Finset.univ : Finset (Fin n)))
    (n := n / 2) (by simp; omega)
  set Y := Finset.univ \ X
  have hXY : Disjoint X Y := Finset.disjoint_sdiff
  have hYc : #Y = n - n / 2 := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_fin, hXc]
  have hXne : X.Nonempty := Finset.card_pos.1 (by omega)
  have hYne : Y.Nonempty := Finset.card_pos.1 (by omega)
  -- the sizes of `X` and `Y` are at least `R/4`
  have hRR : (16 : ℝ) ≤ R := le_trans hkR (by exact_mod_cast hRk)
  have hXR : (R : ℝ) / 4 ≤ #X := by
    rw [hXc]
… (82 more lines)
```

**Output**

```
error: ExponentialRamsey/Diag/Sec11.lean:277:50: mod_cast has type
but is expected to have type
error: ExponentialRamsey/Diag/Sec11.lean:279:21: linarith failed to find a contradiction
η : ℝ
hη : 0 < η
hl2 : 0 < log 2
η₁ : ℝ := η * log 2 / 8
hη₁ : η₁ = η * log 2 / 8
hη₁0 : 0 < η₁
k : ℕ
--
failed
error: ExponentialRamsey/Diag/Sec11.lean:326:8: Tactic `rewrite` failed: Did not find an occurrence of the pattern
in the target expression
case refine_1
η : ℝ
hη : 0 < η
hl2 : 0 < log 2
η₁ : ℝ := η * log 2 / 8
hη₁ : η₁ = η * log 2 / 8
hη₁0 : 0 < η₁
k : ℕ
--
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -n 270,282p ExponentialRamsey/Diag/Sec11.lean; export PATH=$HOME/.elan/bin:$PATH; lake build ExponentialRamsey.Diag.Sec11 2>&1 | grep -A3 "277:50\|326:8" | head -20
```

**Output**

```
have hXne : X.Nonempty := Finset.card_pos.1 (by omega)
  have hYne : Y.Nonempty := Finset.card_pos.1 (by omega)
  -- the sizes of `X` and `Y` are at least `R/4`
  have hRR : (16 : ℝ) ≤ R := le_trans hkR (by exact_mod_cast hRk)
  have hXR : (R : ℝ) / 4 ≤ #X := by
    rw [hXc]
    have : 4 * (n / 2) + 4 ≥ 2 * n := by omega
    have h2 : (4 * (n / 2) + 4 : ℝ) ≥ 2 * n := by exact_mod_cast this
    have h3 : (n : ℝ) = R - 1 := by rw [hn, Nat.cast_sub (by omega)]; simp
    push_cast at h2; linarith
  have hYR : (R : ℝ) / 4 ≤ #Y := by
    rw [hYc]
    have : 4 * (n - n / 2) + 4 ≥ 2 * n := by omega
error: ExponentialRamsey/Diag/Sec11.lean:277:50: mod_cast has type
  (4 : ℕ) * (n / 2) + 4 ≥ 2 * n
but is expected to have type
  (4 : ℝ) * (↑n / 2) + 4 ≥ ↑(2 * n)
--
error: ExponentialRamsey/Diag/Sec11.lean:326:8: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  ?a / ?c + ?b / ?c
in the target expression
  log ↑R / log 2 ≤ ↑k * (log (5 / 2) / log 2) + ↑t * (log (5 / 3) / log 2) + ↑s * (log z / log 2) + η * ↑k
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
p='ExponentialRamsey/Diag/Sec11.lean'; s=open(p).read()
s=s.replace("""    have h2 : (4 * (n / 2) + 4 : ℝ) ≥ 2 * n := by exact_mod_cast this""","""    have h2 : (((4 * (n / 2) + 4 : ℕ)) : ℝ) ≥ ((2 * n : ℕ) : ℝ) := by exact_mod_cast this""")
s=s.replace("""    simp only [Real.logb]
    rw [← add_div, ← mul_div_assoc, ← mul_div_assoc, ← mul_div_assoc, div_add_div_same,
      div_add_div_same, div_le_iff₀ hl2]
    have : η * k * Real.log 2 = 8 * (η₁ * k) := by rw [hη₁]; ring""","""    simp only [Real.logb]
    rw [div_le_iff₀ hl2]
    have e : (k * (Real.log (5 / 2) / Real.log 2) + t * (Real.log (5 / 3) / Real.log 2) +
        s * (Real.log z / Real.log 2) + η * k) * Real.log 2 =
        k * Real.log (5 / 2) + t * Real.log (5 / 3) + s * Real.log z + η * k * Real.log 2 := by
      field_simp
    rw [e]
    have : η * k * Real.log 2 = 8 * (η₁ * k) := by rw [hη₁]; ring""")
s=s.replace("""    simp only [Real.logb]
    rw [div_add' _ _ _ hl2.ne', div_add' _ _ _ hl2.ne', div_add' _ _ _ hl2.ne',
      div_le_div_iff_of_pos_right hl2]""","""    simp only [Real.logb]
    rw [div_le_iff₀ hl2]
    have e : (Real.log (ramsey k (k - t)) / Real.log 2 + s + t + η * k) * Real.log 2 =
        Real.log (ramsey k (k - t)) + s * Real.log 2 + t * Real.log 2 + η * k * Real.log 2 := by
      field_simp
    rw [e]""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Diag.Sec11 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | grep -v "^  \|^hbook\|^hcore" | head -60
```

**Output**

```
Build completed successfully (18452 jobs).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Section 11: Lemmas 11.2 and 11.3 (diagonal vs off-diagonal)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; mkdir -p lean/ExponentialRamsey/OffDiag; echo ok
```

**Output**

```
ok
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/OffDiag/Statements.lean</summary>

```lean
/-
# Statements of the off-diagonal results used for Theorem 1.1

* `theorem_10_1`: [paper: Theorem 10.1] For `γ₀ > 0` and `k, ℓ` large with
  `γ₀ ≤ γ ≤ 1/5`, `γ = ℓ/(k+ℓ)`: `R(k, ℓ) ≤ e^{-γk/40 + 1} C(k+ℓ, ℓ)`.

(The proof is in `OffDiag/Sec10.lean`; this file only fixes the statement so that it can be
used in `Diag/Sec12.lean`.)
-/
import ExponentialRamsey.Basic

namespace ExponentialRamsey

open Real Filter

/-- The statement of Theorem 10.1. -/
def Theorem_10_1 : Prop :=
  ∀ γ₀ : ℝ, 0 < γ₀ → ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, γ₀ ≤ (ℓ : ℝ) / (k + ℓ) →
    (ℓ : ℝ) / (k + ℓ) ≤ 1 / 5 →
      (ramsey k ℓ : ℝ) ≤ exp (-((ℓ : ℝ) / (k + ℓ)) * k / 40 + 1) * (k + ℓ).choose ℓ

end ExponentialRamsey
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Diag/Sec12.lean</summary>

```lean
/-
# Section 12: the proof of Theorem 1.1

* `h2`: the binary entropy function `h(p) = -p log₂ p - (1-p) log₂(1-p)`;
* `logb_choose_le`: [paper: Fact 12.1] `log₂ C(a, b) ≤ a h(b/a)`;
* `f1`, `f2`, `ff` (= the paper's `f`), `gg` (= the paper's `g = G_{2/5}`), (65), (66);
* `corollary_12_2`: [paper: Corollary 12.2] `log₂ R(k, k-t) + t + s ≤ k f(t/k, s/k) + 2`;
* `diagonal_ramsey_of`: [paper: Theorem 1.1] from Theorem 10.1 and Lemma 12.3.
-/
import ExponentialRamsey.Diag.Sec11
import ExponentialRamsey.OffDiag.Statements
import ExponentialRamsey.Prelim.Binomial

namespace ExponentialRamsey

open Real Filter

/-- The binary entropy function `h(p) = -p log₂ p - (1-p) log₂ (1-p)`. -/
noncomputable def h2 (p : ℝ) : ℝ := -(p * Real.logb 2 p) - (1 - p) * Real.logb 2 (1 - p)

theorem h2_symm (p : ℝ) : h2 (1 - p) = h2 p := by
  unfold h2; rw [sub_sub_cancel]; ring

/-- [paper: Fact 12.1] `log₂ C(a, b) ≤ a h(b/a)`. -/
theorem logb_choose_le {a b : ℕ} (hb : b ≤ a) :
    Real.logb 2 (a.choose b) ≤ a * h2 (b / a) := by
  rcases Nat.eq_zero_or_pos a with rfl | ha
  · have : b = 0 := by omega
    subst this; simp
  have haR : (0 : ℝ) < a := by exact_mod_cast ha
  have hC : (0 : ℝ) < a.choose b := by exact_mod_cast Nat.choose_pos hb
  set p := (b : ℝ) / a with hp
  have hp0 : 0 ≤ p := by positivity
  have hp1 : p ≤ 1 := by rw [hp, div_le_one haR]; exact_mod_cast hb
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have h := choose_mul_pow_le_one a b hp0 hp1
  unfold h2
  simp only [Real.logb]
  rw [div_le_iff₀ hl2]
  -- cases `b = 0`, `b = a`, `0 < b < a`
  rcases Nat.eq_zero_or_pos b with rfl | hb0
  · simp
  rcases eq_or_lt_of_le hb with rfl | hba
  · simp [div_self haR.ne']
  have hbR : (0 : ℝ) < b := by exact_mod_cast hb0
  have hpos : 0 < p := by positivity
  have hp1' : p < 1 := by rw [hp, div_lt_one haR]; exact_mod_cast hba
  have hab : ((a - b : ℕ) : ℝ) = a * (1 - p) := by
    rw [Nat.cast_sub hb, hp]; field_simp
  have hbap : (b : ℝ) = a * p := by rw [hp]; field_simp
  have hlog := Real.log_le_log (by positivity) h
  rw [Real.log_one, Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by positivity) (by positivity), Real.log_pow, Real.log_pow, hab, hbap] at hlog
  have e : a * (-(p * (Real.log p / Real.log 2)) - (1 - p) * (Real.log (1 - p) / Real.log 2)) *
      Real.log 2 = a * (-(p * Real.log p) - (1 - p) * Real.log (1 - p)) := by
    field_simp
  rw [e]
  nlinarith

/-- `f₁(x, y) = x + y + (2 - x) h(1/(2-x))`, (65). -/
… (189 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=300 tools/check.sh ExponentialRamsey.Diag.Sec12 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | grep -v "^  \|^h10k\|^h11\|^h12" | head -120
```

**Output**

```
error: ExponentialRamsey/Diag/Sec12.lean:42:2: unsolved goals
case inr.inl
a : ℕ
ha : a > 0
haR : 0 < ↑a
hl2 : 0 < log 2
hb : 0 ≤ a
hC : 0 < ↑(a.choose 0)
p : ℝ := ↑0 / ↑a
hp : p = ↑0 / ↑a
hp0 : 0 ≤ p
hp1 : p ≤ 1
h : ↑(a.choose 0) * p ^ 0 * (1 - p) ^ (a - 0) ≤ 1
--
error: ExponentialRamsey/Diag/Sec12.lean:44:2: unsolved goals
case inr.inr.inl
b : ℕ
hl2 : 0 < log 2
hb0 : b > 0
hb : b ≤ b
ha : b > 0
haR : 0 < ↑b
hC : 0 < ↑(b.choose b)
p : ℝ := ↑b / ↑b
hp : p = ↑b / ↑b
hp0 : 0 ≤ p
hp1 : p ≤ 1
--
error: ExponentialRamsey/Diag/Sec12.lean:90:39: unsolved goals
k t : ℕ
htk : t < k
hk : 0 < ↑k
hR : 0 < ↑(ramsey k (k - t))
h1 : ↑(ramsey k (k - t)) ≤ ↑((k + (k - t)).choose (k - t))
h2' : logb 2 ↑((k + (k - t)).choose (k - t)) ≤ ↑(k + (k - t)) * h2 (↑(k - t) / ↑(k + (k - t)))
⊢ 1 < ?m.145
error: ExponentialRamsey/Diag/Sec12.lean:83:93: unsolved goals
k t : ℕ
htk : t < k
hk : 0 < ↑k
… (31 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Diag/Sec12.lean'; s=open(p).read()
# logb_choose_le: handle b=0 and b=a early
s=s.replace("""  have haR : (0 : ℝ) < a := by exact_mod_cast ha
  have hC : (0 : ℝ) < a.choose b := by exact_mod_cast Nat.choose_pos hb
  set p := (b : ℝ) / a with hp""","""  have haR : (0 : ℝ) < a := by exact_mod_cast ha
  rcases Nat.eq_zero_or_pos b with rfl | hb0
  · simp [h2]
  rcases eq_or_lt_of_le hb with rfl | hba
  · simp [h2, div_self haR.ne']
  have hC : (0 : ℝ) < a.choose b := by exact_mod_cast Nat.choose_pos hb
  set p := (b : ℝ) / a with hp""")
s=s.replace("""  rw [div_le_iff₀ hl2]
  -- cases `b = 0`, `b = a`, `0 < b < a`
  rcases Nat.eq_zero_or_pos b with rfl | hb0
  · simp
  rcases eq_or_lt_of_le hb with rfl | hba
  · simp [div_self haR.ne']
  have hbR""","""  rw [div_le_iff₀ hl2]
  have hbR""")
s=s.replace("""  have hle := Real.logb_le_logb_of_le (by norm_num) hR h1""","""  have hle := Real.logb_le_logb_of_le (b := 2) (by norm_num) hR h1""")
s=s.replace("""  have hγ₀ : 0 < γ₀ := by unfold etaA at *; positivity""","""  have hγ₀ : 0 < γ₀ := div_pos (by unfold etaA; norm_num) hle""")
s=s.replace("""  · -- `x < 3/4`: the Erdős–Szekeres bound
    unfold f1
    rw [hxk, hsk]
    nlinarith""","""  · -- `x < 3/4`: the Erdős–Szekeres bound
    calc Real.logb 2 (ramsey k (k - t)) + t + s
        ≤ k * ((2 - x) * h2 (1 / (2 - x))) + k * x + k * ((s : ℝ) / k) := by
          rw [← hxk, ← hsk]; linarith
      _ = k * f1 x ((s : ℝ) / k) := by unfold f1; ring
      _ ≤ k * f1 x ((s : ℝ) / k) + 2 := by linarith""")
s=s.replace("""      have hlog := Real.logb_le_logb_of_le (b := 2) (by norm_num) hR h
      rw [Real.logb_mul (exp_pos _).ne' hC.ne', Real.logb_exp] at hlog""","""      have hlog := Real.logb_le_logb_of_le (b := 2) (by norm_num) hR h
      rw [Real.logb_mul (exp_pos _).ne' hC.ne'] at hlog
      have hle' : Real.logb 2 (exp (-γ * k / 40 + 1)) = (-γ * k / 40 + 1) / Real.log 2 := by
        rw [Real.logb, Real.log_exp]
      rw [hle'] at hlog""")
s=s.replace("""      rw [e2] at hlog
      rw [hxk, hsk]
      have hetaA : 0 ≤ etaA := by unfold etaA; norm_num
… (35 more lines)
```

**Output**

```
error: ExponentialRamsey/Diag/Sec12.lean:98:71: unsolved goals
k t : ℕ
htk : t < k
hk : 0 < ↑k
hR : 0 < ↑(ramsey k (k - t))
h1 : ↑(ramsey k (k - t)) ≤ ↑((k + (k - t)).choose (k - t))
h2' : logb 2 ↑((k + (k - t)).choose (k - t)) ≤ ↑(k + (k - t)) * h2 (↑(k - t) / ↑(k + (k - t)))
hle : logb 2 ↑(ramsey k (k - t)) ≤ logb 2 ↑((k + (k - t)).choose (k - t))
hc : ↑(k + (k - t)) = 2 * ↑k - ↑t
hc' : ↑(k - t) = ↑k - ↑t
hpos : 0 < 2 * ↑k - ↑t
⊢ ↑k * (↑k * 2 - ↑t)⁻¹ - ↑t * (↑k * 2 - ↑t)⁻¹ = 1 - ↑k * (↑k * 2 - ↑t)⁻¹
--
error: ExponentialRamsey/Diag/Sec12.lean:161:67: unsolved goals
h10 : Theorem_10_1
hl2 : 0 < log 2
hle : 0 < logb 2 (rexp 1)
γ₀ : ℝ := 40 * etaA / logb 2 (rexp 1)
hγ₀ : 0 < γ₀
k : ℕ
hk1 : 1 ≤ k
t s : ℕ
--
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Diag/Sec12.lean'; s=open(p).read()
s=s.replace("""  have e1 : ((k : ℝ) - t) / (2 * k - t) = 1 - 1 / (2 - (t : ℝ) / k) := by
    field_simp; ring
  rw [e1, h2_symm]
  have e2 : (2 : ℝ) - t / k = (2 * k - t) / k := by field_simp
  rw [e2]
  field_simp""","""  have e2 : (2 : ℝ) - t / k = (2 * k - t) / k := by field_simp
  have e0 : 1 / (2 - (t : ℝ) / k) = k / (2 * k - t) := by rw [e2, one_div_div]
  have e1 : ((k : ℝ) - t) / (2 * k - t) = 1 - 1 / (2 - (t : ℝ) / k) := by
    rw [e0, one_sub_div hpos.ne']; congr 1; ring
  rw [e1, h2_symm, e2]
  field_simp""")
s=s.replace("""        have e1 : ((k : ℝ) - t) / (2 * k - t) = 1 - 1 / (2 - x) := by
          simp only [x]; field_simp; ring
        rw [e1, h2_symm]
        simp only [x]; field_simp""","""        have hpos : (0 : ℝ) < 2 * k - t := by
          have : (t : ℝ) < k := by exact_mod_cast htk
          linarith
        have e2 : (2 : ℝ) - x = (2 * k - t) / k := by simp only [x]; field_simp
        have e0 : 1 / (2 - x) = k / (2 * k - t) := by rw [e2, one_div_div]
        have e1 : ((k : ℝ) - t) / (2 * k - t) = 1 - 1 / (2 - x) := by
          rw [e0, one_sub_div hpos.ne']; congr 1; ring
        rw [e1, h2_symm, e2]
        field_simp""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Diag.Sec12 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A30 "error\|Build" | grep -v "^  \|^h10k\|^h11\|^h12" | head -60
```

**Output**

```
Build completed successfully (18456 jobs).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Section 12: entropy bound, Corollary 12.2, Theorem 1.1 from Thm 10.1 + Lemma 12.3

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; python3 - <<'EOF'
from math import log
L2=log(2)
def lg(x): return log(x)/L2
def h(p): return -p*lg(p)-(1-p)*lg(1-p) if 0<p<1 else 0
c=lg(2.718281828459045)/40
eta=1e-5
def g(x,y): return lg(5/2)+x*lg(5/3)+(y*lg(2*(x+y)/(5*y)) if y>0 else 0)
def f1(x,y): return x+y+(2-x)*h(1/(2-x))
def f2(x,y): return f1(x,y)-c*(1-x)/(2-x)+eta
def xl(y): return 3*y/5+0.5454
import numpy as np
ys=np.linspace(0,0.75,75001)
print("max g on line", max(g(xl(y),y) for y in ys))
print("max f1 on line y<=.341", max(f1(xl(y),y) for y in ys if y<=0.341))
print("max f2 on line y>=.341", max(f2(xl(y),y) for y in ys if y>=0.341))
print("target", 2-1/2048)
# tangent bound for g on line with Q0=8/7
Q0=8/7
def Lg(y): return lg(5/2)+xl(y)*lg(5/3)+y*lg(Q0)+((16*y+5.454)/(25*Q0)-y)/L2
print("Lg(0),Lg(.75)",Lg(0),Lg(0.75))
EOF
```

**Output**

```
max g on line 1.9992819408551064
max f1 on line y<=.341 1.9934101186092028
max f2 on line y>=.341 1.9992812430625164
target 1.99951171875
Lg(0),Lg(.75) 1.9992651863009054 1.9992941486391373
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
from math import log
L2=log(2)
def lg(x): return log(x)/L2
c=1/(40*L2)
eta=1e-5
target=2-1/2048
def ah_bound(a,a0):
    u0=a0/(a0-1)
    return (log(a0)+a/a0-1+(a-1)*log(u0)+a/u0-(a-1))/L2
def P_bound(x,a0):  # 8x/3-0.909 + a h(1/a)
    return 8*x/3-0.909+ah_bound(2-x,a0)
# f1 on line, x in [0.5454,0.75], a0=5/4
for x in [0.5454,0.75]:
    print("f1 bound",x,P_bound(x,5/4))
# f2 pieces
def chord(x,x1,x2):
    def C(x): return -c*(1-x)/(2-x)
    return C(x1)+(C(x2)-C(x1))*(x-x1)/(x2-x1)
import itertools
xmax=3*0.75/5+0.5454
print("xmax",xmax)
def check(pieces):
    worst=-1
    for (x1,x2,a0) in pieces:
        for x in [x1,x2]:
            b=P_bound(x,a0)+chord(x,x1,x2)+eta
            worst=max(worst,b)
            print(x1,x2,a0,x,b, b<target)
    return worst
pieces=[(0.75,0.80,1.2),(0.80,0.84,13/11),(0.84,0.90,1.15),(0.90,xmax,1.1)]
print("worst",check(pieces))
EOF
```

**Output**

```
f1 bound 0.5454 1.9228766068231573
f1 bound 0.75 1.9934101186092028
xmax 0.9954000000000001
0.75 0.8 1.2 0.75 1.9930715558096384 True
0.75 0.8 1.2 0.8 1.9983590099743211 True
0.8 0.84 1.1818181818181819 0.8 1.999428147128309 True
0.8 0.84 1.1818181818181819 0.84 1.9991136439205457 True
0.84 0.9 1.15 0.84 1.9978449635375637 True
0.84 0.9 1.15 0.9 1.9832249543375797 True
0.9 0.9954000000000001 1.1 0.9 1.971177833248008 True
0.9 0.9954000000000001 1.1 0.9954000000000001 1.898661758957062 True
worst 1.999428147128309
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
from math import log
L2=log(2)
c=1/(40*L2); eta=1e-5; target=2-1/2048
def ah_bound(a,a0):
    u0=a0/(a0-1)
    return (log(a0)+a/a0-1+(a-1)*log(u0)+a/u0-(a-1))/L2
def P_bound(x,a0): return 8*x/3-0.909+ah_bound(2-x,a0)
def C(x): return -c*(1-x)/(2-x)
def chord(x,x1,x2): return C(x1)+(C(x2)-C(x1))*(x-x1)/(x2-x1)
xmax=0.9954
a0s={'5/4':5/4,'6/5':6/5,'13/11':13/11,'8/7':8/7,'11/10':11/10}
pieces=[(0.75,0.79,'6/5'),(0.79,0.85,'13/11'),(0.85,0.92,'8/7'),(0.92,xmax,'11/10')]
worst=0
for x1,x2,a in pieces:
    for x in [x1,x2]:
        b=P_bound(x,a0s[a])+chord(x,x1,x2)+eta
        worst=max(worst,b); print(x1,x2,a,x,round(b,6))
print("worst",worst,"margin",target-worst)
EOF
```

**Output**

```
0.75 0.79 6/5 0.75 1.993072
0.75 0.79 6/5 0.79 1.997294
0.79 0.85 13/11 0.79 1.999517
0.79 0.85 13/11 0.85 1.999046
0.85 0.92 8/7 0.85 1.995617
0.85 0.92 8/7 0.92 1.974317
0.92 0.9954 11/10 0.92 1.95593
0.92 0.9954 11/10 0.9954 1.898662
worst 1.9995174797365647 margin -5.7609865646846e-06
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
from math import log
L2=log(2)
c=1/(40*L2); eta=1e-5; target=2-1/2048
def ah_bound(a,a0):
    u0=a0/(a0-1)
    return (log(a0)+a/a0-1+(a-1)*log(u0)+a/u0-(a-1))/L2
def P_bound(x,a0): return 8*x/3-0.909+ah_bound(2-x,a0)
def C(x): return -c*(1-x)/(2-x)
def chord(x,x1,x2): return C(x1)+(C(x2)-C(x1))*(x-x1)/(x2-x1)
xmax=0.9954
a0s={'5/4':5/4,'6/5':6/5,'13/11':13/11,'8/7':8/7,'11/10':11/10}
for pieces in [
 [(0.75,0.80,'6/5'),(0.80,0.835,'13/11'),(0.835,0.88,'8/7'),(0.88,xmax,'11/10')],
 [(0.75,0.805,'6/5'),(0.805,0.835,'13/11'),(0.835,0.9,'8/7'),(0.9,xmax,'11/10')],
]:
  worst=0
  for x1,x2,a in pieces:
    for x in [x1,x2]:
        b=P_bound(x,a0s[a])+chord(x,x1,x2)+eta
        worst=max(worst,b)
  print(pieces, "worst",worst,"margin",target-worst)
EOF
```

**Output**

```
[(0.75, 0.8, '6/5'), (0.8, 0.835, '13/11'), (0.835, 0.88, '8/7'), (0.88, 0.9954, '11/10')] worst 2.0002134896359576 margin -0.0007017708859575755
[(0.75, 0.805, '6/5'), (0.805, 0.835, '13/11'), (0.835, 0.9, '8/7'), (0.9, 0.9954, '11/10')] worst 2.0002134896359576 margin -0.0007017708859575755
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
from math import log
from fractions import Fraction as F
L2=log(2)
c=1/(40*L2); eta=1e-5; target=2-1/2048
def ah_bound(a,a0):
    u0=a0/(a0-1)
    return (log(a0)+a/a0-1+(a-1)*log(u0)+a/u0-(a-1))/L2
def P_bound(x,a0): return 8*x/3-0.909+ah_bound(2-x,a0)
def C(x): return -c*(1-x)/(2-x)
def chord(x,x1,x2): return C(x1)+(C(x2)-C(x1))*(x-x1)/(x2-x1)
cands=[F(5,4),F(6,5),F(7,6),F(13,11),F(8,7),F(9,8),F(10,9),F(11,10),F(12,11),F(14,13),F(16,15)]
def best(x1,x2):
    r=None
    for a in cands:
        w=max(P_bound(x,float(a))+chord(x,x1,x2)+eta for x in [x1,x2])
        if r is None or w<r[0]: r=(w,a)
    return r
pts=[0.75,0.78,0.80,0.82,0.84,0.87,0.90,0.94,0.9954]
tot=0
for x1,x2 in zip(pts,pts[1:]):
    w,a=best(x1,x2); tot=max(tot,w); print(x1,x2,a,round(w,7))
print("margin",target-tot)
EOF
```

**Output**

```
0.75 0.78 6/5 1.9962322
0.78 0.8 6/5 1.998359
0.8 0.82 13/11 1.9994281
0.82 0.84 13/11 1.9992621
0.84 0.87 7/6 1.9976044
0.87 0.9 9/8 1.9888759
0.9 0.94 11/10 1.9711778
0.94 0.9954 16/15 1.9287445
margin 8.357162169092547e-05
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
from math import log
from fractions import Fraction as F
L2=log(2)
c=1/(40*L2); eta=1e-5; target=2-1/2048
def ah_bound(a,a0):
    u0=a0/(a0-1)
    return (log(a0)+a/a0-1+(a-1)*log(u0)+a/u0-(a-1))/L2
def P_bound(x,a0): return 8*x/3-0.909+ah_bound(2-x,a0)
def C(x): return -c*(1-x)/(2-x)
def chord(x,x1,x2): return C(x1)+(C(x2)-C(x1))*(x-x1)/(x2-x1)
def w(x1,x2,a): return max(P_bound(x,float(a))+chord(x,x1,x2)+eta for x in [x1,x2])
conf=[(0.75,0.79,F(6,5)),(0.79,0.81,F(6,5)),(0.81,0.83,F(13,11)),(0.83,0.86,F(7,6)),(0.86,0.9,F(9,8)),(0.9,0.9954,F(11,10))]
m=0
for x1,x2,a in conf:
    v=w(x1,x2,a); m=max(m,v); print(x1,x2,a,round(v,7))
print("margin", target-m)
# also g line: Q0=8/7 margin
EOF
```

**Output**

```
0.75 0.79 6/5 1.9972936
0.79 0.81 6/5 1.9994286
0.81 0.83 13/11 1.999343
0.83 0.86 7/6 1.9987455
0.86 0.9 9/8 1.9936285
0.9 0.9954 11/10 1.9711778
margin 8.309445500365165e-05
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean/.lake/packages/mathlib && grep -rn "theorem abs_log_sub_add_sum_range_le\|theorem log_two_gt_d9\|theorem log_two_lt_d9" Mathlib | head; sed -n "$(grep -n 'theorem abs_log_sub_add_sum_range_le' Mathlib/Analysis/SpecialFunctions/Log/Deriv.lean | cut -d: -f1),+4p" Mathlib/Analysis/SpecialFunctions/Log/Deriv.lean
```

**Output**

```
Mathlib/Analysis/SpecialFunctions/Log/Deriv.lean:218:theorem abs_log_sub_add_sum_range_le {x : ℝ} (h : |x| < 1) (n : ℕ) :
Mathlib/Analysis/Complex/ExponentialBounds.lean:85:theorem log_two_gt_d9 : 0.6931471803 < log 2 :=
Mathlib/Analysis/Complex/ExponentialBounds.lean:88:theorem log_two_lt_d9 : log 2 < 0.6931471808 :=
theorem abs_log_sub_add_sum_range_le {x : ℝ} (h : |x| < 1) (n : ℕ) :
    |(∑ i ∈ range n, x ^ (i + 1) / (i + 1)) + log (1 - x)| ≤ |x| ^ (n + 1) / (1 - |x|) := by
  /- For the proof, we show that the derivative of the function to be estimated is small,
    and then apply the mean value inequality. -/
  let F : ℝ → ℝ := fun x => (∑ i ∈ range n, x ^ (i + 1) / (i + 1)) + log (1 - x)
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Prelim/LogBounds.lean</summary>

```lean
/-
# Certified bounds for the logarithms of small primes

Used in the numerical verification of Lemma 12.3 (Appendix A). All bounds come from the series
`log(1 - x) = -∑ x^{i+1}/(i+1)` with Mathlib's error estimate, and Mathlib's bounds on `log 2`.
-/
import Mathlib

namespace ExponentialRamsey

open Real Finset

theorem log_one_sub_bound {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x < 1) (n : ℕ) :
    |(∑ i ∈ range n, x ^ (i + 1) / (i + 1)) + Real.log (1 - x)| ≤ x ^ (n + 1) / (1 - x) := by
  have h := Real.abs_log_sub_add_sum_range_le (show |x| < 1 by rw [abs_of_nonneg hx0]; exact hx1) n
  rwa [abs_of_nonneg hx0] at h

theorem log2_lb : 0.6931471803 < Real.log 2 := Real.log_two_gt_d9
theorem log2_ub : Real.log 2 < 0.6931471808 := Real.log_two_lt_d9

/-- `log 3 = 2 log 2 + log(1 - 1/4)`. -/
theorem log3_bounds : 1.098612288 < Real.log 3 ∧ Real.log 3 < 1.09861229 := by
  have h3 : Real.log 3 = 2 * Real.log 2 + Real.log (1 - 1 / 4) := by
    rw [show (3 : ℝ) = 2 ^ 2 * (1 - 1 / 4) by norm_num, Real.log_mul (by norm_num) (by norm_num),
      Real.log_pow]; norm_num
  have h := log_one_sub_bound (x := 1 / 4) (by norm_num) (by norm_num) 14
  norm_num [Finset.sum_range_succ] at h
  rw [abs_le] at h
  have := log2_lb; have := log2_ub
  constructor <;> linarith [h.1, h.2]

/-- `log 5 = 2 log 2 - log(1 - 1/5)`. -/
theorem log5_bounds : 1.609437911 < Real.log 5 ∧ Real.log 5 < 1.609437914 := by
  have h5 : Real.log 5 = 2 * Real.log 2 - Real.log (1 - 1 / 5) := by
    rw [show (1 : ℝ) - 1 / 5 = 2 ^ 2 / 5 by norm_num, Real.log_div (by norm_num) (by norm_num),
      Real.log_pow]; norm_num
  have h := log_one_sub_bound (x := 1 / 5) (by norm_num) (by norm_num) 14
  norm_num [Finset.sum_range_succ] at h
  rw [abs_le] at h
  have := log2_lb; have := log2_ub
  constructor <;> linarith [h.1, h.2]

/-- `log 7 = 3 log 2 + log(1 - 1/8)`. -/
theorem log7_bounds : 1.945910108 < Real.log 7 ∧ Real.log 7 < 1.94591011 := by
  have h7 : Real.log 7 = 3 * Real.log 2 + Real.log (1 - 1 / 8) := by
    rw [show (7 : ℝ) = 2 ^ 3 * (1 - 1 / 8) by norm_num, Real.log_mul (by norm_num) (by norm_num),
      Real.log_pow]; norm_num
  have h := log_one_sub_bound (x := 1 / 8) (by norm_num) (by norm_num) 12
  norm_num [Finset.sum_range_succ] at h
  rw [abs_le] at h
  have := log2_lb; have := log2_ub
  constructor <;> linarith [h.1, h.2]

/-- `log 11 = 2 log 2 + log 3 + log(1 - 1/12)`. -/
theorem log11_bounds : 2.397895271 < Real.log 11 ∧ Real.log 11 < 2.397895274 := by
  have h11 : Real.log 11 = 2 * Real.log 2 + Real.log 3 + Real.log (1 - 1 / 12) := by
    rw [show (11 : ℝ) = 2 ^ 2 * 3 * (1 - 1 / 12) by norm_num,
      Real.log_mul (by norm_num) (by norm_num), Real.log_mul (by norm_num) (by norm_num),
      Real.log_pow]; norm_num
  have h := log_one_sub_bound (x := 1 / 12) (by norm_num) (by norm_num) 10
… (17 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && MAXLINES=200 tools/check.sh ExponentialRamsey.Prelim.LogBounds 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A20 "error\|Build" | head -60
```

**Output**

```
error: ExponentialRamsey/Prelim/LogBounds.lean:30:18: linarith failed to find a contradiction
case left
h3 : log 3 = 2 * log 2 + log (1 - 1 / 4)
h :
  -(1 / 805306368) ≤ 6957116311331 / 24183350231040 + log (3 / 4) ∧
    6957116311331 / 24183350231040 + log (3 / 4) ≤ 1 / 805306368
this✝ : 0.6931471803 < log 2
this : log 2 < 0.6931471808
a✝ : log 3 ≤ 1.098612288
⊢ False
failed
error: ExponentialRamsey/Prelim/LogBounds.lean:30:18: linarith failed to find a contradiction
case right
h3 : log 3 = 2 * log 2 + log (1 - 1 / 4)
h :
  -(1 / 805306368) ≤ 6957116311331 / 24183350231040 + log (3 / 4) ∧
    6957116311331 / 24183350231040 + log (3 / 4) ≤ 1 / 805306368
this✝ : 0.6931471803 < log 2
this : log 2 < 0.6931471808
a✝ : 1.09861229 ≤ log 3
⊢ False
failed
error: ExponentialRamsey/Prelim/LogBounds.lean:52:18: linarith failed to find a contradiction
case right
h7 : log 7 = 3 * log 2 + log (1 - 1 / 8)
h :
  -(1 / 481036337152) ≤ 127182234965603 / 952451947560960 + log (7 / 8) ∧
    127182234965603 / 952451947560960 + log (7 / 8) ≤ 1 / 481036337152
this✝ : 0.6931471803 < log 2
this : log 2 < 0.6931471808
a✝ : 1.94591011 ≤ log 7
⊢ False
failed
error: ExponentialRamsey/Prelim/LogBounds.lean:64:18: linarith failed to find a contradiction
case right
h11 : log 11 = 2 * log 2 + log 3 + log (1 - 1 / 12)
h :
  -(1 / 681091006464) ≤ 226275635069 / 2600529297408 + log (11 / 12) ∧
    226275635069 / 2600529297408 + log (11 / 12) ≤ 1 / 681091006464
this✝¹ : 0.6931471803 < log 2
… (20 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Prelim/LogBounds.lean'; s=open(p).read()
rep={"1.098612288 < Real.log 3 ∧ Real.log 3 < 1.09861229":"1.09861228 < Real.log 3 ∧ Real.log 3 < 1.0986123",
"1.609437911 < Real.log 5 ∧ Real.log 5 < 1.609437914":"1.6094379 < Real.log 5 ∧ Real.log 5 < 1.60943792",
"1.945910108 < Real.log 7 ∧ Real.log 7 < 1.94591011":"1.9459101 < Real.log 7 ∧ Real.log 7 < 1.94591012",
"2.397895271 < Real.log 11 ∧ Real.log 11 < 2.397895274":"2.39789526 < Real.log 11 ∧ Real.log 11 < 2.39789528",
"2.564949356 < Real.log 13 ∧ Real.log 13 < 2.564949359":"2.56494935 < Real.log 13 ∧ Real.log 13 < 2.56494937"}
for a,b in rep.items(): s=s.replace(a,b)
s=s.replace("  norm_num [Finset.sum_range_succ] at h\n","  norm_num [Finset.sum_range_succ] at h\n  norm_num at *\n")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=200 tools/check.sh ExponentialRamsey.Prelim.LogBounds 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A20 "error\|Build" | head -40
```

**Output**

```
error: ExponentialRamsey/Prelim/LogBounds.lean:55:18: linarith failed to find a contradiction
case right
h :
  -(1 / 481036337152) ≤ 127182234965603 / 952451947560960 + log (7 / 8) ∧
    127182234965603 / 952451947560960 + log (7 / 8) ≤ 1 / 481036337152
h7 : log 7 = 3 * log 2 + log (7 / 8)
this✝ : 0.6931471803 < log 2
this : log 2 < 0.6931471808
a✝ : 48647753 / 25000000 ≤ log 7
⊢ False
failed
error: ExponentialRamsey/Prelim/LogBounds.lean:68:18: linarith failed to find a contradiction
case right
h :
  -(1 / 681091006464) ≤ 226275635069 / 2600529297408 + log (11 / 12) ∧
    226275635069 / 2600529297408 + log (11 / 12) ≤ 1 / 681091006464
h11 : log 11 = 2 * log 2 + log 3 + log (11 / 12)
this✝¹ : 0.6931471803 < log 2
this✝ : log 2 < 0.6931471808
this : 1.09861228 < log 3 ∧ log 3 < 1.0986123
a✝ : 29973691 / 12500000 ≤ log 11
⊢ False
failed
error: ExponentialRamsey/Prelim/LogBounds.lean:80:18: linarith failed to find a contradiction
case left
h :
  -(1 / 1654301902188) ≤ 27807108747709 / 347403399459480 + log (12 / 13) ∧
    27807108747709 / 347403399459480 + log (12 / 13) ≤ 1 / 1654301902188
h13 : log 13 = 2 * log 2 + log 3 - log (12 / 13)
this✝¹ : 0.6931471803 < log 2
this✝ : log 2 < 0.6931471808
this : 1.09861228 < log 3 ∧ log 3 < 1.0986123
a✝ : log 13 ≤ 51298987 / 20000000
⊢ False
failed
Some required targets logged failures:
- ExponentialRamsey.Prelim.LogBounds
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 -c "
from math import log
for p in [2,3,5,7,11,13]: print(p, '%.12f'%log(p))
"
```

**Output**

```
2 0.693147180560
3 1.098612288668
5 1.609437912434
7 1.945910149055
11 2.397895272798
13 2.564949357462
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Prelim/LogBounds.lean'; s=open(p).read()
rep={"1.9459101 < Real.log 7 ∧ Real.log 7 < 1.94591012":"1.94591013 < Real.log 7 ∧ Real.log 7 < 1.94591017",
"2.39789526 < Real.log 11 ∧ Real.log 11 < 2.39789528":"2.39789525 < Real.log 11 ∧ Real.log 11 < 2.3978953",
"2.56494935 < Real.log 13 ∧ Real.log 13 < 2.56494937":"2.56494933 < Real.log 13 ∧ Real.log 13 < 2.56494938"}
for a,b in rep.items(): s=s.replace(a,b)
open(p,'w').write(s)
EOF
cd .. && MAXLINES=200 tools/check.sh ExponentialRamsey.Prelim.LogBounds 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A20 "error\|Build" | head -40
```

**Output**

```
Build completed successfully (18404 jobs).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Certified log bounds for small primes

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; grep -rn "theorem hasDerivAt_mul_log\|theorem continuous_mul_log\|theorem monotoneOn_of_deriv_nonneg" lean/.lake/packages/mathlib/Mathlib | head
```

**Output**

```
lean/.lake/packages/mathlib/Mathlib/Analysis/Calculus/Deriv/MeanValue.lean:411:theorem monotoneOn_of_deriv_nonneg {D : Set ℝ} (hD : Convex ℝ D) {f : ℝ → ℝ}
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean/.lake/packages/mathlib && grep -rn "mul_log" Mathlib/Analysis/SpecialFunctions/Log/NegMulLog.lean | grep "theorem\|lemma" | head -20; sed -n 411,416p Mathlib/Analysis/Calculus/Deriv/MeanValue.lean
```

**Output**

```
17:- `x ↦ x * log x`, called `mul_log` in theorem statements
33:lemma self_sub_one_lt_mul_log {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≠ 1) : x - 1 < x * x.log := by
39:lemma self_sub_one_le_mul_log {x : ℝ} (h0 : 0 ≤ x) : x - 1 ≤ x * x.log := by
45:lemma continuous_mul_log : Continuous fun x ↦ x * log x := by
62:lemma Continuous.mul_log {α : Type*} [TopologicalSpace α] {f : α → ℝ} (hf : Continuous f) :
65:lemma differentiableOn_mul_log : DifferentiableOn ℝ (fun x ↦ x * log x) {0}ᶜ :=
68:lemma deriv_mul_log {x : ℝ} (hx : x ≠ 0) : deriv (fun x ↦ x * log x) x = log x + 1 := by
71:lemma hasDerivAt_mul_log {x : ℝ} (hx : x ≠ 0) : HasDerivAt (fun x ↦ x * log x) (log x + 1) x := by
77:lemma rightDeriv_mul_log {x : ℝ} (hx : x ≠ 0) :
82:lemma leftDeriv_mul_log {x : ℝ} (hx : x ≠ 0) :
87:private lemma tendsto_deriv_mul_log_nhdsWithin_zero :
97:lemma tendsto_deriv_mul_log_atTop :
104:lemma tendsto_rightDeriv_mul_log_atTop :
119:lemma deriv_mul_log_zero : deriv (fun x ↦ x * log x) 0 = 0 :=
122:lemma not_continuousAt_deriv_mul_log_zero :
126:lemma deriv2_mul_log (x : ℝ) : deriv^[2] (fun x ↦ x * log x) x = x⁻¹ := by
137:lemma strictConvexOn_mul_log : StrictConvexOn ℝ (Set.Ici (0 : ℝ)) (fun x ↦ x * log x) := by
144:lemma convexOn_mul_log : ConvexOn ℝ (Set.Ici (0 : ℝ)) (fun x ↦ x * log x) :=
147:lemma mul_log_nonneg {x : ℝ} (hx : 1 ≤ x) : 0 ≤ x * log x :=
150:lemma mul_log_pos {x : ℝ} (hx : 1 < x) : 0 < x * log x :=
theorem monotoneOn_of_deriv_nonneg {D : Set ℝ} (hD : Convex ℝ D) {f : ℝ → ℝ}
    (hf : ContinuousOn f D) (hf' : DifferentiableOn ℝ f (interior D))
    (hf'_nonneg : ∀ x ∈ interior D, 0 ≤ deriv f x) : MonotoneOn f D := fun x hx y hy hxy => by
  simpa only [zero_mul, sub_nonneg] using
    hD.mul_sub_le_image_sub_of_le_deriv hf hf' hf'_nonneg x hx y hy hxy
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Diag/AppendixA.lean</summary>

```lean
/-
# Appendix A: the proof of Lemma 12.3

We follow the paper: on the line `x(y) = 3y/5 + 0.5454` we bound `g` (Claim A.2), `f₁`
(Claim A.3) and `f₂` (Claim A.4), and then use the monotonicity of `f` and `g` in `x`
(Observation A.1).

To verify the claims we replace the paper's "can be checked by computer" by explicit linear upper
bounds: `log z ≤ log z₀ + z/z₀ - 1` (tangent lines of the concave function `log`) and chords of the
convex function `1/a`. Each claim then reduces to finitely many inequalities between explicit
numbers and `log 2, log 3, log 5, log 7, log 11, log 13`, which are checked using
`Prelim/LogBounds.lean`.
-/
import ExponentialRamsey.Diag.Sec12
import ExponentialRamsey.Prelim.LogBounds

namespace ExponentialRamsey

open Real Set

/-! ### Elementary bounds -/

theorem log_le_tangent {z z₀ : ℝ} (hz : 0 < z) (hz₀ : 0 < z₀) :
    Real.log z ≤ Real.log z₀ + z / z₀ - 1 := by
  have := Real.log_le_sub_one_of_pos (show 0 < z / z₀ by positivity)
  rw [Real.log_div hz.ne' hz₀.ne'] at this
  linarith

/-- The chord of the convex function `1/t` on `[b, b']`. -/
theorem inv_le_chord {b b' t : ℝ} (hb : 0 < b) (hbt : b ≤ t) (htb' : t ≤ b') :
    1 / t ≤ 1 / b + 1 / b' - t / (b * b') := by
  have ht : 0 < t := hb.trans_le hbt
  have hb' : 0 < b' := ht.trans_le htb'
  rw [div_le_iff₀ ht]
  have e : (1 / b + 1 / b' - t / (b * b')) * t = 1 + (t - b) * (b' - t) / (b * b') := by
    field_simp; ring
  rw [e]
  have : 0 ≤ (t - b) * (b' - t) / (b * b') := by
    apply div_nonneg _ (by positivity); nlinarith
  linarith

/-- An affine function bounded at the endpoints of an interval is bounded on the interval. -/
theorem affine_le {α β x₁ x₂ x T : ℝ} (h₁ : α + β * x₁ ≤ T) (h₂ : α + β * x₂ ≤ T)
    (hx₁ : x₁ ≤ x) (hx₂ : x ≤ x₂) : α + β * x ≤ T := by
  rcases le_total 0 β with hβ | hβ
  · have := mul_le_mul_of_nonneg_left hx₂ hβ; linarith
  · have := mul_le_mul_of_nonpos_left hx₁ hβ; linarith

/-- `φ(a) = a log a - (a - 1) log (a - 1)`. -/
noncomputable def phiA (a : ℝ) : ℝ := a * Real.log a - (a - 1) * Real.log (a - 1)

/-- `a h(1/a) = φ(a) / log 2` for `a ≥ 1`. -/
theorem mul_h2_inv {a : ℝ} (ha : 1 ≤ a) : a * h2 (1 / a) = phiA a / Real.log 2 := by
  have ha0 : 0 < a := by linarith
  unfold h2 phiA Real.logb
  rcases eq_or_lt_of_le ha with rfl | ha1
  · simp
  have h1 : (1 : ℝ) - 1 / a = (a - 1) / a := by field_simp
  rw [h1, Real.log_div (by linarith) ha0.ne', one_div, Real.log_inv]
  field_simp
… (166 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && MAXLINES=300 tools/check.sh ExponentialRamsey.Diag.AppendixA 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A25 "error\|Build" | head -120
```

**Output**

```
error: ExponentialRamsey/Diag/AppendixA.lean:59:55: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  log ?x⁻¹
in the target expression
  a * (-(a⁻¹ * ((log 1 - log a) / log 2)) - (a - 1) / a * (log ((a - 1) / a) / log 2)) =
    (a * log a - (a - 1) * log (a - 1)) / log 2
case inr
a : ℝ
ha : 1 ≤ a
ha0 : 0 < a
ha1 : 1 < a
h1 : 1 - 1 / a = (a - 1) / a
⊢ a * (-(a⁻¹ * ((log 1 - log a) / log 2)) - (a - 1) / a * (log ((a - 1) / a) / log 2)) =
--
error: ExponentialRamsey/Diag/AppendixA.lean:88:18: No goals to be solved
error: ExponentialRamsey/Diag/AppendixA.lean:134:10: Application type mismatch: The argument
  HasDerivAt.comp a ?m.591 (HasDerivAt.sub_const 1 (hasDerivAt_id a))
has type
  HasDerivAt (?m.588 ∘ fun x ↦ id x - 1) (?m.590 * 1) a
but is expected to have type
  HasDerivAt
    (fun x ↦
      {
        cauchy :=
          (x.cauchy + -1) *
            (Bool.rec (motive := fun x_1 ↦ x_1.Reflects (x - 1 = 0) → ℝ) (fun hx ↦ expOrderIso.symm ⟨|x - 1|, ⋯⟩)
                (fun hx ↦ 0) (decide (x - 1 = 0)) ⋯).cauchy })
    ((log (a - 1) + 1) * 1) a
--
error: ExponentialRamsey/Diag/AppendixA.lean:136:8: Type mismatch: After simplification, term
  this
 has type
  @HasDerivAt ℝ DenselyNormedField.toNontriviallyNormedField ℝ
    DenselyNormedField.toNontriviallyNormedField.toDivisionRing.toAddCommGroup (NormedAlgebra.toNormedSpace ℝ).toModule
    PseudoMetricSpace.toUniformSpace.toTopologicalSpace ⋯ ((fun x ↦ c) / id) (-c / a ^ 2) a
but is expected to have type
  @HasDerivAt ℝ DenselyNormedField.toNontriviallyNormedField ℝ normedAddCommGroup.toAddCommGroup
    RCLike.toInnerProductSpaceReal.toModule PseudoMetricSpace.toUniformSpace.toTopologicalSpace ⋯
    (fun a ↦ { cauchy := c.cauchy * a.cauchy⁻¹ }) (-c / a ^ 2) a
error: ExponentialRamsey/Diag/AppendixA.lean:148:40: linarith failed to find a contradiction
c : ℝ
… (16 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Diag/AppendixA.lean'; s=open(p).read()
s=s.replace("""  have h1 : (1 : ℝ) - 1 / a = (a - 1) / a := by field_simp
  rw [h1, Real.log_div (by linarith) ha0.ne', one_div, Real.log_inv]
  field_simp
  ring""","""  have h1 : (1 : ℝ) - 1 / a = (a - 1) / a := by field_simp
  have e1 : Real.log (1 / a) = -Real.log a := by rw [one_div, Real.log_inv]
  have e2 : Real.log ((a - 1) / a) = Real.log (a - 1) - Real.log a :=
    Real.log_div (by linarith) ha0.ne'
  rw [h1, e1, e2]
  field_simp
  ring""")
s=s.replace("""    have e : 1 / a₀ + (a₀ - 1) / a₀ = 1 := by field_simp; ring""","""    have e : 1 / a₀ + (a₀ - 1) / a₀ = 1 := by field_simp""")
i=s.index("theorem psiA_monotoneOn")
j=s.index("/-- `log₂ e / 40 = 1 / (40 log 2)`. -/")
s=s[:i]+"""theorem psiA_hasDerivAt (c : ℝ) {a : ℝ} (ha0 : a ≠ 0) (ha1 : a - 1 ≠ 0) :
    HasDerivAt (psiA c) (-1 + ((Real.log a + 1) - (Real.log (a - 1) + 1)) / Real.log 2 +
      (-c / a ^ 2)) a := by
  have h1 : HasDerivAt (fun x => x * Real.log x) (Real.log a + 1) a := hasDerivAt_mul_log ha0
  have hs : HasDerivAt (fun x : ℝ => x - 1) 1 a := (hasDerivAt_id a).sub_const 1
  have hl : HasDerivAt (fun x : ℝ => Real.log (x - 1)) (1 / (a - 1)) a := by
    have := hs.log ha1; simpa using this
  have h2 : HasDerivAt (fun x => (x - 1) * Real.log (x - 1)) (Real.log (a - 1) + 1) a := by
    have := hs.mul hl
    convert this using 1; field_simp
  have h3 : HasDerivAt (fun x : ℝ => c / x) (-c / a ^ 2) a := by
    have := (hasDerivAt_inv ha0).const_mul c
    convert this using 1
    · ext x; rw [div_eq_mul_inv]
    · field_simp
  have := ((hasDerivAt_neg a).add ((h1.sub h2).div_const (Real.log 2))).add h3
  exact this

theorem psiA_monotoneOn {c : ℝ} (hc0 : 0 ≤ c) (hc : c ≤ 1 / 2) :
    MonotoneOn (psiA c) (Icc 1 (3 / 2)) := by
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  apply monotoneOn_of_deriv_nonneg (convex_Icc 1 (3 / 2))
  · -- continuity
    have hφ : Continuous phiA := by
      unfold phiA
… (41 more lines)
```

**Output**

```
error: ExponentialRamsey/Diag/AppendixA.lean:79:43: unsolved goals
a₀ : ℝ
ha₀ : 1 < a₀
hu0 : 0 < a₀ / (a₀ - 1)
ha : 1 ≤ 1
ha0 : 0 < 1
h1 : log 1 ≤ log a₀ + 1 / a₀ - 1
this : 1 / (a₀ / (a₀ - 1)) = (a₀ - 1) / a₀
⊢ 1 + (a₀ - 1) = a₀
error: ExponentialRamsey/Diag/AppendixA.lean:91:18: No goals to be solved
error: ExponentialRamsey/Diag/AppendixA.lean:151:40: linarith failed to find a contradiction
c : ℝ
hc0 : 0 ≤ c
hc : c ≤ 1 / 2
hl2 : 0 < log 2
a : ℝ
ha : a ∈ Ioo 1 (3 / 2)
ha0 : a ≠ 0
ha1 : a - 1 ≠ 0
ha' : 1 < a
ha'' : a < 3 / 2
hlog : log 3 ≤ log a - log (a - 1)
h3 : 1.09861228 < log 3 ∧ log 3 < 1.0986123
--
failed
Some required targets logged failures:
- ExponentialRamsey.Diag.AppendixA
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -n 85,93p ExponentialRamsey/Diag/AppendixA.lean && python3 - <<'EOF'
p='ExponentialRamsey/Diag/AppendixA.lean'; s=open(p).read()
s=s.replace("""    have e : 1 / a₀ + (a₀ - 1) / a₀ = 1 := by field_simp""","""    have e : 1 / a₀ + (a₀ - 1) / a₀ = 1 := by field_simp; ring""")
s=s.replace("""        (a - 1) * Real.log (a₀ / (a₀ - 1)) + a / (a₀ / (a₀ - 1)) - (a - 1) := by
      field_simp; ring
    linarith""","""        (a - 1) * Real.log (a₀ / (a₀ - 1)) + a / (a₀ / (a₀ - 1)) - (a - 1) := by
      field_simp
    linarith""")
s=s.replace("""    have hca : c / a ^ 2 ≤ c := by
      rw [div_le_iff₀ (by positivity)]; nlinarith
    have hc2""","""    have hca : c / a ^ 2 ≤ c := by
      have ha2 : 1 ≤ a ^ 2 := by nlinarith
      rw [div_le_iff₀ (by positivity)]; nlinarith [mul_le_mul_of_nonneg_left ha2 hc0]
    have hc2""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Diag.AppendixA 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A25 "error\|Build" | head -80
```

**Output**

```
have h2 := log_le_tangent (show 0 < a / (a - 1) by positivity) hu0
  have h3 : (a - 1) * Real.log (a / (a - 1)) ≤
      (a - 1) * Real.log (a₀ / (a₀ - 1)) + a / (a₀ / (a₀ - 1)) - (a - 1) := by
    have := mul_le_mul_of_nonneg_left h2 (show (0 : ℝ) ≤ a - 1 by linarith)
    have e : (a - 1) * (Real.log (a₀ / (a₀ - 1)) + a / (a - 1) / (a₀ / (a₀ - 1)) - 1) =
        (a - 1) * Real.log (a₀ / (a₀ - 1)) + a / (a₀ / (a₀ - 1)) - (a - 1) := by
      field_simp; ring
    linarith
  rw [hφ]; linarith
Build completed successfully (18460 jobs).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
from fractions import Fraction as F
log2lb=F('0.6931471803'); T=2-F(1,2048); eta=F(1,100000)
# upper bounds
L={'6/5':(F('0.18232159'),F('1.79175949')),'13/11':(F('0.16705413'),F('1.8718022')),
   '7/6':(F('0.15415071'),F('1.94591017')),'9/8':(F('0.11778306'),F('2.1972246')),
   '11/10':(F('0.09531022'),F('2.3978953')),'5/4':(F('0.22314356'),F('1.60943792'))}
A={'6/5':F(6,5),'13/11':F(13,11),'7/6':F(7,6),'9/8':F(9,8),'11/10':F(11,10),'5/4':F(5,4)}
def N(z,a0k,x1,x2,f2=True):
    a0=A[a0k]; La,Lu=L[a0k]; u0=a0/(a0-1); a=2-z
    base=(F(8,3)*z-F('0.909'))*log2lb_or + La + a/a0 - 1 + (1-z)*Lu + a/u0 - (1-z)
    return base
ok=True
def check(z,a0k,x1,x2,f2):
    a0=A[a0k]; La,Lu=L[a0k]; u0=a0/(a0-1); a=2-z
    coef=F(8,3)*z-F('0.909')+(eta if f2 else 0)-T   # coefficient of log2 (negative)
    rest=La + a/a0 - 1 + (1-z)*Lu + a/u0 - (1-z)
    if f2:
        b1,b2=2-x2,2-x1
        rest+= -F(1,40) + F(1,40)*(1/b1+1/b2-a/(b1*b2))
    val=coef*log2lb+rest
    return val
pieces=[(F('0.75'),F('0.79'),'6/5'),(F('0.79'),F('0.81'),'6/5'),(F('0.81'),F('0.83'),'13/11'),(F('0.83'),F('0.86'),'7/6'),(F('0.86'),F('0.9'),'9/8'),(F('0.9'),F('0.9954'),'11/10')]
for x1,x2,a in pieces:
    for z in [x1,x2]:
        v=check(z,a,x1,x2,True); print(float(x1),float(x2),a,float(z),float(v), v<=0)
for z in [F('0.5454'),F('0.75')]:
    v=check(z,'5/4',0,0,False); print('A3',float(z),float(v),v<=0)
# g
l52=F('0.9162907397'); l53=F('0.51082564'); l87=F('0.1335314124')
for y in [F(0),F(3,4)]:
    xl=F(3,5)*y+F('0.5454')
    v=l52+xl*l53+y*l87+F(7,20)*(xl+y)-y - T*log2lb
    print('A2',float(y),float(v),v<=0)
EOF
```

**Output**

```
0.75 0.79 6/5 0.75 -0.0044639421492661405 True
0.75 0.79 6/5 0.79 -0.0015374654924727523 True
0.79 0.81 6/5 0.79 -0.0015374654924727523 True
0.79 0.81 6/5 0.81 -5.755933992160281e-05 True
0.81 0.83 13/11 0.81 -0.00011690443992160281 True
0.81 0.83 13/11 0.83 -0.0002259808177447731 True
0.83 0.86 7/6 0.83 -0.0005310459177447731 True
0.83 0.86 7/6 0.86 -0.002894273399862632 True
0.86 0.9 9/8 0.86 -0.0040779031998626316 True
0.86 0.9 9/8 0.9 -0.017233739801993414 True
0.9 0.9954 11/10 0.9 -0.019639509801993412 True
0.9 0.9954 11/10 0.9954 -0.06990382490320375 True
A3 0.5454 -0.05311939926074914 True
A3 0.75 -0.00422929612106914 True
A2 0.0 -0.00017086607236914061 True
A2 0.75 -0.0001507687723691406 True
```

</details>

Every endpoint inequality holds in exact rational arithmetic, with slack at least 5·10⁻⁵. Writing the Lean claims and Lemma 12.3:

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/Diag/AppendixA2.lean</summary>

```lean
/-
# Appendix A (continued): Claims A.2–A.4 and Lemma 12.3

On the line `x = 3y/5 + 0.5454` (equivalently `y = 5x/3 - 0.909`):
* `claim_A2`: `g(x(y), y) ≤ 2 - 2^{-11}` for `0 ≤ y ≤ 3/4`;
* `claim_A3`: `f₁(x, y(x)) ≤ 2 - 2^{-11}` for `0.5454 ≤ x ≤ 3/4`;
* `claim_A4`: `f₂(x, y(x)) ≤ 2 - 2^{-11}` for `3/4 ≤ x ≤ 0.9954` (in six pieces);
* `lemma_12_3`: [paper: Lemma 12.3].
-/
import ExponentialRamsey.Diag.AppendixA

namespace ExponentialRamsey

open Real Set

/-! ### Upper bounds for the logarithms that occur -/

theorem log_6_5_le : Real.log (6 / 5) ≤ 0.18232159 := by
  rw [show (6 / 5 : ℝ) = 2 * 3 / 5 by norm_num, Real.log_div (by norm_num) (by norm_num),
    Real.log_mul (by norm_num) (by norm_num)]
  linarith [log2_ub, log3_bounds.2, log5_bounds.1]
theorem log_6_le : Real.log 6 ≤ 1.79175949 := by
  rw [show (6 : ℝ) = 2 * 3 by norm_num, Real.log_mul (by norm_num) (by norm_num)]
  linarith [log2_ub, log3_bounds.2]
theorem log_13_11_le : Real.log (13 / 11) ≤ 0.16705413 := by
  rw [Real.log_div (by norm_num) (by norm_num)]; linarith [log13_bounds.2, log11_bounds.1]
theorem log_13_2_le : Real.log (13 / 2) ≤ 1.8718022 := by
  rw [Real.log_div (by norm_num) (by norm_num)]; linarith [log13_bounds.2, log2_lb]
theorem log_7_6_le : Real.log (7 / 6) ≤ 0.15415071 := by
  rw [show (7 / 6 : ℝ) = 7 / (2 * 3) by norm_num, Real.log_div (by norm_num) (by norm_num),
    Real.log_mul (by norm_num) (by norm_num)]
  linarith [log7_bounds.2, log2_lb, log3_bounds.1]
theorem log_7_le : Real.log 7 ≤ 1.94591017 := log7_bounds.2.le
theorem log_9_8_le : Real.log (9 / 8) ≤ 0.11778306 := by
  rw [show (9 / 8 : ℝ) = 3 ^ 2 / 2 ^ 3 by norm_num, Real.log_div (by norm_num) (by norm_num),
    Real.log_pow, Real.log_pow]
  push_cast; linarith [log3_bounds.2, log2_lb]
theorem log_9_le : Real.log 9 ≤ 2.1972246 := by
  rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.log_pow]; push_cast; linarith [log3_bounds.2]
theorem log_11_10_le : Real.log (11 / 10) ≤ 0.09531022 := by
  rw [show (11 / 10 : ℝ) = 11 / (2 * 5) by norm_num, Real.log_div (by norm_num) (by norm_num),
    Real.log_mul (by norm_num) (by norm_num)]
  linarith [log11_bounds.2, log2_lb, log5_bounds.1]
theorem log_11_le : Real.log 11 ≤ 2.3978953 := log11_bounds.2.le
theorem log_5_4_le : Real.log (5 / 4) ≤ 0.22314356 := by
  rw [show (5 / 4 : ℝ) = 5 / 2 ^ 2 by norm_num, Real.log_div (by norm_num) (by norm_num),
    Real.log_pow]
  push_cast; linarith [log5_bounds.2, log2_lb]
theorem log_5_le : Real.log 5 ≤ 1.60943792 := log5_bounds.2.le
theorem log_5_2_le : Real.log (5 / 2) ≤ 0.9162907397 := by
  rw [Real.log_div (by norm_num) (by norm_num)]; linarith [log5_bounds.2, log2_lb]
theorem log_5_3_le : Real.log (5 / 3) ≤ 0.51082564 := by
  rw [Real.log_div (by norm_num) (by norm_num)]; linarith [log5_bounds.2, log3_bounds.1]
theorem log_8_7_le : Real.log (8 / 7) ≤ 0.1335314124 := by
  rw [show (8 / 7 : ℝ) = 2 ^ 3 / 7 by norm_num, Real.log_div (by norm_num) (by norm_num),
    Real.log_pow]
  push_cast; linarith [log2_ub, log7_bounds.1]

/-- An affine function of `z` that is `≤ 0` at the endpoints is `≤ 0` in between. -/
theorem affine_nonpos (E : ℝ → ℝ) (hE : ∀ z, E z = E 0 + (E 1 - E 0) * z) {x₁ x₂ x : ℝ}
… (179 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=300 tools/check.sh ExponentialRamsey.Diag.AppendixA2 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A25 "error\|Build" | head -150
```

**Output**

```
Note that `ring` works primarily in *commutative* rings. If you have a noncommutative ring, abelian group or module, consider using `noncomm_ring`, `abel` or `module` instead.
error: ExponentialRamsey/Diag/AppendixA2.lean:86:44: unsolved goals
x₁ x₂ a₀ La Lu x : ℝ
hx₁ : 1 / 2 ≤ x₁
hxx₁ : x₁ ≤ x
hxx₂ : x ≤ x₂
hx₂ : x₂ < 1
ha₀ : 1 < a₀
hLa : log a₀ ≤ La
hLu : log (a₀ / (a₀ - 1)) ≤ Lu
h₁ :
  (8 / 3 * x₁ - 909 / 1000 + 1 / 100000 - (2 - 1 / 2048)) * 0.6931471803 + La + (2 - x₁) / a₀ - 1 + (1 - x₁) * Lu +
            (2 - x₁) * (a₀ - 1) / a₀ -
          (1 - x₁) -
--
error: ExponentialRamsey/Diag/AppendixA2.lean:218:2: linarith failed to find a contradiction
y : ℝ
hy₀ : 0 ≤ y
hy₁ : y ≤ 3 / 4
hl2 : 0 < log 2
hl2b : 0.6931471803 < log 2
xl : ℝ := 3 / 5 * y + 0.5454
hxl : xl = 3 / 5 * y + 0.5454
hQ : y * log (2 * (3 / 5 * y + 0.5454 + y) / (5 * y)) ≤ y * log (8 / 7) + 7 / 20 * (3 / 5 * y + 0.5454 + y) - y
hg : gg xl y * log 2 = log (5 / 2) + xl * log (5 / 3) + y * log (2 * (xl + y) / (5 * y))
hxl0 : 0 ≤ xl
h1 : log (5 / 2) ≤ 0.9162907397
h2 : (3 / 5 * y + 0.5454) * log (5 / 3) ≤ (3 / 5 * y + 0.5454) * 0.51082564
--
failed
Some required targets logged failures:
- ExponentialRamsey.Diag.AppendixA2
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Diag/AppendixA2.lean'; s=open(p).read()
s=s.replace("""    unfold f2
    rw [mul_h2_inv ha1, logb_exp_div]
    have : (1 - x) / (2 - x) = 1 - 1 / a := by rw [ha]; field_simp; ring
    rw [this]
    field_simp; ring""","""    have h2x : (2 : ℝ) - x ≠ 0 := by linarith
    unfold f2
    rw [mul_h2_inv ha1, logb_exp_div]
    have : (1 - x) / (2 - x) = 1 - 1 / a := by
      rw [ha, eq_sub_iff_add_eq, div_add_div_same, div_eq_one_iff_eq h2x]; ring
    rw [this]
    field_simp
    ring""")
s=s.replace("""  simp only [hEdef] at hEx
  rw [hxl] at h2 hQ
  nlinarith""","""  simp only [hEdef] at hEx
  nlinarith""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Diag.AppendixA2 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A25 "error\|Build" | grep -v "^h₁\|^h₂\|^  " | head -60
```

**Output**

```
error: ExponentialRamsey/Diag/AppendixA2.lean:88:33: Unknown identifier `div_add_div_same`
Some required targets logged failures:
- ExponentialRamsey.Diag.AppendixA2
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
p='ExponentialRamsey/Diag/AppendixA2.lean'; s=open(p).read()
s=s.replace("""      rw [ha, eq_sub_iff_add_eq, div_add_div_same, div_eq_one_iff_eq h2x]; ring""","""      rw [ha, eq_sub_iff_add_eq, ← add_div, div_eq_one_iff_eq h2x]; ring""")
open(p,'w').write(s)
EOF
cd .. && MAXLINES=300 tools/check.sh ExponentialRamsey.Diag.AppendixA2 2>&1 | grep -v "deprecated\|Hint\|i̵\|^$" | grep -B1 -A25 "error\|Build" | grep -v "^h₁\|^h₂\|^  " | head -60
```

**Output**

```
Build completed successfully (18462 jobs).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Appendix A: Lemma 12.3 fully proved (Claims A.2-A.4, Observation A.1)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; echo ok
```

**Output**

```
ok
```

</details>

---

<details><summary><i>Context was compacted here (2026-12-10 22:50 UTC); the summary Claude continued from:</i></summary>

This session is being continued from a previous conversation that ran out of context. The summary below covers the earlier portion of the conversation.


Summary:
1. **Primary Request and Intent**

   The user's class project is to formalize, partly or entirely and with AI help, the paper "An exponential improvement for diagonal Ramsey" (Campos, Griffiths, Morris and Sahasrabudhe, arXiv:2303.09521v2) in Lean.

   - **Initial requests:**
     - Summarize the paper and say whether Theorem 1.1 is the only major result. This was answered: Theorem 1.2 is a second main result, and Sections 13–14 and Appendices B–C serve Theorem 1.2.
     - Set up the repository with three directories:
       - `lean` holds the Lean tooling;
       - `sources` holds the paper and references;
       - `tools` holds my programs.
   - **Later questions, all answered:**
     - Walk through progress.
     - Whether background tasks were running and whether the user could shut off their computer.
     - Whether the user can give me permission to update environments at will. Answer: no, approval prompts always appear.
     - Where the Lean files are, and how to open and push changes in VS Code.
     - A summary of the work so far.
   - **How to organize the work.** The user said: "I'd like you to organize your work in the following way: first, present all relevant definitions and state the theorem clearly. Then, prove the theorem. The proof can be as long as you want. Do you understand?"
   - **Current request (verbatim):** "No need to stop after phase 1, just follow my suggestions. I'd like you to prove Theorem 1.1 and Theorem 1.2 as similarly to the paper as possible. Come back to me after you've proven both fully."
   - A memory note `feedback_definitions_then_proof.md` records this workflow: definitions and statement first, then the proof, without pausing; follow the paper closely.

2. **Key Technical Concepts**

   - **Toolchain.** Lean 4 (toolchain `leanprover/lean4:v4.37.0-rc2`) with Mathlib pinned at commit `12684b83f9b4fb128b3f0fbe9553b3f6144cb253`. Lake project `ExponentialRamsey`, built through `lakefile.toml`. The lakefile sets `autoImplicit=false` and `linter.unusedSectionVars=false`.
   - **Colouring encoding.** A colouring is a `SimpleGraph G`: red edges are `G`, blue edges are `Gᶜ`.
   - **Ramsey numbers:**
     - `HasClique G k X := ∃ s ⊆ X, G.IsNClique k s`;
     - `RamseyProp n k ℓ` quantifies over all graphs on `Fin n`;
     - `ramsey k ℓ := sInf {n | RamseyProp n k ℓ}`.
   - **Book Algorithm encoding:**
     - `Config G` holds X, Y, A, B together with the invariants;
     - `algOpt` is an `Option`-valued sequence, with degree-regularisation steps at odd indices;
     - `finalStep` is m; `state i`;
     - step sets `degSteps`, `mainSteps`, `bigBlueSteps`, `redOrDensitySteps`, `redSteps`, `densitySteps`;
     - `centralX`, `beta`.
   - **Assumption bundles.** `Context μ₀ k ℓ μ ini` bundles `Numeric μ₀ k ℓ`, the explicit numerical inequalities. These are proved to hold eventually by `eventually_numeric`, uniformly for all ℓ with μ₀k ≤ ℓ ≤ k.
   - **Design decision: ℓ ≥ μ₀k always assumed.** This lets Lemma 5.6 use Erdős's bound R(m,m) > 2^{m/2} instead of the paper's biased random colouring.
   - **o(k) handling.** Error terms are explicit (`errX`, `err85`, `errZ`), with "eventually" lemmas showing they are o(k).
   - **Appendix A numerics.** Tangent-line bounds `log z ≤ log z₀ + z/z₀ − 1` and chord bounds for 1/a turn each claim into affine inequalities in x. These are checked at the interval endpoints by `norm_num`, with certified log bounds from Mathlib's `Real.abs_log_sub_add_sum_range_le` and `Real.log_two_gt_d9` / `Real.log_two_lt_d9`.
   - **Environment.** A personal environment "final_project (Lean + Mathlib)" (`env_01F9KP8gJzX6HKoRku7Gvc3C`). Its allowed hosts are:
     - release.lean-lang.org, releases.lean-lang.org, reservoir.lean-lang.org;
     - github.com, codeload.github.com, objects.githubusercontent.com, release-assets.githubusercontent.com;
     - lakecache.blob.core.windows.net, mathlib4.lean-cache.cloud, cache.mathlib.org;
     - arxiv.org, export.arxiv.org.

     It has a saved setup script that installs elan and the toolchain and runs `lake exe cache get` in `Final_Project/lean`.
   - **Git.** Branch `claude/sleepy-dijkstra-d8uukf`; commit and push after milestones. Commit messages end with the Co-Authored-By and Claude-Session lines.
   - **External reference.** An existing Lean 4 formalization exists at Egly443/CGMS on GitHub. I deliberately did NOT look at it and must mention it in the final report. Mehta's Lean 3 code (Apache 2.0) was used only as a guide; it is cloned in `sources/external` (gitignored).

3. **Files and Code Sections** (all under `/home/user/Final_Project`)

   **Repository and scripts:**
   - `README.md`, `.gitignore`, `sources/README.md` and `sources/paper_summary.md`.
   - `sources/` holds three PDFs: `CGMS-2303.09521v2.pdf`, `arXiv-2303.09521v1.pdf` and `arXiv-2407.19026.pdf`.
   - `tools/`:
     - `setup_lean.sh`, `build.sh`, `update_mathlib.sh`, `fetch_references.sh`, `extract_paper_text.sh`;
     - `progress.py`, which scans for `[paper: …]` docstring tags and counts `sorry`s;
     - `check.sh`, which runs `lake build <module>` and greps for errors (`MAXLINES` env var).
   - The paper text was dumped to `/tmp/claude-0/s/256485473242/scratchpad/paper.txt`.

   **`lean/ExponentialRamsey.lean` (root).** It imports Basic, Book.Defs, Book.Run, Book.Sec4, Book.Count, Book.Sec8, Book.NumericProof3 and MainResults. It still needs to import the newer files: Diag/*, OffDiag/*, Book/Final, Book/Asymptotic, Book/Partition, Prelim/*.

   **Completed files, all compiling with no `sorry`:**
   - `Basic.lean`: HasClique and its lemmas, RamseyProp, `ramsey`, `diagRamsey`, transfer (`RamseyProp.hasClique`), mono/symm, Erdős–Szekeres (`ramseyProp_choose`, `ramsey_le_choose`), `ramseyProp_ramsey`, `ramsey_le_iff`, `lt_ramsey_iff`, `ramsey_comm`, `hasClique_of_ramsey_le`, `ramsey_mono_left/right`.
   - `Book/Defs.lean`: redNbhd, blueNbhd, redEdges, redDensity, eps, qh, height, alpha, pairWeight, weight, Config and its steps (start, degStepBasic, redStep, densityStep, bookStep), IsBlueBook, usefulBooks, getBook, bigBlueStep, numBigBlue, candidates, centralVertex, degKeep, degStep, mainStep, Stops, algOpt.
   - `Book/Run.lean`: termination, finalStep, state, the step sets, the `state_of_mem_*` lemmas, beta.
   - `Book/Sec4.lean`: gbinom, Fact 4.2, `exists_blueBook_of_clique`, `lemma_4_1`.
   - `Book/Count.lean`: accumulation, Observation 4.4, `lemma_4_3`, `card_lt_of_cliqueFree`.
   - `Book/Height.lean`: eps/qh/height lemmas, Observation 5.7, `height_le_log`.
   - `Book/Density.lean`: Observation 5.5, |ω| ≤ 1, `weight_ge_of_max`, the core computation `lemma_5_1`.
   - `Book/Context.lean`: ell14/ell23/ell34, Numeric, Context.
   - `Book/Sec5.lean`: Observation 5.8, card_getBook_ge, Lemmas 4.3, 5.4, 5.2, 5.3.
   - `Book/Sec6.lean`: degStep_density, Observation 7.7, Lemmas 6.4, 6.3, 6.2, 6.1, `prod_accumulate`.
   - `Book/Sec65.lean`: Lemma 6.5. For blue steps it proves h(p_i) ≥ h(p_{i−2}) − 2ε^{−1/2} − 1 (deviation by −1).
   - `Book/Sec7a.lean`: Lemmas 7.5 and 7.10.
   - `Book/Sec7b.lean`: Lemmas 7.8, 7.9, 7.11, 7.12, `sum_main_le`.
   - `Book/Sec7c.lean`: AM-GM, `prod_accumulate'`, `betaAvg`.
   - `Book/Sec7d.lean`: `errX`, `cX`, Lemma 7.1.
   - `Book/Sec8.lean`: clip, wsum, Claims 8.2–8.4, Lemma 8.1 (Zigzag), Lemma 8.5. `Context.errZ` and `Context.err85` are defined inside namespace Context.
   - `Book/NumericProof.lean`, `NumericProof2.lean` (Lemma 5.6), `NumericProof3.lean` (`eventually_lemma41`, `eventually_numeric`).
   - `Prelim/ErdosLower.lean`: `two_rpow_lt_ramsey`.
   - `Prelim/Binomial.lean`: factorial bounds, `fact_9_4`, `fact_9_6`, `choose_mul_pow_le_one`.
   - `Book/Final.lean`: `final_book_bound` and `book_algorithm` (universe `u`; call it as `book_algorithm.{0}`). The statement:

     ```lean
     ∀ᶠ k, ∀ ℓ, μ₀*k ≤ ℓ → ℓ ≤ k → ∀ μ, μ₀ ≤ μ → μ ≤ 1/2 → ∀ {V} ... G.CliqueFree k → Gᶜ.CliqueFree ℓ →
       ∀ X Y, Disjoint X Y → μ₀ ≤ redDensity G X Y → ∃ t s β, t < k ∧ s < ℓ ∧ 1/k^2 ≤ β ∧ β ≤ μ ∧
       s ≤ β/(1-β)*t + Context.err85 k ∧ errX k * μ^ℓ*(1-μ)^t*(β/μ)^s*#X ≤ ramsey k (ell34 ℓ) ∧
       (redDensity G X Y - 2*eps k^(1/2))^(s+t)*#Y < ramsey (k-t) ℓ
     ```
   - `Book/Asymptotic.lean`: `eventually_rpow_le`, `eventually_log_rpow_le`, `errX_ge`, `err85_le`, `err85_le_explicit`, `err85_nonneg`, `err85_mul_log_le`, `ramsey34_le`, `pow_sub_eps_ge`.
   - `Book/Partition.lean`: `exists_partition` (averaging over ⌊n/2⌋-subsets), `choose_identity`.
   - `Diag/Sec11.lean`: le_ramsey_self, s_log_bound, redDensity_add_compl, sec11_core, `sec11` (Lemmas 11.2 and 11.3 in logb 2 form, μ = 2/5).
   - `Diag/Sec12.lean`: h2 (binary entropy), logb_choose_le (Fact 12.1), f1, f2, ff, gg, `etaA := 1/100000`, `Lemma_12_3` (a def/Prop with bound 2 − 1/2048), logb_ramsey_le_ES, `corollary_12_2 (h10 : Theorem_10_1)`, k_mul_gg, and:

     ```lean
     diagonal_ramsey_of (h10 : Theorem_10_1) (h123 : Lemma_12_3) : ∃ ε > 0, ∀ᶠ k, (ramsey k k : ℝ) ≤ (4 - ε)^k
     ```
   - `OffDiag/Statements.lean`: the definition below. It is NOT yet proved.

     ```lean
     def Theorem_10_1 : Prop := ∀ γ₀ : ℝ, 0 < γ₀ → ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, γ₀ ≤ (ℓ:ℝ)/(k+ℓ) →
       (ℓ:ℝ)/(k+ℓ) ≤ 1/5 → (ramsey k ℓ : ℝ) ≤ exp (-((ℓ:ℝ)/(k+ℓ)) * k / 40 + 1) * (k+ℓ).choose ℓ
     ```
   - `Prelim/LogBounds.lean`: `log_one_sub_bound`, log2_lb/ub, and bounds for log 3, 5, 7, 11, 13:

     | Constant | Bounds |
     |---|---|
     | log 3 | (1.09861228, 1.0986123) |
     | log 5 | (1.6094379, 1.60943792) |
     | log 7 | (1.94591013, 1.94591017) |
     | log 11 | (2.39789525, 2.3978953) |
     | log 13 | (2.56494933, 2.56494938) |

   - `Diag/AppendixA.lean`: log_le_tangent, inv_le_chord, affine_le, phiA, mul_h2_inv, phiA_le, psiA, psiA_hasDerivAt, psiA_monotoneOn, logb_exp_div, f1_eq, f2_eq, c40_bounds, ff_antitone (Observation A.1(b)), gg_mono (Observation A.1(a)).
   - `Diag/AppendixA2.lean` (just completed; build succeeded): rational upper bounds for the logs, `affine_nonpos`, `f2_piece`, `claim_A4`, `claim_A3`, `claim_A2`, and `theorem lemma_12_3 : Lemma_12_3`.
     - `claim_A4` uses six pieces: [0.75,0.79] and [0.79,0.81] with a₀ = 6/5; [0.81,0.83] with 13/11; [0.83,0.86] with 7/6; [0.86,0.9] with 9/8; [0.9,0.9954] with 11/10.

   **`MainResults.lean`:** still states `diagonal_ramsey` and `off_diagonal_ramsey` with `sorry`. Once Theorem_10_1 is proved, it should use `diagonal_ramsey_of theorem_10_1 lemma_12_3`.

4. **Errors and fixes**

   - **Environment and network:**
     - Network blocks (github, release(s).lean-lang.org, arXiv, cache.mathlib.org): fixed by creating and updating the environment.
     - A Mathlib cache download timed out because cache.mathlib.org was missing from the allowed hosts; adding the host fixed it.
   - **Recurring Lean issues:**
     - The micro sign `µ` is invalid in identifiers; use Greek `μ`.
     - `set` variables break later `rw` and `omega`: avoid `set` or state hypotheses with type ascriptions. For example, `final_book_bound` needed `finalStep` written out explicitly.
     - `rw [← hsum]` with an equation `= 1` rewrites every `1`; use `calc` instead.
     - Instance arguments need `(G := G)` explicitly.
     - `Σ'` and `Σ1` are not valid identifiers.
     - `div_add_div_same` no longer exists; use `← add_div`.
     - `Finset.prod_le_prod` is the group version; use `prod_le_prod₀`.
     - Write `Real.pow_div_factorial_le_exp (n:ℝ) h n`.
     - `if_pos` / `if_neg` deprecation warnings are only warnings.
     - `field_simp` sometimes needs or does not need a following `ring`: adjust per error.
     - `positivity` cannot use hypotheses: give explicit `mul_nonneg` terms.
     - `rpow_def_of_pos` rewrites too eagerly: pass explicit arguments.
     - Universe inference for `book_algorithm`: use `.{0}`.
   - **Numeric:**
     - The log bounds needed widening, and `norm_num at *` is needed so that `log(1 − 1/4)` matches `log(3/4)`.
     - I initially misremembered log 7 (correct value 1.945910149).
   - **No user corrections were received** beyond the workflow instruction.

5. **Problem Solving**

   - The full Book Algorithm analysis (Sections 4–8) is proved, including the numerics.
   - The diagonal chain (Section 11, Corollary 12.2, Lemma 12.3/Appendix A) is proved.
   - Theorem 1.1 now depends only on proving `Theorem_10_1` (Sections 9–10).
   - Planned approach for Sections 9–10, from the paper:
     - **Lemma 9.3:** t ≥ 2k/3. Use Lemma 7.1, Fact 9.4, β log(γ/β) ≤ γ/e, and numerics (50)/(51) with e bounds.
     - **Lemma 9.5 / Lemma 9.2:** use Fact 9.6, (1−γ−η)^{1/(1−γ)} ≥ e^{−2/15}, and the density hypothesis expressed as Σ_u |N_R(u) ∩ U| ≥ c|U|(|U|−1), together with `exists_partition`.
     - **Theorem 9.1:** Erdős–Szekeres blue steps with ξ = 1/16. Apply Lemma 9.2 to the induced graph on U (use `G.comap`/`induce` on the subtype so that CliqueFree transfers).
     - **Lemma 10.2 and Theorem 10.1:** similar, with δ = 1/200 and the ξ(γ) check.

6. **All user messages**

   1. The initial request, with the PDF attached: "My goal for a class project is to formalize this paper, partly or entirely, in Lean, with AI. Start by summarizing the paper. Is theorem 1.1 the only major result, and the rest of the paper helps prove theorem 1.1? Also, set up the repository. One directory should be called "lean" with all the tools you need for lean. Another one is "sources" containing the paper and any other necessary references. The final one is "tools" with your programs."
   2. "Walk me through what you've done so far." (The /autocompact command was run earlier with "keep all".)
   3. "Are you still running tasks in the background? Can I shut off my computer?"
   4. "Alright, is everything set up now?"
   5. "can I give you permission to update environments at will?"
   6. "Alright. Where can I find the lean file? I'd like to edit it/see changes"
   7. "Give instructions to open the folder & push changes in vs code. I already have github installed on there"
   8. "Lets pick up where we left off. Summarize whats been done so far"
   9. "I'd like you to organize your work in the following way: first, present all relevant definitions and state the theorem clearly. Then, prove the theorem. The proof can be as long as you want. Do you understand?"
   10. "No need to stop after phase 1, just follow my suggestions. I'd like you to prove Theorem 1.1 and Theorem 1.2 as similarly to the paper as possible. Come back to me after you've proven both fully."

   No security-specific constraints were stated by the user. The system-level rules still apply:
   - Do not create a PR unless asked.
   - Push only to `claude/sleepy-dijkstra-d8uukf`.
   - Keep the user's email private.
   - Do not include model identifiers in commits.

7. **Pending Tasks**

   - Commit and push the AppendixA/AppendixA2 work. The last commits were "Certified log bounds" and earlier; AppendixA and AppendixA2 are not yet committed.
   - Prove `Theorem_10_1`: Section 9 (Lemmas 9.2, 9.3, 9.5, Theorem 9.1) and Section 10 (Lemma 10.2, Theorem 10.1). Put it in `OffDiag/Sec9.lean` and `OffDiag/Sec10.lean`.
   - Then prove `diagonal_ramsey` in `MainResults.lean` via `diagonal_ramsey_of theorem_10_1 lemma_12_3`, and update the root imports.
   - Prove Theorem 1.2: Sections 13–14 (Theorems 13.1, 13.2, 13.9, Lemmas 13.3–13.8, Lemmas 14.2–14.3, Theorem 14.1) and Appendices B and C (numerics).
   - Final report to the user. Mention:
     - the deviations: ℓ ≥ μ₀k assumed; Erdős bound used for Lemma 5.6; Lemma 6.5's extra −1; Lemma 6.2 proved by induction rather than the maximal-j′ argument;
     - that Egly443/CGMS exists, was not consulted, and may matter for the class project.
   - Update README and progress (`tools/progress.py`), and keep tasks #4 and #5 updated.

8. **Current Work**

   I had just finished `lean/ExponentialRamsey/Diag/AppendixA2.lean`. Its final check passed: `tools/check.sh ExponentialRamsey.Diag.AppendixA2` reported "Build completed successfully (18462 jobs)". This proves `theorem lemma_12_3 : Lemma_12_3` (Appendix A / Lemma 12.3), so Theorem 1.1 now only requires `Theorem_10_1`.

   The last fixes before that success:
   - In `f2_piece`, the equality `(1 - x)/(2 - x) = 1 - 1/a` is now proved by:

     ```lean
     rw [ha, eq_sub_iff_add_eq, ← add_div, div_eq_one_iff_eq h2x]; ring
     ```
   - In `claim_A2`, I removed `rw [hxl] at h2 hQ` before the final `nlinarith`.

   This work is not yet committed.

9. **Optional Next Step**

   Commit and push `Diag/AppendixA.lean` and `Diag/AppendixA2.lean`. Then begin Section 9 (`OffDiag/Sec9.lean`): Lemmas 9.3, 9.5 and 9.2 and Theorem 9.1, using `book_algorithm`, `fact_9_4`, `fact_9_6` and `exists_partition`. After that comes Section 10 (Theorem 10.1), which feeds `diagonal_ramsey_of`.

   This directly continues the user's request: "I'd like you to prove Theorem 1.1 and Theorem 1.2 as similarly to the paper as possible. Come back to me after you've proven both fully."

If you need specific details from before compaction (like exact code snippets, error messages, or content you generated), read the full transcript at: /root/.claude/projects/-home-user-Final-Project/3aa0b9ee-a918-5bef-a37c-c0170f258077.jsonl
Continue the conversation from where it left off without asking the user any further questions. Resume directly — do not acknowledge the summary, do not recap what was happening, do not preface with "I'll continue" or similar. Pick up the last task as if the break never happened.

The messages after this summary are the most recent messages from before compaction, kept verbatim. The summary was written without seeing them, so something it says has not happened yet may already have happened in them.

</details>

---

## 🤖 Claude  <sub>2026-12-10 22:50 UTC</sub>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
ls /tmp/claude-0/s/256485473242/scratchpad/ ; grep -n "^9\|^10\|Section 9\|Section 10\|Lemma 9\|Theorem 9\|Lemma 10\|Theorem 10" /tmp/claude-0/s/256485473242/scratchpad/paper.txt | head -60
```

**Output**

```
elan-init.sh
lake.log
paper.txt
setup.sh
1464:for the reader. Moreover, the results of this section will be used again in Section 10, below.
1467:Theorem 9.1. Fix γ0 > 0, and let k, ℓ ∈ N be sufficiently large integers with γ0 ⩽ γ ⩽ 1/10,
1489:Lemma 9.2. Fix γ0 > 0, and let k, ℓ ∈ N be sufficiently large integers with γ0 ⩽ γ ⩽ 1/10,
1499:  To prove Lemma 9.2, let n ∈ N satisfy (47), and let χ be a red-blue colouring of E(Kn )
1509:Lemma 9.3. Fix γ0 > 0, and let k, ℓ ∈ N be sufficiently large integers with γ0 ⩽ γ ⩽ 1/5,
1530:Proof of Lemma 9.3. Observe that the algorithm continues until |X| ⩽ R(k, ℓ3/4 ) = 2o(k) ,
1538:  12We will use Lemma 9.3 again in Section 10, and our choices of γ and δ are partly motivated by this
1580:Lemma 9.5. Fix δ, γ, η ⩾ 0. If n ⩾ e−δk k+ℓ
1589:  We’ll use the following fact in the proof of Lemma 9.5; a proof is given in [5, Appendix D].
1605:Proof of Lemma 9.5. Recall that β ⩽ γ, and therefore s ⩽ γt/(1 − γ) + o(k), by Lemma 8.5.
1616:  We can now prove Lemma 9.2, which provides the bound in Theorem 9.1 when the red
1618:Proof of Lemma 9.2. It will suffice to show that
1623:at the end of the algorithm. Observe first that t ⩾ 2k/3, by Lemma 9.3, and that
1629:by Lemma 9.5 and (48). To bound the right-hand side, we will use the fact that14
1653:   We can now deduce Theorem 9.1 from Lemma 9.2 by taking m blue ‘Erdős–Szekeres’
1661:Proof of Theorem 9.1. Let n = R(k, ℓ) − 1, let χ be a red-blue colouring of E(Kn ) with no
1692:  If γ 2 ⩽ γ ′ ⩽ γ, on the other hand, then we apply Lemma 9.2 to the colouring restricted
1715:to U contains no red Kk or blue Kℓ−m , it follows by Lemma 9.2 that
1738:Theorem 10.1. Fix γ0 > 0, and let k, ℓ ∈ N be sufficiently large integers with γ0 ⩽ γ ⩽ 1/5,
1750:Erdős–Szekeres steps until we can either apply the following lemma, or Theorem 9.1.
1752:Lemma 10.2. Let k, ℓ ∈ N be sufficiently large integers with 1/10 ⩽ γ ⩽ 1/5, where γ = k+ℓ .
1760:   To prove Lemma 10.2, we again apply the Book Algorithm with µ = γ. To be precise,
1771:from Theorem 10.1.
1773:Proof of Lemma 10.2. It will suffice to show that
1778:at the end of the algorithm. Since p0 ⩾ 1 − γ ⩾ 1/2, by Lemma 9.3 we have t ⩾ 2k/3.
1779:Moreover, by Lemma 9.5 (applied with η = 0) and our bounds (53) and (54) on n and p0 ,
1805:   We can now deduce Theorem 10.1 by taking blue Erdős–Szekeres steps until we can apply
1806:either Theorem 9.1 or Lemma 10.2.
1807:Proof of Theorem 10.1. If γ ⩽ 1/10 then the claimed bound follows from Theorem 9.1, so
1842:   In case (a), we apply Lemma 10.2 to this restricted colouring, and deduce that if
1855:as required. On the other hand, if 1/10 − 1/k ⩽ γ ′ ⩽ 1/10, then we apply Theorem 9.1, and
1873:will allow us (in Section 12) to deduce Theorem 1.1 from Theorem 10.1.
2019:for all 0 ⩽ x, y ⩽ 1. Applying Theorem 10.1 for a sufficiently small constant γ0 > 0, we
2030:Fk (x, y) ⩽ f2 (x, y) for all 3/4 ⩽ x ⩽ 1 − η and 0 ⩽ y ⩽ 1. This follows from Theorem 10.1,
2082:   Note that when ℓ ⩽ k/4, the conclusion of Theorem 13.1 follows from Theorem 10.1. We
2085:strategy we used in Sections 9 and 10 to prove Theorem 10.1.)
… (4 more lines)
```

</details>

You've hit your 5-hour limit · resets 2am (UTC)

You've hit your 5-hour limit · resets 2am (UTC)

## 🧑 You  <sub>2026-12-11 01:01 UTC</sub>

will you keep going when your limit resets?

## 🤖 Claude  <sub>2026-12-11 01:01 UTC</sub>

You've hit your 5-hour limit · resets 2am (UTC)

## 🧑 You  <sub>2026-12-11 01:02 UTC</sub>

Continue until you are done

## 🤖 Claude  <sub>2026-12-11 01:02 UTC</sub>

You've hit your 5-hour limit · resets 2am (UTC)

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git status --short | head; git log --oneline | head -3; ls lean/ExponentialRamsey/*/ ; which lake || ls ~/.elan/bin; ls /tmp/claude-0/s/256485473242/scratchpad/ 2>&1 | head
```

**Output**

```
e307630 Appendix A: Lemma 12.3 fully proved (Claims A.2-A.4, Observation A.1)
ce607d1 Certified log bounds for small primes
af9f05d Section 12: entropy bound, Corollary 12.2, Theorem 1.1 from Thm 10.1 + Lemma 12.3
lean/ExponentialRamsey/Book/:
Asymptotic.lean
Context.lean
Count.lean
Defs.lean
Density.lean
Final.lean
Height.lean
NumericProof.lean
NumericProof2.lean
NumericProof3.lean
Partition.lean
Run.lean
Sec4.lean
Sec5.lean
Sec6.lean
Sec65.lean
Sec7a.lean
Sec7b.lean
Sec7c.lean
Sec7d.lean
Sec8.lean

lean/ExponentialRamsey/Diag/:
AppendixA.lean
AppendixA2.lean
Sec11.lean
Sec12.lean

lean/ExponentialRamsey/OffDiag/:
Statements.lean

lean/ExponentialRamsey/Prelim/:
Binomial.lean
ErdosLower.lean
LogBounds.lean
elan
… (12 more lines)
```

</details>

## 🧑 You  <sub>2026-12-11 02:01 UTC</sub>

*(sent while Claude was working)*

I hit my usage limit while you were working, but it has reset now. Please continue from where you left off.

## 🤖 Claude  <sub>2026-12-11 02:01 UTC</sub>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 1455,1660p /tmp/claude-0/s/256485473242/scratchpad/paper.txt
```

**Output**

```
    s
                        β⩾                  ⩾ 1 − O(k )
                                 s+t                        s+t
as required.                                                                                □

               9. An exponential improvement far from the diagonal
   In this section we prove our first exponential improvement for the Ramsey numbers R(k, ℓ).
We will only obtain a bound when ℓ ⩽ k/9, which is not sufficient to deduce Theorem 1.1,
but the proof is simpler in this case, and so we hope that it will act as a useful warm-up
for the reader. Moreover, the results of this section will be used again in Section 10, below.
The lower bounds that we require on k and ℓ in this section depend only on γ0 .

Theorem 9.1. Fix γ0 > 0, and let k, ℓ ∈ N be sufficiently large integers with γ0 ⩽ γ ⩽ 1/10,
           ℓ
where γ = k+ℓ . Then
                                                     
                                           −δk k + ℓ
                               R(k, ℓ) ⩽ e              ,
                                                   ℓ
where δ = γ/20.

  The idea is to apply the Book Algorithm with µ = γ, and show that
                                                       
                    −δk k + ℓ                     k−t+ℓ
               n⩾e                 ⇒      |Y | ⩾             ⩾ R(k − t, ℓ)
                           ℓ                          ℓ
at the end of the algorithm, where t is the number of red steps. The main complication is
that the initial density of blue edges may be significantly larger that γ, in which case |Y |
will shrink too fast if we apply the algorithm directly to this colouring. Instead, we prepare
the colouring by first taking a sequence of blue steps (in the sense of Erdős and Szekeres),
gaining a small constant factor in each (and only moving further away from the diagonal),
until we reach a set with suitable red density. We will then apply the following lemma to
the colouring restricted to this set.
                                              30
Lemma 9.2. Fix γ0 > 0, and let k, ℓ ∈ N be sufficiently large integers with γ0 ⩽ γ ⩽ 1/10,
           ℓ
where γ = k+ℓ . Let δ = γ/20 and η ⩽ γ/15, and suppose that
                                                 
                                        −δk k + ℓ
                                    n⩾e             .                                 (47)
… (166 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 1660,1870p /tmp/claude-0/s/256485473242/scratchpad/paper.txt
```

**Output**

```
33
Proof of Theorem 9.1. Let n = R(k, ℓ) − 1, let χ be a red-blue colouring of E(Kn ) with no
red Kk or blue Kℓ , and set ξ = 1/16. Let x1 , . . . , xm ∈ V (Kn ) be a maximal sequence of
distinct vertices such that
                              xi ∈ NB (x1 ) ∩ · · · ∩ NB (xi−1 )
for each i ∈ [m], and
                                                                      m−1
                                                                      Y     ℓ−i
                    |NB (x1 ) ∩ · · · ∩ NB (xm )| ⩾ n · (1 + ξ)m                    ,      (52)
                                                                      i=0
                                                                          k + ℓ − i
and observe that the vertices x1 , . . . , xm induce a blue clique. Set
                                                    ℓ−m
                                           γ′ =              ,
                                                  k+ℓ−m
and suppose first that γ ′ ⩽ γ 2 . In this case we simply apply the Erdős–Szekeres bound (1)
inside U = NB (x1 ) ∩ · · · ∩ NB (xm ), and deduce that if
                                             m−1
                                              Y ℓ−i                     
                                           m                      k+ℓ−m
                       |U | ⩾ n · (1 + ξ)                     ⩾            ,
                                              i=0
                                                   k + ℓ − i       ℓ − m
then U must contain either a red Kk or a blue Kℓ−m , and therefore χ would contain either
a red Kk or a blue Kℓ , contradicting our assumption. Since n = R(k, ℓ) − 1, it follows that
if γ ′ ⩽ γ 2 , then
                                                                           
                                  −m k + ℓ     −(1−γ)ℓ/20 k + ℓ     −γk/20 k + ℓ
                R(k, ℓ) ⩽ (1 + ξ)           ⩽e                   =e               ,
                                       ℓ                    ℓ                ℓ
as required, where in the second step we used the inequalities 1 + ξ > e1/20 and γ ′ ⩽ γ 2 ,
which implies that ℓ − m ⩽ γℓ, and in the third we used the fact that (1 − γ)ℓ = γk.
  If γ 2 ⩽ γ ′ ⩽ γ, on the other hand, then we apply Lemma 9.2 to the colouring restricted
to U . To do so, observe first that if R(k, ℓ) > e−δk k+ℓ
                                                          
                                                       ℓ
                                                           , then
                                                          ℓ
                                      −δk             m
                                                          Y k+ℓ−i
… (171 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean/ExponentialRamsey && grep -n "^theorem\|^lemma\|^def\|^noncomputable def" Book/Final.lean Book/Asymptotic.lean Book/Partition.lean Prelim/Binomial.lean Prelim/ErdosLower.lean Basic.lean Diag/Sec11.lean | head -80
```

**Output**

```
Book/Final.lean:22:theorem final_book_bound {V : Type u} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
Book/Final.lean:42:theorem book_algorithm {μ₀ : ℝ} (hμ₀ : 0 < μ₀) :
Book/Asymptotic.lean:17:theorem eventually_rpow_le {r : ℝ} (hr : r < 1) (c : ℝ) {η : ℝ} (hη : 0 < η) :
Book/Asymptotic.lean:31:theorem eventually_log_rpow_le {r : ℝ} (hr : r < 1) (c : ℝ) {η : ℝ} (hη : 0 < η) :
Book/Asymptotic.lean:49:theorem exp_neg_two_mul_le' {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1 / 2) : exp (-(2 * x)) ≤ 1 - x := by
Book/Asymptotic.lean:52:theorem errX_ge {η : ℝ} (hη : 0 < η) : ∀ᶠ k : ℕ in atTop, exp (-(η * k)) ≤ errX k := by
Book/Asymptotic.lean:129:theorem err85_le {η : ℝ} (hη : 0 < η) : ∀ᶠ k : ℕ in atTop, Context.err85 k ≤ η * k := by
Book/Asymptotic.lean:187:theorem err85_le_explicit :
Book/Asymptotic.lean:250:theorem err85_nonneg : ∀ᶠ k : ℕ in atTop, 0 ≤ Context.err85 k := by
Book/Asymptotic.lean:266:theorem err85_mul_log_le {η : ℝ} (hη : 0 < η) :
Book/Asymptotic.lean:296:theorem ramsey34_le {η : ℝ} (hη : 0 < η) :
Book/Asymptotic.lean:325:theorem pow_sub_eps_ge {μ₀ η : ℝ} (hμ₀ : 0 < μ₀) (hη : 0 < η) :
Book/Partition.lean:21:theorem card_powersetCard_mem_not_mem {U : Finset V} {x y : V} (hx : x ∈ U) (hy : y ∈ U)
Book/Partition.lean:55:theorem sum_redEdges_compl (U : Finset V) {a : ℕ} (ha : 1 ≤ a) :
Book/Partition.lean:101:theorem choose_identity {n a : ℕ} (ha : 1 ≤ a) (han : a + 1 ≤ n) :
Book/Partition.lean:124:theorem exists_partition {U : Finset V} (hU : 2 ≤ #U) {c : ℝ}
Prelim/Binomial.lean:17:theorem factorial_ge (n : ℕ) : ((n : ℝ) / exp 1) ^ n ≤ n ! := by
Prelim/Binomial.lean:25:theorem factorial_le_sqrt {n : ℕ} (hn : 1 ≤ n) :
Prelim/Binomial.lean:46:theorem factorial_le {n : ℕ} (hn : 1 ≤ n) : (n ! : ℝ) ≤ exp 1 * n * ((n : ℝ) / exp 1) ^ n := by
Prelim/Binomial.lean:57:theorem fact_9_4 {k ℓ : ℕ} (hk : 1 ≤ k) (hℓ : 1 ≤ ℓ) :
Prelim/Binomial.lean:97:theorem choose_step (m ℓ : ℕ) :
Prelim/Binomial.lean:104:theorem exp_div_le_one_add {x : ℝ} (hx : 0 ≤ x) : exp (x / (1 + x)) ≤ 1 + x := by
Prelim/Binomial.lean:112:theorem fact_9_6 {k ℓ t : ℕ} (hk : 1 ≤ k) (htk : t ≤ k) :
Prelim/Binomial.lean:206:theorem choose_mul_pow_le_one (a b : ℕ) {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p ≤ 1) :
Prelim/ErdosLower.lean:19:theorem card_filter_powerset_superset {U F : Finset α} (hF : F ⊆ U) :
Prelim/ErdosLower.lean:40:theorem card_filter_powerset_disjoint {U F : Finset α} (hF : F ⊆ U) :
Prelim/ErdosLower.lean:55:def allEdges (n : ℕ) : Finset (Sym2 (Fin n)) := Finset.univ.filter fun e => ¬ e.IsDiag
Prelim/ErdosLower.lean:58:def edgesIn (S : Finset (Fin n)) : Finset (Sym2 (Fin n)) := S.sym2.filter fun e => ¬ e.IsDiag
Prelim/ErdosLower.lean:60:theorem edgesIn_subset (S : Finset (Fin n)) : edgesIn S ⊆ allEdges n := by
Prelim/ErdosLower.lean:65:theorem card_edgesIn (S : Finset (Fin n)) : #(edgesIn S) = (#S).choose 2 := by
Prelim/ErdosLower.lean:87:def graphOf (E : Finset (Sym2 (Fin n))) : SimpleGraph (Fin n) :=
Prelim/ErdosLower.lean:90:theorem isClique_graphOf_iff {E : Finset (Sym2 (Fin n))} {S : Finset (Fin n)} :
Prelim/ErdosLower.lean:112:theorem isClique_compl_graphOf_iff {E : Finset (Sym2 (Fin n))} {S : Finset (Fin n)} :
Prelim/ErdosLower.lean:136:theorem two_pow_lt_factorial_sq : ∀ m : ℕ, 3 ≤ m → 2 ^ (m + 2) < (m.factorial) ^ 2 := by
Prelim/ErdosLower.lean:147:theorem not_ramseyProp_of_le {m n : ℕ} (hm : 3 ≤ m) (hn : (n : ℝ) ≤ 2 ^ ((m : ℝ) / 2)) :
Prelim/ErdosLower.lean:240:theorem two_rpow_lt_ramsey {m : ℕ} (hm : 3 ≤ m) : (2 : ℝ) ^ ((m : ℝ) / 2) < ramsey m m := by
Basic.lean:26:def HasClique (G : SimpleGraph V) (k : ℕ) (X : Finset V) : Prop :=
Basic.lean:31:theorem HasClique.mono_set (h : HasClique G k X) (hXY : X ⊆ Y) : HasClique G k Y :=
Basic.lean:34:theorem HasClique.mono_graph (h : HasClique G k X) (hGH : G ≤ H) : HasClique H k X :=
Basic.lean:37:theorem hasClique_zero (G : SimpleGraph V) (X : Finset V) : HasClique G 0 X :=
… (30 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 1,80p Book/Final.lean; sed -n 50,130p Prelim/Binomial.lean; sed -n 115,200p Book/Partition.lean
```

**Output**

```
/-
# The output of the Book Algorithm

`book_algorithm`: the summary of Sections 3–8 used in Sections 9–14. If `χ` has no red `K_k`
and no blue `K_ℓ`, and `X, Y` are disjoint with red density `p₀ ≥ µ₀` between them, then running
the Book Algorithm we obtain `t` (red steps), `s` (density-boost steps) and `β` with
* `t < k`, `s < ℓ`, `1/k² ≤ β ≤ µ`;
* [Lemma 8.5] `s ≤ β t / (1 - β) + err85 k`;
* [Lemma 7.1 + the stopping rule] `|X| errX(k) µ^ℓ (1-µ)^t (β/µ)^s ≤ R(k, ℓ^{3/4})`;
* [Lemma 6.1 + the final book] `(p₀ - 2ε^{1/2})^{s+t} |Y| < R(k - t, ℓ)`.
-/
import ExponentialRamsey.Book.Sec8
import ExponentialRamsey.Book.NumericProof3

namespace ExponentialRamsey

open Finset Real Filter Config

universe u

/-- The final book: `A` together with a red `K_{k-t}` in `Y` would give a red `K_k`. -/
theorem final_book_bound {V : Type u} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
    {k ℓ : ℕ} (hred : G.CliqueFree k) (hblue : Gᶜ.CliqueFree ℓ) (C : Config G) {t : ℕ}
    (ht : t ≤ #C.A) : #C.Y < ramsey (k - t) ℓ := by
  classical
  by_contra h
  push Not at h
  rcases hasClique_of_ramsey_le G h with ⟨S, hSY, hS⟩ | ⟨S, -, hS⟩
  · -- `A ∪ S` is a red clique with at least `k` vertices
    have hdisj : Disjoint C.A S := (C.hYA.mono_left hSY).symm
    have hclique : G.IsClique ((C.A ∪ S : Finset V) : Set V) := by
      rw [Finset.coe_union, SimpleGraph.isClique_iff, Set.pairwise_union]
      refine ⟨C.redA, hS.isClique, fun a ha s hs _ => ?_⟩
      have := C.redXYA a ha s (Finset.mem_union_right _ (hSY hs))
      exact ⟨this, this.symm⟩
    have hcard : k ≤ #(C.A ∪ S) := by
      rw [Finset.card_union_of_disjoint hdisj, hS.card_eq]; omega
    exact absurd (card_lt_of_cliqueFree hred hclique) (not_lt.2 hcard)
  · exact hblue S hS

… (178 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 100,330p Diag/Sec11.lean
```

**Output**

```
have h3 : s * Real.log μ ≥ -(2 * E) := by
      rw [hlogμ]
      have : 0 ≤ Real.log (1 / μ) := Real.log_nonneg (by rw [le_div_iff₀ hμ]; linarith)
      nlinarith
    have h4 : s * Real.log (μ / β) ≤ s * (2 * Real.log k) := mul_le_mul_of_nonneg_left h1 hs.le
    have h5 : s * Real.log μ ≤ s * Real.log (μ * (s + t) / s) := mul_le_mul_of_nonneg_left h2 hs.le
    nlinarith

/-- The red and blue densities between disjoint nonempty sets add up to one. -/
theorem redDensity_add_compl {V : Type*} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    {X Y : Finset V} (hXY : Disjoint X Y) (hX : X.Nonempty) (hY : Y.Nonempty) :
    redDensity G X Y + redDensity Gᶜ X Y = 1 := by
  unfold redDensity redEdges
  have hXR : (0 : ℝ) < #X := by exact_mod_cast hX.card_pos
  have hYR : (0 : ℝ) < #Y := by exact_mod_cast hY.card_pos
  have : ∀ x ∈ X, #(redNbhd G x Y) + #(redNbhd Gᶜ x Y) = #Y := by
    intro x hx
    have h1 : Y.filter (Gᶜ.Adj x) = Y.filter (fun y => ¬ G.Adj x y) := by
      apply Finset.filter_congr
      intro y hy
      rw [SimpleGraph.compl_adj]
      have : x ≠ y := fun h => Finset.disjoint_left.1 hXY hx (h ▸ hy)
      simp [this]
    rw [redNbhd, redNbhd, h1, Finset.card_filter_add_card_filter_not]
  rw [← add_div, div_eq_one_iff_eq (by positivity), ← Nat.cast_add, ← Finset.sum_add_distrib,
    Finset.sum_congr rfl this, Finset.sum_const, smul_eq_mul]
  push_cast; ring

end ExponentialRamsey

namespace ExponentialRamsey

open Finset Real Filter

/-- The diagonal step: running the Book Algorithm (with `µ = 2/5`) on a colouring of `K_n`,
`n = R(k) - 1`, with no monochromatic `K_k` and red density at least `1/2` between two halves. -/
theorem sec11_core {η₁ : ℝ} (hη₁ : 0 < η₁) :
    ∀ᶠ k : ℕ in atTop, ∀ {V : Type} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
      G.CliqueFree k → Gᶜ.CliqueFree k → ∀ X Y : Finset V, Disjoint X Y → 1 / 2 ≤ redDensity G X Y →
      ∃ t s : ℕ, t < k ∧ (s : ℝ) ≤ 2 / 3 * t + η₁ * k ∧
… (191 more lines)
```

</details>

Picking up at Section 9 (the off-diagonal bound Theorem 1.1 still depends on). Reviewing the helper lemmas I'll build on.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -n -A6 "^theorem" Book/Asymptotic.lean | grep -v "^--$" | head -90; grep -n -B2 -A8 "log_one_sub_bound" Prelim/LogBounds.lean | head -30; grep -n -A6 "theorem hasClique_of_choose_le\|theorem hasClique_of_ramsey_le\|theorem compl_comap" Basic.lean
```

**Output**

```
17:theorem eventually_rpow_le {r : ℝ} (hr : r < 1) (c : ℝ) {η : ℝ} (hη : 0 < η) :
18-    ∀ᶠ k : ℕ in atTop, c * (k : ℝ) ^ r ≤ η * k := by
19-  filter_upwards [eventually_ge_rpow (r := 1 - r) (c := c / η) (by linarith),
20-    eventually_ge_atTop 1] with k hk hk1
21-  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk1
22-  have e : (k : ℝ) = (k : ℝ) ^ r * (k : ℝ) ^ (1 - r) := by
23-    rw [← Real.rpow_add hk0]; norm_num
31:theorem eventually_log_rpow_le {r : ℝ} (hr : r < 1) (c : ℝ) {η : ℝ} (hη : 0 < η) :
32-    ∀ᶠ k : ℕ in atTop, c * (k : ℝ) ^ r * Real.log k ≤ η * k := by
33-  have hs : 0 < (1 - r) / 2 := by linarith
34-  filter_upwards [eventually_log_le_rpow (r := (1 - r) / 2) (c := 1) hs one_pos,
35-    eventually_rpow_le (r := r + (1 - r) / 2) (by linarith) (|c|) hη,
36-    eventually_ge_atTop 1] with k hlog hk hk1
37-  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk1
49:theorem exp_neg_two_mul_le' {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1 / 2) : exp (-(2 * x)) ≤ 1 - x := by
50-  have := exp_neg_two_mul_le h0 h1; rwa [neg_mul] at this
51-
52:theorem errX_ge {η : ℝ} (hη : 0 < η) : ∀ᶠ k : ℕ in atTop, exp (-(η * k)) ≤ errX k := by
53-  have hη6 : 0 < η / 6 := by linarith
54-  filter_upwards [eventually_ge_atTop 2, eventually_uu_le (1 / 16) (by norm_num),
55-    eventually_rpow_le (r := 3 / 4) (by norm_num) (Real.log 2 + 2) hη6,
56-    eventually_log_rpow_le (r := 15 / 16) (by norm_num) 20 hη6,
57-    eventually_log_rpow_le (r := 3 / 4) (by norm_num) 2 hη6,
58-    eventually_rpow_le (r := 15 / 16) (by norm_num) 12 hη6,
129:theorem err85_le {η : ℝ} (hη : 0 < η) : ∀ᶠ k : ℕ in atTop, Context.err85 k ≤ η * k := by
130-  have hη5 : 0 < η / 5 := by linarith
131-  filter_upwards [eventually_ge_atTop 2, eventually_uu_le (1 / 16) (by norm_num),
132-    eventually_rpow_le (r := 7 / 8) (by norm_num) 16 hη5,
133-    eventually_log_rpow_le (r := 1 / 4) (by norm_num) 4 hη5,
134-    eventually_rpow_le (r := 0) (by norm_num) 4 hη5,
135-    eventually_rpow_le (r := 15 / 16) (by norm_num) 3 hη5] with k hk2 hu h1 h2 h3 h4
187:theorem err85_le_explicit :
188-    ∀ᶠ k : ℕ in atTop, Context.err85 k ≤ 20 * (k : ℝ) ^ (15 / 16 : ℝ) * (1 + Real.log k) := by
189-  filter_upwards [eventually_ge_atTop 2, eventually_uu_le (1 / 16) (by norm_num)] with k hk2 hu
190-  have hk1 : 1 ≤ k := by omega
191-  have hk0 : (0 : ℝ) < k := by
192-    have : (2 : ℝ) ≤ k := by exact_mod_cast hk2
193-    linarith
250:theorem err85_nonneg : ∀ᶠ k : ℕ in atTop, 0 ≤ Context.err85 k := by
251-  filter_upwards [eventually_ge_atTop 1, eventually_uu_le (1 / 16) (by norm_num)] with k hk1 hu
… (79 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -n -B3 -A6 "def redNbhd\|def redEdges\|def redDensity\|def blueNbhd" Book/Defs.lean; grep -rn "theorem redDensity_le_one\|theorem redDensity_nonneg" . | head; grep -n "variable\|^namespace\|^section" Book/Defs.lean | head
```

**Output**

```
33-variable {V : Type*} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
34-
35-/-- `N_R(x) ∩ S`: the red neighbours of `x` in `S`. -/
36:def redNbhd (x : V) (S : Finset V) : Finset V := S.filter (G.Adj x)
37-
38-/-- `N_B(x) ∩ S`: the blue neighbours of `x` in `S`. -/
39:def blueNbhd (x : V) (S : Finset V) : Finset V := S.filter (Gᶜ.Adj x)
40-
41-/-- `e_R(X, Y)`: the number of red edges between `X` and `Y` (counted as ordered pairs
42-`(x, y) ∈ X × Y`, which is the paper's convention for disjoint `X`, `Y`). -/
43:def redEdges (X Y : Finset V) : ℕ := ∑ x ∈ X, #(redNbhd G x Y)
44-
45-/-- The density of red edges between `X` and `Y`. -/
46:noncomputable def redDensity (X Y : Finset V) : ℝ := redEdges G X Y / (#X * #Y)
47-
48-variable {G}
49-
50-@[simp] theorem mem_redNbhd {x y : V} {S : Finset V} : y ∈ redNbhd G x S ↔ y ∈ S ∧ G.Adj x y :=
51-  Finset.mem_filter
52-
./Book/Density.lean:26:theorem redDensity_nonneg (X Y : Finset V) : 0 ≤ redDensity G X Y := by
./Book/Density.lean:29:theorem redDensity_le_one (X Y : Finset V) : redDensity G X Y ≤ 1 := by
27:namespace ExponentialRamsey
31:section Neighbourhoods
33:variable {V : Type*} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
48:variable {G}
67:section Parameters
86:section Weights
88:variable {V : Type*} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
100:section Config
102:variable {V : Type*} [DecidableEq V]
124:namespace Config
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && grep -rn "theorem pow_le_choose\|theorem choose_le_pow\|le_choose\b\|theorem add_pow_le_pow_mul_pow_of_sq_le_sq\|four_pow_le_two_mul_add_one_mul_central_binom" .lake/packages/mathlib/Mathlib/Combinatorics/ .lake/packages/mathlib/Mathlib/Data/Nat/Choose/ | head; grep -rn "theorem subtype_map_of_mem\|theorem filter_map\b\|theorem map_filter\b\|theorem card_subtype …
```

**Output**

```
.lake/packages/mathlib/Mathlib/Data/Nat/Choose/Central.lean:133:theorem four_pow_le_two_mul_add_one_mul_central_binom (n : ℕ) :
.lake/packages/mathlib/Mathlib/Data/Nat/Choose/Basic.lean:353:theorem choose_le_choose {a b : ℕ} (c : ℕ) (h : a ≤ b) : choose a c ≤ choose b c :=
.lake/packages/mathlib/Mathlib/Data/Nat/Choose/Basic.lean:356:theorem choose_mono (b : ℕ) : Monotone fun a => choose a b := fun _ _ => choose_le_choose b
.lake/packages/mathlib/Mathlib/Data/Nat/Choose/Bounds.lean:25:* `Nat.pow_le_choose`: `(n + 1 - r)^r / r! ≤ n.choose r`. Beware of the fishy ℕ-subtraction.
.lake/packages/mathlib/Mathlib/Data/Nat/Choose/Bounds.lean:36:theorem choose_le_pow_div (r n : ℕ) : (n.choose r : α) ≤ (n ^ r : α) / r ! := by
.lake/packages/mathlib/Mathlib/Data/Nat/Choose/Bounds.lean:74:theorem pow_le_choose (r n : ℕ) : ((n + 1 - r : ℕ) ^ r : α) / r ! ≤ n.choose r := by
.lake/packages/mathlib/Mathlib/Data/Finset/Card.lean:275:theorem card_subtype (p : α → Prop) [DecidablePred p] (s : Finset α) :
.lake/packages/mathlib/Mathlib/Data/Finset/Image.lean:169:theorem filter_map {p : β → Prop} [DecidablePred p] :
.lake/packages/mathlib/Mathlib/Data/Finset/Image.lean:189:theorem map_filter {f : α ≃ β} {p : α → Prop} [DecidablePred p] :
.lake/packages/mathlib/Mathlib/Data/Finset/Image.lean:657:theorem subtype_map_of_mem {p : α → Prop} [DecidablePred p] {s : Finset α} (h : ∀ x ∈ s, p x) :
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 1,30p ExponentialRamsey/Book/Partition.lean; sed -n 20,60p ExponentialRamsey/Basic.lean; sed -n 1,40p ExponentialRamsey/Book/Density.lean
```

**Output**

```
/-
# Choosing the initial sets `X` and `Y`

In Sections 9–13 the paper chooses "disjoint sets of vertices `X` and `Y` with
`|X|, |Y| ≥ ⌊n/2⌋` and `e_R(X,Y)/(|X||Y|) ≥ p`", where `p` is the density of red edges of the
colouring. We prove that such a partition exists by averaging over all `X` of size `⌊n/2⌋`.

`exists_partition`: if `∑_{u ∈ U} |N_R(u) ∩ U| ≥ c |U| (|U| - 1)` (i.e. the red density in `U`
is at least `c`), then `U = X ⊔ Y` with `|X| = ⌊|U|/2⌋` and red density at least `c` between
`X` and `Y`.
-/
import ExponentialRamsey.Book.Defs

namespace ExponentialRamsey

open Finset Real

variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

/-- The number of `a`-subsets of `U` containing `x` but not `y` (for `x ≠ y` in `U`). -/
theorem card_powersetCard_mem_not_mem {U : Finset V} {x y : V} (hx : x ∈ U) (hy : y ∈ U)
    (hxy : x ≠ y) {a : ℕ} (ha : 1 ≤ a) :
    #((U.powersetCard a).filter fun X => x ∈ X ∧ y ∉ X) = (#U - 2).choose (a - 1) := by
  have hsub : ((U.erase x).erase y).powersetCard (a - 1) =
      ((U.powersetCard a).filter fun X => x ∈ X ∧ y ∉ X).image (·.erase x) := by
    ext Z
    simp only [Finset.mem_powersetCard, Finset.mem_image, Finset.mem_filter]
    constructor
    · rintro ⟨hZ, hZc⟩
      have hxZ : x ∉ Z := fun h => by

section HasClique

variable {V : Type*} [DecidableEq V]

/-- `HasClique G k X`: the set `X` contains a `k`-clique of `G`. -/
def HasClique (G : SimpleGraph V) (k : ℕ) (X : Finset V) : Prop :=
  ∃ s ⊆ X, G.IsNClique k s

variable {G H : SimpleGraph V} {k : ℕ} {X Y : Finset V}
… (71 more lines)
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/OffDiag/Restrict.lean</summary>

```lean
/-
# Tools for Sections 9 and 10

* Restricting a colouring to a set of vertices `U` (as a graph on the subtype `↥U`), which
  preserves red densities and turns "no red `K_k` inside `U`" into `CliqueFree k`.
* Blue "Erdős–Szekeres" steps: the common blue neighbourhood of a blue clique `S`, and how a
  blue clique inside it extends `S`.
* Binomial identities and bounds:
  `C(k + ℓ - m - 1, ℓ - m - 1) (k + ℓ - m) = C(k + ℓ - m, ℓ - m) (ℓ - m)` and
  `C(k + r, r) ≥ ((k + r)/r)^r`.
-/
import ExponentialRamsey.Book.Final
import ExponentialRamsey.Book.Partition

namespace ExponentialRamsey

open Finset Real

section Restrict

variable {V : Type*} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (U : Finset V)

/-- The colouring restricted to `U`, as a graph on the subtype `↥U`. -/
abbrev restr : SimpleGraph {x // x ∈ U} := G.comap (Function.Embedding.subtype (· ∈ U))

instance restr_decRel : DecidableRel (restr G U).Adj := fun a b =>
  inferInstanceAs (Decidable (G.Adj a b))

variable {G U}

theorem map_subtype_eq {X : Finset V} (hX : X ⊆ U) :
    (X.subtype (· ∈ U)).map (Function.Embedding.subtype (· ∈ U)) = X :=
  Finset.subtype_map_of_mem fun _ hx => hX hx

theorem card_subtype_eq {X : Finset V} (hX : X ⊆ U) : #(X.subtype (· ∈ U)) = #X := by
  conv_rhs => rw [← map_subtype_eq hX]
  rw [Finset.card_map]

theorem redNbhd_restr {Y : Finset V} (hY : Y ⊆ U) (x : {x // x ∈ U}) :
    #(redNbhd (restr G U) x (Y.subtype (· ∈ U))) = #(redNbhd G x Y) := by
  have : (redNbhd (restr G U) x (Y.subtype (· ∈ U))).map (Function.Embedding.subtype (· ∈ U)) =
      redNbhd G x Y := by
    unfold redNbhd
    conv_rhs => rw [← map_subtype_eq hY]
    rw [Finset.filter_map]
    rfl
  rw [← this, Finset.card_map]

theorem redEdges_restr {X Y : Finset V} (hX : X ⊆ U) (hY : Y ⊆ U) :
    redEdges (restr G U) (X.subtype (· ∈ U)) (Y.subtype (· ∈ U)) = redEdges G X Y := by
  unfold redEdges
  conv_rhs => rw [← map_subtype_eq hX]
  rw [Finset.sum_map]
  exact Finset.sum_congr rfl fun x _ => redNbhd_restr hY x

theorem redDensity_restr {X Y : Finset V} (hX : X ⊆ U) (hY : Y ⊆ U) :
    redDensity (restr G U) (X.subtype (· ∈ U)) (Y.subtype (· ∈ U)) = redDensity G X Y := by
  unfold redDensity
  rw [redEdges_restr hX hY, card_subtype_eq hX, card_subtype_eq hY]

… (176 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && cat tools/check.sh | head -20; MAXLINES=60 tools/check.sh ExponentialRamsey.OffDiag.Restrict 2>&1 | tail -60
```

**Output**

```
#!/usr/bin/env bash
# Build one module (or the whole library) and print only errors and sorry warnings.
# Usage: tools/check.sh [ExponentialRamsey.Basic]
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export PATH="$HOME/.elan/bin:$PATH"
cd "$ROOT/lean"
lake build "$@" 2>&1 | grep -vE "module system|^⚠|^✔|^info:" \
  | grep -E -A12 "error|sorry|Build completed|failed" | head -${MAXLINES:-80}
Command did not complete within its 120s timeout and was moved to the background (ID: bn77mq4b1). Output is being written to: /tmp/claude-0/-home-user-Final-Project/3aa0b9ee-a918-5bef-a37c-c0170f258077/tasks/bn77mq4b1.output. You will be notified when it completes. If it is still running after 30m in the background, it will be stopped and you will be notified. It is running now: do not start a sec …
Session cwd remains /home/user/Final_Project/lean; directory changes made by the backgrounded command do not apply to subsequent commands.
```

</details>

Building the new restriction/blue-step helper file; meanwhile drafting Lemmas 9.3 and 9.5.

<details><summary>⚙️ <b>Bash</b> — Ran a command ❌</summary>

```bash
sleep 60; cat /tmp/claude-0/-home-user-Final-Project/3aa0b9ee-a918-5bef-a37c-c0170f258077/tasks/bn77mq4b1.output
```

**Output**

```
<tool_use_error>Blocked: sleep 60 followed by: cat /tmp/claude-0/-home-user-Final-Project/3aa0b9ee-a918-5bef-a37c-c0170f258077/tasks/bn77mq4b1.output. To wait for a condition, use Monitor with an until-loop (e.g. `until <check>; do sleep 2; done`). To wait for a command you started, use run_in_background: true. Do not chain shorter sleeps to work around this block.</tool_use_error>
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cat /tmp/claude-0/-home-user-Final-Project/3aa0b9ee-a918-5bef-a37c-c0170f258077/tasks/bn77mq4b1.output
```

**Output**

```
#!/usr/bin/env bash
# Build one module (or the whole library) and print only errors and sorry warnings.
# Usage: tools/check.sh [ExponentialRamsey.Basic]
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export PATH="$HOME/.elan/bin:$PATH"
cd "$ROOT/lean"
lake build "$@" 2>&1 | grep -vE "module system|^⚠|^✔|^info:" \
  | grep -E -A12 "error|sorry|Build completed|failed" | head -${MAXLINES:-80}
error: ExponentialRamsey/OffDiag/Restrict.lean:110:42: Function expected at
  G.loopless
but this term has type
  Std.Irrefl G.Adj

Note: Expected a function because this term is being applied to the argument
  u
warning: ExponentialRamsey/OffDiag/Restrict.lean:134:2: `push_neg` has been deprecated. Prefer using `push Not` instead.
If you'd rather continue using `push_neg` in your project, you can implement it as follows:
ˋˋˋ
open Lean.Parser.Tactic in
macro "push_neg" cfg:optConfig loc:(location)? : tactic =>
  `(tactic| push $cfg:optConfig Not $[$loc]?)
--
error: ExponentialRamsey/OffDiag/Restrict.lean:150:4: `ExponentialRamsey.commonBlue` has already been declared
error: ExponentialRamsey/OffDiag/Restrict.lean:153:44: Type mismatch
  univ
has type
  Finset ?m.9
but is expected to have type
  Finset V → Finset V
error: ExponentialRamsey/OffDiag/Restrict.lean:156:63: failed to synthesize instance of type class
  Membership V (Finset V → Finset V)

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
error: ExponentialRamsey/OffDiag/Restrict.lean:158:10: Function expected at
  (mem_filter.mp ?m.24).right
but this term has type
  ?m.18 ?m.21

Note: Expected a function because this term is being applied to the argument
  y
… (30 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -rn "commonBlue" ExponentialRamsey --include=*.lean | grep -v OffDiag/Restrict | head -5; grep -rn "loopless" ExponentialRamsey | head -3
```

**Output**

```
ExponentialRamsey/Book/Sec4.lean:134:def commonBlue (S X' : Finset V) : Finset V := X'.filter fun v => ∀ s ∈ S, Gᶜ.Adj s v
ExponentialRamsey/Book/Sec4.lean:137:theorem sum_card_commonBlue (U X' : Finset V) (b : ℕ) :
ExponentialRamsey/Book/Sec4.lean:138:    ∑ S ∈ U.powersetCard b, #(commonBlue G S X') =
ExponentialRamsey/Book/Sec4.lean:140:  have h1 : ∀ S : Finset V, #(commonBlue G S X') =
ExponentialRamsey/Book/Sec4.lean:245:  -- The average of `|commonBlue S X'|` over the `C(a,b)` subsets `S`
ExponentialRamsey/OffDiag/Restrict.lean:110:    · rintro ⟨hy, hadj⟩; exact ⟨⟨fun h => G.loopless u (h ▸ hadj), hy⟩, hadj⟩
ExponentialRamsey/OffDiag/Restrict.lean:159:  exact Gᶜ.loopless y this
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
f=ExponentialRamsey/OffDiag/Restrict.lean && sed -i 's/commonBlue/blueCore/g; s/exact ⟨⟨fun h => G.loopless u (h ▸ hadj), hy⟩, hadj⟩/exact ⟨⟨fun h => by subst h; exact G.irrefl hadj, hy⟩, hadj⟩/; s/exact Gᶜ.loopless y this/exact Gᶜ.irrefl this/; s/push_neg at hne/push Not at hne/' $f && timeout 600 ../tools/check.sh ExponentialRamsey.OffDiag.Restrict 2>&1 | tail -40
```

**Output**

```
error: ExponentialRamsey/OffDiag/Restrict.lean:184:26: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  (?m.84 ∪ ?m.85).Pairwise ?m.83
in the target expression
  Gᶜ.IsClique (↑S ∪ ↑T)

case refine_1
V : Type u_1
inst✝² : DecidableEq V
inst✝¹ : Fintype V
G : SimpleGraph V
inst✝ : DecidableRel G.Adj
S : Finset V
hS : Gᶜ.IsClique ↑S
--
error: ExponentialRamsey/OffDiag/Restrict.lean:199:12: Unknown constant `Nat.succ_mul_choose_eq`
error: ExponentialRamsey/OffDiag/Restrict.lean:198:58: unsolved goals
k ℓ m : ℕ
hm : m < ℓ
⊢ ↑((k + (ℓ - (m + 1))).choose (ℓ - (m + 1))) * ↑(k + (ℓ - m)) = ↑((k + (ℓ - m)).choose (ℓ - m)) * ↑(ℓ - m)
error: ExponentialRamsey/OffDiag/Restrict.lean:213:14: Unknown constant `Nat.succ_mul_choose_eq`
Some required targets logged failures:
- ExponentialRamsey.OffDiag.Restrict
error: build failed
[This command modified 1 file you've previously read: ExponentialRamsey/OffDiag/Restrict.lean. Call Read before editing.]
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -rn "theorem succ_mul_choose_eq\|theorem add_one_mul_choose_eq" .lake/packages/mathlib/Mathlib/Data/Nat/Choose/Basic.lean; grep -n "Set.pairwise_union\|isClique_iff" ExponentialRamsey/Book/Final.lean
```

**Output**

```
133:theorem add_one_mul_choose_eq : ∀ n k, (n + 1) * choose n k = choose (n + 1) (k + 1) * (k + 1)
32:      rw [Finset.coe_union, SimpleGraph.isClique_iff, Set.pairwise_union]
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
f=ExponentialRamsey/OffDiag/Restrict.lean && sed -i 's/Nat.succ_mul_choose_eq/Nat.add_one_mul_choose_eq/g; s/  · rw \[Finset.coe_union, Set.pairwise_union\]/  · rw [Finset.coe_union, SimpleGraph.isClique_iff, Set.pairwise_union]/' $f && timeout 600 ../tools/check.sh ExponentialRamsey.OffDiag.Restrict 2>&1 | tail -40
```

**Output**

```
error: ExponentialRamsey/OffDiag/Restrict.lean:217:12: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  (k + (r + 1)) * (k + r).choose r
in the target expression
  ↑((k + (r + 1)).choose (r + 1) * (r + 1)) = ↑((k + r + 1) * (k + r).choose r)

k r : ℕ
ih : (↑(k + r) / ↑r) ^ r ≤ ↑((k + r).choose r)
hr : r > 0
hrR : 0 < ↑r
h : (k + (r + 1)) * (k + r).choose r = (k + (r + 1)).choose (r + 1) * (r + 1)
⊢ ↑((k + (r + 1)).choose (r + 1) * (r + 1)) = ↑((k + r + 1) * (k + r).choose r)
Some required targets logged failures:
- ExponentialRamsey.OffDiag.Restrict
error: build failed
[This command modified 1 file you've previously read: ExponentialRamsey/OffDiag/Restrict.lean. Call Read before editing.]
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
f=ExponentialRamsey/OffDiag/Restrict.lean && python3 - <<'EOF'
f="ExponentialRamsey/OffDiag/Restrict.lean"
s=open(f).read()
s=s.replace("""        rw [h]; ring_nf""","""        rw [← h, show k + r + 1 = k + (r + 1) by omega]""")
open(f,"w").write(s)
EOF
timeout 600 ../tools/check.sh ExponentialRamsey.OffDiag.Restrict 2>&1 | tail -30
```

**Output**

```
Build completed successfully (18448 jobs).
```

</details>

Section 9 helper file compiles. Now writing Lemmas 9.3 and 9.5 (the numerical core of Section 9).

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/OffDiag/Sec9a.lean</summary>

```lean
/-
# Section 9, part 1: Lemmas 9.3 and 9.5

We state these lemmas about the output `(t, s, β)` of the Book Algorithm (`book_algorithm`),
run with `µ = γ = ℓ/(k+ℓ)` on sets `X`, `Y` of sizes `x`, `y` with `e^{-δk} C(k+ℓ, ℓ) ≤ 6x, 6y`
(in the paper: `|X|, |Y| ≥ ⌊n/2⌋` and `n ≥ e^{-δk} C(k+ℓ, ℓ)`; the constant 6 absorbs the
rounding and the case `n = R(k,ℓ) - 1` in Theorem 9.1).

* [paper: Fact 9.4] in the form `1 ≤ e² k ℓ C(k+ℓ, ℓ) γ^ℓ (1-γ)^k`.
* [paper: Lemma 9.3] `t ≥ 2k/3`, for `γ₀ ≤ γ ≤ 1/5`, `δ ≤ γ/20` and `δ ≤ 1/200`.
* [paper: Lemma 9.5] `|Y| (p₀ - 2ε^{1/2})^{s+t} ≥ e^{Φ} C(k-t+ℓ, ℓ)`, where
  `Φ = -δk - θk + (γt/(1-γ)) log(1-γ-η) + t log((1-γ-η)/(1-γ)) + γt²/(2k)` and `θ > 0` is
  arbitrary (this is the paper's `o(k)`).
-/
import ExponentialRamsey.OffDiag.Restrict
import ExponentialRamsey.Book.Asymptotic
import ExponentialRamsey.Prelim.Binomial

namespace ExponentialRamsey

open Finset Real Filter

/-- [paper: Fact 9.4] `C(k+ℓ, ℓ) ≥ 2^{o(k)} γ^{-ℓ} (1-γ)^{-k}`, in the form
`1 ≤ e² k ℓ C(k+ℓ, ℓ) γ^ℓ (1-γ)^k` with `γ = ℓ/(k+ℓ)`. -/
theorem fact_9_4_mul {k ℓ : ℕ} (hk : 1 ≤ k) (hℓ : 1 ≤ ℓ) :
    1 ≤ exp 2 * k * ℓ * (k + ℓ).choose ℓ * ((ℓ : ℝ) / (k + ℓ)) ^ ℓ *
      (1 - (ℓ : ℝ) / (k + ℓ)) ^ k := by
  have h := fact_9_4 hk hℓ
  have hkR : (0 : ℝ) < k := by exact_mod_cast hk
  have hℓR : (0 : ℝ) < ℓ := by exact_mod_cast hℓ
  have hN : (0 : ℝ) < (k : ℝ) + ℓ := by positivity
  have e1 : 1 - (ℓ : ℝ) / (k + ℓ) = k / (k + ℓ) := by field_simp; ring
  rw [e1, div_pow, div_pow]
  push_cast at h
  rw [div_le_iff₀ (by positivity)] at h
  have e2 : exp 2 * k * ℓ * ((k + ℓ).choose ℓ : ℝ) * ((ℓ : ℝ) ^ ℓ / ((k : ℝ) + ℓ) ^ ℓ) *
      ((k : ℝ) ^ k / ((k : ℝ) + ℓ) ^ k) =
      exp 2 * k * ℓ * ((k + ℓ).choose ℓ : ℝ) * ((ℓ : ℝ) ^ ℓ * (k : ℝ) ^ k) /
        ((k : ℝ) + ℓ) ^ (k + ℓ) := by
    rw [pow_add]; field_simp
  rw [e2, le_div_iff₀ (by positivity)]
  linarith

/-- `β log(γ/β) ≤ γ/e` for `β > 0`. -/
theorem mul_log_div_le {β γ : ℝ} (hβ : 0 < β) (hγ : 0 < γ) :
    β * Real.log (γ / β) ≤ γ * exp (-1) := by
  have h := Real.log_le_sub_one_of_pos (show 0 < γ / β * exp (-1) by positivity)
  rw [Real.log_mul (by positivity) (exp_pos _).ne', Real.log_exp] at h
  have : β * (Real.log (γ / β) - 1) ≤ β * (γ / β * exp (-1) - 1) :=
    mul_le_mul_of_nonneg_left (by linarith) hβ.le
  have e : β * (γ / β * exp (-1) - 1) = γ * exp (-1) - β := by field_simp
  linarith

theorem exp_neg_one_lt : exp (-1) < 0.36788 := by
  rw [Real.exp_neg, inv_lt_comm₀ (exp_pos 1) (by norm_num)]
  have := Real.exp_one_gt_d9
  linarith

/-- The numerical heart of Lemma 9.3: if `γ(k - t) ≤ t γ e^{-1}/(1-γ) + δk + 4θk` then
`t ≥ 2k/3`. -/
… (173 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
timeout 900 ../tools/check.sh ExponentialRamsey.OffDiag.Sec9a 2>&1 | tail -60
```

**Output**

```
error: ExponentialRamsey/OffDiag/Sec9a.lean:82:45: unsolved goals
γ₀ γ δ θ k t : ℝ
hγ₀ : 0 < γ₀
hθ : 4 * θ < min γ₀ (1 / 10) / 400
hk : 0 < k
hγ₀γ : γ₀ ≤ γ
hγ : γ ≤ 1 / 5
hδ1 : δ ≤ γ / 20
hδ2 : δ ≤ 1 / 200
ht0 : 0 ≤ t
hlt : t < 2 * k / 3
he : rexp (-1) < 0.36788
he0 : 0 < rexp (-1)
--
error: ExponentialRamsey/OffDiag/Sec9a.lean:230:4: linarith failed to find a contradiction
γ₀ : ℝ
hγ₀ : 0 < γ₀
θ : ℝ := min γ₀ (1 / 10) / 2000
hθ : θ = min γ₀ (1 / 10) / 2000
hθ0 : 0 < θ
hθ4 : 4 * θ < min γ₀ (1 / 10) / 400
k : ℕ
herrX : rexp (-(θ * ↑k)) ≤ errX k
hR34 : ∀ ℓ ≤ k, ↑(ramsey k (ell34 ℓ)) ≤ rexp (θ * ↑k)
hE : Context.err85 k * (4 * log ↑k + 2) ≤ θ * ↑k
hE0 : 0 ≤ Context.err85 k
hk1 : 1 ≤ k
--
failed
Some required targets logged failures:
- ExponentialRamsey.OffDiag.Sec9a
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="ExponentialRamsey/OffDiag/Sec9a.lean"
s=open(f).read()
s=s.replace("""    have hWe : W * (1 - γ) = γ * exp (-1) := by rw [hW]; field_simp""","""    have hWe : W * (1 - γ) = γ * exp (-1) := by
      rw [hW]; exact div_mul_cancel₀ _ (by linarith : (1 - γ) ≠ 0)""")
s=s.replace("""    have : γ * (k - t) ≤ -Real.log (1 - γ) * (k - t) := mul_le_mul_of_nonneg_right (by linarith) hktR
    nlinarith""","""    have : γ * (k - t) ≤ -Real.log (1 - γ) * (k - t) := mul_le_mul_of_nonneg_right (by linarith) hktR
    push_cast at hlog
    have e3 : (s : ℝ) * (Real.log β - Real.log γ) = -(s * Real.log (γ / β)) := by rw [hlogγβ']; ring
    have e4 : -Real.log (1 - γ) * (k - t) = -((k - t) * Real.log (1 - γ)) := by ring
    linarith""")
open(f,"w").write(s)
EOF
timeout 900 ../tools/check.sh ExponentialRamsey.OffDiag.Sec9a 2>&1 | tail -60
```

**Output**

```
Build completed successfully (18454 jobs).
```

</details>

Lemma 9.3 is proved. Now Lemma 9.5 (lower bound on |Y| at the end of the algorithm).

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/OffDiag/Sec9b.lean</summary>

```lean
/-
# Section 9, part 2: Lemma 9.5

[paper: Lemma 9.5] If `n ≥ e^{-δk} C(k+ℓ, ℓ)` and `p₀ ≥ 1 - γ - η ≥ 1/2`, then at the end of the
Book Algorithm (run with `µ = γ`)
`|Y| ≥ e^{-δk + o(k)} (1-γ-η)^{γt/(1-γ)} ((1-γ-η)/(1-γ))^t exp(γt²/(2k)) C(k-t+ℓ, ℓ)`.

In the formal statement `|Y| (p₀ - 2ε^{1/2})^{s+t}` (the quantity bounded in `book_algorithm`)
takes the place of the final `|Y|` (Lemma 6.1), `y` is the initial size of `Y`, and the `o(k)`
is `-θk` for an arbitrary `θ > 0`.
-/
import ExponentialRamsey.OffDiag.Sec9a

namespace ExponentialRamsey

open Finset Real Filter

/-- [paper: Lemma 9.5] -/
theorem lemma_9_5 {θ : ℝ} (hθ : 0 < θ) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, ∀ γ δ η : ℝ, γ = (ℓ : ℝ) / (k + ℓ) → 0 ≤ η → 1 / 2 ≤ 1 - γ - η →
      ∀ t s : ℕ, ∀ β p y : ℝ, t ≤ k → s ≤ k → 0 < β → β ≤ γ →
        (s : ℝ) ≤ β / (1 - β) * t + Context.err85 k → 1 - γ - η ≤ p → p ≤ 1 →
        exp (-(δ * k)) * (k + ℓ).choose ℓ ≤ 6 * y →
        exp (-(δ * k) - θ * k + γ * t / (1 - γ) * Real.log (1 - γ - η) +
            t * Real.log ((1 - γ - η) / (1 - γ)) + γ * t ^ 2 / (2 * k)) *
          (k - t + ℓ).choose ℓ ≤ (p - 2 * eps k ^ (1 / 2 : ℝ)) ^ (s + t) * y := by
  set θ₁ := θ / 3 with hθ₁
  have hθ₁0 : 0 < θ₁ := by positivity
  filter_upwards [pow_sub_eps_ge (μ₀ := 1 / 2) (by norm_num) hθ₁0, err85_mul_log_le hθ₁0,
    err85_nonneg, eventually_ge_atTop 1,
    eventually_rpow_le (r := 0) (by norm_num) (1 / 2 + Real.log 6) hθ₁0] with
    k hpow hE hE0 hk1 hconst
  simp only [Real.rpow_zero, mul_one] at hconst
  intro ℓ γ δ η hγ hη hq t s β p y htk hsk hβ0 hβγ hs hp hp1 hn
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have hk0 : (0 : ℝ) < k := by linarith
  have hγ0 : 0 ≤ γ := by rw [hγ]; positivity
  have hγ1 : γ < 1 := by linarith
  set q := 1 - γ - η with hqdef
  have hq0 : 0 < q := by linarith
  have hq1 : q ≤ 1 := by linarith
  have hlogq : Real.log q ≤ 0 := Real.log_nonpos hq0.le hq1
  have hlogq2 : -Real.log 2 ≤ Real.log q := by
    rw [← Real.log_inv]; exact Real.log_le_log (by norm_num) (by linarith)
  have hlog2 : Real.log 2 ≤ 2 := by have := Real.log_two_lt_d9; linarith
  -- step 1: `(p - 2ε^{1/2})^{s+t} ≥ p^{s+t} e^{-θ₁ k} ≥ q^{s+t} e^{-θ₁ k}`
  have h1 := hpow p (by linarith) hp1 (s + t) (by omega)
  have h2 : q ^ (s + t) ≤ p ^ (s + t) := pow_le_pow_left₀ hq0.le hp (s + t)
  -- step 2: `(s + t) log q ≥ γt/(1-γ) log q - θ₁ k + t log q`
  have h3 : γ * t / (1 - γ) * Real.log q - θ₁ * k + t * Real.log q ≤ ((s + t : ℕ) : ℝ) * Real.log q := by
    have hsγ : (s : ℝ) ≤ γ * t / (1 - γ) + Context.err85 k := by
      have : β / (1 - β) * t ≤ γ * t / (1 - γ) := by
        rw [div_mul_eq_mul_div, div_le_div_iff₀ (by linarith) (by linarith)]
        have ht0 : (0 : ℝ) ≤ t := Nat.cast_nonneg _
        nlinarith [mul_nonneg ht0 (sub_nonneg.2 hβγ)]
      linarith
    have ha : (γ * t / (1 - γ) + Context.err85 k) * Real.log q ≤ s * Real.log q :=
      mul_le_mul_of_nonpos_right hsγ hlogq
    have hb : -(θ₁ * k) ≤ Context.err85 k * Real.log q := by
      have hlk : 0 ≤ Real.log k := Real.log_nonneg hkR
… (50 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
timeout 900 ../tools/check.sh ExponentialRamsey.OffDiag.Sec9b 2>&1 | tail -60
```

**Output**

```
The `ring` tactic failed to close the goal. Use `ring_nf` to obtain a normal form.
    
  Note that `ring` works primarily in *commutative* rings. If you have a noncommutative ring, abelian group or module, consider using `noncomm_ring`, `abel` or `module` instead.
error: ExponentialRamsey/OffDiag/Sec9b.lean:72:46: unsolved goals
θ : ℝ
hθ : 0 < θ
θ₁ : ℝ := θ / 3
hθ₁ : θ₁ = θ / 3
hθ₁0 : 0 < θ₁
k : ℕ
hpow : ∀ (p : ℝ), 1 / 2 ≤ p → p ≤ 1 → ∀ n ≤ 2 * k, p ^ n * rexp (-(θ₁ * ↑k)) ≤ (p - 2 * eps k ^ (1 / 2)) ^ n
hE : Context.err85 k * (4 * log ↑k + 2) ≤ θ₁ * ↑k
hE0 : 0 ≤ Context.err85 k
hk1 : 1 ≤ k
hconst : 1 / 2 + log 6 ≤ θ₁ * ↑k
ℓ : ℕ
--
  The `ring` tactic failed to close the goal. Use `ring_nf` to obtain a normal form.
    
  Note that `ring` works primarily in *commutative* rings. If you have a noncommutative ring, abelian group or module, consider using `noncomm_ring`, `abel` or `module` instead.
error: ExponentialRamsey/OffDiag/Sec9b.lean:92:4: unsolved goals
case e_a
θ : ℝ
hθ : 0 < θ
θ₁ : ℝ := θ / 3
hθ₁ : θ₁ = θ / 3
hθ₁0 : 0 < θ₁
k : ℕ
hpow : ∀ (p : ℝ), 1 / 2 ≤ p → p ≤ 1 → ∀ n ≤ 2 * k, p ^ n * rexp (-(θ₁ * ↑k)) ≤ (p - 2 * eps k ^ (1 / 2)) ^ n
hE : Context.err85 k * (4 * log ↑k + 2) ≤ θ₁ * ↑k
hE0 : 0 ≤ Context.err85 k
hk1 : 1 ≤ k
hconst : 1 / 2 + log 6 ≤ θ₁ * ↑k
--
error: ExponentialRamsey/OffDiag/Sec9b.lean:87:34: unsolved goals
case e_a
θ : ℝ
hθ : 0 < θ
θ₁ : ℝ := θ / 3
hθ₁ : θ₁ = θ / 3
… (9 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
timeout 900 ../tools/check.sh ExponentialRamsey.OffDiag.Sec9b 2>&1 | grep -A3 "error\|⊢" | head -60
```

**Output**

```
error: ExponentialRamsey/OffDiag/Sec9b.lean:72:46: unsolved goals
θ : ℝ
hθ : 0 < θ
θ₁ : ℝ := θ / 3
--
error: ExponentialRamsey/OffDiag/Sec9b.lean:92:4: unsolved goals
case e_a
θ : ℝ
hθ : 0 < θ
--
error: ExponentialRamsey/OffDiag/Sec9b.lean:87:34: unsolved goals
case e_a
θ : ℝ
hθ : 0 < θ
--
error: build failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
timeout 900 lake env lean ExponentialRamsey/OffDiag/Sec9b.lean 2>&1 | grep -E "error|⊢" | head -30
```

**Output**

```
(Bash completed with no output)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; timeout 900 lake env lean ExponentialRamsey/OffDiag/Sec9b.lean 2>&1 | grep -E "error|⊢" | head -30
```

**Output**

```
ExponentialRamsey/OffDiag/Sec9b.lean:72:46: error: unsolved goals
⊢ 1 = ↑k * (↑k)⁻¹
ExponentialRamsey/OffDiag/Sec9b.lean:92:4: error: unsolved goals
⊢ rexp
ExponentialRamsey/OffDiag/Sec9b.lean:87:34: error: unsolved goals
⊢ C' = rexp (1 / 2 - θ₁ * ↑k)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="ExponentialRamsey/OffDiag/Sec9b.lean"
s=open(f).read()
s=s.replace("""    rw [hγ]; field_simp; ring""","""    have := hk0.ne'
    rw [hγ]; field_simp; ring""")
s=s.replace("""    rw [hD, show θ = 3 * θ₁ by rw [hθ₁]; ring]
    simp only [← Real.exp_add, mul_comm _ C', ← mul_assoc]
    rw [mul_comm C', mul_assoc]
    congr 1
    · congr 1; ring""","""    have e : ∀ a b c d f : ℝ, exp a * (exp b * C') * exp c * exp d * exp f =
        exp (a + b + c + d + f) * C' := by
      intros; simp only [Real.exp_add]; ring
    rw [hD, e, show θ = 3 * θ₁ by rw [hθ₁]; ring]
    congr 2
    ring""")
open(f,"w").write(s)
EOF
export PATH="$HOME/.elan/bin:$PATH"; timeout 900 lake env lean ExponentialRamsey/OffDiag/Sec9b.lean 2>&1 | grep -E -A3 "error|⊢" | head -30
```

**Output**

```
ExponentialRamsey/OffDiag/Sec9b.lean:72:46: error: unsolved goals
θ : ℝ
hθ : 0 < θ
θ₁ : ℝ := θ / 3
--
⊢ 1 = ↑k * (↑k)⁻¹
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="ExponentialRamsey/OffDiag/Sec9b.lean"
s=open(f).read()
s=s.replace("""    have := hk0.ne'
    rw [hγ]; field_simp; ring""","""    have := hk0.ne'
    rw [hγ]; field_simp; ring_nf; field_simp""")
open(f,"w").write(s)
EOF
export PATH="$HOME/.elan/bin:$PATH"; timeout 900 lake env lean ExponentialRamsey/OffDiag/Sec9b.lean 2>&1 | grep -E -A3 "error|⊢" | head -30
```

**Output**

```
(Bash completed with no output)
```

</details>

Lemma 9.5 is proved too. Next: Lemma 9.2 (the restricted-density case), combining 9.3, 9.5 and the Book Algorithm.

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/OffDiag/Sec9c.lean</summary>

```lean
/-
# Section 9, part 3: Lemma 9.2

[paper: Lemma 9.2] Fix `γ₀ > 0`, let `k, ℓ` be sufficiently large with `γ₀ ≤ γ ≤ 1/10`, where
`γ = ℓ/(k+ℓ)`, let `δ = γ/20` and `η ≤ γ/15`. If `n ≥ e^{-δk} C(k+ℓ, ℓ)`, then every red-blue
colouring of `E(K_n)` with red density `1 - γ - η` contains a red `K_k` or a blue `K_ℓ`.

Formal version: for a set `U` of vertices of any colouring with no red `K_k` and no blue `K_ℓ`
inside `U`, if the red density inside `U` is at least `1 - γ - η`, then
`2|U| < e^{-δk} C(k+ℓ, ℓ)` (this is slightly stronger than the paper's statement).
-/
import ExponentialRamsey.OffDiag.Sec9b

namespace ExponentialRamsey

open Finset Real Filter

/-- The numerical inequality at the end of the proof of Lemma 9.2: the exponent `Φ` in
Lemma 9.5 is nonnegative when `t ≥ 2k/3`, `δ = γ/20`, `η ≤ γ/15` and `γ ≤ 1/10`. -/
theorem lemma_9_2_numeric {γ η θ k t : ℝ} (hk : 0 < k) (hγ0 : 0 < γ) (hγ : γ ≤ 1 / 10)
    (hη0 : 0 ≤ η) (hη : η ≤ γ / 15) (hθ : θ ≤ γ / 120) (ht : 2 * k / 3 ≤ t) (htk : t ≤ k) :
    0 ≤ -(γ / 20 * k) - θ * k + γ * t / (1 - γ) * Real.log (1 - γ - η) +
      t * Real.log ((1 - γ - η) / (1 - γ)) + γ * t ^ 2 / (2 * k) := by
  have hq0 : 0 < 1 - γ - η := by linarith
  have hγ1 : 0 < 1 - γ := by linarith
  have ht0 : 0 ≤ t := by linarith
  -- `log(1-γ-η) ≥ -(2/15)(1-γ)` (footnote 14)
  have h1 : -(2 / 15) * (1 - γ) ≤ Real.log (1 - γ - η) := by
    have h := Real.one_sub_inv_le_log_of_pos hq0
    have : -(2 / 15) * (1 - γ) ≤ 1 - (1 - γ - η)⁻¹ := by
      rw [le_sub_iff_add_le, ← le_sub_iff_add_le', inv_le_comm₀ hq0 (by nlinarith)]
      rw [inv_eq_one_div, le_div_iff₀ (by nlinarith)]
      nlinarith [mul_le_mul (show (9 / 10 : ℝ) ≤ 1 - γ by linarith)
        (show (134 / 150 : ℝ) ≤ 1 - γ - η by linarith) (by norm_num) hγ1.le]
    linarith
  -- `log((1-γ-η)/(1-γ)) ≥ -γ/10`
  have h2 : -(γ / 10) ≤ Real.log ((1 - γ - η) / (1 - γ)) := by
    have h := Real.one_sub_inv_le_log_of_pos (div_pos hq0 hγ1)
    rw [inv_div] at h
    have : 1 - (1 - γ) / (1 - γ - η) = -(η / (1 - γ - η)) := by field_simp; ring
    have h3 : η / (1 - γ - η) ≤ γ / 10 := by
      rw [div_le_iff₀ hq0]; nlinarith
    linarith
  have h1' : γ * t / (1 - γ) * (-(2 / 15) * (1 - γ)) ≤ γ * t / (1 - γ) * Real.log (1 - γ - η) :=
    mul_le_mul_of_nonneg_left h1 (by positivity)
  have e1 : γ * t / (1 - γ) * (-(2 / 15) * (1 - γ)) = -(2 / 15) * γ * t := by field_simp
  have h2' : t * (-(γ / 10)) ≤ t * Real.log ((1 - γ - η) / (1 - γ)) :=
    mul_le_mul_of_nonneg_left h2 ht0
  -- `γ(t²/(2k) - 7t/30 - k/20) ≥ γ k/60`
  have hq : 0 ≤ (t - 2 * k / 3) * (t / 2 + k / 10) := mul_nonneg (by linarith) (by positivity)
  have e2 : γ * t ^ 2 / (2 * k) = γ * (t ^ 2 / 2) / k := by ring
  have h4 : γ * (7 * t * k / 30 + k ^ 2 / 15) / k ≤ γ * t ^ 2 / (2 * k) := by
    rw [e2]; apply div_le_div_of_nonneg_right _ hk.le; nlinarith
  have e3 : γ * (7 * t * k / 30 + k ^ 2 / 15) / k = γ * (7 * t / 30 + k / 15) := by
    field_simp
  nlinarith

/-- `6 < e^{-d} C(k+ℓ, ℓ)` for `3 ≤ ℓ ≤ k` and `d ≤ ℓ/20`. -/
theorem six_lt_exp_choose {k ℓ : ℕ} (hℓ : 3 ≤ ℓ) (hℓk : ℓ ≤ k) {d : ℝ} (hd : d ≤ ℓ / 20) :
    6 < exp (-d) * (k + ℓ).choose ℓ := by
… (117 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; timeout 900 lake build ExponentialRamsey.OffDiag.Sec9b >/dev/null 2>&1; timeout 900 lake env lean ExponentialRamsey/OffDiag/Sec9c.lean 2>&1 | grep -E -A2 "error|⊢" | head -60
```

**Output**

```
ExponentialRamsey/OffDiag/Sec9c.lean:32:26: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  ?m.453 ≤ ?m.454 / ?m.455
in the target expression
--
⊢ 1 / (1 - -(2 / 15) * (1 - γ)) ≤ 1 - γ - η
ExponentialRamsey/OffDiag/Sec9c.lean:32:42: error: linarith failed to find a contradiction
γ η θ k t : ℝ
hk : 0 < k
--
⊢ False
failed
ExponentialRamsey/OffDiag/Sec9c.lean:70:6: error: Type mismatch
  exp_le_exp.mpr
    (le_of_not_gt fun a =>
--
ExponentialRamsey/OffDiag/Sec9c.lean:71:4: error: No goals to be solved
ExponentialRamsey/OffDiag/Sec9c.lean:84:12: warning: `Real.exp_nat_mul` has been deprecated: Use `Real.exp_natCast_mul` instead

--
ExponentialRamsey/OffDiag/Sec9c.lean:88:10: error: linarith failed to find a contradiction
k ℓ : ℕ
hℓ : 3 ≤ ℓ
--
⊢ False
failed
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -n "^theorem" ExponentialRamsey/Prelim/LogBounds.lean | head; grep -n "^import" ExponentialRamsey/Prelim/LogBounds.lean
```

**Output**

```
13:theorem log_one_sub_bound {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x < 1) (n : ℕ) :
18:theorem log2_lb : 0.6931471803 < Real.log 2 := Real.log_two_gt_d9
19:theorem log2_ub : Real.log 2 < 0.6931471808 := Real.log_two_lt_d9
22:theorem log3_bounds : 1.09861228 < Real.log 3 ∧ Real.log 3 < 1.0986123 := by
34:theorem log5_bounds : 1.6094379 < Real.log 5 ∧ Real.log 5 < 1.60943792 := by
46:theorem log7_bounds : 1.94591013 < Real.log 7 ∧ Real.log 7 < 1.94591017 := by
58:theorem log11_bounds : 2.39789525 < Real.log 11 ∧ Real.log 11 < 2.3978953 := by
71:theorem log13_bounds : 2.56494933 < Real.log 13 ∧ Real.log 13 < 2.56494938 := by
7:import Mathlib
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="ExponentialRamsey/OffDiag/Sec9c.lean"
s=open(f).read()
s=s.replace("import ExponentialRamsey.OffDiag.Sec9b","import ExponentialRamsey.OffDiag.Sec9b\nimport ExponentialRamsey.Prelim.LogBounds")
old_start=s.index("    have h := Real.one_sub_inv_le_log_of_pos hq0\n    have : -(2 / 15)")
old_end=s.index("    linarith\n",old_start)+len("    linarith\n")
s=s[:old_start]+"""    have h := Real.one_sub_inv_le_log_of_pos hq0
    have e : 1 - (1 - γ - η)⁻¹ = -((γ + η) / (1 - γ - η)) := by field_simp; ring
    have : (γ + η) / (1 - γ - η) ≤ 2 / 15 * (1 - γ) := by
      rw [div_le_iff₀ hq0]
      nlinarith [mul_le_mul (show (9 / 10 : ℝ) ≤ 1 - γ by linarith)
        (show (134 / 150 : ℝ) ≤ 1 - γ - η by linarith) (by norm_num) hγ1.le]
    linarith
"""+s[old_end:]
s=s.replace("""  have h3 : exp (-(ℓ / 20 : ℝ)) * 2 ^ ℓ ≤ exp (-d) * (k + ℓ).choose ℓ := by
    gcongr
    · exact Real.exp_le_exp.2 (by linarith)
    · exact h2.trans h1""","""  have h3 : exp (-(ℓ / 20 : ℝ)) * 2 ^ ℓ ≤ exp (-d) * (k + ℓ).choose ℓ :=
    mul_le_mul (Real.exp_le_exp.2 (by linarith)) (h2.trans h1) (by positivity) (by positivity)""")
old_start=s.index("    have hl6 : Real.log 6 < 1.8 := by")
old_end=s.index("    nlinarith\n  linarith",old_start)
s=s[:old_start]+"""    have hl6 : Real.log 6 < 1.8 := by
      rw [show (6 : ℝ) = 2 * 3 by norm_num, Real.log_mul (by norm_num) (by norm_num)]
      have := log3_bounds.2; have := Real.log_two_lt_d9; linarith
"""+s[old_end:]
open(f,"w").write(s)
EOF
export PATH="$HOME/.elan/bin:$PATH"; timeout 900 lake build ExponentialRamsey.Prelim.LogBounds >/dev/null 2>&1; timeout 900 lake env lean ExponentialRamsey/OffDiag/Sec9c.lean 2>&1 | grep -E -A2 "error|⊢" | head -60
```

**Output**

```
(Bash completed with no output)
```

</details>

Lemma 9.2 compiles. Now Theorem 9.1 (Erdős–Szekeres blue steps + Lemma 9.2).

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 60,75p ExponentialRamsey/Basic.lean; grep -n "findGreatest_spec\|theorem findGreatest_is_greatest\|theorem findGreatest_le" .lake/packages/mathlib/Mathlib/Data/Nat/Find.lean | head
```

**Output**

```
blue `K_ℓ`. -/
def RamseyProp (n k ℓ : ℕ) : Prop :=
  ∀ G : SimpleGraph (Fin n), ¬ G.CliqueFree k ∨ ¬ Gᶜ.CliqueFree ℓ

/-- The Ramsey number `R(k, ℓ)`: the least `n` such that `RamseyProp n k ℓ` holds.
(`sInf ∅ = 0`, but the set is nonempty by the Erdős–Szekeres bound `ramseyProp_choose`.) -/
noncomputable def ramsey (k ℓ : ℕ) : ℕ := sInf {n | RamseyProp n k ℓ}

/-- The diagonal Ramsey number `R(k) = R(k, k)`. -/
noncomputable abbrev diagRamsey (k : ℕ) : ℕ := ramsey k k

section Transfer

variable {V : Type*} [DecidableEq V]

/-- For an injective map, taking complements commutes with pulling back. -/
210:lemma findGreatest_spec (hmb : m ≤ n) (hm : P m) : P (Nat.findGreatest P n) := by
247:theorem findGreatest_is_greatest (hk : Nat.findGreatest P n < k) (hkb : k ≤ n) : ¬P k :=
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/OffDiag/Sec9d.lean</summary>

```lean
/-
# Section 9, part 4: Theorem 9.1

[paper: Theorem 9.1] Fix `γ₀ > 0`, and let `k, ℓ` be sufficiently large with
`γ₀ ≤ γ ≤ 1/10`, where `γ = ℓ/(k+ℓ)`. Then `R(k, ℓ) ≤ e^{-δk} C(k+ℓ, ℓ)` with `δ = γ/20`.

The proof takes a maximal sequence of blue "Erdős–Szekeres" steps `x_1, …, x_m` with
`|N_B(x_1) ∩ ⋯ ∩ N_B(x_m)| ≥ n (1+ξ)^m ∏_{i<m} (ℓ-i)/(k+ℓ-i)` (52), `ξ = 1/16`, and then either
applies the Erdős–Szekeres bound (if `γ' ≤ γ²`) or Lemma 9.2 (if `γ' ≥ γ²`) inside the common
blue neighbourhood `U`, where `γ' = (ℓ-m)/(k+ℓ-m)`. We write the threshold in (52) as
`n (1+ξ)^m C(k+ℓ-m, ℓ-m)/C(k+ℓ, ℓ)` (`esThr`), which is the same number.
-/
import ExponentialRamsey.OffDiag.Sec9c

namespace ExponentialRamsey

open Finset Real Filter

/-- The threshold `n r^m C(k+ℓ-m, ℓ-m)/C(k+ℓ, ℓ)` (that is, `n r^m ∏_{i<m} (ℓ-i)/(k+ℓ-i)`). -/
noncomputable def esThr (r : ℝ) (n k ℓ m : ℕ) : ℝ :=
  n * r ^ m * ((k + (ℓ - m)).choose (ℓ - m) : ℝ) / (k + ℓ).choose ℓ

theorem esThr_zero (r : ℝ) (n k ℓ : ℕ) : esThr r n k ℓ 0 = n := by
  have : (0 : ℝ) < (k + ℓ).choose ℓ := by exact_mod_cast Nat.choose_pos (by omega)
  unfold esThr; field_simp; simp

theorem esThr_succ (r : ℝ) (n k ℓ m : ℕ) (hm : m < ℓ) :
    esThr r n k ℓ (m + 1) = esThr r n k ℓ m * r * ((ℓ - m : ℕ) / (k + (ℓ - m) : ℕ)) := by
  have h := choose_blue_step k ℓ m hm
  have hpos : (0 : ℝ) < (k + (ℓ - m) : ℕ) := by
    have : 0 < k + (ℓ - m) := by omega
    exact_mod_cast this
  have h' : ((k + (ℓ - (m + 1))).choose (ℓ - (m + 1)) : ℝ) =
      ((k + (ℓ - m)).choose (ℓ - m) : ℝ) * (ℓ - m : ℕ) / (k + (ℓ - m) : ℕ) := by
    rw [eq_div_iff hpos.ne', h]
  unfold esThr
  rw [h', pow_succ]
  ring

/-- `(17/16)^j ≥ e^{j/17}`. -/
theorem exp_le_pow_17_16 (j : ℕ) : exp ((j : ℝ) / 17) ≤ (17 / 16 : ℝ) ^ j := by
  have h : 1 / 17 ≤ Real.log (17 / 16) := by
    have := Real.one_sub_inv_le_log_of_pos (show (0 : ℝ) < 17 / 16 by norm_num)
    norm_num at this ⊢; linarith
  rw [← Real.exp_log (show (0 : ℝ) < (17 / 16) ^ j by positivity), Real.log_pow]
  apply Real.exp_le_exp.2
  have : (0 : ℝ) ≤ j := Nat.cast_nonneg _
  nlinarith

/-- [paper: Theorem 9.1] -/
theorem theorem_9_1 {γ₀ : ℝ} (hγ₀ : 0 < γ₀) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, γ₀ ≤ (ℓ : ℝ) / (k + ℓ) → (ℓ : ℝ) / (k + ℓ) ≤ 1 / 10 →
      (ramsey k ℓ : ℝ) ≤ exp (-((ℓ : ℝ) / (k + ℓ) / 20 * k)) * (k + ℓ).choose ℓ := by
  set γ₁ := min γ₀ (1 / 10) with hγ₁
  have hγ₁0 : 0 < γ₁ := by positivity
  have hγ₁1 : γ₁ ≤ γ₀ := min_le_left _ _
  have hγ₁2 : γ₁ ≤ 1 / 10 := min_le_right _ _
  filter_upwards [lemma_9_2 (γ₀ := γ₁ ^ 2) (by positivity), eventually_ge_atTop 1,
    tendsto_natCast_atTop_atTop.eventually_ge_atTop (800 / γ₁)] with k h92 hk1 hk800
  intro ℓ hγ₀γ hγ10
… (218 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -i 's/hasClique_of_commonBlue/hasClique_of_blueCore/; s/isClique_insert_commonBlue/isClique_insert_blueCore/; s/not_mem_of_mem_commonBlue/not_mem_of_mem_blueCore/' ExponentialRamsey/OffDiag/Restrict.lean; grep -n "theorem" ExponentialRamsey/OffDiag/Restrict.lean | sed -n 10,20p; export PATH="$HOME/.elan/bin:$PATH"; timeout 900 lake build ExponentialRamsey.OffDiag.Sec9c 2>&1 | grep -E "error|Bu …
```

**Output**

```
98:theorem red_add_blue_nbhd {U : Finset V} {u : V} (hu : u ∈ U) :
118:theorem red_sum_of_blue_sum {U : Finset V} {c : ℝ}
130:theorem exists_blue_deg {U : Finset V} {c : ℝ}
153:theorem blueCore_empty : blueCore G ∅ = Finset.univ := by
156:theorem not_mem_of_mem_blueCore {S : Finset V} {y : V} (hy : y ∈ blueCore G S) : y ∉ S := by
162:theorem isClique_insert_blueCore {S : Finset V} (hS : Gᶜ.IsClique (S : Set V)) {y : V}
167:theorem blueCore_insert {S : Finset V} {y : V} (hy : y ∈ blueCore G S) :
176:theorem hasClique_of_blueCore {S : Finset V} (hS : Gᶜ.IsClique (S : Set V)) {j : ℕ}
196:theorem choose_blue_step (k ℓ m : ℕ) (hm : m < ℓ) :
206:theorem pow_le_choose_add (k r : ℕ) : (((k + r : ℕ) : ℝ) / r) ^ r ≤ (k + r).choose r := by
Build completed successfully (18460 jobs).
ExponentialRamsey/OffDiag/Sec9d.lean:165:9: error(lean.unknownIdentifier): Unknown identifier `le_or_lt`
ExponentialRamsey/OffDiag/Sec9d.lean:165:34: error: Tactic `rcases` failed: `x✝ : ?m.1748` is not an inductive datatype
[This command modified 1 file you've previously read: ExponentialRamsey/OffDiag/Restrict.lean. Call Read before editing.]
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -i 's/rcases le_or_lt γ/rcases le_or_gt γ/; s/rcases lt_or_le (#U : ℝ) 256/rcases lt_or_ge (#U : ℝ) 256/' ExponentialRamsey/OffDiag/Sec9d.lean; export PATH="$HOME/.elan/bin:$PATH"; timeout 900 lake env lean ExponentialRamsey/OffDiag/Sec9d.lean 2>&1 | grep -E -A2 "error|⊢" | head -80
```

**Output**

```
ExponentialRamsey/OffDiag/Sec9d.lean:170:46: error: mod_cast has type
  C' ≤ ↑(#U)
but is expected to have type
--
ExponentialRamsey/OffDiag/Sec9d.lean:182:16: error: (deterministic) timeout at `isDefEq`, maximum number of heartbeats (200000) has been reached

Note: Use `set_option maxHeartbeats <num>` to set the limit.
--
ExponentialRamsey/OffDiag/Sec9d.lean:189:4: error: (deterministic) timeout at `«tactic execution»`, maximum number of heartbeats (200000) has been reached

Note: Use `set_option maxHeartbeats <num>` to set the limit.
--
ExponentialRamsey/OffDiag/Sec9d.lean:50:0: error: (deterministic) timeout at `whnf`, maximum number of heartbeats (200000) has been reached

Note: Use `set_option maxHeartbeats <num>` to set the limit.
[This command modified 1 file you've previously read: ExponentialRamsey/OffDiag/Sec9d.lean. Call Read before editing.]
```

</details>

Theorem 9.1's proof is too heavy as a single block (timeouts); splitting its numeric cases into separate lemmas.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="ExponentialRamsey/OffDiag/Sec9d.lean"
s=open(f).read()
i=s.index("/-- [paper: Theorem 9.1] -/")
helpers = r'''/-- `γ' ≤ γ` and `γ - γ' ≤ m/k`, where `γ = ℓ/(k+ℓ)` and `γ' = (ℓ-m)/(k+ℓ-m)`. -/
theorem gamma_prime_le {k ℓ m : ℝ} (hk : 0 < k) (hm0 : 0 ≤ m) (hmℓ : m ≤ ℓ) :
    (ℓ - m) / (k + (ℓ - m)) ≤ ℓ / (k + ℓ) ∧ (ℓ / (k + ℓ) - (ℓ - m) / (k + (ℓ - m))) * k ≤ m := by
  have h1 : 0 < k + (ℓ - m) := by linarith
  have h2 : 0 < k + ℓ := by linarith
  constructor
  · rw [div_le_div_iff₀ h1 h2]; nlinarith
  · have e : ℓ / (k + ℓ) - (ℓ - m) / (k + (ℓ - m)) = m * k / ((k + ℓ) * (k + (ℓ - m))) := by
      field_simp; ring
    rw [e, div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
    have : k * k ≤ (k + ℓ) * (k + (ℓ - m)) := by nlinarith
    nlinarith [mul_le_mul_of_nonneg_left this (mul_nonneg hm0 hk.le)]

/-- If `γ' ≤ γ²` then `m ≥ γ k` (since `ℓ - m ≤ γ ℓ` and `(1-γ)ℓ = γk`). -/
theorem m_ge_of_gamma_prime {k ℓ m : ℝ} (hk : 0 < k) (hm0 : 0 ≤ m) (hmℓ : m ≤ ℓ)
    (h : (ℓ - m) / (k + (ℓ - m)) ≤ (ℓ / (k + ℓ)) ^ 2) : ℓ / (k + ℓ) * k ≤ m := by
  have h1 : 0 < k + (ℓ - m) := by linarith
  have h2 : 0 < k + ℓ := by linarith
  rw [div_le_iff₀ h1] at h
  have h3 : (ℓ / (k + ℓ)) ^ 2 * (k + (ℓ - m)) ≤ (ℓ / (k + ℓ)) ^ 2 * (k + ℓ) :=
    mul_le_mul_of_nonneg_left (by linarith) (by positivity)
  have e1 : (ℓ / (k + ℓ)) ^ 2 * (k + ℓ) = ℓ / (k + ℓ) * ℓ := by field_simp
  have e2 : ℓ / (k + ℓ) * k = ℓ - ℓ / (k + ℓ) * ℓ := by field_simp; ring
  linarith

theorem two_n_lt_of {n C γ k : ℝ} (hC : 0 < C) (h : 2 * n * exp (γ / 20 * k) < C) :
    2 * n < exp (-(γ / 20 * k)) * C := by
  rw [Real.exp_neg, ← div_eq_inv_mul, lt_div_iff₀ (exp_pos _)]; linarith

/-- Theorem 9.1, case `γ' ≤ γ²`. -/
theorem thm91_case1 {n C C' u γ k : ℝ} {m : ℕ} (hC : 0 < C) (hC' : 0 < C') (hn : 0 ≤ n)
    (hthr : n * (17 / 16) ^ m * C' ≤ u * C) (hu : u < C') (hm : γ * k ≤ m)
    (hγk : 800 ≤ γ * k) : 2 * n < exp (-(γ / 20 * k)) * C := by
  have h1 : n * (17 / 16) ^ m < C := by
    have : n * (17 / 16) ^ m * C' < C * C' := by
      calc n * (17 / 16) ^ m * C' ≤ u * C := hthr
… (195 more lines)
```

**Output**

```
102:    (hu : u < 256) (hγkℓ : γ * k ≤ ℓ) (hℓ800 : (800 : ℝ) ≤ ℓ) :
189:  have hγk800 : 800 ≤ γ * k := by
193:  have hγkℓ : γ * k ≤ ℓ := by nlinarith
194:  have hℓ800 : (800 : ℝ) ≤ ℓ := by linarith
294:      exact thm91_case1 hC0 hC'0 hn0 hUthr hUC hmγk hγk800
306:        exact thm91_case2a hC0 hn0 (by omega) h1 hUthr hU256 hγkℓ hℓ800
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; timeout 1200 lake env lean ExponentialRamsey/OffDiag/Sec9d.lean 2>&1 | grep -E -A3 "error|⊢" | head -80
```

**Output**

```
(Bash completed with no output)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; timeout 1200 lake env lean ExponentialRamsey/OffDiag/Sec9d.lean 2>&1 | grep -v "^warning\|deprecated\|^Note\|^$" | head; echo EXIT ${PIPESTATUS[0]}
```

**Output**

```
ExponentialRamsey/OffDiag/Sec9d.lean:75:35: warning: Variable name `hC` is not explicitly referenced.
Hint: The binding can be removed (if unused) or named `_` (if used implicitly). Alternatively, prefix the name with `_` to silence this warning:
  [apply] _hC
EXIT 0
```

</details>

Theorem 9.1 is fully proved. Committing, then moving on to Section 10 (Lemma 10.2 and Theorem 10.1).

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && git add -A && git commit -q -m "Section 9: Lemmas 9.2, 9.3, 9.5 and Theorem 9.1 proved

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; echo ok; cd lean; grep -rn "theorem quadratic_le_exp_of_nonneg\|theorem exp_bound_div_one_sub_of_interval\|theorem exp_le_one_div\|one_sub_le_exp_neg\|theorem exp_bound'" .lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Exp*.lean .lake/packages/mathlib/Mathlib/Analy …
```

**Output**

```
ok
.lake/packages/mathlib/Mathlib/Analysis/Complex/Exponential.lean:292:theorem quadratic_le_exp_of_nonneg {x : ℝ} (hx : 0 ≤ x) : 1 + x + x ^ 2 / 2 ≤ exp x :=
.lake/packages/mathlib/Mathlib/Analysis/Complex/Exponential.lean:435:theorem exp_bound' {x : ℂ} {n : ℕ} (hx : ‖x‖ / n.succ ≤ 1 / 2) :
.lake/packages/mathlib/Mathlib/Analysis/Complex/Exponential.lean:551:theorem exp_bound' {x : ℝ} (h1 : 0 ≤ x) (h2 : x ≤ 1) {n : ℕ} (hn : 0 < n) :
.lake/packages/mathlib/Mathlib/Analysis/Complex/Exponential.lean:629:theorem exp_bound_div_one_sub_of_interval' {x : ℝ} (h1 : 0 < x) (h2 : x < 1) :
.lake/packages/mathlib/Mathlib/Analysis/Complex/Exponential.lean:646:theorem exp_bound_div_one_sub_of_interval {x : ℝ} (h1 : 0 ≤ x) (h2 : x < 1) :
.lake/packages/mathlib/Mathlib/Analysis/Complex/Exponential.lean:669:lemma one_sub_le_exp_neg (x : ℝ) : 1 - x ≤ exp (-x) :=
.lake/packages/mathlib/Mathlib/Analysis/Complex/Exponential.lean:679:      · exact one_sub_le_exp_neg _
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 646,650p .lake/packages/mathlib/Mathlib/Analysis/Complex/Exponential.lean; cat ExponentialRamsey/OffDiag/Statements.lean | head -40
```

**Output**

```
theorem exp_bound_div_one_sub_of_interval {x : ℝ} (h1 : 0 ≤ x) (h2 : x < 1) :
    Real.exp x ≤ 1 / (1 - x) := by
  rcases eq_or_lt_of_le h1 with (rfl | h1)
  · simp
  · exact (exp_bound_div_one_sub_of_interval' h1 h2).le
/-
# Statements of the off-diagonal results used for Theorem 1.1

* `theorem_10_1`: [paper: Theorem 10.1] For `γ₀ > 0` and `k, ℓ` large with
  `γ₀ ≤ γ ≤ 1/5`, `γ = ℓ/(k+ℓ)`: `R(k, ℓ) ≤ e^{-γk/40 + 1} C(k+ℓ, ℓ)`.

(The proof is in `OffDiag/Sec10.lean`; this file only fixes the statement so that it can be
used in `Diag/Sec12.lean`.)
-/
import ExponentialRamsey.Basic

namespace ExponentialRamsey

open Real Filter

/-- The statement of Theorem 10.1. -/
def Theorem_10_1 : Prop :=
  ∀ γ₀ : ℝ, 0 < γ₀ → ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, γ₀ ≤ (ℓ : ℝ) / (k + ℓ) →
    (ℓ : ℝ) / (k + ℓ) ≤ 1 / 5 →
      (ramsey k ℓ : ℝ) ≤ exp (-((ℓ : ℝ) / (k + ℓ)) * k / 40 + 1) * (k + ℓ).choose ℓ

end ExponentialRamsey
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/OffDiag/Sec10a.lean</summary>

```lean
/-
# Section 10, part 1: Lemma 10.2

[paper: Lemma 10.2] Let `k, ℓ` be sufficiently large with `1/10 ≤ γ ≤ 1/5`, `γ = ℓ/(k+ℓ)`.
If `n ≥ e^{-k/200} C(k+ℓ, ℓ)` (53), then every red-blue colouring of `E(K_n)` with red density
at least `1 - γ` contains a red `K_k` or a blue `K_ℓ`.

Formal version (as for Lemma 9.2): for a set `U` with no red `K_k` and no blue `K_ℓ` inside it
and red density at least `1 - γ` inside it, `2|U| < e^{-k/200} C(k+ℓ, ℓ)`.
-/
import ExponentialRamsey.OffDiag.Sec9d

namespace ExponentialRamsey

open Finset Real Filter

/-- The numerical inequality at the end of the proof of Lemma 10.2: with
`(1-γ)^{1/(1-γ)} = e^{-1/3 + ξ}`, we have `ξ > 3/(400γ)` on `[1/10, 1/5]`, so that the
exponent in (55) is nonnegative for `t ≥ 2k/3`. -/
theorem lemma_10_2_numeric {γ θ k t : ℝ} (hk : 0 < k) (hγ1 : 1 / 10 ≤ γ) (hγ2 : γ ≤ 1 / 5)
    (hθ : θ ≤ 1 / 10000) (ht : 2 * k / 3 ≤ t) :
    0 ≤ -(1 / 200 * k) - θ * k + γ * t / (1 - γ) * Real.log (1 - γ - 0) +
      t * Real.log ((1 - γ - 0) / (1 - γ)) + γ * t ^ 2 / (2 * k) := by
  have hq : 0 < 1 - γ := by linarith
  rw [sub_zero, div_self hq.ne', Real.log_one, mul_zero, add_zero]
  have ht0 : 0 ≤ t := by linarith
  -- `A := γ log(1-γ)/(1-γ)` satisfies `(2/3)(A + γ/3) ≥ 1/200 + 2/10000`
  set A := γ / (1 - γ) * Real.log (1 - γ) with hA
  have hAξ : 1 / 200 + 2 / 10000 ≤ 2 / 3 * (A + γ / 3) := by
    rcases le_total γ (3 / 20) with h | h
    · -- `log(1-γ) ≥ 1 - 1/(1-γ)`
      have hl := Real.one_sub_inv_le_log_of_pos hq
      have e : 1 - (1 - γ)⁻¹ = -(γ / (1 - γ)) := by field_simp; ring
      have hB : γ / (1 - γ) ≤ 20 / 17 * γ := by
        rw [div_le_iff₀ hq]; nlinarith
      have hB0 : 0 ≤ γ / (1 - γ) := by positivity
      have : A ≥ -(γ / (1 - γ)) ^ 2 := by
        rw [hA, sq, ← mul_neg]
        exact mul_le_mul_of_nonneg_left (by linarith) hB0
      nlinarith
    · -- `log(1-γ) ≥ log(4/5) = 2 log 2 - log 5`
      have hl : Real.log (4 / 5) ≤ Real.log (1 - γ) := Real.log_le_log (by norm_num) (by linarith)
      have h45 : -0.2231435594 ≤ Real.log (4 / 5) := by
        rw [Real.log_div (by norm_num) (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num,
          Real.log_pow]
        have := Real.log_two_gt_d9; have := log5_bounds.2
        push_cast; linarith
      have hB : γ / (1 - γ) ≤ 5 / 4 * γ := by
        rw [div_le_iff₀ hq]; nlinarith
      have hB0 : 0 ≤ γ / (1 - γ) := by positivity
      have : A ≥ γ / (1 - γ) * (-0.2231435594) := by
        rw [hA]; exact mul_le_mul_of_nonneg_left (by linarith) hB0
      nlinarith
  -- `Φ ≥ t(A + γ/3) - k/200 - θk ≥ (2k/3)(A + γ/3) - k/200 - θk ≥ 0`
  have hA0 : 0 ≤ A + γ / 3 := by nlinarith
  have h1 : γ * t / (1 - γ) * Real.log (1 - γ) = t * A := by rw [hA]; ring
  have h2 : γ * t / 3 ≤ γ * t ^ 2 / (2 * k) := by
    rw [div_le_div_iff₀ (by norm_num) (by positivity)]
    have : 0 ≤ γ * t := by positivity
    nlinarith
… (70 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; timeout 1200 lake build ExponentialRamsey.OffDiag.Sec9d 2>&1 | grep -E "error|Build" | head -3; timeout 1200 lake env lean ExponentialRamsey/OffDiag/Sec10a.lean 2>&1 | grep -E -A3 "error|⊢" | head -60
```

**Output**

```
Build completed successfully (18462 jobs).
ExponentialRamsey/OffDiag/Sec10a.lean:81:72: error: Application type mismatch: The argument
  LT.lt.le hk0
has type
  (0 : ℝ) ≤ ↑k
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -i 's|  have hℓR : 1 / 10 \* k ≤ ℓ := le_trans (mul_le_mul_of_nonneg_right hγ1 hk0.le) hγk|  have hℓR : (1 / 10 : ℝ) * k ≤ ℓ := by nlinarith|' ExponentialRamsey/OffDiag/Sec10a.lean; export PATH="$HOME/.elan/bin:$PATH"; timeout 1200 lake env lean ExponentialRamsey/OffDiag/Sec10a.lean 2>&1 | grep -E -A3 "error|⊢" | head -60
```

**Output**

```
ExponentialRamsey/OffDiag/Sec10a.lean:110:34: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  U \ X
in the target expression
  1 - γ - 0 ≤ redDensity G X Y
--
⊢ 1 - γ - 0 ≤ redDensity G X Y
[This command modified 1 file you've previously read: ExponentialRamsey/OffDiag/Sec10a.lean. Call Read before editing.]
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -i 's|    rw \[redDensity_restr hXU hYU, ← hY\]; linarith|    rw [redDensity_restr hXU hYU, hY]; linarith|' ExponentialRamsey/OffDiag/Sec10a.lean; export PATH="$HOME/.elan/bin:$PATH"; timeout 1200 lake env lean ExponentialRamsey/OffDiag/Sec10a.lean 2>&1 | grep -E -A3 "error|⊢" | head -60
```

**Output**

```
[This command modified 1 file you've previously read: ExponentialRamsey/OffDiag/Sec10a.lean. Call Read before editing.]
```

</details>

Lemma 10.2 compiles. Now the final piece of Theorem 1.1's chain: Theorem 10.1.

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/OffDiag/Sec10b.lean</summary>

```lean
/-
# Section 10, part 2: Theorem 10.1

[paper: Theorem 10.1] Fix `γ₀ > 0`, and let `k, ℓ` be sufficiently large with
`γ₀ ≤ γ ≤ 1/5`, `γ = ℓ/(k+ℓ)`. Then `R(k, ℓ) ≤ e^{-δk + 1} C(k+ℓ, ℓ)` with `δ = γ/40`.

If `γ ≤ 1/10` this follows from Theorem 9.1. Otherwise we take blue Erdős–Szekeres steps
`x_1, …, x_m` with `|N_B(x_1) ∩ ⋯ ∩ N_B(x_m)| ≥ n ∏_{i<m} (ℓ-i)/(k+ℓ-i) - m` (56) until either
(a) `γ' ≥ 1/10` and the blue density in `U` is at most `γ'` (then Lemma 10.2 applies in `U`), or
(b) `1/10 - 1/k ≤ γ' ≤ 1/10` (then Theorem 9.1 applies in `U`).
-/
import ExponentialRamsey.OffDiag.Sec10a
import ExponentialRamsey.OffDiag.Statements

namespace ExponentialRamsey

open Finset Real Filter

/-- `C(k+ℓ, ℓ) ≥ e^ℓ` when `ℓ/(k+ℓ) ≤ 1/5`. -/
theorem exp_le_choose {k ℓ : ℕ} (h : (ℓ : ℝ) / (k + ℓ) ≤ 1 / 5) :
    exp ℓ ≤ (k + ℓ).choose ℓ := by
  rcases Nat.eq_zero_or_pos ℓ with h0 | h0
  · subst h0; simp
  have hℓ : (0 : ℝ) < ℓ := by exact_mod_cast h0
  have h5 : exp 1 ≤ ((k + ℓ : ℕ) : ℝ) / ℓ := by
    rw [div_le_iff₀ (by positivity)] at h
    rw [le_div_iff₀ hℓ]; push_cast
    have := Real.exp_one_lt_d9
    nlinarith
  calc exp ℓ = exp 1 ^ ℓ := by rw [← Real.exp_nat_mul, mul_one]
    _ ≤ (((k + ℓ : ℕ) : ℝ) / ℓ) ^ ℓ := pow_le_pow_left₀ (exp_pos 1).le h5 ℓ
    _ ≤ _ := pow_le_choose_add k ℓ

/-- `4(j+1) e^{k/200} ≤ e^{k/20}` for `j ≤ k` and `k` large. -/
theorem eventually_big :
    ∀ᶠ k : ℕ in atTop, ∀ j : ℕ, j ≤ k → 4 * ((j : ℝ) + 1) * exp (k / 200) ≤ exp (k / 20) := by
  filter_upwards [eventually_ge_atTop 5000] with k hk j hj
  have hkR : (5000 : ℝ) ≤ k := by exact_mod_cast hk
  have hjR : (j : ℝ) ≤ k := by exact_mod_cast hj
  have hq := Real.quadratic_le_exp_of_nonneg (show (0 : ℝ) ≤ 9 * k / 200 by positivity)
  have e : exp ((k : ℝ) / 20) = exp (k / 200) * exp (9 * k / 200) := by
    rw [← Real.exp_add]; congr 1; ring
  rw [e, mul_comm _ (exp _)]
  apply mul_le_mul_of_nonneg_left _ (exp_pos _).le
  nlinarith

/-- Theorem 10.1, case (a). -/
theorem thm101_a {n C C' u m k γ : ℝ} (hC : 0 < C) (hC' : 0 < C') (hn : 0 ≤ n)
    (hthr : n * C' / C - m ≤ u) (h102 : 2 * u < exp (-(1 / 200 * k)) * C') (hγ : γ ≤ 1 / 5)
    (hk : 0 ≤ k) (hbig : 4 * (m + 1) * exp (k / 200) ≤ C') :
    2 * n < exp (-γ * k / 40 + 1) * C := by
  set E := exp (-(1 / 200 * k)) with hE
  have hE0 : 0 < E := exp_pos _
  have hEi : exp (k / 200) * E = 1 := by rw [hE, ← Real.exp_add]; ring_nf; simp
  have h1 : n * C' ≤ (u + m) * C := by
    rw [div_le_iff₀ hC] at hthr ⊢ <;> [skip; skip]
    have := (sub_le_iff_le_add.1 hthr)
    rw [div_le_iff₀ hC] at this
    linarith
  have h2 : 4 * (m + 1) ≤ C' * E := by
… (227 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; timeout 1200 lake build ExponentialRamsey.OffDiag.Sec10a ExponentialRamsey.OffDiag.Statements 2>&1 | grep -E "error|Build" | head -3; timeout 1200 lake env lean ExponentialRamsey/OffDiag/Sec10b.lean 2>&1 | grep -E -A4 "error|⊢" | head -90
```

**Output**

```
Build completed successfully (18466 jobs).
ExponentialRamsey/OffDiag/Sec10b.lean:56:8: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  ?m.205 / C ≤ ?m.204
in the target expression
  n * C' / C - m ≤ u

--
⊢ n * C' ≤ (u + m) * C
ExponentialRamsey/OffDiag/Sec10b.lean:70:2: error: linarith failed to find a contradiction
n C C' u m k γ : ℝ
hC : 0 < C
hC' : 0 < C'
hn : 0 ≤ n
--
⊢ False
failed
ExponentialRamsey/OffDiag/Sec10b.lean:108:2: error: linarith failed to find a contradiction
n C C'' u m k γ γ'' : ℝ
hC : 0 < C
hC'' : 0 < C''
hn : 0 ≤ n
--
⊢ False
failed
Try this:
  [apply] ring_nf
  
--
ExponentialRamsey/OffDiag/Sec10b.lean:230:59: error: unsolved goals
γ₀ : ℝ
hγ₀ : 0 < γ₀
k : ℕ
h91 :
--
⊢ ↑ℓ' * (↑ℓ' + ↑k)⁻¹ = γ'
ExponentialRamsey/OffDiag/Sec10b.lean:282:10: error: (deterministic) timeout at `isDefEq`, maximum number of heartbeats (200000) has been reached

Note: Use `set_option maxHeartbeats <num>` to set the limit.

Hint: Additional diagnostic information may be available using the `set_option diagnostics true` command.
… (15 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="ExponentialRamsey/OffDiag/Sec10b.lean"
s=open(f).read()
s=s.replace("""  have h1 : n * C' ≤ (u + m) * C := by
    rw [div_le_iff₀ hC] at hthr ⊢ <;> [skip; skip]
    have := (sub_le_iff_le_add.1 hthr)""","""  have h1 : n * C' ≤ (u + m) * C := by
    have := (sub_le_iff_le_add.1 hthr)""")
s=s.replace("""  have he := Real.exp_one_gt_d9
  rw [h6]
  nlinarith [exp_pos (-γ * k / 40)]""","""  have he := Real.exp_one_gt_d9
  rw [h6]
  calc 2 * n < 3 / 2 * E * C := h4
    _ ≤ 3 / 2 * exp (-γ * k / 40) * C := by gcongr
    _ ≤ exp 1 * exp (-γ * k / 40) * C := by gcongr; linarith
    _ = _ := by ring""")
s=s.replace("""  have he := Real.exp_one_gt_d9
  rw [h7]
  nlinarith [exp_pos (-γ * k / 40)]""","""  have he := Real.exp_one_gt_d9
  rw [h7]
  calc 2 * n < (40 / 19 + 1 / 2) * E * C := h5
    _ ≤ (40 / 19 + 1 / 2) * exp (-γ * k / 40) * C := by gcongr
    _ ≤ exp 1 * exp (-γ * k / 40) * C := by gcongr; norm_num at he ⊢; linarith
    _ = _ := by ring""")
# helper lemma thr_step
s=s.replace("""/-- [paper: Theorem 10.1] -/""","""theorem thr_step {a u d m g : ℝ} (h1 : a - m ≤ u) (h2 : g * (u - 1) ≤ d) (hg0 : 0 ≤ g)
    (hg1 : g ≤ 1) (hm : 0 ≤ m) : a * g - (m + 1) ≤ d := by
  nlinarith [mul_le_mul_of_nonneg_left h1 hg0, mul_nonneg (sub_nonneg.2 hg1) (by linarith : 0 ≤ m + 1)]

/-- [paper: Theorem 10.1] -/""")
s=s.replace("""    refine this.trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 ?_) (Nat.cast_nonneg _))
    nlinarith""","""    refine this.trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 ?_) (Nat.cast_nonneg _))
    have := mul_pos hγ0 hk0
    linarith""")
s=s.replace("""  have hγkℓ : γ * k ≤ ℓ := by nlinarith
  have hℓ3 : 3 ≤ ℓ := by
    have : (3 : ℝ) ≤ ℓ := by nlinarith
    exact_mod_cast this
  have hℓk : ℓ ≤ k := by
    have : (ℓ : ℝ) ≤ k := by nlinarith
    exact_mod_cast this""","""  have hγkℓ : γ * k ≤ ℓ := by
… (43 more lines)
```

**Output**

```
(Bash completed with no output)
```

</details>

Theorem 10.1 compiles. Wiring it into Theorem 1.1 now.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cat ExponentialRamsey/MainResults.lean; cat ExponentialRamsey.lean; grep -n "theorem diagonal_ramsey_of" -A3 ExponentialRamsey/Diag/Sec12.lean
```

**Output**

```
/-
Statements of the main theorems of Campos–Griffiths–Morris–Sahasrabudhe,
"An exponential improvement for diagonal Ramsey" (arXiv:2303.09521).
-/
import ExponentialRamsey.Basic

namespace ExponentialRamsey

open Filter

/-- [paper: Theorem 1.1] There is `ε > 0` with `R(k) ≤ (4 - ε)^k` for all large `k`. -/
theorem diagonal_ramsey :
    ∃ ε > (0 : ℝ), ∀ᶠ k : ℕ in atTop, (diagRamsey k : ℝ) ≤ (4 - ε) ^ k := by
  sorry

/-- [paper: Theorem 1.2] There is `δ > 0` with `R(k, ℓ) ≤ e^{-δℓ + o(k)} C(k+ℓ, ℓ)` for `ℓ ≤ k`.
The `o(k)` term is expressed as: for every `η > 0`, the error is at most `η k` once `k` is large. -/
theorem off_diagonal_ramsey :
    ∃ δ > (0 : ℝ), ∀ η > (0 : ℝ), ∀ᶠ k : ℕ in atTop, ∀ ℓ ≤ k,
      (ramsey k ℓ : ℝ) ≤ Real.exp (-δ * ℓ + η * k) * (k + ℓ).choose ℓ := by
  sorry

end ExponentialRamsey
import ExponentialRamsey.Basic
import ExponentialRamsey.Book.Defs
import ExponentialRamsey.Book.Run
import ExponentialRamsey.Book.Sec4
import ExponentialRamsey.Book.Count
import ExponentialRamsey.Book.Sec8
import ExponentialRamsey.Book.NumericProof3
import ExponentialRamsey.MainResults
224:theorem diagonal_ramsey_of (h10 : Theorem_10_1) (h123 : Lemma_12_3) :
225-    ∃ ε > (0 : ℝ), ∀ᶠ k : ℕ in atTop, (ramsey k k : ℝ) ≤ (4 - ε) ^ k := by
226-  set c : ℝ := 2 - 1 / 4096
227-  have hc : (2 : ℝ) ^ c < 4 := by
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="ExponentialRamsey/MainResults.lean"
s=open(f).read()
s=s.replace("import ExponentialRamsey.Basic","import ExponentialRamsey.Diag.AppendixA2\nimport ExponentialRamsey.OffDiag.Sec10b")
s=s.replace("""    ∃ ε > (0 : ℝ), ∀ᶠ k : ℕ in atTop, (diagRamsey k : ℝ) ≤ (4 - ε) ^ k := by
  sorry""","""    ∃ ε > (0 : ℝ), ∀ᶠ k : ℕ in atTop, (diagRamsey k : ℝ) ≤ (4 - ε) ^ k :=
  diagonal_ramsey_of theorem_10_1 lemma_12_3""")
open(f,"w").write(s)
open("ExponentialRamsey.lean","w").write("""import ExponentialRamsey.Basic
import ExponentialRamsey.Book.Defs
import ExponentialRamsey.Book.Run
import ExponentialRamsey.Book.Sec4
import ExponentialRamsey.Book.Count
import ExponentialRamsey.Book.Sec8
import ExponentialRamsey.Book.NumericProof3
import ExponentialRamsey.Book.Final
import ExponentialRamsey.Book.Asymptotic
import ExponentialRamsey.Book.Partition
import ExponentialRamsey.Prelim.ErdosLower
import ExponentialRamsey.Prelim.Binomial
import ExponentialRamsey.Prelim.LogBounds
import ExponentialRamsey.Diag.Sec11
import ExponentialRamsey.Diag.Sec12
import ExponentialRamsey.Diag.AppendixA
import ExponentialRamsey.Diag.AppendixA2
import ExponentialRamsey.OffDiag.Statements
import ExponentialRamsey.OffDiag.Restrict
import ExponentialRamsey.OffDiag.Sec9a
import ExponentialRamsey.OffDiag.Sec9b
import ExponentialRamsey.OffDiag.Sec9c
import ExponentialRamsey.OffDiag.Sec9d
import ExponentialRamsey.OffDiag.Sec10a
import ExponentialRamsey.OffDiag.Sec10b
import ExponentialRamsey.MainResults
""")
EOF
cat > /tmp/claude-0/s/256485473242/scratchpad/axioms.lean <<'EOF'
import ExponentialRamsey
#print axioms ExponentialRamsey.diagonal_ramsey
EOF
… (1 more lines)
```

**Output**

```
'ExponentialRamsey.diagonal_ramsey' depends on axioms: [propext, Classical.choice, Quot.sound]
[While this command ran, the kernel killed at least one process for lack of memory. All commands in this session share one memory limit. The killed process may have been a worker that a test or build runner replaced, so this output may not show it. It may also have belonged to another command, a background task or another program under the same limit. If this command was the heavy one, run fewer w …
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; timeout 2400 lake build 2>&1 | grep -E "error|declaration uses 'sorry'|Build" | head
```

**Output**

```
(Bash completed with no output)
[While this command ran, the kernel killed at least one process for lack of memory. All commands in this session share one memory limit. The killed process may have been a worker that a test or build runner replaced, so this output may not show it. It may also have belonged to another command, a background task or another program under the same limit. If this command was the heavy one, run fewer w …
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; timeout 2400 lake build -j2 > /tmp/claude-0/s/256485473242/scratchpad/build.log 2>&1; echo EXIT $?; tail -5 /tmp/claude-0/s/256485473242/scratchpad/build.log; grep -c "sorry" /tmp/claude-0/s/256485473242/scratchpad/build.log
```

**Output**

```
EXIT 1
error: unknown short option '-j'
0
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; LEAN_NUM_THREADS=2 timeout 2400 lake build > /tmp/claude-0/s/256485473242/scratchpad/build.log 2>&1; echo EXIT $?; tail -5 /tmp/claude-0/s/256485473242/scratchpad/build.log; grep "sorry" /tmp/claude-0/s/256485473242/scratchpad/build.log | head
```

**Output**

```
/bin/bash: line 1: 15555 Killed                  LEAN_NUM_THREADS=2 timeout 2400 lake build > /tmp/claude-0/s/256485473242/scratchpad/build.log 2>&1
EXIT 137
warning: ExponentialRamsey/Prelim/LogBounds.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
[While this command ran, the kernel killed at least one process for lack of memory. All commands in this session share one memory limit. The killed process may have been a worker that a test or build runner replaced, so this output may not show it. It may also have belonged to another command, a background task or another program under the same limit. If this command was the heavy one, run fewer w …
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
free -g; ps aux --sort=-%mem | head -5
```

**Output**

```
total        used        free      shared  buff/cache   available
Mem:              15           0           7           0           7          15
Swap:              0           0           0
USER       PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
root       373  0.5  1.0 39599500 169012 ?     Sl   02:01   0:10 /opt/claude-code/bin/claude --preload /home/claude/.claude/remote/spare.sock
root       364  0.0  0.1 1812776 32160 ?       Sl   02:01   0:00 /usr/local/bin/environment-manager task-run --stdin --session cse_01VB3rX4aDnSmEvWp6sQsqxm --session-mode resume --upgrade-claude-code=False
root         1  0.0  0.0  59432  7832 ?        SLl  02:01   0:01 /process_api --firecracker-init --addr 0.0.0.0:2024 --max-ws-buffer-size 32768 --block-local-connections --log-vsock-port 5002 --control-vsock-port 5001 --listen-vsock-port 2024 --tcp-readiness-only
64321      356  0.0  0.0   7320  4944 ?        SL   02:01   0:00 sbx-telemetry-collector
```

</details>

Theorem 10.1 is in. A full parallel build runs out of memory, so I'm building the modules one at a time to verify everything.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; for m in Prelim.ErdosLower Book.Partition Diag.Sec11 Diag.Sec12 Diag.AppendixA Diag.AppendixA2 OffDiag.Sec10b MainResults; do timeout 1500 lake build ExponentialRamsey.$m 2>&1 | grep -E "error|declaration uses 'sorry'|Build completed" | head -3; done
```

**Output**

```
Build completed successfully (18406 jobs).
Build completed successfully (18408 jobs).
Build completed successfully (18452 jobs).
Build completed successfully (18456 jobs).
Build completed successfully (18460 jobs).
Build completed successfully (18462 jobs).
Build completed successfully (18468 jobs).
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; timeout 1500 lake build ExponentialRamsey.MainResults 2>&1 | grep -E "error|sorry|Build completed" | head -5; timeout 1500 lake build ExponentialRamsey 2>&1 | grep -E "error|Build completed" | head -3; cat > /tmp/claude-0/s/256485473242/scratchpad/axioms.lean <<'EOF'
import ExponentialRamsey.MainResults
#print axioms ExponentialRamsey.diagonal_ramsey
EOF
timeout 600 lake env lean /tmp/claude-0/s/256485473242/scratchpad/axioms.lean
```

**Output**

```
'ExponentialRamsey.diagonal_ramsey' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; timeout 1500 lake build ExponentialRamsey.MainResults 2>&1 | tail -4; timeout 1500 lake build ExponentialRamsey 2>&1 | tail -3
```

**Output**

```
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; timeout 1500 lake build ExponentialRamsey.MainResults > /tmp/claude-0/s/256485473242/scratchpad/b.log 2>&1; echo EXIT $?; grep -v "module system" /tmp/claude-0/s/256485473242/scratchpad/b.log | tail -20; dmesg 2>/dev/null | tail -3
```

**Output**

```
/bin/bash: line 1: 22385 Killed                  timeout 1500 lake build ExponentialRamsey.MainResults > /tmp/claude-0/s/256485473242/scratchpad/b.log 2>&1
EXIT 137
⚠ [18473/18478] Replayed ExponentialRamsey.OffDiag.Sec10a
⚠ [18474/18478] Ran ExponentialRamsey.OffDiag.Sec10a:irArts
⚠ [18475/18478] Replayed ExponentialRamsey.OffDiag.Sec10b
warning: ExponentialRamsey/OffDiag/Sec10b.lean:30:37: `Real.exp_nat_mul` has been deprecated: Use `Real.exp_natCast_mul` instead

Hint: Replace the deprecated name:
  R̵e̵a̵l̵.̵e̵x̵p̵_̵n̵a̵t̵_̵m̵u̵l̵e̲x̲p̲_̲n̲a̲t̲C̲a̲s̲t̲_̲m̲u̲l̲
warning: ExponentialRamsey/OffDiag/Sec10b.lean:48:67: Variable name `hn` is not explicitly referenced.

Hint: The binding can be removed (if unused) or named `_` (if used implicitly). Alternatively, prefix the name with `_` to silence this warning:
  [apply] _hn

Note: This linter can be disabled with `set_option linter.unusedVariables false`
warning: ExponentialRamsey/OffDiag/Sec10b.lean:75:74: Variable name `hn` is not explicitly referenced.

Hint: The binding can be removed (if unused) or named `_` (if used implicitly). Alternatively, prefix the name with `_` to silence this warning:
  [apply] _hn

Note: This linter can be disabled with `set_option linter.unusedVariables false`
⚠ [18476/18478] Ran ExponentialRamsey.OffDiag.Sec10b:irArts
[ 2037.026223] [  22386]     0 22386  6649072  3455042  3454498      544         0 51900416        0             0 lake
[ 2037.026225] oom-kill:constraint=CONSTRAINT_MEMCG,nodemask=(null),cpuset=/,mems_allowed=0,oom_memcg=/process_api/01a262d5-a19f-7299-8225-19ddc4697806/claude-code-bash,task_memcg=/process_api/01a262d5-a19f-7299-8225-19ddc4697806/claude-code-bash,task=lake,pid=22386,uid=0
[ 2037.026284] Memory cgroup out of memory: Killed process 22386 (lake) total-vm:26596288kB, anon-rss:13817992kB, file-rss:2176kB, shmem-rss:0kB, UID:0 pgtables:50684kB oom_score_adj:0
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; timeout 900 lake env lean ExponentialRamsey/MainResults.lean 2>&1 | grep -v "module system" | head; cat > /tmp/claude-0/s/256485473242/scratchpad/axioms.lean <<'EOF'
import ExponentialRamsey.Diag.AppendixA2
import ExponentialRamsey.OffDiag.Sec10b
open ExponentialRamsey
#print axioms theorem_10_1
#print axioms lemma_12_3
example : ∃ ε > (0 : ℝ), ∀ᶠ k : ℕ in Filter.atTop, (diagRamsey k : ℝ) ≤ (4 - ε) ^ k :=
  diagonal_ramsey_of theorem_10_1 lemma_12_3
EOF
timeout 600 lake env lean /tmp/claude-0/s/256485473242/scratchpad/axioms.lean
```

**Output**

```
ExponentialRamsey/MainResults.lean:19:8: warning: declaration uses `sorry`
'ExponentialRamsey.theorem_10_1' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExponentialRamsey.lemma_12_3' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

**Theorem 1.1 is now fully proved** (axioms: only propext, Classical.choice, Quot.sound). Committing.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && git add -A && git commit -q -m "Section 10 and Theorem 1.1: Lemma 10.2, Theorem 10.1, diagonal_ramsey proved

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; echo ok
```

**Output**

```
ok
```

</details>

Now Theorem 1.2 (Sections 13–14, Appendices B–C). Reading the paper's Section 13.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -n "13\. \|14\. \|Appendix B\|Appendix C\|^Theorem 13\|^Lemma 13\|^Theorem 14\|^Lemma 14\|Theorem 1.2" /tmp/claude-0/s/256485473242/scratchpad/paper.txt | head -40; wc -l /tmp/claude-0/s/256485473242/scratchpad/paper.txt
```

**Output**

```
80:Theorem 1.2. There exists δ > 0 such that
343:Sections 13 and 14, we will prove Theorem 1.2.
2064:                       13. Ramsey numbers near the diagonal
2065:   In this section we will prepare the ground for the proof of Theorem 1.2, and also for
2075:Theorem 13.1.
2105:Theorem 13.2. Fix µ0 > 0 and η > 0, let k, ℓ ∈ N be sufficiently large integers with ℓ ⩽ k,
2134:Lemma 13.3.
2153:Lemma 13.4.                            s+t
2214:Lemma 13.7. Let k, ℓ ∈ N, with k/4 ⩽ ℓ ⩽ 2k/3, and set γ = ℓ/(k + ℓ), θ = ℓ/k, and
2229:Lemma 13.8. Let k, ℓ ∈ N, with 2k/3 ⩽ ℓ ⩽ 9k/10, and set γ = ℓ/(k + ℓ) and θ = ℓ/k. If
2241:Theorem 13.9. We have                                                 
2293:Lemma 13.7, and since ℓ − m > k/4, we obtain
2389:                               14. The proof of Theorem 1.2
2390:  In this section we will prove Theorem 1.2 in the following explicit form. Our proof of this
2393:Theorem 14.1.                                                        
2405:Lemma 14.2. Let k, ℓ ∈ N be sufficiently large integers with 9k/10 ⩽ ℓ ⩽ k. If
2415:Lemma 14.3. Let k, ℓ ∈ N, with 9k/10 ⩽ ℓ ⩽ k, and let b ⩽ k/10 and a ⩾ 9ℓ/10. Let
2642:                         Appendix B. The proof of Lemma 13.7
2741:                       Appendix C. The proof of Lemma 13.8
2979 /tmp/claude-0/s/256485473242/scratchpad/paper.txt
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 2064,2260p /tmp/claude-0/s/256485473242/scratchpad/paper.txt
```

**Output**

```
13. Ramsey numbers near the diagonal
   In this section we will prepare the ground for the proof of Theorem 1.2, and also for
our second proof of Theorem 1.1, by proving the following quantitative bound for Ramsey
numbers that are fairly close to the diagonal. To obtain an exponential improvement in
the remaining range, we will first ‘walk’ towards the diagonal (by taking red Erdős–Szekeres
steps, while the blue density is too small), and then ‘jump’ away from it (by finding a big
blue book, as soon as the density is large enough) into the range covered by Theorem 13.1
                                                     41
(see Section 14 for the details). Since this jump will be expensive, it will be important that
the bound we prove here is strong enough, and that it holds sufficiently close to the diagonal.

Theorem 13.1.
                                                                       
                                                    −ℓ/80+o(k)       k+ℓ
                                   R(k, ℓ) ⩽ e
                                                                      ℓ
for every sufficiently large k, ℓ ∈ N with ℓ ⩽ 9k/10.

   Note that when ℓ ⩽ k/4, the conclusion of Theorem 13.1 follows from Theorem 10.1. We
will prove Theorem 13.1 in two steps: first we obtain a stronger bound when ℓ ⩽ 2k/3;
then we deduce the claimed bound for the full range. (We remark that this is similar to the
strategy we used in Sections 9 and 10 to prove Theorem 10.1.)
   The first step is to prove a generalisation of Theorem 11.1 that is suitable for the off-
diagonal setting, where an extra complication arises due to the fact we cannot use symmetry
to guarantee that the density of red edges is sufficiently large. In order to state this general-
isation, we need to define the following variants of the functions Fk and Gµ from Section 11.
Given k, ℓ ∈ N, 0 < µ ⩽ 1/2 ⩽ ν ⩽ 1 and 0 < γ ⩽ 1/2, let
                                                                        
                      ∗            1                                   1
                    Fν,k,ℓ (x, y) = · log R (1 − x)k, ℓ + x + y log                         (67)
                                   k                                     ν

and
                                                                              
                             γ           1               1                µ(x + y)
           G∗µ,γ (x, y) =       · log       + x · log         + y · log              .       (68)
                            1−γ          µ              1−µ                  y
Note that here our logs are base e, instead of base 2, since this will be slightly more convenient
in the calculations. The reader should think of the constant ν as being the density of red
edges in the colouring χ. We will prove the following variant of Theorem 11.1.
… (157 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 2260,2645p /tmp/claude-0/s/256485473242/scratchpad/paper.txt
```

**Output**

```
k+ℓ−i
                                                     45
and such that, writing
                                                         ℓ−m
                                              γ′ =            ,
                                                        k+ℓ−m
one of the following holds:
   (a) ℓ − m > k/4 and the colouring χ restricted to the set U = NB (x1 ) ∩ · · · ∩ NB (xm )
       has blue density at most (1 + ξ)γ ′ ;
   (b) ℓ − m = ⌊k/4⌋.

  If (b) holds, then we apply Theorem 10.1, and obtain
                                 m−1
                                  Y k + ℓ − i                          
                             −m                  −(ℓ−m)/50+o(k) k + ℓ − m
                 n ⩽ (1 + ξ)                   ·e                         ,
                                  i=0
                                      ℓ−i                         ℓ−m

since γ ′ = 1/5 + o(1) and γ ′ k = (1 − γ ′ )(ℓ − m). Since 1 + ξ ⩾ e1/50 , it follows that
                                                               
                                                −ℓ/50+o(k) k + ℓ
                                  R(k, ℓ) ⩽ e                     ,
                                                             ℓ
as required.
  If (a) holds, on the other hand, then we apply Theorem 13.2 to the colouring induced by
the set U , with µ = γ ′ and ν = 1 − (1 + ξ)γ ′ . It follows that
                    log |U |           ∗
                             ⩽ max min Fν,k,ℓ−m (x, y), G∗γ ′ ,γ ′ (x, y) + o(1),
                       k       0⩽x⩽1
                              0 ⩽ y ⩽ 3/4

since γ ′ ⩽ γ ⩽ 2/5, and therefore µ/(1 − µ) ⩽ 2/3 < 3/4. Hence, by Observation 13.5 and
Lemma 13.7, and since ℓ − m > k/4, we obtain
                                  log |U |   h∗ (γ ′ )   1
                                           ⩽           −   + o(1).
                                     k       1 − γ ′ 50
This implies that
                      m−1                                                                      
                −m
… (345 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 2645,2960p /tmp/claude-0/s/256485473242/scratchpad/paper.txt
```

**Output**

```
Observation B.1. Fix 0 < µ ⩽ 1/2 ⩽ ν ⩽ 1 and 0 < γ ⩽ 1/2 with ν ⩾ (1 − γ)/(1 + γ),
and set θ = γ/(1 − γ). Then for each fixed y ∈ (0, 1), the following hold:
   (a) G∗µ,γ (x, y) is increasing in x on (0, 1).
        ∗
   (b) fν,θ (x, y) is decreasing in x for x ⩾ 1/2.

Proof. Part (a) is immediate from the definition (68). For part (b), it can be checked that
                                                              
                        ∂ ∗                 1           1+θ−x
                          f (x, y) = log        − log               .
                       ∂x ν,θ               ν             1−x
Since ν ⩾ (1 − γ)/(1 + γ) = (1 + 2θ)−1 , we have ν(1 + θ − x) ⩾ 1 − x for all x ⩾ 1/2, and
          ∂ ∗
therefore ∂x fν,θ (x, y) ⩽ 0 for all x ⩾ 1/2, as claimed.                                □

  Next, recall that in Lemma 13.7 we have µ = γ = ℓ/(k + ℓ) and θ = ℓ/k for some k, ℓ ∈ N
with k/4 ⩽ ℓ ⩽ 2k/3, and ν = 1 − γ − η, where η = γ/40. In particular, we have
                       1    2                   1−γ                          γ
                         ⩽γ⩽ ,           ν⩾                and         θ=       .
                       5    5                   1+γ                         1−γ
Note also that, setting µ = γ in (68), we have
                           h∗ (γ)
                                                                            
               ∗                              γ(x + y)                      1
             Gγ,γ (x, y) −        = y · log              − (1 − x) · log         ,
                           1−γ                   y                         1−γ
and recall from (69) that
                                                                  
                 ∗                             1          ∗     θ
                fν,θ (x, y) = (x + y) · log       + 1+θ−x ·h          ,
                                               ν               1+θ−x
where we now work with the usual (non-binary) entropy function h∗ .
  Again we check the desired inequality on a line and then use the monotonicity of the
bounds to deduce the lemma. Here we use
                                           4(y + 1)
                                    x(y) =          ,                             (75)
                                               7
see Figure 7. Note that 4/7 ⩽ x(y) ⩽ 1 whenever 0 ⩽ y ⩽ 3/4.
                         h∗ (γ)   1
Claim B.2. G∗γ,γ x(y), y <       −   for every 0 ⩽ y ⩽ 3/4.
… (275 more lines)
```

</details>

Before formalizing Sections 13–14 I'm checking the numerical margins in Appendices B and C, since those claims involve two parameters and drive how the Lean proofs must be organized.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cat > /tmp/claude-0/s/256485473242/scratchpad/appB.py <<'EOF'
from math import log
def h(p): return -p*log(p)-(1-p)*log(1-p) if 0<p<1 else 0
def G(mu,g,x,y):
    v = g/(1-g)*log(1/mu) + x*log(1/(1-mu))
    if y>0: v += y*log(mu*(x+y)/y)
    return v
def f(nu,th,x,y):
    return (x+y)*log(1/nu) + (1+th-x)*h(th/(1+th-x))
N=400
# Lemma 13.7
best=(-9,None); bestG=(-9,None); bestF=(-9,None)
for i in range(N+1):
    g=0.2+0.2*i/N; th=g/(1-g); nu=1-41*g/40; T=h(g)/(1-g)
    for j in range(N+1):
        y=0.75*j/N; x=4*(y+1)/7
        a=G(g,g,x,y)-T; b=f(nu,th,x,y)-T
        if a>bestG[0]: bestG=(a,(g,y))
        if b>bestF[0]: bestF=(b,(g,x))
print("13.7 G line max", bestG, " f line max", bestF, "target -0.02")
# true max over region of min
best=-9
for i in range(0,N+1,8):
    g=0.2+0.2*i/N; th=g/(1-g); nu=1-41*g/40; T=h(g)/(1-g)
    for a in range(101):
        x=a/100
        for b in range(76):
            y=b/100
            m=min(G(g,g,x,y),f(nu,th,x,y))-T
            best=max(best,m)
print("13.7 true max-min", best)
bestG=(-9,None); bestF=(-9,None)
for i in range(N+1):
    g=0.4+(9/19-0.4)*i/N; th=g/(1-g); nu=1-g; T=h(g)/(1-g)
    for j in range(N+1):
        y=(5/7)*j/N; x=3*y/5+0.552
        a=G(0.4,g,x,y)-T; b=f(nu,th,x,y)-T
        if a>bestG[0]: bestG=(a,(g,y))
        if b>bestF[0]: bestF=(b,(g,x))
print("13.8 G line max", bestG, " f line max", bestF, "target", -1/80)
… (12 more lines)
```

**Output**

```
13.7 G line max (-0.029233355734616495, (0.4, 0.395625))  f line max (-0.02031943796348057, (0.4, 0.7964285714285715)) target -0.02
13.7 true max-min -0.02562622520039226
13.8 G line max (-0.014497694867675825, (0.47368421052631576, 0.4392857142857143))  f line max (-0.014005153083005206, (0.47368421052631576, 0.8016428571428572)) target -0.0125
13.8 true max-min -0.014516425126354093
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cat >> /tmp/claude-0/s/256485473242/scratchpad/appB.py <<'EOF'
print("monotonicity in gamma along lines")
def chk(name, fn, gs, ps):
    bad=0
    for p in ps:
        vals=[fn(g,p) for g in gs]
        if any(vals[i+1]<vals[i]-1e-12 for i in range(len(vals)-1)): bad+=1
    print(name,"nonmonotone count",bad,"of",len(ps))
gs=[0.2+0.2*i/200 for i in range(201)]
ys=[0.75*j/150 for j in range(151)]
chk("B2 G", lambda g,y: G(g,g,4*(y+1)/7,y)-h(g)/(1-g), gs, ys)
xs=[4/7+(3/7)*j/150 for j in range(151)]
chk("B3 f", lambda g,x: f(1-41*g/40,g/(1-g),x,7*x/4-1)-h(g)/(1-g), gs, xs[:-1])
gs2=[0.4+(9/19-0.4)*i/200 for i in range(201)]
ys2=[(5/7)*j/150 for j in range(151)]
chk("C1 G", lambda g,y: G(0.4,g,3*y/5+0.552,y)-h(g)/(1-g), gs2, ys2)
xs2=[0.552+(3/7)*j/150 for j in range(151)]
chk("C2 f", lambda g,x: f(1-g,g/(1-g),x,5*x/3-0.92)-h(g)/(1-g), gs2, xs2)
EOF
python3 /tmp/claude-0/s/256485473242/scratchpad/appB.py 2>&1 | tail -5
```

**Output**

```
monotonicity in gamma along lines
B2 G nonmonotone count 42 of 151
B3 f nonmonotone count 150 of 150
C1 G nonmonotone count 0 of 151
C2 f nonmonotone count 38 of 151
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && grep -n "^theorem\|^def\|^noncomputable def\|^lemma" ExponentialRamsey/Diag/Sec12.lean | head -30; grep -n -A12 "theorem logb_choose_le" ExponentialRamsey/Diag/Sec12.lean | head -20; grep -n "^theorem\|^def\|^noncomputable def" ExponentialRamsey/Book/Sec4.lean | head -30
```

**Output**

```
19:noncomputable def h2 (p : ℝ) : ℝ := -(p * Real.logb 2 p) - (1 - p) * Real.logb 2 (1 - p)
21:theorem h2_symm (p : ℝ) : h2 (1 - p) = h2 p := by
25:theorem logb_choose_le {a b : ℕ} (hb : b ≤ a) :
60:noncomputable def f1 (x y : ℝ) : ℝ := x + y + (2 - x) * h2 (1 / (2 - x))
63:noncomputable def f2 (η x y : ℝ) : ℝ :=
67:noncomputable def ff (η x y : ℝ) : ℝ := if x < 3 / 4 then f1 x y else f2 η x y
70:noncomputable def gg (x y : ℝ) : ℝ :=
74:noncomputable def etaA : ℝ := 1 / 100000
77:def Lemma_12_3 : Prop :=
81:theorem logb_ramsey_le_ES {k t : ℕ} (htk : t < k) :
107:theorem corollary_12_2 (h10 : Theorem_10_1) :
210:theorem k_mul_gg {k : ℕ} (hk : 0 < k) (t s : ℕ) :
224:theorem diagonal_ramsey_of (h10 : Theorem_10_1) (h123 : Lemma_12_3) :
25:theorem logb_choose_le {a b : ℕ} (hb : b ≤ a) :
26-    Real.logb 2 (a.choose b) ≤ a * h2 (b / a) := by
27-  rcases Nat.eq_zero_or_pos a with rfl | ha
28-  · have : b = 0 := by omega
29-    subst this; simp
30-  have haR : (0 : ℝ) < a := by exact_mod_cast ha
31-  rcases Nat.eq_zero_or_pos b with rfl | hb0
32-  · simp [h2]
33-  rcases eq_or_lt_of_le hb with rfl | hba
34-  · simp [h2, div_self haR.ne']
35-  have hC : (0 : ℝ) < a.choose b := by exact_mod_cast Nat.choose_pos hb
36-  set p := (b : ℝ) / a with hp
37-  have hp0 : 0 ≤ p := by positivity
19:noncomputable def gbinom (x : ℝ) (b : ℕ) : ℝ := (descPochhammer ℝ b).eval x / b.factorial
21:theorem gbinom_natCast (a b : ℕ) : gbinom a b = a.choose b := by
24:theorem gbinom_eq_prod (x : ℝ) (b : ℕ) :
29:theorem exp_neg_two_mul_le {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1 / 2) : exp (-2 * x) ≤ 1 - x := by
41:theorem fact_4_2 {a b : ℕ} {σ : ℝ} (hσ0 : 0 < σ) (hσ1 : σ ≤ 1) (hb : (b : ℝ) ≤ σ * a / 2) :
118:theorem fact_4_2_mono {a b : ℕ} {σ σ' : ℝ} (hσ : 0 < σ) (hσσ' : σ ≤ σ') (ha : 0 < (a : ℝ)) :
134:def commonBlue (S X' : Finset V) : Finset V := X'.filter fun v => ∀ s ∈ S, Gᶜ.Adj s v
137:theorem sum_card_commonBlue (U X' : Finset V) (b : ℕ) :
156:theorem jensen_choose (X' : Finset V) (hX' : X'.Nonempty) (d : V → ℕ) (b : ℕ)
175:theorem exists_blueBook_of_clique {X U : Finset V} {a b : ℕ} {μ σ₀ : ℝ} (hUX : U ⊆ X)
291:theorem lemma_4_1 {V : Type*} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 30,50p ExponentialRamsey/Diag/Sec11.lean; sed -n 40,58p ExponentialRamsey/Diag/Sec12.lean
```

**Output**

```
rw [hs.card_eq, Fintype.card_fin] at this; omega
  · obtain ⟨s, hs⟩ := not_forall_not.1 h'
    have := Finset.card_le_univ s
    rw [hs.card_eq, Fintype.card_fin] at this; omega

/-- The bound `s log(µ/β) ≤ s log(µ(s+t)/s) + E(4 log k + 2)` used in the proof of Lemma 11.2
(this replaces the case analysis via Lemma 8.6 in the paper). -/
theorem s_log_bound {k : ℕ} (hk : 1 ≤ k) {s t E μ β : ℝ} (hs : 0 ≤ s) (ht : 0 ≤ t) (hE : 0 ≤ E)
    (hμ : 0 < μ) (hμ1 : μ ≤ 1) (hμlog : Real.log (1 / μ) ≤ 1)
    (hβ : 1 / (k : ℝ) ^ 2 ≤ β) (hβμ : β ≤ μ) (hβ1 : β < 1)
    (h85 : s ≤ β / (1 - β) * t + E) :
    s * Real.log (μ / β) ≤ s * Real.log (μ * (s + t) / s) + E * (4 * Real.log k + 2) := by
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk
  have hlogk : 0 ≤ Real.log k := Real.log_nonneg hkR
  have hβ0 : 0 < β := lt_of_lt_of_le (by positivity) hβ
  rcases hs.lt_or_eq with hs | hs
  swap
  · subst hs; simp only [zero_mul, zero_add]; positivity
  -- `s - E ≤ β (s + t)`
  have hsE : s - E ≤ β * (s + t) := by
    have h1 : s * (1 - β) ≤ β * t + E * (1 - β) := by
  have h := choose_mul_pow_le_one a b hp0 hp1
  unfold h2
  simp only [Real.logb]
  rw [div_le_iff₀ hl2]
  have hbR : (0 : ℝ) < b := by exact_mod_cast hb0
  have hpos : 0 < p := by positivity
  have hp1' : p < 1 := by rw [hp, div_lt_one haR]; exact_mod_cast hba
  have hab : ((a - b : ℕ) : ℝ) = a * (1 - p) := by
    rw [Nat.cast_sub hb, hp]; field_simp
  have hbap : (b : ℝ) = a * p := by rw [hp]; field_simp
  have hlog := Real.log_le_log (by positivity) h
  rw [Real.log_one, Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by positivity) (by positivity), Real.log_pow, Real.log_pow, hab, hbap] at hlog
  have e : a * (-(p * (Real.log p / Real.log 2)) - (1 - p) * (Real.log (1 - p) / Real.log 2)) *
      Real.log 2 = a * (-(p * Real.log p) - (1 - p) * Real.log (1 - p)) := by
    field_simp
  rw [e]
  nlinarith
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 50,107p ExponentialRamsey/Diag/Sec11.lean
```

**Output**

```
have h1 : s * (1 - β) ≤ β * t + E * (1 - β) := by
      have := mul_le_mul_of_nonneg_right h85 (by linarith : (0 : ℝ) ≤ 1 - β)
      have e : (β / (1 - β) * t + E) * (1 - β) = β * t + E * (1 - β) := by
        have : (1 : ℝ) - β ≠ 0 := by linarith
        field_simp
      linarith
    nlinarith
  by_cases h2E : 2 * E ≤ s
  · -- `β ≥ (s - E)/(s + t)`
    have hsE0 : 0 < s - E := by linarith
    have hst : 0 < s + t := by linarith
    have hβ' : (s - E) / (s + t) ≤ β := by rw [div_le_iff₀ hst]; linarith
    have h1 : Real.log (μ / β) ≤ Real.log (μ * (s + t) / (s - E)) := by
      apply Real.log_le_log (by positivity)
      rw [div_le_div_iff₀ hβ0 hsE0]
      have := mul_le_mul_of_nonneg_left hβ' hμ.le
      rw [mul_div_assoc', div_le_iff₀ hst] at this
      linarith
    have h2 : Real.log (μ * (s + t) / (s - E)) =
        Real.log (μ * (s + t) / s) + Real.log (s / (s - E)) := by
      rw [← Real.log_mul (by positivity) (by positivity)]
      congr 1
      rw [div_mul_div_comm, mul_comm (μ * (s + t)) s, mul_div_mul_left _ _ hs.ne']
    have h3 : s * Real.log (s / (s - E)) ≤ 2 * E := by
      have := Real.log_le_sub_one_of_pos (show 0 < s / (s - E) by positivity)
      have e : s / (s - E) - 1 = E / (s - E) := by
        rw [div_sub_one hsE0.ne']; congr 1; ring
      rw [e] at this
      have h4 : s * (E / (s - E)) ≤ 2 * E := by
        rw [mul_div_assoc', div_le_iff₀ hsE0]; nlinarith
      nlinarith [mul_le_mul_of_nonneg_left this hs.le]
    calc s * Real.log (μ / β) ≤ s * Real.log (μ * (s + t) / (s - E)) :=
          mul_le_mul_of_nonneg_left h1 hs.le
      _ = s * Real.log (μ * (s + t) / s) + s * Real.log (s / (s - E)) := by rw [h2]; ring
      _ ≤ s * Real.log (μ * (s + t) / s) + E * (4 * Real.log k + 2) := by nlinarith
  · push Not at h2E
    -- `s log(µ/β) ≤ s · 2 log k` and `s log(µ(s+t)/s) ≥ s log µ ≥ -2E log(1/µ)`
    have h1 : Real.log (μ / β) ≤ 2 * Real.log k := by
      have : μ / β ≤ (k : ℝ) ^ 2 := by
        rw [div_le_iff₀ hβ0]
… (17 more lines)
```

</details>

Writing Section 13 part 1: the definitions F*/G*/h*, Lemmas 13.3–13.4, Observation 13.5 and Theorem 13.2.

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/NearDiag/Sec13a.lean</summary>

```lean
/-
# Section 13, part 1: Theorem 13.2

Definitions (natural logarithms, as in the paper's Section 13):
* `hE p = -p log p - (1-p) log(1-p)` (the entropy function `h*`);
* [paper: (68)] `G*_{µ,γ}(x, y) = γ/(1-γ) log(1/µ) + x log(1/(1-µ)) + y log(µ(x+y)/y)`;
* [paper: (69)] `f*_{ν,θ}(x, y) = (x+y) log(1/ν) + (1+θ-x) h*(θ/(1+θ-x))`.

[paper: Theorem 13.2] For `µ₀ ≤ µ ≤ 1/2 ≤ ν ≤ 1`, if a colouring of `K_n` (here: of a set `U`)
has red density at least `ν` and no red `K_k` and no blue `K_ℓ`, then there are
`0 ≤ x ≤ 1` and `0 ≤ y ≤ µx/(1-µ) + η` with `log n / k ≤ F*_{ν,k,ℓ}(x,y) + η` and
`log n / k ≤ G*_{µ,γ}(x,y) + η`. We state it directly with `f*` in place of `F*`, i.e. combined
with [paper: Observation 13.5] (`F* ≤ f*`, from the Erdős–Szekeres bound and Fact 12.1).
As everywhere in this formalization we assume `ℓ ≥ µ₀ k`.

The proof uses
* [paper: Lemma 13.3] `log n ≤ ℓ log(1/µ) + t log(1/(1-µ)) + s log(µ(s+t)/s) + ηk`;
* [paper: Lemma 13.4] `n ≤ e^{ηk} (1/ν)^{s+t} R(k-t, ℓ)`.
-/
import ExponentialRamsey.OffDiag.Sec10b
import ExponentialRamsey.Diag.Sec12

namespace ExponentialRamsey

open Finset Real Filter

/-- The entropy function `h*(p) = -p log p - (1-p) log(1-p)` (natural logarithm). -/
noncomputable def hE (p : ℝ) : ℝ := -(p * Real.log p) - (1 - p) * Real.log (1 - p)

/-- [paper: (68)] -/
noncomputable def Gstar (μ γ x y : ℝ) : ℝ :=
  γ / (1 - γ) * Real.log (1 / μ) + x * Real.log (1 / (1 - μ)) + y * Real.log (μ * (x + y) / y)

/-- [paper: (69)] -/
noncomputable def fstar (ν θ x y : ℝ) : ℝ :=
  (x + y) * Real.log (1 / ν) + (1 + θ - x) * hE (θ / (1 + θ - x))

theorem hE_eq (p : ℝ) : hE p = h2 p * Real.log 2 := by
  have hl2 : Real.log 2 ≠ 0 := (Real.log_pos (by norm_num)).ne'
  unfold hE h2; simp only [Real.logb]; field_simp

/-- [paper: Fact 12.1] in natural logarithms: `log C(a, b) ≤ a h*(b/a)`. -/
theorem log_choose_le {a b : ℕ} (hb : b ≤ a) : Real.log (a.choose b) ≤ a * hE (b / a) := by
  have h := logb_choose_le hb
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  rw [hE_eq, ← mul_assoc]
  simp only [Real.logb] at h
  rwa [div_le_iff₀ hl2] at h

/-- The variant of `s_log_bound` for `µ ≥ 1/k`: `s log(µ/β) ≤ s log(µ(s+t)/s) + 2E(4 log k + 2)`. -/
theorem s_log_bound' {k : ℕ} (hk : 1 ≤ k) {s t E μ β : ℝ} (hs : 0 ≤ s) (ht : 0 ≤ t) (hE : 0 ≤ E)
    (hμ : 0 < μ) (hμ1 : μ ≤ 1) (hμlog : Real.log (1 / μ) ≤ Real.log k)
    (hβ : 1 / (k : ℝ) ^ 2 ≤ β) (hβμ : β ≤ μ) (hβ1 : β < 1)
    (h85 : s ≤ β / (1 - β) * t + E) :
    s * Real.log (μ / β) ≤ s * Real.log (μ * (s + t) / s) + 2 * (E * (4 * Real.log k + 2)) := by
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk
  have hlogk : 0 ≤ Real.log k := Real.log_nonneg hkR
  have hβ0 : 0 < β := lt_of_lt_of_le (by positivity) hβ
  rcases hs.lt_or_eq with hs | hs
  swap
… (164 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; timeout 1200 lake build ExponentialRamsey.Diag.Sec12 2>&1 | grep -E "error|Build" | head -3; timeout 1200 lake env lean ExponentialRamsey/NearDiag/Sec13a.lean 2>&1 | grep -E -A4 "error|⊢" | head -80
```

**Output**

```
Build completed successfully (18456 jobs).
ExponentialRamsey/NearDiag/Sec13a.lean:211:20: error: linarith failed to find a contradiction
case b0
μ₀ η : ℝ
hμ₀ : 0 < μ₀
hη : 0 < η
--
⊢ False
failed
ExponentialRamsey/NearDiag/Sec13a.lean:222:4: error: (deterministic) timeout at `«Mathlib.Tactic.Linarith.SimplexAlgorithm.Gauss.getTableauImp»`, maximum number of heartbeats (200000) has been reached

Note: Use `set_option maxHeartbeats <num>` to set the limit.

Hint: Additional diagnostic information may be available using the `set_option diagnostics true` command.
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/Sec13a.lean"
s=open(f).read()
s=s.replace("""      calc ν ^ (s + t) * exp (-(θ * k)) * (n / 3) ≤
          redDensity G X Y ^ (s + t) * exp (-(θ * k)) * #Y := by
            gcongr; linarith""","""      calc ν ^ (s + t) * exp (-(θ * k)) * (n / 3) ≤
          redDensity G X Y ^ (s + t) * exp (-(θ * k)) * #Y :=
            mul_le_mul (mul_le_mul_of_nonneg_right h2 (exp_pos _).le) (by linarith) (by positivity)
              (by have := redDensity_nonneg (G := G) X Y; positivity)""")
s=s.replace("""    rw [e1] at hlog
    push_cast at hlog ⊢
    nlinarith""","""    rw [e1] at hlog
    push_cast at hlog ⊢
    have : θ * k = η / 4 * k := by rw [hθ]
    linarith""")
open(f,"w").write(s)
EOF
export PATH="$HOME/.elan/bin:$PATH"; timeout 1200 lake env lean ExponentialRamsey/NearDiag/Sec13a.lean 2>&1 | grep -E -A4 "error|⊢" | head -60
```

**Output**

```
(Bash completed with no output)
```

</details>

Lemmas 13.3/13.4 compile. Next: Theorem 13.2 in (x, y) form, the statements of Lemmas 13.7/13.8, and the resulting near-diagonal bounds.

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/NearDiag/Sec13b.lean</summary>

```lean
/-
# Section 13, part 2: Theorem 13.2 and its two applications

* [paper: Theorem 13.2] (with Observation 13.5), for a set `U` of vertices.
* The statements of [paper: Lemma 13.7] and [paper: Lemma 13.8] (purely numerical; proved in
  `NearDiag/AppendixB.lean` and `NearDiag/AppendixC.lean`), with an explicit margin
  (`1/1000`, resp. `1/2000`) which absorbs the `o(1)` terms.
* `near_diag_A`: if `1/5 ≤ γ ≤ 2/5` and the red density in `U` is at least `1 - 41γ/40`, then
  `|U| ≤ e^{-k/50} C(k+ℓ, ℓ)` (Theorem 13.2 + Lemma 13.7 + Fact 13.6, as in case (a) of the
  proof of Theorem 13.9);
* `near_diag_B`: if `2/5 ≤ γ ≤ 9/19` and the red density in `U` is at least `1 - γ`, then
  `|U| ≤ e^{-k/80} C(k+ℓ, ℓ)` (Theorem 13.2 + Lemma 13.8 + Fact 13.6, case (a) of the proof
  of Theorem 13.1).
-/
import ExponentialRamsey.NearDiag.Sec13a

namespace ExponentialRamsey

open Finset Real Filter

theorem hE_nonneg {p : ℝ} (h0 : 0 ≤ p) (h1 : p ≤ 1) : 0 ≤ hE p := by
  unfold hE
  have a := Real.log_nonpos h0 h1
  have b := Real.log_nonpos (by linarith : 0 ≤ 1 - p) (by linarith : 1 - p ≤ 1)
  nlinarith [mul_nonneg h0 (neg_nonneg.2 a), mul_nonneg (by linarith : 0 ≤ 1 - p) (neg_nonneg.2 b)]

/-- [paper: Theorem 13.2] (combined with Observation 13.5). -/
theorem theorem_13_2 {μ₀ η : ℝ} (hμ₀ : 0 < μ₀) (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, μ₀ * k ≤ ℓ → ℓ ≤ k → ∀ μ ν : ℝ, μ₀ ≤ μ → μ ≤ 1 / 2 →
      1 / 2 ≤ ν → ν ≤ 1 →
      ∀ {V : Type} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (U : Finset V),
        ¬ HasClique G k U → ¬ HasClique Gᶜ ℓ U →
        ν * (#U * (#U - 1)) ≤ ∑ u ∈ U, (#(redNbhd G u U) : ℝ) →
        ∃ x y : ℝ, 0 ≤ x ∧ x ≤ 1 ∧ 0 ≤ y ∧ y ≤ μ / (1 - μ) * x + η ∧
          Real.log #U ≤ k * (fstar ν (ℓ / k) x y + η) ∧
          Real.log #U ≤ k * (Gstar μ (ℓ / (k + ℓ)) x y + η) := by
  filter_upwards [lemma_13_3_4 hμ₀ hη, eventually_ge_atTop 1,
    eventually_rpow_le (r := 0) (by norm_num) (Real.log 3) hη] with k h134 hk1 hlog3
  simp only [Real.rpow_zero, mul_one] at hlog3
  intro ℓ hℓ hℓk μ ν hμ hμ2 hν hν1 V _ G _ U hred hblue hdens
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have hk0 : (0 : ℝ) < k := by linarith
  have hℓ0 : (0 : ℝ) ≤ ℓ := Nat.cast_nonneg _
  have hμ0 : 0 < μ := lt_of_lt_of_le hμ₀ hμ
  rcases lt_or_ge #U 4 with hU4 | hU4
  · -- small `U`: take `x = y = 0`
    have hlogU : Real.log #U ≤ Real.log 3 := by
      rcases Nat.eq_zero_or_pos #U with h0 | h0
      · rw [h0]; simp; positivity
      · apply Real.log_le_log (by exact_mod_cast h0)
        have : #U ≤ 3 := by omega
        exact_mod_cast this
    refine ⟨0, 0, le_rfl, by norm_num, le_rfl, by
      have : 0 ≤ μ / (1 - μ) * 0 := by simp
      linarith, ?_, ?_⟩
    · have : 0 ≤ fstar ν (ℓ / k) 0 0 := by
        unfold fstar
        simp only [add_zero, zero_mul, zero_add, sub_zero]
        apply mul_nonneg (by positivity)
        apply hE_nonneg (by positivity)
… (224 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; timeout 1200 lake build ExponentialRamsey.NearDiag.Sec13a 2>&1 | grep -E "error|Build" | head -3; timeout 1200 lake env lean ExponentialRamsey/NearDiag/Sec13b.lean 2>&1 | grep -E -A4 "error|⊢" | head -80
```

**Output**

```
ExponentialRamsey/NearDiag/Sec13b.lean:115:63: error: unsolved goals
μ₀ η : ℝ
hμ₀ : 0 < μ₀
hη : 0 < η
k : ℕ
--
⊢ ↑ℓ * ↑k * (↑k)⁻¹ = ↑ℓ
ExponentialRamsey/NearDiag/Sec13b.lean:165:37: error: No goals to be solved
ExponentialRamsey/NearDiag/Sec13b.lean:169:4: error: linarith failed to find a contradiction
k ℓ : ℕ
hk : 1 ≤ k
hℓ : 1 ≤ ℓ
h : 1 ≤ rexp 2 * ↑k * ↑ℓ * ↑((k + ℓ).choose ℓ) * (↑ℓ / (↑k + ↑ℓ)) ^ ℓ * (1 - ↑ℓ / (↑k + ↑ℓ)) ^ k
--
⊢ False
failed
ExponentialRamsey/NearDiag/Sec13b.lean:173:2: error: linarith failed to find a contradiction
k ℓ : ℕ
hk : 1 ≤ k
hℓ : 1 ≤ ℓ
h : 1 ≤ rexp 2 * ↑k * ↑ℓ * ↑((k + ℓ).choose ℓ) * (↑ℓ / (↑k + ↑ℓ)) ^ ℓ * (1 - ↑ℓ / (↑k + ↑ℓ)) ^ k
--
⊢ False
failed
Try this:
  [apply] ring_nf
  
--
ExponentialRamsey/NearDiag/Sec13b.lean:207:41: error: unsolved goals
h137 : Lemma_13_7
hη : 0 < 1 / 2000
k : ℕ
h132 :
--
⊢ 1 = ↑k * (↑k)⁻¹
ExponentialRamsey/NearDiag/Sec13b.lean:220:60: error: unsolved goals
h137 : Lemma_13_7
hη : 0 < 1 / 2000
k : ℕ
h132 :
… (21 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/Sec13b.lean"
s=open(f).read()
s=s.replace("""    have e3 : ((s : ℝ) + t) * Real.log (1 / ν) = k * ((t / k + s / k) * Real.log (1 / ν)) := by
      field_simp; ring""","""    have e3 : ((s : ℝ) + t) * Real.log (1 / ν) = k * ((t / k + s / k) * Real.log (1 / ν)) := by
      have := hk0.ne'
      field_simp; ring""")
s=s.replace("""    have e3 : (ℓ : ℝ) * Real.log (1 / μ) = k * (ℓ / k * Real.log (1 / μ)) := by field_simp""","""    have e3 : (ℓ : ℝ) * Real.log (1 / μ) = k * (ℓ / k * Real.log (1 / μ)) := by
      have := hk0.ne'
      field_simp""")
s=s.replace("""theorem fact_13_6 {k ℓ : ℕ} (hk : 1 ≤ k) (hℓ : 1 ≤ ℓ) :""","""theorem fact_13_6 {k ℓ : ℕ} (hk : 1 ≤ k) (hℓ : 1 ≤ ℓ) (hℓk : ℓ ≤ k) :""")
s=s.replace("""    unfold hE; rw [hkℓ]; field_simp; ring
  have hlℓ : Real.log ℓ ≤ Real.log k + Real.log 2 := by
    rw [← Real.log_mul (by positivity) (by norm_num)]
    apply Real.log_le_log (by positivity)
    nlinarith
  rw [e]
  push_cast at hlog
  have hl2 : Real.log 2 < 1 := by have := Real.log_two_lt_d9; linarith
  nlinarith""","""    unfold hE; rw [hkℓ]; field_simp
  have hlℓ : Real.log ℓ ≤ Real.log k :=
    Real.log_le_log (by positivity) (by exact_mod_cast hℓk)
  rw [e]
  push_cast at hlog
  linarith""")
s=s.replace("""  have hθ : (ℓ : ℝ) / k = γ / (1 - γ) := by
    rw [hγ]; field_simp; ring""","""  have hθ : (ℓ : ℝ) / k = γ / (1 - γ) := by
    have := hk0.ne'
    rw [hγ]; field_simp; ring""")
s=s.replace("""  have h136 := fact_13_6 hk1 hℓpos""","""  have h136 := fact_13_6 hk1 hℓpos hℓk""")
s=s.replace("""  have hkT : (k : ℝ) * (hE γ / (1 - γ)) = (k + ℓ) * hE γ := by
    have : (k : ℝ) = (k + ℓ) * (1 - γ) := by rw [hγ]; field_simp; ring
    rw [this]; field_simp""","""  have hkT : (k : ℝ) * (hE γ / (1 - γ)) = (k + ℓ) * hE γ := by
    have h1 : (k : ℝ) / (1 - γ) = k + ℓ := by
      rw [div_eq_iff (by linarith)]; rw [hγ]; field_simp; ring
    calc (k : ℝ) * (hE γ / (1 - γ)) = (k / (1 - γ)) * hE γ := by ring
      _ = _ := by rw [h1]""")
open(f,"w").write(s)
EOF
export PATH="$HOME/.elan/bin:$PATH"; timeout 1200 lake env lean ExponentialRamsey/NearDiag/Sec13b.lean 2>&1 | grep -E -A4 "error|⊢" | head -60
```

**Output**

```
ExponentialRamsey/NearDiag/Sec13b.lean:116:63: error: unsolved goals
μ₀ η : ℝ
hμ₀ : 0 < μ₀
hη : 0 < η
k : ℕ
--
⊢ ↑ℓ * ↑k * (↑k)⁻¹ = ↑ℓ
ExponentialRamsey/NearDiag/Sec13b.lean:172:2: warning: Unused tactic linter: `push_cast at hlog` does not change the goal.

Note: This linter can be disabled with `set_option linter.unusedTactic false`
Try this:
--
ExponentialRamsey/NearDiag/Sec13b.lean:207:41: error: unsolved goals
h137 : Lemma_13_7
hη : 0 < 1 / 2000
k : ℕ
h132 :
--
⊢ 1 = ↑k * (↑k)⁻¹
Try this:
  [apply] ring_nf
  
  The `ring` tactic failed to close the goal. Use `ring_nf` to obtain a normal form.
--
ExponentialRamsey/NearDiag/Sec13b.lean:265:41: error: unsolved goals
h138 : Lemma_13_8
k : ℕ
h132 :
  ∀ (ℓ : ℕ),
--
⊢ 1 = ↑k * (↑k)⁻¹
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 112,118p ExponentialRamsey/NearDiag/Sec13b.lean; sed -n 203,209p ExponentialRamsey/NearDiag/Sec13b.lean
```

**Output**

```
rw [e2, e1] at hC
    rw [e3] at hF
    nlinarith
  · -- the `G*` bound
    have e1 : (ℓ : ℝ) / (k + ℓ) / (1 - ℓ / (k + ℓ)) = ℓ / k := by
      have : (k : ℝ) + ℓ ≠ 0 := by positivity
      field_simp; ring
  obtain ⟨x, y, hx0, hx1, hy0, hy1, hF, hG⟩ :=
    h132 ℓ hℓ1 hℓk γ (1 - 41 / 40 * γ) hγ1 (by linarith) (by linarith) (by linarith) G U hred
      hblue hdens
  rw [← hγ] at hG
  have hθ : (ℓ : ℝ) / k = γ / (1 - γ) := by
    have := hk0.ne'
    rw [hγ]; field_simp; ring
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/Sec13b.lean"
s=open(f).read()
s=s.replace("""    have e1 : (ℓ : ℝ) / (k + ℓ) / (1 - ℓ / (k + ℓ)) = ℓ / k := by
      have : (k : ℝ) + ℓ ≠ 0 := by positivity
      field_simp; ring""","""    have e1 : (ℓ : ℝ) / (k + ℓ) / (1 - ℓ / (k + ℓ)) = ℓ / k := by
      have h : (k : ℝ) + ℓ ≠ 0 := by positivity
      have h1 : (1 : ℝ) - ℓ / (k + ℓ) = k / (k + ℓ) := by field_simp; ring
      rw [h1, div_div_div_cancel_right₀ h]""")
s=s.replace("""  have hθ : (ℓ : ℝ) / k = γ / (1 - γ) := by
    have := hk0.ne'
    rw [hγ]; field_simp; ring""","""  have hθ : (ℓ : ℝ) / k = γ / (1 - γ) := by
    rw [div_eq_div_iff hk0.ne' (by linarith)]
    linarith""")
open(f,"w").write(s)
EOF
export PATH="$HOME/.elan/bin:$PATH"; timeout 1200 lake env lean ExponentialRamsey/NearDiag/Sec13b.lean 2>&1 | grep -E -A4 "error|⊢" | head -60
```

**Output**

```
(Bash completed with no output)
```

</details>

Theorem 13.2 and the two near-diagonal bounds compile. Next: a reusable "Erdős–Szekeres steps until (a) or (b)" lemma (used by Theorems 13.9, 13.1 and 14.1), then Theorem 13.9.

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/NearDiag/Sec13c.lean</summary>

```lean
/-
# Section 13, part 3: blue steps and Theorem 13.9

* `blue_steps`: the existence of the sequence `x_1, …, x_m` in the proofs of Theorems 13.9, 13.1
  (and, applied to the complementary colouring, Theorem 14.1): a blue clique `S` of size `m`
  with `|N_B(S)| ≥ n r^m ∏_{i<m} (ℓ-i)/(k+ℓ-i) - m` (70)/(71) such that either
  (a) `m < ℓ - ℓ₀` and the blue density in `U = N_B(S)` is at most `r γ'`, or (b) `m = ℓ - ℓ₀`.
* [paper: Theorem 13.9] `R(k, ℓ) ≤ e^{-ℓ/50 + o(k)} C(k+ℓ, ℓ)` for `ℓ ≤ 2k/3`
  (assuming Lemma 13.7).
-/
import ExponentialRamsey.NearDiag.Sec13b

namespace ExponentialRamsey

open Finset Real Filter

/-- The sequence of blue Erdős–Szekeres steps. -/
theorem blue_steps {n k ℓ ℓ₀ : ℕ} {r : ℝ} (hℓ₀ : ℓ₀ ≤ ℓ) (hr0 : 0 ≤ r)
    (hr : ∀ m, m < ℓ - ℓ₀ → r * (((ℓ - m : ℕ) : ℝ) / (k + (ℓ - m : ℕ))) ≤ 1)
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] :
    ∃ m : ℕ, ∃ S : Finset (Fin n), m ≤ ℓ - ℓ₀ ∧ #S = m ∧ Gᶜ.IsClique (S : Set (Fin n)) ∧
      esThr r n k ℓ m - m ≤ #(blueCore G S) ∧
      (m = ℓ - ℓ₀ ∨ (m < ℓ - ℓ₀ ∧ ∑ u ∈ blueCore G S, (#(redNbhd Gᶜ u (blueCore G S)) : ℝ) ≤
        r * (((ℓ - m : ℕ) : ℝ) / (k + (ℓ - m : ℕ))) *
          (#(blueCore G S) * (#(blueCore G S) - 1)))) := by
  classical
  let P : ℕ → Prop := fun m => ∃ S : Finset (Fin n), #S = m ∧ Gᶜ.IsClique (S : Set (Fin n)) ∧
    esThr r n k ℓ m - m ≤ #(blueCore G S)
  have hP0 : P 0 := ⟨∅, by simp, by simp, by
    rw [esThr_zero, blueCore_empty, Finset.card_univ, Fintype.card_fin]; simp⟩
  obtain ⟨m, hm⟩ : ∃ m, m = Nat.findGreatest P (ℓ - ℓ₀) := ⟨_, rfl⟩
  have hPm : P m := hm ▸ Nat.findGreatest_spec (Nat.zero_le _) hP0
  have hmℓ : m ≤ ℓ - ℓ₀ := hm ▸ Nat.findGreatest_le _
  have hmax : ∀ j, m < j → j ≤ ℓ - ℓ₀ → ¬ P j := fun j h1 h2 =>
    Nat.findGreatest_is_greatest (hm ▸ h1) h2
  obtain ⟨S, hSc, hSb, hthr⟩ := hPm
  refine ⟨m, S, hmℓ, hSc, hSb, hthr, ?_⟩
  rcases eq_or_lt_of_le hmℓ with h | h
  · exact Or.inl h
  refine Or.inr ⟨h, ?_⟩
  by_contra hcase
  push Not at hcase
  obtain ⟨y, hy, hydeg⟩ := exists_blue_deg hcase
  have hg1 := hr m h
  have hg0 : 0 ≤ r * (((ℓ - m : ℕ) : ℝ) / (k + (ℓ - m : ℕ))) := by positivity
  apply hmax (m + 1) (by omega) (by omega)
  refine ⟨insert y S, ?_, isClique_insert_blueCore hSb hy, ?_⟩
  · rw [Finset.card_insert_of_notMem (not_mem_of_mem_blueCore hy), hSc]
  · rw [blueCore_insert hy, esThr_succ _ _ _ _ _ (by omega), mul_assoc]
    push_cast
    exact thr_step hthr hydeg hg0 hg1 (Nat.cast_nonneg _)

/-- `C(k+ℓ, ℓ) ≥ e^{ℓ/2}` when `ℓ ≤ k`. -/
theorem exp_half_le_choose {k ℓ : ℕ} (h : ℓ ≤ k) : exp ((ℓ : ℝ) / 2) ≤ (k + ℓ).choose ℓ := by
  rcases Nat.eq_zero_or_pos ℓ with h0 | h0
  · subst h0; simp
  have hℓ : (0 : ℝ) < ℓ := by exact_mod_cast h0
  have hkℓ : (ℓ : ℝ) ≤ k := by exact_mod_cast h
  have h2 : exp (1 / 2) ≤ ((k + ℓ : ℕ) : ℝ) / ℓ := by
    have := Real.exp_bound_div_one_sub_of_interval (show (0 : ℝ) ≤ 1 / 2 by norm_num)
… (248 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; timeout 1200 lake build ExponentialRamsey.NearDiag.Sec13b 2>&1 | grep -E "error|Build" | head -3; timeout 1500 lake env lean ExponentialRamsey/NearDiag/Sec13c.lean 2>&1 | grep -E -A5 "error|⊢" | head -100
```

**Output**

```
ExponentialRamsey/NearDiag/Sec13c.lean:11:0: error: object file '/home/user/Final_Project/lean/.lake/build/lib/lean/ExponentialRamsey/NearDiag/Sec13b.olean' of module ExponentialRamsey.NearDiag.Sec13b does not exist
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; (timeout 1200 lake build ExponentialRamsey.NearDiag.Sec13b > /tmp/claude-0/s/256485473242/scratchpad/b.log 2>&1; echo EXIT $? >> /tmp/claude-0/s/256485473242/scratchpad/b.log) ; tail -3 /tmp/claude-0/s/256485473242/scratchpad/b.log; ls .lake/build/lib/lean/ExponentialRamsey/OffDiag/ | head; cat lakefile.toml
```

**Output**

```
/bin/bash: line 1: 28434 Killed                  timeout 1200 lake build ExponentialRamsey.NearDiag.Sec13b > /tmp/claude-0/s/256485473242/scratchpad/b.log 2>&1
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
EXIT 137
Restrict.ilean
Restrict.ilean.hash
Restrict.olean
Restrict.olean.hash
Restrict.trace
Sec10a.ilean
Sec10a.ilean.hash
Sec10a.olean
Sec10a.olean.hash
Sec10a.trace
name = "ExponentialRamsey"
version = "0.1.0"
defaultTargets = ["ExponentialRamsey"]

[leanOptions]
pp.unicode.fun = true
autoImplicit = false
relaxedAutoImplicit = false
maxSynthPendingDepth = 3
linter.unusedSectionVars = false

[[require]]
name = "mathlib"
git = "https://github.com/leanprover-community/mathlib4.git"
# Pinned for reproducibility; bump with tools/update_mathlib.sh
rev = "12684b83f9b4fb128b3f0fbe9553b3f6144cb253"

[[lean_lib]]
name = "ExponentialRamsey"
```

</details>

Lake itself is running out of memory on deep targets, so I'll compile the new modules directly with `lean -o` instead.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && cat > tools/compile.sh <<'EOF'
#!/usr/bin/env bash
# Compile one module directly with `lean` (bypassing `lake build`, whose own memory use can blow
# up on deep targets in small containers). Dependencies must already be compiled.
# Usage: tools/compile.sh ExponentialRamsey.NearDiag.Sec13b
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export PATH="$HOME/.elan/bin:$PATH"
cd "$ROOT/lean"
mod="$1"
path="${mod//.//}"
out=".lake/build/lib/lean/$path"
mkdir -p "$(dirname "$out")"
lake env lean -o "$out.olean" -i "$out.ilean" "$path.lean" 2>&1 | grep -v "module system" \
  | grep -E -A6 "error|sorry" | head -${MAXLINES:-80}
echo "exit: ${PIPESTATUS[0]}"
EOF
chmod +x tools/compile.sh; time tools/compile.sh ExponentialRamsey.NearDiag.Sec13a; time tools/compile.sh ExponentialRamsey.NearDiag.Sec13b
```

**Output**

```
exit: 0

real	0m17.876s
user	0m14.689s
sys	0m3.291s
exit: 0

real	0m10.055s
user	0m22.355s
sys	0m1.046s
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=120 tools/compile.sh ExponentialRamsey.NearDiag.Sec13c
```

**Output**

```
ExponentialRamsey/NearDiag/Sec13c.lean:98:6: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  ?a * (?b / ?c)
in the target expression
  n * r ^ j ≤ E * C + m * C / C'

n C C' u m E r : ℝ
j : ℕ
--
ExponentialRamsey/NearDiag/Sec13c.lean:266:65: error: unsolved goals
h137 : Lemma_13_7
η : ℝ
hη : 0 < η
k : ℕ
h101 :
  ∀ (ℓ : ℕ),
--
ExponentialRamsey/NearDiag/Sec13c.lean:268:8: error: (deterministic) timeout at `whnf`, maximum number of heartbeats (200000) has been reached

Note: Use `set_option maxHeartbeats <num>` to set the limit.

Hint: Additional diagnostic information may be available using the `set_option diagnostics true` command.
ExponentialRamsey/NearDiag/Sec13c.lean:272:6: error: (deterministic) timeout at `«tactic execution»`, maximum number of heartbeats (200000) has been reached

Note: Use `set_option maxHeartbeats <num>` to set the limit.

Hint: Additional diagnostic information may be available using the `set_option diagnostics true` command.
ExponentialRamsey/NearDiag/Sec13c.lean:215:33: error: (deterministic) timeout at `«tactic execution»`, maximum number of heartbeats (200000) has been reached

Note: Use `set_option maxHeartbeats <num>` to set the limit.

Hint: Additional diagnostic information may be available using the `set_option diagnostics true` command.
ExponentialRamsey/NearDiag/Sec13c.lean:101:0: error: (deterministic) timeout at `whnf`, maximum number of heartbeats (200000) has been reached

Note: Use `set_option maxHeartbeats <num>` to set the limit.

Hint: Additional diagnostic information may be available using the `set_option diagnostics true` command.
exit: 1
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/Sec13c.lean"
s=open(f).read()
s=s.replace("""  have h1 : n * r ^ j * C' / C ≤ E * C' + m := by linarith
  rw [div_le_iff₀ hC] at h1
  rw [mul_div_assoc', le_div_iff₀ hC' ]
  nlinarith""","""  have h1 : n * r ^ j * C' / C ≤ E * C' + m := by linarith
  rw [div_le_iff₀ hC] at h1
  have key : n * r ^ j * C' ≤ (E * C + m * C / C') * C' := by
    rw [add_mul, div_mul_cancel₀ _ hC'.ne']
    linarith [h1, show (E * C' + m) * C = E * C * C' + m * C by ring]
  exact le_of_mul_le_mul_right key hC'

/-- The last step of the proofs of Theorems 13.9 and 13.1: if `n ≤ E C + m C/C'` with
`E ≤ 3 e^{-L}`, `2(m+1) e^L ≤ C'` and `F ≥ 8`, then `2n < e^{-L} F C`. -/
theorem fin_glue {n C C' m L E F : ℝ} (hC : 0 < C) (hC' : 0 < C') (hm : 0 ≤ m)
    (hn : n ≤ E * C + m * C / C') (hE : E ≤ 3 * exp (-L)) (hbig : 2 * (m + 1) * exp L ≤ C')
    (hF : 8 ≤ F) : 2 * n < exp (-L) * F * C := by
  have he : exp (-L) * exp L = 1 := by rw [← Real.exp_add]; simp
  have heL := exp_pos (-L)
  have h1 : m * C / C' ≤ exp (-L) * C / 2 := by
    rw [div_le_iff₀ hC', div_mul_eq_mul_div, le_div_iff₀ (by norm_num : (0 : ℝ) < 2)]
    have : 2 * m * exp L ≤ C' := by nlinarith [exp_pos L]
    have h2 : 2 * m ≤ C' * exp (-L) := by
      have := mul_le_mul_of_nonneg_right this heL.le
      rw [mul_assoc, he, mul_one] at this; linarith
    nlinarith
  have h2 : E * C ≤ 3 * exp (-L) * C := mul_le_mul_of_nonneg_right hE hC.le
  have h3 : 8 * (exp (-L) * C) ≤ F * (exp (-L) * C) :=
    mul_le_mul_of_nonneg_right hF (by positivity)
  have h4 : 0 < exp (-L) * C := by positivity
  nlinarith

/-- Absorbing the factor `(41/40)^m ≥ e^{m/50}`. -/
theorem pow_glue {n C Y m ℓ' : ℝ} {j : ℕ} (hn : 0 ≤ n) (hC : 0 ≤ C) (hY : 0 ≤ Y) (hjm : (j : ℝ) = m)
    (h : n * (41 / 40) ^ j ≤ exp (-ℓ' / 50 + 1) * C + Y) :
    n ≤ exp (-(ℓ' + m) / 50 + 1) * C + Y := by
  have h41 := exp_le_pow_41_40 j
  rw [hjm] at h41
  have e : exp (-ℓ' / 50 + 1) = exp (-(ℓ' + m) / 50 + 1) * exp (m / 50) := by
… (58 more lines)
```

**Output**

```
ExponentialRamsey/NearDiag/Sec13c.lean:115:21: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  rexp (-L) * rexp L
in the target expression
  2 * m * (rexp L * rexp (-L)) ≤ C' * rexp (-L)

n C C' m L E F : ℝ
hC : 0 < C
exit: 1
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/Sec13c.lean"
s=open(f).read()
s=s.replace("""      rw [mul_assoc, he, mul_one] at this; linarith""","""      rw [mul_assoc, mul_comm (exp L), he, mul_one] at this; linarith""")
open(f,"w").write(s)
EOF
cd .. && MAXLINES=120 tools/compile.sh ExponentialRamsey.NearDiag.Sec13c
```

**Output**

```
exit: 0
```

</details>

Theorem 13.9 compiles. Committing, then Theorem 13.1.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Section 13: Theorem 13.2 (Lemmas 13.3-13.4, Obs 13.5), Fact 13.6, Theorem 13.9 (from Lemma 13.7)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; echo ok
```

**Output**

```
ok
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -n '/theorem theorem_13_9/,/^  obtain ⟨m, S, hmℓ/p' ExponentialRamsey/NearDiag/Sec13c.lean | head -120 | tail -50
```

**Output**

```
have := Real.log_two_gt_d9
        rw [show (8 : ℝ) = 2 ^ 3 by norm_num, Real.log_pow]; push_cast; linarith
      linarith
    nlinarith
  -- `k/4 < ℓ ≤ 2k/3`: blue steps with `ξ = 1/40`
  have hℓ3 : 3 ≤ ℓ := by
    have : (3 : ℝ) ≤ ℓ := by linarith
    exact_mod_cast this
  obtain ⟨B, hB⟩ : ∃ B : ℝ, B = exp (-(ℓ : ℝ) / 50 + η * k) * C := ⟨_, rfl⟩
  rw [← hB]
  have hB6 : 6 < B := by
    have h := six_lt_exp_choose hℓ3 hℓk (d := ℓ / 50) (by linarith)
    rw [← hC] at h
    rw [hB]
    calc (6 : ℝ) < exp (-((ℓ : ℝ) / 50)) * C := h
      _ ≤ _ := mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 (by
          have : 0 ≤ η * k := by positivity
          rw [neg_div]; linarith)) hC0.le
  by_contra hcon
  push Not at hcon
  obtain ⟨N, hN⟩ : ∃ N, N = ramsey k ℓ := ⟨_, rfl⟩
  rw [← hN] at hcon
  have hN1 : 1 ≤ N := by
    have : (1 : ℝ) ≤ N := by linarith
    exact_mod_cast this
  obtain ⟨n, hn⟩ : ∃ n, n = N - 1 := ⟨_, rfl⟩
  have hnR : (n : ℝ) = N - 1 := by rw [hn, Nat.cast_sub hN1]; simp
  have hBn : B ≤ 2 * n := by rw [hnR]; linarith
  have hnot : ¬ RamseyProp n k ℓ := lt_ramsey_iff.1 (by rw [← hN]; omega)
  simp only [RamseyProp, not_forall, not_or, not_not] at hnot
  obtain ⟨G, hG1, hG2⟩ := hnot
  classical
  set ℓ₀ := k / 4 with hℓ₀
  have hℓ₀R : (k : ℝ) / 4 - 1 < ℓ₀ ∧ (ℓ₀ : ℝ) ≤ k / 4 := by
    constructor
    · have : k < 4 * ℓ₀ + 4 := by omega
      have : (k : ℝ) < 4 * ℓ₀ + 4 := by exact_mod_cast this
      linarith
    · have : 4 * ℓ₀ ≤ k := by omega
      have : (4 * ℓ₀ : ℝ) ≤ k := by exact_mod_cast this
… (10 more lines)
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/NearDiag/Sec13d.lean</summary>

```lean
/-
# Section 13, part 4: Theorem 13.1

[paper: Theorem 13.1] `R(k, ℓ) ≤ e^{-ℓ/80 + o(k)} C(k+ℓ, ℓ)` for `ℓ ≤ 9k/10` (assuming Lemmas
13.7 and 13.8). If `ℓ ≤ 2k/3` this is Theorem 13.9; otherwise take blue steps until either
`ℓ - m = ⌊2k/3⌋` (then apply Theorem 13.9) or the red density in `U` is at least `1 - γ'`
(then apply Theorem 13.2 and Lemma 13.8, i.e. `near_diag_B`).
-/
import ExponentialRamsey.NearDiag.Sec13c

namespace ExponentialRamsey

open Finset Real Filter

/-- To bound `R(k, ℓ) ≤ B` (with `B ≥ 2`) it suffices to show that no colouring of `K_n` with
`2n ≥ B` avoids a red `K_k` and a blue `K_ℓ` (we apply this with `n = R(k, ℓ) - 1`). -/
theorem ramsey_le_of {k ℓ : ℕ} {B : ℝ} (hB : 2 ≤ B)
    (h : ∀ n : ℕ, B ≤ 2 * n → ∀ G : SimpleGraph (Fin n), G.CliqueFree k → Gᶜ.CliqueFree ℓ → False) :
    (ramsey k ℓ : ℝ) ≤ B := by
  by_contra hcon
  push Not at hcon
  obtain ⟨N, hN⟩ : ∃ N, N = ramsey k ℓ := ⟨_, rfl⟩
  rw [← hN] at hcon
  have hN1 : 1 ≤ N := by
    have : (1 : ℝ) ≤ N := by linarith
    exact_mod_cast this
  have hnR : ((N - 1 : ℕ) : ℝ) = N - 1 := by rw [Nat.cast_sub hN1]; simp
  have hnot : ¬ RamseyProp (N - 1) k ℓ := lt_ramsey_iff.1 (by rw [← hN]; omega)
  simp only [RamseyProp, not_forall, not_or, not_not] at hnot
  obtain ⟨G, hG1, hG2⟩ := hnot
  exact h (N - 1) (by rw [hnR]; linarith) G hG1 hG2

/-- [paper: Theorem 13.1] (assuming Lemmas 13.7 and 13.8). -/
theorem theorem_13_1 (h137 : Lemma_13_7) (h138 : Lemma_13_8) {η : ℝ} (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, (ℓ : ℝ) ≤ 9 / 10 * k →
      (ramsey k ℓ : ℝ) ≤ exp (-(ℓ : ℝ) / 80 + η * k) * (k + ℓ).choose ℓ := by
  filter_upwards [theorem_13_9 h137 (show 0 < η / 2 by positivity), near_diag_B h138,
    eventually_big2, eventually_ge_atTop 2000,
    tendsto_natCast_atTop_atTop.eventually_ge_atTop (2 * Real.log 8 / η)] with
    k h139 hB' hbig hk hkη
  intro ℓ hℓ
  have hkR : (2000 : ℝ) ≤ k := by exact_mod_cast hk
  have hk0 : (0 : ℝ) < k := by linarith
  have hηk : Real.log 8 ≤ η / 2 * k := by
    have := mul_le_mul_of_nonneg_left hkη (show 0 ≤ η / 2 by positivity)
    rwa [show η / 2 * (2 * Real.log 8 / η) = Real.log 8 by field_simp] at this
  have h8 : 8 ≤ exp (η / 2 * k) := by
    rw [← Real.exp_log (show (0 : ℝ) < 8 by norm_num)]; exact Real.exp_le_exp.2 hηk
  have hηk0 : 0 ≤ η / 2 * k := by positivity
  have hℓR : (0 : ℝ) ≤ ℓ := Nat.cast_nonneg _
  have hℓk : ℓ ≤ k := by
    have : (ℓ : ℝ) ≤ k := by linarith
    exact_mod_cast this
  obtain ⟨C, hC⟩ : ∃ C : ℝ, C = ((k + ℓ).choose ℓ : ℝ) := ⟨_, rfl⟩
  rw [← hC]
  have hC0 : 0 < C := by rw [hC]; exact_mod_cast Nat.choose_pos (by omega)
  rcases le_or_gt (ℓ : ℝ) (2 / 3 * k) with hℓ23 | hℓ23
  · -- `ℓ ≤ 2k/3`: Theorem 13.9
    have h := h139 ℓ hℓ23
    rw [← hC] at h
… (114 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && MAXLINES=120 tools/compile.sh ExponentialRamsey.NearDiag.Sec13d
```

**Output**

```
exit: 0
```

</details>

Theorem 13.1 compiles on the first try. Now Section 14; checking what my Lemma 4.1 machinery provides for the "jump" Lemma 14.3.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -n 36,60p ExponentialRamsey/Book/Sec4.lean; sed -n 150,300p ExponentialRamsey/Book/Sec4.lean
```

**Output**

```
rw [div_le_iff₀ hpos]
  nlinarith

/-- [paper: Fact 4.2] (lower bound) If `b ≤ σa/2` then
`σ^b C(a,b) exp(-b²/(σa)) ≤ C(σa, b)`. -/
theorem fact_4_2 {a b : ℕ} {σ : ℝ} (hσ0 : 0 < σ) (hσ1 : σ ≤ 1) (hb : (b : ℝ) ≤ σ * a / 2) :
    σ ^ b * a.choose b * exp (-(b : ℝ) ^ 2 / (σ * a)) ≤ gbinom (σ * a) b := by
  rcases Nat.eq_zero_or_pos b with rfl | hbpos
  · simp [gbinom_eq_prod]
  have ha : (0 : ℝ) < a := by
    have : (0 : ℝ) < b := by exact_mod_cast hbpos
    by_contra h
    push Not at h
    nlinarith
  have hσa : 0 < σ * a := mul_pos hσ0 ha
  rw [← gbinom_natCast, gbinom_eq_prod, gbinom_eq_prod]
  -- compare the products factor by factor
  have hfac : ∀ j ∈ range b,
      σ * ((a : ℝ) - j) * exp (-2 * j / (σ * a)) ≤ σ * a - j := by
    intro j hj
    rw [Finset.mem_range] at hj
    have hjb : (j : ℝ) < b := by exact_mod_cast hj
    have hx0 : 0 ≤ (j : ℝ) / (σ * a) := by positivity
    have hx1 : (j : ℝ) / (σ * a) ≤ 1 / 2 := by
      rw [div_le_iff₀ hσa]; linarith
  · rintro ⟨⟨hSU, hS⟩, h⟩
    exact ⟨fun x hx => ⟨hSU hx, h x hx⟩, hS⟩
  · rintro ⟨hS, hc⟩
    exact ⟨⟨fun x hx => (hS hx).1, hc⟩, fun x hx => (hS hx).2⟩

/-- Jensen's inequality for the binomial coefficients `C(d_v, b)`. -/
theorem jensen_choose (X' : Finset V) (hX' : X'.Nonempty) (d : V → ℕ) (b : ℕ)
    (havg : (b : ℝ) - 1 ≤ (∑ v ∈ X', (d v : ℝ)) / #X') :
    #X' * gbinom ((∑ v ∈ X', (d v : ℝ)) / #X') b ≤ ∑ v ∈ X', ((d v).choose b : ℝ) := by
  have hcard : (0 : ℝ) < #X' := by exact_mod_cast hX'.card_pos
  have h := descPochhammer_eval_div_factorial_le_sum_choose (n := b) (t := X') d
    (fun _ => 1 / (#X' : ℝ)) (fun _ _ => by positivity)
    (by rw [Finset.sum_const, nsmul_eq_mul]; field_simp)
    (by rw [← Finset.mul_sum, one_div_mul_eq_div]; exact havg)
  rw [← Finset.mul_sum, one_div_mul_eq_div, ← Finset.mul_sum] at h
… (136 more lines)
```

</details>

Lemma 14.3 needs the sharper Fact 14.4 (the paper notes Fact 4.2 is too weak there). Reading my Fact 4.2 proof to adapt it.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 1,35p ExponentialRamsey/Book/Sec4.lean; sed -n 60,135p ExponentialRamsey/Book/Sec4.lean
```

**Output**

```
/-
# Section 4: Big blue steps

* `fact_4_2`: the lower bound in Fact 4.2, `σ^b C(a,b) exp(-b²/(σa)) ≤ C(σa, b)`.
* `exists_blueBook_of_clique`: the core of the proof of Lemma 4.1 (averaging over random
  `b`-subsets `S` of a blue clique `U`, using convexity).
* `lemma_4_1`: Lemma 4.1 in explicit form (the numerical conditions, which hold for large `ℓ`,
  are hypotheses here and are checked in `Book/Asymptotics.lean`).
-/
import ExponentialRamsey.Book.Run

namespace ExponentialRamsey

open Finset Real

/-! ### Fact 4.2 -/

/-- The generalised binomial coefficient `C(x, b) = x(x-1)⋯(x-b+1)/b!` for real `x`. -/
noncomputable def gbinom (x : ℝ) (b : ℕ) : ℝ := (descPochhammer ℝ b).eval x / b.factorial

theorem gbinom_natCast (a b : ℕ) : gbinom a b = a.choose b := by
  rw [gbinom, Nat.cast_choose_eq_descPochhammer_div]

theorem gbinom_eq_prod (x : ℝ) (b : ℕ) :
    gbinom x b = (∏ j ∈ range b, (x - j)) / b.factorial := by
  rw [gbinom, descPochhammer_eval_eq_prod_range]

/-- `e^{-2x} ≤ 1 - x` for `0 ≤ x ≤ 1/2`. -/
theorem exp_neg_two_mul_le {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1 / 2) : exp (-2 * x) ≤ 1 - x := by
  have hpos : 0 < 1 + 2 * x := by linarith
  have h : 1 + 2 * x ≤ exp (2 * x) := by linarith [add_one_le_exp (2 * x)]
  have h2 : exp (-2 * x) ≤ 1 / (1 + 2 * x) := by
    rw [show -2 * x = -(2 * x) by ring, exp_neg, ← one_div]
    exact one_div_le_one_div_of_le hpos h
  refine h2.trans ?_
      rw [div_le_iff₀ hσa]; linarith
    have h1 := exp_neg_two_mul_le hx0 hx1
    have h2 : σ * ((a : ℝ) - j) ≤ σ * a := by
      have : (0 : ℝ) ≤ j := Nat.cast_nonneg j
      nlinarith
… (70 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 300,330p ExponentialRamsey/Book/Sec4.lean; grep -n -A8 "def IsBlueBook" ExponentialRamsey/Book/Defs.lean
```

**Output**

```
right
  have hUX : U ⊆ X := hUW.trans (Finset.filter_subset _ _)
  obtain ⟨S, T, hST, hS, hT⟩ := exists_blueBook_of_clique G hUX hU
    (fun u hu => (Finset.mem_filter.1 (hUW hu)).2) hσ₀ hσ₀μ hb hXa ha0
  exact ⟨S, T, hST, hS, hnum.trans hT⟩

end ExponentialRamsey
267:def IsBlueBook (X S T : Finset V) : Prop :=
268-  S ⊆ X ∧ T ⊆ X ∧ Disjoint S T ∧ Gᶜ.IsClique (S : Set V) ∧ ∀ s ∈ S, ∀ t ∈ T, Gᶜ.Adj s t
269-
270-/-- The blue books `(S, T)` in `X` with `|T| ≥ μ^{|S|} |X| / 2` (the books allowed in Step 2). -/
271-noncomputable def usefulBooks (μ : ℝ) (X : Finset V) : Finset (Finset V × Finset V) := by
272-  classical
273-  exact (X.powerset ×ˢ X.powerset).filter fun ST =>
274-    IsBlueBook G X ST.1 ST.2 ∧ μ ^ #ST.1 * #X / 2 ≤ (#ST.2 : ℝ)
275-
```

</details>

Writing Fact 14.4, Fact 14.5 and Lemma 14.3.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
src=open("ExponentialRamsey/Book/Sec4.lean").read()
# extract exists_blueBook_of_clique proof
i=src.index("theorem exists_blueBook_of_clique")
j=src.index("end Averaging")
body=src[i:j]
body=body.replace("theorem exists_blueBook_of_clique {X U : Finset V} {a b : ℕ} {μ σ₀ : ℝ} (hUX : U ⊆ X)\n    (hU : Gᶜ.IsNClique a U) (hdeg : ∀ u ∈ U, μ * #X ≤ (#(blueNbhd G u X) : ℝ))\n    (hσ₀ : 0 < σ₀) (hσ₀μ : σ₀ ≤ μ - a / #X) (hb : (b : ℝ) ≤ σ₀ * a / 2)\n    (hXa : a < #X) (ha0 : 0 < a) :\n    ∃ S T, IsBlueBook G X S T ∧ #S = b ∧\n      σ₀ ^ b * exp (-(b : ℝ) ^ 2 / (σ₀ * a)) * (#X - a) ≤ (#T : …
"theorem exists_blueBook_of_clique' {X U : Finset V} {a b : ℕ} {μ σ₀ : ℝ} (hUX : U ⊆ X)\n    (hU : Gᶜ.IsNClique a U) (hdeg : ∀ u ∈ U, μ * #X ≤ (#(blueNbhd G u X) : ℝ))\n    (hσ₀' : 7 / 15 ≤ σ₀) (hσ₀μ : σ₀ ≤ μ - a / #X) (hb7 : 7 * b ≤ a)\n    (hXa : a < #X) (ha0 : 0 < a) :\n    ∃ S T, IsBlueBook G X S T ∧ #S = b ∧\n      σ₀ ^ b * exp (-3 * (b : ℝ) ^ 2 / (4 * a)) * (#X - a) ≤ (#T : ℝ) := by\n  have  …
assert "exists_blueBook_of_clique'" in body
body=body.replace("""  have hF := fact_4_2 hσpos hσ1 hbσ
  have hmono := fact_4_2_mono (b := b) hσ₀ hσ₀σ ha""","""  have hF := fact_14_4 (le_trans hσ₀' hσ₀σ) hσ1 hb7
  have hmono : σ₀ ^ b * exp (-3 * (b : ℝ) ^ 2 / (4 * a)) ≤ σ ^ b * exp (-3 * (b : ℝ) ^ 2 / (4 * a)) :=
    mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hσ₀.le hσ₀σ b) (exp_pos _).le""")
body=body.replace("""  have hsumS : (#X' : ℝ) * (σ₀ ^ b * exp (-(b : ℝ) ^ 2 / (σ₀ * a))) * (a.choose b) ≤""","""  have hsumS : (#X' : ℝ) * (σ₀ ^ b * exp (-3 * (b : ℝ) ^ 2 / (4 * a))) * (a.choose b) ≤""")
body=body.replace("""    calc (#X' : ℝ) * (σ₀ ^ b * exp (-(b : ℝ) ^ 2 / (σ₀ * a))) * (a.choose b)
        ≤ #X' * (σ ^ b * exp (-(b : ℝ) ^ 2 / (σ * a))) * (a.choose b) := by
          apply mul_le_mul_of_nonneg_right _ (Nat.cast_nonneg _)
          exact mul_le_mul_of_nonneg_left hmono (Nat.cast_nonneg _)
      _ = #X' * (σ ^ b * a.choose b * exp (-(b : ℝ) ^ 2 / (σ * a))) := by ring""","""    calc (#X' : ℝ) * (σ₀ ^ b * exp (-3 * (b : ℝ) ^ 2 / (4 * a))) * (a.choose b)
        ≤ #X' * (σ ^ b * exp (-3 * (b : ℝ) ^ 2 / (4 * a))) * (a.choose b) := by
          apply mul_le_mul_of_nonneg_right _ (Nat.cast_nonneg _)
          exact mul_le_mul_of_nonneg_left hmono (Nat.cast_nonneg _)
      _ = #X' * (σ ^ b * a.choose b * exp (-3 * (b : ℝ) ^ 2 / (4 * a))) := by ring""")
body=body.replace("""  have hbest : (#X' : ℝ) * (σ₀ ^ b * exp (-(b : ℝ) ^ 2 / (σ₀ * a))) ≤ #(commonBlue G S X') := by""","""  have hbest : (#X' : ℝ) * (σ₀ ^ b * exp (-3 * (b : ℝ) ^ 2 / (4 * a))) ≤ #(commonBlue G S X') := by""")
header='''/-
# Section 14, part 1: Facts 14.4, 14.5 and Lemma 14.3

* [paper: Fact 14.4] If `b ≤ a/7` and `σ ≥ 7/15` then `C(σa, b) ≥ exp(-3b²/(4a)) σ^b C(a, b)`.
* [paper: Fact 14.5] `C(k+ℓ-b, ℓ-b) ≤ exp(-b²/(4k) + 1/2) γ^b C(k+ℓ, ℓ)` for `b ≤ ℓ ≤ k`.
* [paper: Lemma 14.3] the variant of Lemma 4.1 ("jumping" away from the diagonal): if at least
  `R(k, a)` vertices of `X` have at least `µ|X|` blue neighbours, then there is a red `K_k` or a
  blue book `(S, T)` with `|S| = b` and `|T| ≥ σ₀^b exp(-3b²/(4a)) (|X| - a)`, for any
  `7/15 ≤ σ₀ ≤ µ - a/|X|` and `7b ≤ a`.
-/
import ExponentialRamsey.NearDiag.Sec13d

namespace ExponentialRamsey

open Finset Real

… (144 more lines)
```

**Output**

```
ExponentialRamsey/NearDiag/Sec14a.lean:115:8: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  (?m.162 + ?m.163).choose ?m.162
in the target expression
  ↑((ℓ + k).choose k) = ↑((k + ℓ).choose ℓ)

k ℓ b : ℕ
hbℓ : b ≤ ℓ
--
ExponentialRamsey/NearDiag/Sec14a.lean:124:28: error: failed to prove strict positivity, but it would be possible to prove nonnegativity if desired
ExponentialRamsey/NearDiag/Sec14a.lean:126:4: error: linarith failed to find a contradiction
k ℓ b : ℕ
hbℓ : b ≤ ℓ
hℓk : ℓ ≤ k
hℓ : 1 ≤ ℓ
h :
  ((↑ℓ + ↑k) / ↑ℓ) ^ b * rexp (↑k / (↑ℓ + ↑k) * ↑b ^ 2 / (2 * ↑ℓ) - 1 / 2) * ↑((ℓ - b + k).choose k) ≤
exit: 1
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/Sec14a.lean"
s=open(f).read()
s=s.replace("""  have e2 : ((ℓ + k).choose k : ℝ) = ((k + ℓ).choose ℓ : ℝ) := by
    rw [Nat.choose_symm_add, add_comm]""","""  have e2 : ((ℓ + k).choose k : ℝ) = ((k + ℓ).choose ℓ : ℝ) := by
    rw [add_comm ℓ k, Nat.choose_symm_add]""")
s=s.replace("""  refine le_trans ?_ h
  rw [show ((ℓ : ℝ) + k) = k + ℓ by ring]
  apply mul_le_mul_of_nonneg_right _ (Nat.cast_nonneg _)
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.exp_le_exp.2
  have hb0 : (0 : ℝ) ≤ (b : ℝ) ^ 2 := by positivity
  have : (b : ℝ) ^ 2 / (4 * k) ≤ (k : ℝ) / (k + ℓ) * b ^ 2 / (2 * ℓ) := by""","""  refine le_trans ?_ h
  have hk0 : (0 : ℝ) < k := by linarith
  rw [show ((k : ℝ) + ℓ) = ℓ + k by ring]
  apply mul_le_mul_of_nonneg_right _ (Nat.cast_nonneg _)
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.exp_le_exp.2
  have hb0 : (0 : ℝ) ≤ (b : ℝ) ^ 2 := by positivity
  have : (b : ℝ) ^ 2 / (4 * k) ≤ (k : ℝ) / (ℓ + k) * b ^ 2 / (2 * ℓ) := by""")
open(f,"w").write(s)
EOF
cd .. && MAXLINES=150 tools/compile.sh ExponentialRamsey.NearDiag.Sec14a
```

**Output**

```
ExponentialRamsey/NearDiag/Sec14a.lean:127:4: error: linarith failed to find a contradiction
k ℓ b : ℕ
hbℓ : b ≤ ℓ
hℓk : ℓ ≤ k
hℓ : 1 ≤ ℓ
h :
  ((↑ℓ + ↑k) / ↑ℓ) ^ b * rexp (↑k / (↑ℓ + ↑k) * ↑b ^ 2 / (2 * ↑ℓ) - 1 / 2) * ↑((ℓ - b + k).choose k) ≤
exit: 1
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -n 120,130p ExponentialRamsey/NearDiag/Sec14a.lean; export PATH="$HOME/.elan/bin:$PATH"; lake env lean ExponentialRamsey/NearDiag/Sec14a.lean 2>&1 | grep -B3 -A30 "127:4" | grep "⊢\|this\|hb0"
```

**Output**

```
apply mul_le_mul_of_nonneg_right _ (Nat.cast_nonneg _)
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.exp_le_exp.2
  have hb0 : (0 : ℝ) ≤ (b : ℝ) ^ 2 := by positivity
  have : (b : ℝ) ^ 2 / (4 * k) ≤ (k : ℝ) / (ℓ + k) * b ^ 2 / (2 * ℓ) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have : (k + ℓ : ℝ) ≤ 2 * k := by linarith
    nlinarith [mul_le_mul_of_nonneg_left this (mul_nonneg hb0 (by positivity : (0:ℝ) ≤ ℓ))]
  linarith

section Averaging
hb0 : 0 ≤ ↑b ^ 2
this : ↑k + ↑ℓ ≤ 2 * ↑k
⊢ False
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/Sec14a.lean"
s=open(f).read()
s=s.replace("""    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have : (k + ℓ : ℝ) ≤ 2 * k := by linarith
    nlinarith [mul_le_mul_of_nonneg_left this (mul_nonneg hb0 (by positivity : (0:ℝ) ≤ ℓ))]""","""    have h1 : 1 / 2 ≤ (k : ℝ) / (ℓ + k) := by rw [le_div_iff₀ (by positivity)]; linarith
    have h2 : (b : ℝ) ^ 2 / (2 * k) ≤ b ^ 2 / (2 * ℓ) :=
      div_le_div_of_nonneg_left hb0 (by positivity) (by linarith)
    calc (b : ℝ) ^ 2 / (4 * k) = 1 / 2 * ((b : ℝ) ^ 2 / (2 * k)) := by field_simp; ring
      _ ≤ (k : ℝ) / (ℓ + k) * ((b : ℝ) ^ 2 / (2 * ℓ)) :=
          mul_le_mul h1 h2 (by positivity) (by positivity)
      _ = _ := by ring""")
open(f,"w").write(s)
EOF
cd .. && MAXLINES=150 tools/compile.sh ExponentialRamsey.NearDiag.Sec14a
```

**Output**

```
exit: 0
```

</details>

Facts 14.4/14.5 and Lemma 14.3 compile. Committing, then Lemma 14.2.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Theorem 13.1 (from Lemmas 13.7, 13.8); Facts 14.4, 14.5; Lemma 14.3

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; echo ok; grep -n "def eps\|theorem eps_pos\|theorem eps_le\|tendsto.*eps" lean/ExponentialRamsey/Book/*.lean | head
```

**Output**

```
ok
lean/ExponentialRamsey/Book/Context.lean:99:theorem eps_pos : 0 < eps k := ExponentialRamsey.eps_pos C.one_le_k
lean/ExponentialRamsey/Book/Context.lean:101:theorem eps_le_quarter : eps k ≤ 1 / 4 := by
lean/ExponentialRamsey/Book/Defs.lean:70:noncomputable def eps (k : ℕ) : ℝ := (k : ℝ) ^ (-(1 / 4 : ℝ))
lean/ExponentialRamsey/Book/Height.lean:16:theorem eps_pos (hk : 1 ≤ k) : 0 < eps k :=
lean/ExponentialRamsey/Book/Height.lean:19:theorem eps_le_one (hk : 1 ≤ k) : eps k ≤ 1 :=
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/NearDiag/Sec14b.lean</summary>

```lean
/-
# Section 14, part 2: Lemma 14.2

[paper: Lemma 14.2] Let `k, ℓ` be sufficiently large with `9k/10 ≤ ℓ ≤ k`. If
`n ≥ e^{-k/400} C(k+ℓ, ℓ)`, then every red-blue colouring of `E(K_n)` with blue density at least
`γ = ℓ/(k+ℓ)` contains a red `K_k` or a blue `K_ℓ`.

Formal version (for a set `U`, as for Lemmas 9.2 and 10.2): if `U` contains no red `K_k` and
no blue `K_ℓ` and the blue density in `U` is at least `γ`, then `2|U| < e^{-k/400} C(k+ℓ, ℓ)`.
We use Theorem 13.1, hence this depends on Lemmas 13.7 and 13.8.

Deviation: the paper counts the vertices of blue degree at least `(γ - 2ε)n` with
`ε = k^{-1/4}`; we use the constant `ε = 1/2000`, which is small enough for the final
numerical inequality (`b²/k + k/400 - b²/(4k) ≤ k/100 < (ℓ - b)/80`).
-/
import ExponentialRamsey.NearDiag.Sec14a

namespace ExponentialRamsey

open Finset Real Filter

/-- `2^{ℓ-a} C(k+a, a) ≤ C(k+ℓ, ℓ)` for `a ≤ ℓ ≤ k` (each step at most halves). -/
theorem two_pow_mul_choose_le {k a ℓ : ℕ} (haℓ : a ≤ ℓ) (hℓk : ℓ ≤ k) :
    2 ^ (ℓ - a) * (k + a).choose a ≤ (k + ℓ).choose ℓ := by
  obtain ⟨d, rfl⟩ : ∃ d, ℓ = a + d := ⟨ℓ - a, by omega⟩
  rw [show a + d - a = d by omega]
  induction d with
  | zero => simp
  | succ d ih =>
    have ih := ih (by omega) (by omega)
    have h := Nat.add_one_mul_choose_eq (k + (a + d)) (a + d)
    rw [show k + (a + d) + 1 = k + (a + (d + 1)) by omega,
      show a + d + 1 = a + (d + 1) by omega] at h
    have h2 : 2 * (a + (d + 1)) ≤ k + (a + d) + 1 := by omega
    have h3 : 2 * (k + (a + d)).choose (a + d) * (a + (d + 1)) ≤
        (k + (a + (d + 1))).choose (a + (d + 1)) * (a + (d + 1)) := by
      rw [← h]; nlinarith
    have h4 : 2 * (k + (a + d)).choose (a + d) ≤ (k + (a + (d + 1))).choose (a + (d + 1)) :=
      Nat.le_of_mul_le_mul_right h3 (by omega)
    calc 2 ^ (d + 1) * (k + a).choose a = 2 * (2 ^ d * (k + a).choose a) := by ring
      _ ≤ 2 * (k + (a + d)).choose (a + d) := by omega
      _ ≤ _ := h4

/-- The counting step in the proof of Lemma 14.2: if the blue density in `U` is at least `γ`,
then at least `2ε|U| - 1` vertices have blue degree at least `(γ - 2ε)|U|`. -/
theorem many_high_blue {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
    {U : Finset V} {γ ε : ℝ} (hε : 0 ≤ ε) (hεγ : 2 * ε ≤ γ) (hγ1 : γ ≤ 1)
    (hsum : γ * (#U * (#U - 1)) ≤ ∑ u ∈ U, (#(redNbhd Gᶜ u U) : ℝ)) :
    2 * ε * #U - 1 ≤ #(U.filter fun x => (γ - 2 * ε) * #U ≤ (#(redNbhd Gᶜ x U) : ℝ)) := by
  set W := U.filter fun x => (γ - 2 * ε) * #U ≤ (#(redNbhd Gᶜ x U) : ℝ) with hW
  set N := (#U : ℝ)
  have hN0 : 0 ≤ N := Nat.cast_nonneg _
  have hdeg : ∀ x ∈ U, (#(redNbhd Gᶜ x U) : ℝ) ≤ N := fun x _ =>
    by exact_mod_cast Finset.card_le_card redNbhd_subset
  have hsplit := Finset.sum_filter_add_sum_filter_not U
    (fun x => (γ - 2 * ε) * #U ≤ (#(redNbhd Gᶜ x U) : ℝ)) (fun u => (#(redNbhd Gᶜ u U) : ℝ))
  have h1 : ∑ u ∈ W, (#(redNbhd Gᶜ u U) : ℝ) ≤ #W * N := by
    rw [← smul_eq_mul, ← Finset.sum_const]
    exact Finset.sum_le_sum fun x hx => hdeg x (Finset.mem_filter.1 hx).1
  have h2 : ∑ u ∈ U.filter (fun x => ¬ (γ - 2 * ε) * #U ≤ (#(redNbhd Gᶜ x U) : ℝ)),
… (39 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=150 tools/compile.sh ExponentialRamsey.NearDiag.Sec14b
```

**Output**

```
ExponentialRamsey/NearDiag/Sec14b.lean:54:7: error: mod_cast has type
  #(redNbhd ?m.199 ?m.201 ?m.202) ≤ #?m.202
but is expected to have type
  ↑(#(redNbhd Gᶜ x U)) ≤ N
ExponentialRamsey/NearDiag/Sec14b.lean:58:23: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  #?m.267 • ?b
in the target expression
  ∑ u ∈ W, ↑(#(redNbhd Gᶜ u U)) ≤ ↑(#W) • N

V : Type u_1
inst✝¹ : DecidableEq V
--
ExponentialRamsey/NearDiag/Sec14b.lean:69:29: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  #?m.465 • ?b
in the target expression
  ∑ u ∈ U with ¬(γ - 2 * ε) • ↑(#U) ≤ ↑(#(redNbhd Gᶜ u U)), ↑(#(redNbhd Gᶜ u U)) ≤
    ↑(#({x ∈ U | ¬(γ - 2 * ε) • ↑(#U) ≤ ↑(#(redNbhd Gᶜ x U))})) * (γ - 2 * ε) • ↑(#U)

V : Type u_1
--
ExponentialRamsey/NearDiag/Sec14b.lean:71:32: error: mod_cast has type
  #(filter ?m.480 ?m.482) ≤ #?m.482
but is expected to have type
  ↑(#W) ≤ N
ExponentialRamsey/NearDiag/Sec14b.lean:77:2: error: unsolved goals
case inr
V : Type u_1
inst✝¹ : DecidableEq V
G : SimpleGraph V
inst✝ : DecidableRel G.Adj
U : Finset V
--
ExponentialRamsey/NearDiag/Sec14b.lean:94:60: error: linarith failed to find a contradiction
k b ℓ₁ θ : ℝ
hk : 4000 ≤ k
hb : b ≤ k / 10 + 1
hℓ₁ : 9 * k / 10 - 1 ≤ ℓ₁
hθ : θ ≤ 1 / 2000
h : b < 0
--
… (8 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/Sec14b.lean"
s=open(f).read()
i=s.index("theorem many_high_blue")
j=s.index("/-- The final numerical inequality")
s=s[:i]+'''theorem many_high_blue {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
    {U : Finset V} {γ ε : ℝ} (hε : 0 ≤ ε) (hεγ : 2 * ε ≤ γ) (hγ1 : γ ≤ 1)
    (hsum : γ * (#U * (#U - 1)) ≤ ∑ u ∈ U, (#(redNbhd Gᶜ u U) : ℝ)) :
    2 * ε * #U - 1 ≤ #(U.filter fun x => (γ - 2 * ε) * #U ≤ (#(redNbhd Gᶜ x U) : ℝ)) := by
  classical
  obtain ⟨W, hW⟩ : ∃ W, W = U.filter fun x => (γ - 2 * ε) * #U ≤ (#(redNbhd Gᶜ x U) : ℝ) :=
    ⟨_, rfl⟩
  rw [← hW]
  have hN0 : (0 : ℝ) ≤ #U := Nat.cast_nonneg _
  have hdeg : ∀ x ∈ U, (#(redNbhd Gᶜ x U) : ℝ) ≤ #U := fun x _ => by
    have := Finset.card_le_card (redNbhd_subset (G := Gᶜ) (x := x) (S := U))
    exact_mod_cast this
  have hsplit := Finset.sum_filter_add_sum_filter_not U
    (fun x => (γ - 2 * ε) * #U ≤ (#(redNbhd Gᶜ x U) : ℝ)) (fun u => (#(redNbhd Gᶜ u U) : ℝ))
  rw [← hW] at hsplit
  have h1 : ∑ u ∈ W, (#(redNbhd Gᶜ u U) : ℝ) ≤ #W * #U := by
    calc ∑ u ∈ W, (#(redNbhd Gᶜ u U) : ℝ) ≤ ∑ u ∈ W, (#U : ℝ) :=
          Finset.sum_le_sum fun x hx => hdeg x (by rw [hW] at hx; exact (Finset.mem_filter.1 hx).1)
      _ = #W * #U := by rw [Finset.sum_const, nsmul_eq_mul]
  obtain ⟨W', hW'⟩ : ∃ W', W' = U.filter fun x => ¬ (γ - 2 * ε) * #U ≤ (#(redNbhd Gᶜ x U) : ℝ) :=
    ⟨_, rfl⟩
  rw [← hW'] at hsplit
  have hc : (#W' : ℝ) = #U - #W := by
    have := Finset.card_filter_add_card_filter_not (s := U)
      (fun x => (γ - 2 * ε) * #U ≤ (#(redNbhd Gᶜ x U) : ℝ))
    rw [← hW, ← hW'] at this
    have : ((#W + #W' : ℕ) : ℝ) = #U := by rw [this]
    push_cast at this; linarith
  have h2 : ∑ u ∈ W', (#(redNbhd Gᶜ u U) : ℝ) ≤ (#U - #W) * ((γ - 2 * ε) * #U) := by
    calc ∑ u ∈ W', (#(redNbhd Gᶜ u U) : ℝ) ≤ ∑ u ∈ W', (γ - 2 * ε) * (#U : ℝ) :=
          Finset.sum_le_sum fun x hx => by
            rw [hW'] at hx; exact (not_le.1 (Finset.mem_filter.1 hx).2).le
      _ = _ := by rw [Finset.sum_const, nsmul_eq_mul, hc]
  have hWN : (#W : ℝ) ≤ #U := by
    rw [hW]; exact_mod_cast Finset.card_le_card (Finset.filter_subset _ _)
… (29 more lines)
```

**Output**

```
ExponentialRamsey/NearDiag/Sec14b.lean:86:2: error: unsolved goals
case inr
V : Type u_1
inst✝¹ : DecidableEq V
G : SimpleGraph V
inst✝ : DecidableRel G.Adj
U : Finset V
exit: 1
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/Sec14b.lean"
s=open(f).read()
s=s.replace("""  · rw [← hN]; simp
""","""  · rw [← hN]; have : (0 : ℝ) ≤ #W := Nat.cast_nonneg _
    linarith
""")
open(f,"w").write(s)
EOF
cd .. && MAXLINES=150 tools/compile.sh ExponentialRamsey.NearDiag.Sec14b
```

**Output**

```
exit: 0
```

</details>

Lemma 14.2's counting and numeric pieces compile. Now its main proof.

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/NearDiag/Sec14c.lean</summary>

```lean
/-
# Section 14, part 3: the proof of Lemma 14.2
-/
import ExponentialRamsey.NearDiag.Sec14b

namespace ExponentialRamsey

open Finset Real Filter

/-- `M (k+1) ≤ e^{ck}` for large `k`. -/
theorem eventually_exp_ge {c : ℝ} (hc : 0 < c) (M : ℝ) :
    ∀ᶠ k : ℕ in atTop, M * ((k : ℝ) + 1) ≤ exp (c * k) := by
  filter_upwards [eventually_ge_atTop 1,
    tendsto_natCast_atTop_atTop.eventually_ge_atTop (4 * (|M| + 1) / c ^ 2)] with k hk1 hk
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have hq := Real.quadratic_le_exp_of_nonneg (show 0 ≤ c * k by positivity)
  have h1 : 4 * (|M| + 1) ≤ c ^ 2 * k := by
    rw [div_le_iff₀ (by positivity)] at hk; linarith
  have h2 : M * ((k : ℝ) + 1) ≤ (|M| + 1) * (2 * k) := by
    have := le_abs_self M
    nlinarith [abs_nonneg M]
  have h3 : (|M| + 1) * (2 * k) ≤ (c * k) ^ 2 / 2 := by
    have : (c * k) ^ 2 / 2 = c ^ 2 * k * k / 2 := by ring
    rw [this]; nlinarith
  nlinarith [sq_nonneg (c * k)]

/-- A blue book `(S, T)` together with a blue `K_j` in `T` gives a blue `K_{|S| + j}`. -/
theorem hasClique_of_book {V : Type*} [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
    {X S T : Finset V} (h : IsBlueBook G X S T) {j : ℕ} (hT : HasClique Gᶜ j T) :
    HasClique Gᶜ (#S + j) X := by
  obtain ⟨hSX, hTX, hST, hS, hSTadj⟩ := h
  obtain ⟨Q, hQT, hQ⟩ := hT
  have hdisj : Disjoint S Q := hST.mono_right hQT
  refine ⟨S ∪ Q, Finset.union_subset hSX (hQT.trans hTX), ?_, ?_⟩
  · rw [Finset.coe_union, SimpleGraph.isClique_iff, Set.pairwise_union]
    refine ⟨hS, hQ.isClique, fun a ha b hb _ => ?_⟩
    have := hSTadj a ha b (hQT hb)
    exact ⟨this, this.symm⟩
  · rw [Finset.card_union_of_disjoint hdisj, hQ.card_eq]

/-- The lower bound for `|T|` in the proof of Lemma 14.2. -/
theorem lemma_14_2_lower {σ₀ γ θ k N C C' a T : ℝ} {b : ℕ} (hk : 0 < k) (hγ0 : 0 < γ)
    (hσ : γ ^ b * exp (-(θ * k)) ≤ σ₀ ^ b) (ha : 3 / 4 * k ≤ a) (hNa : N / 2 ≤ N - a)
    (hN : exp (-(k / 400)) * C / 2 ≤ N)
    (h145 : (1 / γ) ^ b * exp ((b : ℝ) ^ 2 / (4 * k) - 1 / 2) * C' ≤ C) (hC' : 0 ≤ C')
    (hT : σ₀ ^ b * exp (-3 * (b : ℝ) ^ 2 / (4 * a)) * (N - a) ≤ T) :
    exp (-(θ * k) - 3 / 4 * ((b : ℝ) ^ 2 / k) - k / 400 - 2) * C' ≤ T := by
  have ha0 : 0 < a := by linarith
  have hE : exp (-((b : ℝ) ^ 2 / k)) ≤ exp (-3 * (b : ℝ) ^ 2 / (4 * a)) := by
    apply Real.exp_le_exp.2
    rw [neg_mul, neg_div, neg_le_neg_iff, div_le_div_iff₀ (by positivity) hk]
    nlinarith [sq_nonneg (b : ℝ)]
  have hγb : γ ^ b * (1 / γ) ^ b = 1 := by rw [← mul_pow, mul_one_div_cancel hγ0.ne', one_pow]
  have hNa' : 0 ≤ N - a := le_trans (by
    have : 0 ≤ exp (-(k / 400)) * C / 2 := by
      have hC : 0 ≤ C := le_trans (by positivity) h145
      positivity
    linarith) hNa
  have hNpos : 0 ≤ N := by
    have hC : 0 ≤ C := le_trans (by positivity) h145
… (222 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=150 tools/compile.sh ExponentialRamsey.NearDiag.Sec14c
```

**Output**

```
ExponentialRamsey/NearDiag/Sec14c.lean:66:58: error: failed to prove positivity/nonnegativity/nonzeroness
ExponentialRamsey/NearDiag/Sec14c.lean:67:10: error: failed to prove positivity/nonnegativity/nonzeroness
ExponentialRamsey/NearDiag/Sec14c.lean:98:23: error: linarith failed to find a contradiction
σ₀ γ θ k N C C' a T : ℝ
b : ℕ
hk : 0 < k
hγ0 : 0 < γ
hσ : γ ^ b * rexp (-(θ * k)) ≤ σ₀ ^ b
ha : 3 / 4 * k ≤ a
--
ExponentialRamsey/NearDiag/Sec14c.lean:132:2: error: Type mismatch
  #U
has type
  ℕ
but is expected to have type
  ℝ
exit: 1
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/Sec14c.lean"
s=open(f).read()
s=s.replace("""theorem lemma_14_2_lower {σ₀ γ θ k N C C' a T : ℝ} {b : ℕ} (hk : 0 < k) (hγ0 : 0 < γ)""","""theorem lemma_14_2_lower {σ₀ γ θ k N C C' a T : ℝ} {b : ℕ} (hk : 0 < k) (hγ0 : 0 < γ)
    (hσ₀0 : 0 ≤ σ₀)""")
s=s.replace("""      rw [Real.exp_neg, inv_le_comm₀ (exp_pos _) (by norm_num)]
      have := Real.add_one_le_exp (3 / 2 : ℝ)
      have h := Real.quadratic_le_exp_of_nonneg (show (0 : ℝ) ≤ 3 / 2 by norm_num)
      norm_num at h ⊢; linarith""","""      rw [Real.exp_neg, inv_le_comm₀ (exp_pos _) (by norm_num)]
      have h1 := Real.exp_one_gt_d9
      have h2 := Real.quadratic_le_exp_of_nonneg (show (0 : ℝ) ≤ 1 / 2 by norm_num)
      have e : exp (3 / 2 : ℝ) = exp 1 * exp (1 / 2) := by rw [← Real.exp_add]; norm_num
      rw [e]; norm_num at h2 ⊢; nlinarith""")
s=s.replace("""  set N : ℝ := #U with hN""","""  set N : ℝ := (#U : ℝ) with hN""")
s=s.replace("""    (a := a) (T := #T) hk0 (by linarith) hσb""","""    (a := a) (T := #T) hk0 (by linarith) (by linarith) hσb""")
open(f,"w").write(s)
EOF
cd .. && MAXLINES=150 tools/compile.sh ExponentialRamsey.NearDiag.Sec14c
```

**Output**

```
ExponentialRamsey/NearDiag/Sec14c.lean:189:82: error: linarith failed to find a contradiction
h137 : Lemma_13_7
h138 : Lemma_13_8
θ : ℝ := 1 / 5000
hθ : θ = 1 / 5000
k : ℕ
h131 : ∀ (ℓ : ℕ), ↑ℓ ≤ 9 / 10 * ↑k → ↑(ramsey k ℓ) ≤ rexp (-↑ℓ / 80 + θ * ↑k) * ↑((k + ℓ).choose ℓ)
--
ExponentialRamsey/NearDiag/Sec14c.lean:207:14: error: linarith failed to find a contradiction
h137 : Lemma_13_7
h138 : Lemma_13_8
θ : ℝ := 1 / 5000
hθ : θ = 1 / 5000
k : ℕ
h131 : ∀ (ℓ : ℕ), ↑ℓ ≤ 9 / 10 * ↑k → ↑(ramsey k ℓ) ≤ rexp (-↑ℓ / 80 + θ * ↑k) * ↑((k + ℓ).choose ℓ)
--
ExponentialRamsey/NearDiag/Sec14c.lean:206:81: error: unsolved goals
h137 : Lemma_13_7
h138 : Lemma_13_8
θ : ℝ := 1 / 5000
hθ : θ = 1 / 5000
k : ℕ
h131 : ∀ (ℓ : ℕ), ↑ℓ ≤ 9 / 10 * ↑k → ↑(ramsey k ℓ) ≤ rexp (-↑ℓ / 80 + θ * ↑k) * ↑((k + ℓ).choose ℓ)
--
ExponentialRamsey/NearDiag/Sec14c.lean:205:80: error: unsolved goals
h137 : Lemma_13_7
h138 : Lemma_13_8
θ : ℝ := ⋯
hθ : θ = 1 / 5000
k : ℕ
h131 : ∀ (ℓ : ℕ), ↑ℓ ≤ 9 / 10 * ↑k → ↑(ramsey k ℓ) ≤ rexp (-↑ℓ / 80 + θ * ↑k) * ↑((k + ℓ).choose ℓ)
--
ExponentialRamsey/NearDiag/Sec14c.lean:213:6: error: (deterministic) timeout at `whnf`, maximum number of heartbeats (200000) has been reached

Note: Use `set_option maxHeartbeats <num>` to set the limit.

Hint: Additional diagnostic information may be available using the `set_option diagnostics true` command.
ExponentialRamsey/NearDiag/Sec14c.lean:215:4: error: (deterministic) timeout at `«tactic execution»`, maximum number of heartbeats (200000) has been reached

Note: Use `set_option maxHeartbeats <num>` to set the limit.
… (9 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -n 185,216p ExponentialRamsey/NearDiag/Sec14c.lean
```

**Output**

```
have : (9 * k : ℝ) ≤ 100 * ((ℓ - a : ℕ) : ℝ) + 100 := by exact_mod_cast this
    linarith
  -- many vertices of high blue degree
  set ε : ℝ := 1 / 10000 with hε
  have hW := many_high_blue (G := G) (U := U) (γ := γ) (ε := ε) (by norm_num) (by linarith)
    (by linarith) hdens
  have hRa : (ramsey k a : ℝ) ≤ 2 * ε * N - 1 := by
    have h1 : (ramsey k a : ℝ) ≤ (k + a).choose a := by exact_mod_cast ramsey_le_choose k a
    have h2 : (2 : ℝ) ^ (ℓ - a) * (k + a).choose a ≤ C := by
      rw [hC]; exact_mod_cast two_pow_mul_choose_le haℓ hℓk
    have h3 : 40000 * exp (k / 400) ≤ (2 : ℝ) ^ (ℓ - a) := by
      have hl2 : (0.69 : ℝ) ≤ Real.log 2 := by have := Real.log_two_gt_d9; linarith
      have e : (2 : ℝ) ^ (ℓ - a) = exp ((ℓ - a : ℕ) * Real.log 2) := by
        rw [← Real.log_rpow (by norm_num), Real.exp_log (by positivity), Real.rpow_natCast]
      rw [e]
      have : 40000 * exp ((k : ℝ) / 400) ≤ exp (1 / 20 * k) * exp (k / 400) := by
        have := mul_le_mul_of_nonneg_right F1 (exp_pos ((k : ℝ) / 400)).le
        nlinarith [exp_pos ((k : ℝ) / 400)]
      refine this.trans ?_
      rw [← Real.exp_add]; apply Real.exp_le_exp.2
      have : (0.69 : ℝ) * ((9 : ℝ) * k / 100 - 1) ≤ (ℓ - a : ℕ) * Real.log 2 := by
        apply mul_le_mul hℓa hl2 (by norm_num) (Nat.cast_nonneg _) |>.trans_eq' (by ring) |> le_trans
          (by nlinarith) |>.trans (le_of_eq (by ring))
      nlinarith
    have h4 : (k + a).choose a ≤ exp (-(k / 400 : ℝ)) * C / 40000 := by
      have e : exp (-(k / 400 : ℝ)) * exp (k / 400) = 1 := by rw [← Real.exp_add]; simp
      have := mul_le_mul_of_nonneg_right h3 (Nat.cast_nonneg ((k + a).choose a))
      rw [le_div_iff₀ (by norm_num)]
      nlinarith [exp_pos (-(k / 400 : ℝ))]
    have : 2 * ε * N = N / 5000 := by rw [hε]; ring
    rw [this]
    nlinarith
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/Sec14c.lean"
s=open(f).read()
i=s.index("  have hRa : (ramsey k a : ℝ) ≤ 2 * ε * N - 1 := by")
j=s.index("  have hW' : ramsey k a ≤")
s=s[:i]+"""  have hRa : (ramsey k a : ℝ) ≤ 2 * ε * N - 1 := by
    have : 2 * ε * N - 1 = N / 5000 - 1 := by rw [hε]; ring
    rw [this]
    exact ramsey_count_bound hC haℓ hℓk hℓa F1 hkR (by linarith) hEC
"""+s[j:]
s=s.replace("""  have hW := many_high_blue (G := G) (U := U) (γ := γ) (ε := ε) (by norm_num) (by linarith)
    (by linarith) hdens""","""  have hW := many_high_blue (G := G) (U := U) (γ := γ) (ε := ε) (by rw [hε]; norm_num)
    (by rw [hε]; linarith) (by linarith) hdens""")
lemma='''/-- In the proof of Lemma 14.2: `R(k, a) ≤ C(k+a, a) ≤ 2^{-(ℓ-a)} C(k+ℓ, ℓ) ≤ n/5000 - 1`. -/
theorem ramsey_count_bound {k a ℓ : ℕ} {C N : ℝ} (hC : C = ((k + ℓ).choose ℓ : ℝ)) (haℓ : a ≤ ℓ)
    (hℓk : ℓ ≤ k) (hℓa : (9 : ℝ) * k / 100 - 1 ≤ (ℓ - a : ℕ))
    (F1 : 40000 * 2 * ((k : ℝ) + 1) ≤ exp (1 / 20 * k)) (hk : (10000 : ℝ) ≤ k)
    (hN : exp (-(k / 400 : ℝ)) * C ≤ 2 * N) (hEC : 1000000 * ((k : ℝ) + 1) ≤ exp (-(k / 400)) * C) :
    (ramsey k a : ℝ) ≤ N / 5000 - 1 := by
  have h1 : (ramsey k a : ℝ) ≤ (k + a).choose a := by exact_mod_cast ramsey_le_choose k a
  have h2 : (2 : ℝ) ^ (ℓ - a) * (k + a).choose a ≤ C := by
    rw [hC]; exact_mod_cast two_pow_mul_choose_le haℓ hℓk
  have h3 : 40000 * exp ((k : ℝ) / 400) ≤ (2 : ℝ) ^ (ℓ - a) := by
    have hl2 : (0.69 : ℝ) ≤ Real.log 2 := by have := Real.log_two_gt_d9; linarith
    have e : (2 : ℝ) ^ (ℓ - a) = exp ((ℓ - a : ℕ) * Real.log 2) := by
      rw [← Real.log_rpow (by norm_num), Real.exp_log (by positivity), Real.rpow_natCast]
    rw [e]
    have h40 : (40000 : ℝ) ≤ exp (1 / 20 * k) := by nlinarith
    have : 40000 * exp ((k : ℝ) / 400) ≤ exp (1 / 20 * k) * exp (k / 400) :=
      mul_le_mul_of_nonneg_right h40 (exp_pos _).le
    refine this.trans ?_
    rw [← Real.exp_add]; apply Real.exp_le_exp.2
    have h5 : (0.69 : ℝ) * ((9 : ℝ) * k / 100 - 1) ≤ 0.69 * ((ℓ - a : ℕ) : ℝ) :=
      mul_le_mul_of_nonneg_left hℓa (by norm_num)
    have h6 : (0.69 : ℝ) * ((ℓ - a : ℕ) : ℝ) ≤ (ℓ - a : ℕ) * Real.log 2 := by
      rw [mul_comm]; exact mul_le_mul_of_nonneg_left hl2 (Nat.cast_nonneg _)
    linarith
  have h4 : ((k + a).choose a : ℝ) ≤ exp (-(k / 400 : ℝ)) * C / 40000 := by
    have e : exp (-(k / 400 : ℝ)) * exp (k / 400) = 1 := by rw [← Real.exp_add]; simp
    have h7 := mul_le_mul_of_nonneg_right h3 (Nat.cast_nonneg ((k + a).choose a))
… (15 more lines)
```

**Output**

```
ExponentialRamsey/NearDiag/Sec14c.lean:246:6: error: mod_cast has type
  ↑a < N
but is expected to have type
  a < #U
ExponentialRamsey/NearDiag/Sec14c.lean:278:16: warning: `Real.exp_nat_mul` has been deprecated: Use `Real.exp_natCast_mul` instead

Hint: Replace the deprecated name:
--
ExponentialRamsey/NearDiag/Sec14c.lean:280:44: error: linarith failed to find a contradiction
h137 : Lemma_13_7
h138 : Lemma_13_8
θ : ℝ := 1 / 5000
hθ : θ = 1 / 5000
k : ℕ
h131 : ∀ (ℓ : ℕ), ↑ℓ ≤ 9 / 10 * ↑k → ↑(ramsey k ℓ) ≤ rexp (-↑ℓ / 80 + θ * ↑k) * ↑((k + ℓ).choose ℓ)
--
ExponentialRamsey/NearDiag/Sec14c.lean:277:66: error: (deterministic) timeout at `whnf`, maximum number of heartbeats (200000) has been reached

Note: Use `set_option maxHeartbeats <num>` to set the limit.

Hint: Additional diagnostic information may be available using the `set_option diagnostics true` command.
ExponentialRamsey/NearDiag/Sec14c.lean:142:0: error: (deterministic) timeout at `whnf`, maximum number of heartbeats (200000) has been reached

Note: Use `set_option maxHeartbeats <num>` to set the limit.

Hint: Additional diagnostic information may be available using the `set_option diagnostics true` command.
exit: 1
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/Sec14c.lean"
s=open(f).read()
s=s.replace("""    (le_refl _) hb7 (by
      have : (a : ℝ) < N := by nlinarith
      exact_mod_cast this) ha0 with hcl | ⟨S, T, hST, hSc, hT⟩""","""    (le_refl _) hb7 (by
      have : (a : ℝ) < (#U : ℝ) := by rw [← hN]; nlinarith
      exact_mod_cast this) ha0 with hcl | ⟨S, T, hST, hSc, hT⟩""")
i=s.index("  have hσb : γ ^ b * exp (-(θ * k)) ≤ σ₀ ^ b := by")
j=s.index("  have h145 := fact_14_5")
s=s[:i]+"""  have hσb : γ ^ b * exp (-(θ * k)) ≤ σ₀ ^ b := by
    have hx0 : 0 ≤ (2 * ε + a / N) / γ := by
      have : (0 : ℝ) ≤ a / N := by positivity
      apply div_nonneg (by rw [hε]; linarith) (by linarith)
    have hx : (2 * ε + a / N) / γ ≤ 1 / 4000 := by
      rw [div_le_iff₀ (by linarith)]; rw [hε] at *; linarith
    exact pow_lower (by linarith) hx0 hx hbR hkR hθ (by rw [hσ₀]; field_simp; ring)
"""+s[j:]
lemma='''/-- `σ₀^b ≥ γ^b e^{-θk}` in the proof of Lemma 14.2. -/
theorem pow_lower {σ₀ γ x θ k : ℝ} {b : ℕ} (hγ : 0 < γ) (hx0 : 0 ≤ x) (hx : x ≤ 1 / 4000)
    (hb : (b : ℝ) ≤ k / 10 + 1) (hk : 10000 ≤ k) (hθ : θ = 1 / 5000) (he : σ₀ = γ * (1 - x)) :
    γ ^ b * exp (-(θ * k)) ≤ σ₀ ^ b := by
  rw [he, mul_pow]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  have h1 := exp_neg_two_mul_le hx0 (by linarith)
  calc exp (-(θ * k)) ≤ exp (-2 * x) ^ b := by
        rw [← Real.exp_nat_mul]; apply Real.exp_le_exp.2
        have hb0 : (0 : ℝ) ≤ b := Nat.cast_nonneg _
        rw [hθ]; nlinarith
    _ ≤ _ := pow_le_pow_left₀ (exp_pos _).le h1 b

/-- [paper: Lemma 14.2]'''
s=s.replace("/-- [paper: Lemma 14.2]",lemma,1)
open(f,"w").write(s)
EOF
cd .. && MAXLINES=150 tools/compile.sh ExponentialRamsey.NearDiag.Sec14c
```

**Output**

```
ExponentialRamsey/NearDiag/Sec14c.lean:284:52: error: linarith failed to find a contradiction
h137 : Lemma_13_7
h138 : Lemma_13_8
θ : ℝ := 1 / 5000
hθ : θ = 1 / 5000
k : ℕ
h131 : ∀ (ℓ : ℕ), ↑ℓ ≤ 9 / 10 * ↑k → ↑(ramsey k ℓ) ≤ rexp (-↑ℓ / 80 + θ * ↑k) * ↑((k + ℓ).choose ℓ)
--
ExponentialRamsey/NearDiag/Sec14c.lean:155:0: error: (deterministic) timeout at `whnf`, maximum number of heartbeats (200000) has been reached

Note: Use `set_option maxHeartbeats <num>` to set the limit.

Hint: Additional diagnostic information may be available using the `set_option diagnostics true` command.
exit: 1
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -n 278,290p ExponentialRamsey/NearDiag/Sec14c.lean
```

**Output**

```
-- the lower bound for `|T|`
  have hσb : γ ^ b * exp (-(θ * k)) ≤ σ₀ ^ b := by
    have hx0 : 0 ≤ (2 * ε + a / N) / γ := by
      have : (0 : ℝ) ≤ a / N := by positivity
      apply div_nonneg (by rw [hε]; linarith) (by linarith)
    have hx : (2 * ε + a / N) / γ ≤ 1 / 4000 := by
      rw [div_le_iff₀ (by linarith)]; rw [hε] at *; linarith
    exact pow_lower (by linarith) hx0 hx hbR hkR hθ (by rw [hσ₀]; field_simp; ring)
  have h145 := fact_14_5 (k := k) (ℓ := ℓ) (b := b) (by omega) hℓk (by omega)
  rw [show ℓ - b = ℓ₁ by omega, ← hC', ← hC] at h145
  have h145' : (1 / γ) ^ b * exp ((b : ℝ) ^ 2 / (4 * k) - 1 / 2) * C' ≤ C := by
    have : 1 / γ = ((k : ℝ) + ℓ) / ℓ := by rw [hγ, one_div_div]
    rw [this]; exact h145
```

</details>

Fixing a numeric constant in Lemma 14.2 (ε must be a bit smaller than I first chose: 1/20000).

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/Sec14c.lean"
s=open(f).read()
s=s.replace("""    (ramsey k a : ℝ) ≤ N / 5000 - 1 := by""","""    (ramsey k a : ℝ) ≤ N / 10000 - 1 := by""")
s=s.replace("""  set ε : ℝ := 1 / 10000 with hε""","""  set ε : ℝ := 1 / 20000 with hε""")
s=s.replace("""    have : 2 * ε * N - 1 = N / 5000 - 1 := by rw [hε]; ring""","""    have : 2 * ε * N - 1 = N / 10000 - 1 := by rw [hε]; ring""")
s=s.replace("""  have haN : (a : ℝ) / N ≤ 1 / 10000 := by""","""  have haN : (a : ℝ) / N ≤ 1 / 100000 := by""")
s=s.replace("""/-- In the proof of Lemma 14.2: `R(k, a) ≤ C(k+a, a) ≤ 2^{-(ℓ-a)} C(k+ℓ, ℓ) ≤ n/5000 - 1`. -/""","""/-- In the proof of Lemma 14.2: `R(k, a) ≤ C(k+a, a) ≤ 2^{-(ℓ-a)} C(k+ℓ, ℓ) ≤ n/10000 - 1`. -/""")
s=s.replace("""/-- [paper: Lemma 14.2] (assuming""","""set_option maxHeartbeats 800000 in
/-- [paper: Lemma 14.2] (assuming""")
open(f,"w").write(s)
EOF
cd .. && MAXLINES=150 tools/compile.sh ExponentialRamsey.NearDiag.Sec14c
```

**Output**

```
exit: 0
```

</details>

Lemma 14.2 compiles. Now Theorem 14.1 (red steps toward the diagonal, then Lemma 14.2) and the conditional form of Theorem 1.2.

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/NearDiag/Sec14d.lean</summary>

```lean
/-
# Section 14, part 4: Theorem 14.1 and Theorem 1.2

[paper: Theorem 14.1] `R(k, ℓ) ≤ e^{-ℓ/400 + o(k)} C(k+ℓ, ℓ)` for all `ℓ ≤ k`.

If `ℓ ≤ 9k/10` this is Theorem 13.1. Otherwise take red Erdős–Szekeres steps (72) (our
`blue_steps` applied to the complementary colouring) until either the blue density in
`U = N_R(x_1) ∩ ⋯ ∩ N_R(x_m)` is at least `γ' = ℓ/(k-m+ℓ)`, or `m = k - ℓ`; in either case
apply Lemma 14.2 inside `U` (in the second case to whichever colour has density `≥ 1/2`).

Theorem 1.2 follows with `δ = 1/400` (all of this assumes Lemmas 13.7 and 13.8, proved in
`NearDiag/AppendixB.lean` and `NearDiag/AppendixC.lean`).
-/
import ExponentialRamsey.NearDiag.Sec14c

namespace ExponentialRamsey

open Finset Real Filter

/-- Lemma 14.2, in a form that is uniform in the "`k`" of the lemma (which will be `k - m`). -/
theorem lemma_14_2_unif (h137 : Lemma_13_7) (h138 : Lemma_13_8) :
    ∃ K : ℕ, ∀ k' ≥ K, ∀ ℓ : ℕ, 9 / 10 * (k' : ℝ) ≤ ℓ → ℓ ≤ k' →
      ∀ {V : Type} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (U : Finset V),
        ¬ HasClique G k' U → ¬ HasClique Gᶜ ℓ U →
        (ℓ : ℝ) / (k' + ℓ) * (#U * (#U - 1)) ≤ ∑ u ∈ U, (#(redNbhd Gᶜ u U) : ℝ) →
        2 * (#U : ℝ) < exp (-(k' / 400 : ℝ)) * (k' + ℓ).choose ℓ :=
  eventually_atTop.1 (lemma_14_2 h137 h138)

/-- [paper: Theorem 14.1] (assuming Lemmas 13.7 and 13.8). -/
theorem theorem_14_1 (h137 : Lemma_13_7) (h138 : Lemma_13_8) {η : ℝ} (hη : 0 < η) :
    ∀ᶠ k : ℕ in atTop, ∀ ℓ : ℕ, ℓ ≤ k →
      (ramsey k ℓ : ℝ) ≤ exp (-(ℓ : ℝ) / 400 + η * k) * (k + ℓ).choose ℓ := by
  obtain ⟨K, hK⟩ := lemma_14_2_unif h137 h138
  filter_upwards [theorem_13_1 h137 h138 hη, eventually_big2, eventually_ge_atTop (2 * K + 2000),
    tendsto_natCast_atTop_atTop.eventually_ge_atTop (2 * Real.log 8 / η)] with
    k h131 hbig hk hkη
  intro ℓ hℓk
  have hkR : (2000 : ℝ) ≤ k := by
    have : 2000 ≤ k := by omega
    exact_mod_cast this
  have hk0 : (0 : ℝ) < k := by linarith
  have hηk : Real.log 8 ≤ η / 2 * k := by
    have := mul_le_mul_of_nonneg_left hkη (show 0 ≤ η / 2 by positivity)
    rwa [show η / 2 * (2 * Real.log 8 / η) = Real.log 8 by field_simp] at this
  have h8 : 8 ≤ exp (η / 2 * k) := by
    rw [← Real.exp_log (show (0 : ℝ) < 8 by norm_num)]; exact Real.exp_le_exp.2 hηk
  have hηk0 : 0 ≤ η / 2 * k := by positivity
  have hℓR : (ℓ : ℝ) ≤ k := by exact_mod_cast hℓk
  obtain ⟨C, hC⟩ : ∃ C : ℝ, C = ((k + ℓ).choose ℓ : ℝ) := ⟨_, rfl⟩
  rw [← hC]
  have hC0 : 0 < C := by rw [hC]; exact_mod_cast Nat.choose_pos (by omega)
  rcases le_or_gt (ℓ : ℝ) (9 / 10 * k) with h910 | h910
  · -- `ℓ ≤ 9k/10`: Theorem 13.1
    have h := h131 ℓ h910
    rw [← hC] at h
    refine h.trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 ?_) hC0.le)
    have : (0 : ℝ) ≤ ℓ := Nat.cast_nonneg _
    rw [neg_div, neg_div]; linarith
  -- `9k/10 < ℓ ≤ k`: red steps
  have hℓ3 : 3 ≤ ℓ := by
… (107 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
MAXLINES=150 tools/compile.sh ExponentialRamsey.NearDiag.Sec14d
```

**Output**

```
ExponentialRamsey/NearDiag/Sec14d.lean:96:27: error: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  c ≥ 3
  b ≥ 0
  b ≥ 0
  b + c ≥ 0
  a ≥ 0
--
ExponentialRamsey/NearDiag/Sec14d.lean:118:60: error: Tactic `rewrite` failed: motive is not type correct:
  fun _a => 1 / 2 * (↑(#U) * (↑(#U) - 1)) ≤ ∑ u ∈ U, ↑(#(redNbhd _a u U))
Error: Application type mismatch: The argument
  fun a b => SimpleGraph.Compl.adjDecidable (Fin n) Gᶜ a b
has type
  (a b : Fin n) → Decidable (Gᶜᶜ.Adj a b)
but is expected to have type
--
ExponentialRamsey/NearDiag/Sec14d.lean:127:10: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  ↑(k - m)
in the target expression
  (1 - ↑k' / (↑ℓ + ↑k')) * (↑(#U) * (↑(#U) - 1)) ≤ ∑ u ∈ U, ↑(#(redNbhd Gᶜ u U))

case inr
h137 : Lemma_13_7
exit: 1
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/Sec14d.lean"
s=open(f).read()
s=s.replace("""    rw [hSc, hk', Nat.add_sub_cancel' (by omega), compl_compl] at this""","""    have hmk' : m + k' = k := by omega
    rw [hSc, hmk', compl_compl] at this""")
s=s.replace("""        have h := hK ℓ (by omega) ℓ (by linarith) le_rfl Gᶜ U hblueU
          (by rw [compl_compl]; exact hredU) (by rw [hhalf, compl_compl]; linarith)
        exact h""","""        have hcc : ∑ u ∈ U, (#(redNbhd Gᶜᶜ u U) : ℝ) = ∑ u ∈ U, (#(redNbhd G u U) : ℝ) := by
          apply Finset.sum_congr rfl
          intro u _
          congr 2
          ext v; simp [redNbhd]
        have h := hK ℓ (by omega) ℓ (by linarith) le_rfl Gᶜ U hblueU
          (by rw [compl_compl]; exact hredU) (by rw [hhalf, hcc]; linarith)
        exact h""")
s=s.replace("""      have hk'eq : ((k - m : ℕ) : ℝ) = k' := by rw [hk']
      rw [hk'eq, e] at hdens""","""      rw [e] at hdens""")
open(f,"w").write(s)
EOF
cd .. && MAXLINES=150 tools/compile.sh ExponentialRamsey.NearDiag.Sec14d
```

**Output**

```
ExponentialRamsey/NearDiag/Sec14d.lean:97:27: error: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  c ≥ 3
  b ≥ 0
  b ≥ 0
  b + c ≥ 0
  a ≥ 0
exit: 1
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && export PATH="$HOME/.elan/bin:$PATH"; lake env lean ExponentialRamsey/NearDiag/Sec14d.lean 2>&1 | grep -A40 "97:27" | grep -E "hmℓ|hk'|^m|k' :|⊢" | head
```

**Output**

```
(Bash completed with no output)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; lake env lean ExponentialRamsey/NearDiag/Sec14d.lean 2>&1 | sed -n 1,40p
```

**Output**

```
ExponentialRamsey/NearDiag/Sec14d.lean:97:27: error: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  c ≥ 3
  b ≥ 0
  b ≥ 0
  b + c ≥ 0
  a ≥ 0
  a - c ≥ 1
  2*a - b - c ≤ -2000
where
 a := ↑K
 b := ↑(#S)
 c := ↑(k - m)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 92,100p ExponentialRamsey/NearDiag/Sec14d.lean
```

**Output**

```
have hmk' : m + k' = k := by omega
    rw [hSc, hmk', compl_compl] at this
    exact hasClique_iff_not_cliqueFree.1 this hG1
  have hblueU : ¬ HasClique Gᶜ ℓ U := fun h =>
    hasClique_iff_not_cliqueFree.1 (h.mono_set (Finset.subset_univ _)) hG2
  have hk'K : K ≤ k' := by omega
  have hk'R : 9 / 10 * (k' : ℝ) ≤ ℓ := by
    have : (k' : ℝ) ≤ k := by exact_mod_cast (show k' ≤ k by omega)
    linarith
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/Sec14d.lean"
s=open(f).read()
s=s.replace("""  have hk'K : K ≤ k' := by omega""","""  have hℓ9 : 9 * k ≤ 10 * ℓ := by
    have : (9 * k : ℝ) ≤ 10 * ℓ := by linarith
    exact_mod_cast this
  have hk'K : K ≤ k' := by omega""")
open(f,"w").write(s)
EOF
cd .. && MAXLINES=150 tools/compile.sh ExponentialRamsey.NearDiag.Sec14d
```

**Output**

```
exit: 0
```

</details>

Theorem 14.1 and Theorem 1.2 now compile, conditional only on the two numeric Lemmas 13.7 and 13.8 (Appendices B and C). Committing, then tackling those numerics.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Section 14: Lemma 14.2, Theorem 14.1, Theorem 1.2 (conditional on Lemmas 13.7, 13.8)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; echo ok
```

**Output**

```
ok
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && grep -n "theorem\|def " ExponentialRamsey/Diag/AppendixA.lean | head -30; sed -n '/theorem psiA_hasDerivAt/,/theorem logb_exp_div/p' ExponentialRamsey/Diag/AppendixA.lean
```

**Output**

```
23:theorem log_le_tangent {z z₀ : ℝ} (hz : 0 < z) (hz₀ : 0 < z₀) :
30:theorem inv_le_chord {b b' t : ℝ} (hb : 0 < b) (hbt : b ≤ t) (htb' : t ≤ b') :
43:theorem affine_le {α β x₁ x₂ x T : ℝ} (h₁ : α + β * x₁ ≤ T) (h₂ : α + β * x₂ ≤ T)
50:noncomputable def phiA (a : ℝ) : ℝ := a * Real.log a - (a - 1) * Real.log (a - 1)
53:theorem mul_h2_inv {a : ℝ} (ha : 1 ≤ a) : a * h2 (1 / a) = phiA a / Real.log 2 := by
68:theorem phiA_le {a a₀ : ℝ} (ha : 1 ≤ a) (ha₀ : 1 < a₀) :
98:noncomputable def psiA (c a : ℝ) : ℝ := -a + phiA a / Real.log 2 + c / a
100:theorem psiA_hasDerivAt (c : ℝ) {a : ℝ} (ha0 : a ≠ 0) (ha1 : a - 1 ≠ 0) :
118:theorem psiA_monotoneOn {c : ℝ} (hc0 : 0 ≤ c) (hc : c ≤ 1 / 2) :
164:theorem logb_exp_div : Real.logb 2 (exp 1) / 40 = 1 / (40 * Real.log 2) := by
167:theorem f1_eq {x y : ℝ} (hx : x ≤ 1) : f1 x y = 2 + y + psiA 0 (2 - x) := by
171:theorem f2_eq {η x y : ℝ} (hx : x ≤ 1) :
178:theorem c40_bounds : 0 ≤ 1 / (40 * Real.log 2) ∧ 1 / (40 * Real.log 2) ≤ 1 / 2 := by
185:theorem ff_antitone {y x₁ x₂ : ℝ} (h₁ : 1 / 2 ≤ x₁) (h₁₂ : x₁ ≤ x₂) (h₂ : x₂ ≤ 1) :
221:theorem gg_mono {y x₁ x₂ : ℝ} (hy : 0 ≤ y) (h₁ : 0 ≤ x₁) (h₁₂ : x₁ ≤ x₂) :
theorem psiA_hasDerivAt (c : ℝ) {a : ℝ} (ha0 : a ≠ 0) (ha1 : a - 1 ≠ 0) :
    HasDerivAt (psiA c) (-1 + ((Real.log a + 1) - (Real.log (a - 1) + 1)) / Real.log 2 +
      (-c / a ^ 2)) a := by
  have h1 : HasDerivAt (fun x => x * Real.log x) (Real.log a + 1) a := hasDerivAt_mul_log ha0
  have hs : HasDerivAt (fun x : ℝ => x - 1) 1 a := (hasDerivAt_id a).sub_const 1
  have hl : HasDerivAt (fun x : ℝ => Real.log (x - 1)) (1 / (a - 1)) a := by
    have := hs.log ha1; simpa using this
  have h2 : HasDerivAt (fun x => (x - 1) * Real.log (x - 1)) (Real.log (a - 1) + 1) a := by
    have := hs.mul hl
    convert this using 1; field_simp
  have h3 : HasDerivAt (fun x : ℝ => c / x) (-c / a ^ 2) a := by
    have := (hasDerivAt_inv ha0).const_mul c
    convert this using 1
    · ext x; rw [div_eq_mul_inv]
    · field_simp
  have := ((hasDerivAt_neg a).add ((h1.sub h2).div_const (Real.log 2))).add h3
  exact this

theorem psiA_monotoneOn {c : ℝ} (hc0 : 0 ≤ c) (hc : c ≤ 1 / 2) :
    MonotoneOn (psiA c) (Icc 1 (3 / 2)) := by
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  apply monotoneOn_of_deriv_nonneg (convex_Icc 1 (3 / 2))
  · -- continuity
    have hφ : Continuous phiA := by
      unfold phiA
… (40 more lines)
```

</details>

Theorem 1.2 now depends only on the numeric Lemmas 13.7/13.8. Studying their structure numerically to find a tractable rigorous proof strategy.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cat > /tmp/claude-0/s/256485473242/scratchpad/appB2.py <<'EOF'
from math import log
def h(p): return -p*log(p)-(1-p)*log(1-p) if 0<p<1 else 0
def G(mu,g,x,y):
    v = g/(1-g)*log(1/mu) + x*log(1/(1-mu))
    if y>0: v += y*log(mu*(x+y)/y)
    return v
def f(nu,th,x,y):
    return (x+y)*log(1/nu) + (1+th-x)*h(th/(1+th-x))
def conv_check(fn, gs, xs):
    nonconv=0
    for x in xs:
        v=[fn(g,x) for g in gs]
        for i in range(1,len(v)-1):
            if v[i-1]+v[i+1]-2*v[i] < -1e-12: nonconv+=1; break
    return nonconv
gs=[0.2+0.2*i/200 for i in range(201)]
xs=[4/7+(3/7)*j/150 for j in range(150)]
print("B f convex-in-gamma failures", conv_check(lambda g,x: f(1-41*g/40,g/(1-g),x,7*x/4-1)-h(g)/(1-g), gs, xs))
ys=[0.75*j/150 for j in range(1,151)]
print("B G convex-in-gamma failures", conv_check(lambda g,y: G(g,g,4*(y+1)/7,y)-h(g)/(1-g), gs, ys))
gs2=[0.4+(9/19-0.4)*i/200 for i in range(201)]
xs2=[0.552+(0.448)*j/150 for j in range(150)]
print("C f convex failures", conv_check(lambda g,x: f(1-g,g/(1-g),x,5*x/3-0.92)-h(g)/(1-g), gs2, xs2))
ys2=[(5/7)*j/150 for j in range(1,151)]
print("C G convex failures", conv_check(lambda g,y: G(0.4,g,3*y/5+0.552,y)-h(g)/(1-g), gs2, ys2))
EOF
python3 /tmp/claude-0/s/256485473242/scratchpad/appB2.py
```

**Output**

```
B f convex-in-gamma failures 0
B G convex-in-gamma failures 150
C f convex failures 0
C G convex failures 0
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cat > /tmp/claude-0/s/256485473242/scratchpad/appB3.py <<'EOF'
from math import log
def h(p): return -p*log(p)-(1-p)*log(1-p) if 0<p<1 else 0
def f(nu,th,x,y): return (x+y)*log(1/nu) + (1+th-x)*h(th/(1+th-x))
# verify identity Phi_f = (x+y)(-log nu) + hE(x) - hE(x(1-g))/(1-g)
import random
for _ in range(5):
    g=random.uniform(.2,.4); x=random.uniform(.5,.99); y=random.uniform(0,.75); nu=1-41*g/40
    a=f(nu,g/(1-g),x,y)-h(g)/(1-g); b=(x+y)*(-log(nu))+h(x)-h(x*(1-g))/(1-g)
    print(round(a-b,12))
def S(c,g,x,y):
    z=1-x*(1-g)
    return (x+y)*c*c/(1-c*g)**2 + (x*(1-g)/z + 2*log(z))/(1-g)**3
mn=9
for i in range(101):
    g=.2+.2*i/100
    for j in range(200):
        x=4/7+(3/7)*j/199.0001
        mn=min(mn,S(41/40,g,x,7*x/4-1))
print("B min second deriv", mn)
mn=9
for i in range(101):
    g=.4+(9/19-.4)*i/100
    for j in range(200):
        x=.552+(.448)*j/199.0001
        mn=min(mn,S(1,g,x,5*x/3-.92))
print("C min second deriv", mn)
EOF
python3 /tmp/claude-0/s/256485473242/scratchpad/appB3.py
```

**Output**

```
-0.0
0.0
0.0
0.0
0.0
B min second deriv 0.2082528232432762
C min second deriv 0.09299512715289926
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 1,140p ExponentialRamsey/Diag/AppendixA2.lean
```

**Output**

```
/-
# Appendix A (continued): Claims A.2–A.4 and Lemma 12.3

On the line `x = 3y/5 + 0.5454` (equivalently `y = 5x/3 - 0.909`):
* `claim_A2`: `g(x(y), y) ≤ 2 - 2^{-11}` for `0 ≤ y ≤ 3/4`;
* `claim_A3`: `f₁(x, y(x)) ≤ 2 - 2^{-11}` for `0.5454 ≤ x ≤ 3/4`;
* `claim_A4`: `f₂(x, y(x)) ≤ 2 - 2^{-11}` for `3/4 ≤ x ≤ 0.9954` (in six pieces);
* `lemma_12_3`: [paper: Lemma 12.3].
-/
import ExponentialRamsey.Diag.AppendixA

namespace ExponentialRamsey

open Real Set

/-! ### Upper bounds for the logarithms that occur -/

theorem log_6_5_le : Real.log (6 / 5) ≤ 0.18232159 := by
  rw [show (6 / 5 : ℝ) = 2 * 3 / 5 by norm_num, Real.log_div (by norm_num) (by norm_num),
    Real.log_mul (by norm_num) (by norm_num)]
  linarith [log2_ub, log3_bounds.2, log5_bounds.1]
theorem log_6_le : Real.log 6 ≤ 1.79175949 := by
  rw [show (6 : ℝ) = 2 * 3 by norm_num, Real.log_mul (by norm_num) (by norm_num)]
  linarith [log2_ub, log3_bounds.2]
theorem log_13_11_le : Real.log (13 / 11) ≤ 0.16705413 := by
  rw [Real.log_div (by norm_num) (by norm_num)]; linarith [log13_bounds.2, log11_bounds.1]
theorem log_13_2_le : Real.log (13 / 2) ≤ 1.8718022 := by
  rw [Real.log_div (by norm_num) (by norm_num)]; linarith [log13_bounds.2, log2_lb]
theorem log_7_6_le : Real.log (7 / 6) ≤ 0.15415071 := by
  rw [show (7 / 6 : ℝ) = 7 / (2 * 3) by norm_num, Real.log_div (by norm_num) (by norm_num),
    Real.log_mul (by norm_num) (by norm_num)]
  linarith [log7_bounds.2, log2_lb, log3_bounds.1]
theorem log_7_le : Real.log 7 ≤ 1.94591017 := log7_bounds.2.le
theorem log_9_8_le : Real.log (9 / 8) ≤ 0.11778306 := by
  rw [show (9 / 8 : ℝ) = 3 ^ 2 / 2 ^ 3 by norm_num, Real.log_div (by norm_num) (by norm_num),
    Real.log_pow, Real.log_pow]
  push_cast; linarith [log3_bounds.2, log2_lb]
theorem log_9_le : Real.log 9 ≤ 2.1972246 := by
  rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.log_pow]; push_cast; linarith [log3_bounds.2]
theorem log_11_10_le : Real.log (11 / 10) ≤ 0.09531022 := by
… (100 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cat > /tmp/claude-0/s/256485473242/scratchpad/lines.py <<'EOF'
from math import log
def xl(z): return z*log(z) if z>0 else 0.0
def PsiG_B(a0,b0,y):  # gibbs bound, x0 = a0 + b0*y
    x=a0+b0*y; a=1-x; s=a+y
    return xl(a) - xl(s) + (y*log(x+y) if y>0 else 0)
def Bf(th,x):
    u=1-x
    return xl(u+th) - xl(1+th) - xl(u)
def PhiF_B(th,x,y): # c = 41/40: -log nu = log(1+th) - log(1 - th/40)
    return (x+y)*(log(1+th)-log(1-th/40)) + Bf(th,x)
def PhiF_C(th,x,y):
    return (x+y)*log(1+th) + Bf(th,x)
def m(th): return th*log(5/2)+xl(th)-xl(1+th)
def PsiG_C(a0,b0,y):
    x=a0+b0*y
    return m(0.9) + x*log(5/3) + (y*log(2*(x+y)/(5*y)) if y>0 else 0)
import itertools
def evalB(a0,b0,N=300):
    tgt=-1/50-1/1000
    mg=min(tgt-PsiG_B(a0,b0,0.75*j/N) for j in range(N+1))
    mf=9
    for i in range(41):
        th=0.25+(2/3-0.25)*i/40
        for j in range(N+1):
            y=0.75*j/N; x=a0+b0*y
            if x>1 or x<0.5: return None
            mf=min(mf,tgt-PhiF_B(th,x,y))
    return mg,mf
best=None
for a0 in [0.54+0.005*i for i in range(15)]:
    for b0 in [0.4+0.02*j for j in range(15)]:
        r=evalB(a0,b0,100)
        if r is None: continue
        sc=min(r)
        if best is None or sc>best[0]: best=(sc,a0,b0,r)
print("B best line", best)
def evalC(a0,b0,N=300):
    tgt=-1/80-1/2000
    mg=min(tgt-PsiG_C(a0,b0,(5/7)*j/N) for j in range(N+1))
… (19 more lines)
```

**Output**

```
B best line (-0.1614101962932053, 0.54, 0.4, (-0.1614101962932053, -0.14441397228130878))
C best line (0.000159273888196889, 0.562, 0.58, (0.000159273888196889, 0.002700051150635995))
paper B line (-0.6564733952904027, -0.0006808604717738302) paper C line (0.0014979372712536042, 0.001005377907948423)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cat >> /tmp/claude-0/s/256485473242/scratchpad/lines.py <<'EOF'
def PhiG_B(g,x,y): return (1-x)*log(1-g) + (y*log(g*(x+y)/y) if y>0 else 0)
def evalB2(a0,b0,N=120):
    tgt=-1/50-1/1000
    mg=9; mf=9
    for i in range(41):
        g=0.2+0.2*i/40; th=g/(1-g)
        for j in range(N+1):
            y=0.75*j/N; x=a0+b0*y
            if x>1 or x<0.5: return None
            mg=min(mg,tgt-PhiG_B(g,x,y)); mf=min(mf,tgt-PhiF_B(th,x,y))
    return mg,mf
best=None
for a0 in [0.54+0.005*i for i in range(16)]:
    for b0 in [0.45+0.01*j for j in range(20)]:
        r=evalB2(a0,b0)
        if r is None: continue
        sc=min(r)
        if best is None or sc>best[0]: best=(sc,a0,b0,r)
print("B best line exact", best)
EOF
python3 /tmp/claude-0/s/256485473242/scratchpad/lines.py 2>&1 | tail -1
```

**Output**

```
B best line exact (0.0037590926673139492, 0.5850000000000001, 0.55, (0.0037590926673139492, 0.004091995962290058))
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cat >> /tmp/claude-0/s/256485473242/scratchpad/lines.py <<'EOF'
def evalC2(a0,b0,N=150):
    tgt=-1/80
    mg=min(tgt-PsiG_C(a0,b0,(5/7)*j/N) for j in range(N+1))
    mf=9
    for i in range(21):
        th=2/3+(0.9-2/3)*i/20
        for j in range(N+1):
            y=(5/7)*j/N; x=a0+b0*y
            if x>1 or x<0.5: return None
            mf=min(mf,tgt-PhiF_C(th,x,y))
    return mg,mf
best=None
for a0 in [0.545+0.002*i for i in range(20)]:
    for b0 in [0.54+0.005*j for j in range(20)]:
        r=evalC2(a0,b0)
        if r is None: continue
        sc=min(r)
        if best is None or sc>best[0]: best=(sc,a0,b0,r)
print("C best line (vs -1/80)", best)
EOF
python3 /tmp/claude-0/s/256485473242/scratchpad/lines.py 2>&1 | tail -1
```

**Output**

```
C best line (vs -1/80) (0.0015101688928625644, 0.5630000000000001, 0.5750000000000001, (0.0015101688928625644, 0.0019159657774660659))
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -rn "theorem convexOn_mul_log\|theorem strictConvexOn_mul_log\|theorem strictConcaveOn_log_Ioi\|theorem hasDerivAt_mul_log\|theorem continuous_mul_log" .lake/packages/mathlib/Mathlib/Analysis/ | head
```

**Output**

```
.lake/packages/mathlib/Mathlib/Analysis/Convex/SpecificFunctions/Basic.lean:66:theorem strictConcaveOn_log_Ioi : StrictConcaveOn ℝ (Ioi 0) log := by
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -rn "mul_log" .lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Log/NegMulLog.lean | grep "theorem\|lemma" | head -20; grep -rn "lemma hasDerivAt_mul_log\|theorem hasDerivAt_mul_log" .lake/packages/mathlib/Mathlib | head -3
```

**Output**

```
17:- `x ↦ x * log x`, called `mul_log` in theorem statements
33:lemma self_sub_one_lt_mul_log {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≠ 1) : x - 1 < x * x.log := by
39:lemma self_sub_one_le_mul_log {x : ℝ} (h0 : 0 ≤ x) : x - 1 ≤ x * x.log := by
45:lemma continuous_mul_log : Continuous fun x ↦ x * log x := by
62:lemma Continuous.mul_log {α : Type*} [TopologicalSpace α] {f : α → ℝ} (hf : Continuous f) :
65:lemma differentiableOn_mul_log : DifferentiableOn ℝ (fun x ↦ x * log x) {0}ᶜ :=
68:lemma deriv_mul_log {x : ℝ} (hx : x ≠ 0) : deriv (fun x ↦ x * log x) x = log x + 1 := by
71:lemma hasDerivAt_mul_log {x : ℝ} (hx : x ≠ 0) : HasDerivAt (fun x ↦ x * log x) (log x + 1) x := by
77:lemma rightDeriv_mul_log {x : ℝ} (hx : x ≠ 0) :
82:lemma leftDeriv_mul_log {x : ℝ} (hx : x ≠ 0) :
87:private lemma tendsto_deriv_mul_log_nhdsWithin_zero :
97:lemma tendsto_deriv_mul_log_atTop :
104:lemma tendsto_rightDeriv_mul_log_atTop :
119:lemma deriv_mul_log_zero : deriv (fun x ↦ x * log x) 0 = 0 :=
122:lemma not_continuousAt_deriv_mul_log_zero :
126:lemma deriv2_mul_log (x : ℝ) : deriv^[2] (fun x ↦ x * log x) x = x⁻¹ := by
137:lemma strictConvexOn_mul_log : StrictConvexOn ℝ (Set.Ici (0 : ℝ)) (fun x ↦ x * log x) := by
144:lemma convexOn_mul_log : ConvexOn ℝ (Set.Ici (0 : ℝ)) (fun x ↦ x * log x) :=
147:lemma mul_log_nonneg {x : ℝ} (hx : 1 ≤ x) : 0 ≤ x * log x :=
150:lemma mul_log_pos {x : ℝ} (hx : 1 < x) : 0 < x * log x :=
.lake/packages/mathlib/Mathlib/Analysis/SpecialFunctions/Log/NegMulLog.lean:71:lemma hasDerivAt_mul_log {x : ℝ} (hx : x ≠ 0) : HasDerivAt (fun x ↦ x * log x) (log x + 1) x := by
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -n 15,50p ExponentialRamsey/Diag/AppendixA.lean
```

**Output**

```
import ExponentialRamsey.Prelim.LogBounds

namespace ExponentialRamsey

open Real Set

/-! ### Elementary bounds -/

theorem log_le_tangent {z z₀ : ℝ} (hz : 0 < z) (hz₀ : 0 < z₀) :
    Real.log z ≤ Real.log z₀ + z / z₀ - 1 := by
  have := Real.log_le_sub_one_of_pos (show 0 < z / z₀ by positivity)
  rw [Real.log_div hz.ne' hz₀.ne'] at this
  linarith

/-- The chord of the convex function `1/t` on `[b, b']`. -/
theorem inv_le_chord {b b' t : ℝ} (hb : 0 < b) (hbt : b ≤ t) (htb' : t ≤ b') :
    1 / t ≤ 1 / b + 1 / b' - t / (b * b') := by
  have ht : 0 < t := hb.trans_le hbt
  have hb' : 0 < b' := ht.trans_le htb'
  rw [div_le_iff₀ ht]
  have e : (1 / b + 1 / b' - t / (b * b')) * t = 1 + (t - b) * (b' - t) / (b * b') := by
    field_simp; ring
  rw [e]
  have : 0 ≤ (t - b) * (b' - t) / (b * b') := by
    apply div_nonneg _ (by positivity); nlinarith
  linarith

/-- An affine function bounded at the endpoints of an interval is bounded on the interval. -/
theorem affine_le {α β x₁ x₂ x T : ℝ} (h₁ : α + β * x₁ ≤ T) (h₂ : α + β * x₂ ≤ T)
    (hx₁ : x₁ ≤ x) (hx₂ : x ≤ x₂) : α + β * x ≤ T := by
  rcases le_total 0 β with hβ | hβ
  · have := mul_le_mul_of_nonneg_left hx₂ hβ; linarith
  · have := mul_le_mul_of_nonpos_left hx₁ hβ; linarith

/-- `φ(a) = a log a - (a - 1) log (a - 1)`. -/
noncomputable def phiA (a : ℝ) : ℝ := a * Real.log a - (a - 1) * Real.log (a - 1)
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/NearDiag/AppendixBC0.lean</summary>

```lean
/-
# Appendices B and C, part 0: tools and reductions

The numerical Lemmas 13.7 and 13.8 are proved as in the paper: we choose a line `x = x₀(y)`, use
[paper: Observation B.1] (`G*` is increasing in `x`, `f*` is decreasing in `x` for `x ≥ 1/2`)
to reduce to the line, and check the two bounds on the line. The checks on the line still
depend on `γ`; we reduce them to finitely many one-variable checks as follows (writing
`θ = γ/(1-γ)`, `u = 1 - x` and `xlog t = t log t`):

* `f* - h*(γ)/(1-γ) = (x+y) log(1/ν) + xlog(θ+u) - xlog(u) - xlog(1+θ)`, where
  `log(1/ν) = log(1+θ) - log(1 - cθ)` (`c = 1/40` in Lemma 13.7, `c = 0` in Lemma 13.8).
  On an interval `θ ∈ [θ₁, θ₂]` we bound `log(1+θ)` and `-xlog(1+θ)` by tangents, and the convex
  functions `-log(1 - cθ)` and `xlog(θ+u)` by chords; the result is affine in `θ`, so it
  suffices to check the endpoints `θ₁, θ₂` (`f_cell`).
* In Lemma 13.7, `G* - h*(γ)/(1-γ) = (1-x) log(1-γ) + y log(γ(x+y)/y)` is concave in `γ`; we
  bound it by its value at `γ = 1/5` or `γ = 2/5` (where the tangent has the right sign), or by
  Gibbs' inequality `a log(1-γ) + y log γ ≤ a log(a/(a+y)) + y log(y/(a+y))`.
* In Lemma 13.8, `G* - h*(γ)/(1-γ) = m(θ) + x log(5/3) + y log(2(x+y)/(5y))` with
  `m(θ) = θ log(5/2) + xlog θ - xlog(1+θ)` increasing for `θ ≥ 2/3`, so `γ = 9/19` is the
  worst case.

The resulting one-variable inequalities are checked piecewise (in `AppendixB.lean`,
`AppendixC.lean`) using the "shape" lemmas below: on each piece every logarithm is replaced by a
tangent or chord bound, which leaves a convex quadratic, checked at the two endpoints
(with certified rational bounds for the logarithms of the anchor points).
-/
import ExponentialRamsey.NearDiag.Sec13b
import ExponentialRamsey.Diag.AppendixA

namespace ExponentialRamsey

open Real Set

/-- `xlog t = t log t`. -/
noncomputable def xlog (t : ℝ) : ℝ := t * Real.log t

/-! ### Elementary bounds -/

/-- The chord bound for a convex function. -/
theorem convex_chord {f : ℝ → ℝ} {D : Set ℝ} (hf : ConvexOn ℝ D f) {a b x : ℝ} (ha : a ∈ D)
    (hb : b ∈ D) (hab : a < b) (hax : a ≤ x) (hxb : x ≤ b) :
    f x ≤ ((b - x) * f a + (x - a) * f b) / (b - a) := by
  have hba : 0 < b - a := by linarith
  have h := hf.2 ha hb (show 0 ≤ (b - x) / (b - a) by positivity)
    (show 0 ≤ (x - a) / (b - a) by apply div_nonneg <;> linarith)
    (by field_simp; ring)
  simp only [smul_eq_mul] at h
  have e : (b - x) / (b - a) * a + (x - a) / (b - a) * b = x := by field_simp; ring
  rw [e] at h
  calc f x ≤ (b - x) / (b - a) * f a + (x - a) / (b - a) * f b := h
    _ = _ := by field_simp

/-- The chord bound for `xlog` on `[a, b] ⊆ [0, ∞)`, with upper bounds `A ≥ xlog a`,
`B ≥ xlog b`. -/
theorem xlog_le_chord {a b x A B : ℝ} (ha : 0 ≤ a) (hab : a < b) (hax : a ≤ x) (hxb : x ≤ b)
    (hA : xlog a ≤ A) (hB : xlog b ≤ B) :
    xlog x ≤ ((b - x) * A + (x - a) * B) / (b - a) := by
  have h := convex_chord (f := xlog) Real.convexOn_mul_log (show a ∈ Ici (0 : ℝ) from ha)
    (show b ∈ Ici (0 : ℝ) by simp; linarith) hab hax hxb
  refine h.trans ?_
… (183 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && for m in Diag.AppendixA; do MAXLINES=10 tools/compile.sh ExponentialRamsey.$m; done; MAXLINES=150 tools/compile.sh ExponentialRamsey.NearDiag.AppendixBC0
```

**Output**

```
exit: 0
exit: 0
```

</details>

The Appendix B/C tool lemmas compile on the first try. Next: the identities and reductions (Observation B.1, the θ-cell bound, Gibbs, the monotone m(θ)).

<details><summary>⚙️ <b>Write</b> — Wrote lean/ExponentialRamsey/NearDiag/AppendixBC1.lean</summary>

```lean
/-
# Appendices B and C, part 1: identities and reductions

* `T_eq`, `gstarB_sub`, `gstarC_sub`, `fstar_eq`: the functions in Lemmas 13.7/13.8 in terms
  of `θ = γ/(1-γ)` and `xlog`.
* `gstar_mono`, `fstar_anti`: [paper: Observation B.1].
* `f_cell`: the reduction of the `f*` bound on `[θ₁, θ₂]` to the endpoints.
* `gB_tangent`, `gibbs`: the reductions of the `G*` bound in Lemma 13.7.
* `mC_le`: the reduction of the `G*` bound in Lemma 13.8 to `γ = 9/19`.
-/
import ExponentialRamsey.NearDiag.AppendixBC0

namespace ExponentialRamsey

open Real Set

theorem xlog_zero : xlog 0 = 0 := by simp [xlog]

/-- `h*(γ)/(1-γ) = xlog(1+θ) - xlog θ` with `θ = γ/(1-γ)`. -/
theorem T_eq {γ : ℝ} (h0 : 0 < γ) (h1 : γ < 1) :
    hE γ / (1 - γ) = xlog (1 + γ / (1 - γ)) - xlog (γ / (1 - γ)) := by
  have h1' : 0 < 1 - γ := by linarith
  have e1 : 1 + γ / (1 - γ) = 1 / (1 - γ) := by field_simp
  rw [e1]
  unfold hE xlog
  rw [Real.log_div (by positivity) h1'.ne', Real.log_div h0.ne' h1'.ne', Real.log_one]
  field_simp
  ring

/-- `y log(c (x+y)/y) = y log c + y log(x+y) - xlog y` for `c > 0`, `x + y > 0`, `y ≥ 0`. -/
theorem ylog_split {c x y : ℝ} (hc : 0 < c) (hxy : 0 < x + y) (hy : 0 ≤ y) :
    y * Real.log (c * (x + y) / y) = y * Real.log c + y * Real.log (x + y) - xlog y := by
  rcases hy.lt_or_eq with hy | hy
  · unfold xlog
    rw [Real.log_div (by positivity) hy.ne', Real.log_mul hc.ne' hxy.ne']; ring
  · rw [← hy]; simp [xlog]

/-- Lemma 13.7, the `G*` side: `G*_{γ,γ}(x,y) - h*(γ)/(1-γ) = (1-x) log(1-γ) + y log(γ(x+y)/y)`. -/
theorem gstarB_sub {γ x y : ℝ} (h0 : 0 < γ) (h1 : γ < 1) :
    Gstar γ γ x y - hE γ / (1 - γ) = (1 - x) * Real.log (1 - γ) + y * Real.log (γ * (x + y) / y) := by
  have h1' : 0 < 1 - γ := by linarith
  unfold Gstar hE
  rw [Real.log_div one_ne_zero h0.ne', Real.log_div one_ne_zero h1'.ne', Real.log_one]
  field_simp
  ring

/-- `m(θ) = θ log(5/2) + xlog θ - xlog(1+θ)`. -/
noncomputable def mC (θ : ℝ) : ℝ := θ * Real.log (5 / 2) + xlog θ - xlog (1 + θ)

/-- Lemma 13.8, the `G*` side. -/
theorem gstarC_sub {γ x y : ℝ} (h0 : 0 < γ) (h1 : γ < 1) :
    Gstar (2 / 5) γ x y - hE γ / (1 - γ) =
      mC (γ / (1 - γ)) + x * Real.log (5 / 3) + y * Real.log (2 / 5 * (x + y) / y) := by
  have h1' : 0 < 1 - γ := by linarith
  rw [T_eq h0 h1]
  unfold Gstar mC
  have e1 : (1 : ℝ) / (2 / 5) = 5 / 2 := by norm_num
  have e2 : (1 : ℝ) / (1 - 2 / 5) = 5 / 3 := by norm_num
  rw [e1, e2]
  ring
… (74 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/AppendixBC1.lean"
s=open(f).read()
s=s.replace("""    -- `log((θ+u)/u) ≥ log(1/ν)`
    have : Real.log (1 / ν) ≤ Real.log θ.succ := by
      sorry
    sorry
""","""    -- `log((θ+u)/u) ≥ log(1/ν)`
    have h : 1 / ν ≤ (θ + u) / u := by
      rw [div_le_div_iff₀ hν0 hu']
      rcases le_total ν 1 with hν1 | hν1 <;> nlinarith
    have hl := Real.log_le_log (by positivity) h
    rw [Real.log_div (by linarith) hu0] at hl
    linarith
""")
open(f,"w").write(s)
EOF
cd .. && MAXLINES=60 tools/compile.sh ExponentialRamsey.NearDiag.AppendixBC1
```

**Output**

```
ExponentialRamsey/NearDiag/AppendixBC1.lean:23:45: error: unsolved goals
γ : ℝ
h0 : 0 < γ
h1 : γ < 1
h1' : 0 < 1 - γ
⊢ 1 - γ + γ = 1
ExponentialRamsey/NearDiag/AppendixBC1.lean:78:53: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  log 1
in the target expression
  (x + y) * log (1 / ν) + θ * -(1 * (log θ - log θ)) = (x + y) * log (1 / ν) + θ * log θ - θ * log θ

case inr
ν θ x y : ℝ
exit: 1
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/AppendixBC1.lean"
s=open(f).read()
s=s.replace("""  have e1 : 1 + γ / (1 - γ) = 1 / (1 - γ) := by field_simp
  rw [e1]""","""  have e1 : 1 + γ / (1 - γ) = 1 / (1 - γ) := by field_simp; ring
  rw [e1]""")
s=s.replace("""    rw [Real.log_div hθ.ne' hθ.ne', div_self hθ.ne', Real.log_one]
    ring""","""    rw [Real.log_div hθ.ne' hθ.ne']
    ring""")
open(f,"w").write(s)
EOF
cd .. && MAXLINES=60 tools/compile.sh ExponentialRamsey.NearDiag.AppendixBC1
```

**Output**

```
exit: 0
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/AppendixBC1.lean"
s=open(f).read()
add=r'''
/-- [paper: Observation B.1(b)] `f*` is decreasing in `x` for `1/2 ≤ x ≤ 1`, when
`ν ≥ (1-γ)/(1+γ) = 1/(1+2θ)`. -/
theorem fstar_anti {ν θ x x' y : ℝ} (hθ : 0 < θ) (hν0 : 0 < ν) (hν : 1 ≤ ν * (1 + 2 * θ))
    (hx : 1 / 2 ≤ x) (hxx' : x ≤ x') (hx' : x' ≤ 1) : fstar ν θ x' y ≤ fstar ν θ x y := by
  rw [fstar_eq hθ hx', fstar_eq hθ (hxx'.trans hx')]
  have hm := psiB_mono hθ hν0 hν (show 1 - x' ∈ Icc (0 : ℝ) (1 / 2) by constructor <;> linarith)
    (show 1 - x ∈ Icc (0 : ℝ) (1 / 2) by constructor <;> linarith) (by linarith)
  simp only at hm
  nlinarith

/-- The reduction of the `f*` bound on an interval `[θ₁, θ₂]` of `θ` to its endpoints. -/
theorem f_cell {θ θ₁ θ₂ θ₀ c P u T : ℝ} (hθ₁ : 0 < θ₁) (hθ₁₂ : θ₁ < θ₂) (hθa : θ₁ ≤ θ)
    (hθb : θ ≤ θ₂) (hc : 0 ≤ c) (hcθ : c * θ₂ < 1) (hP : 0 ≤ P) (hu : 0 ≤ u) (hθ₀ : 0 < θ₀)
    (h₁ : P * (Real.log (1 + θ₀) + (θ₁ - θ₀) / (1 + θ₀) - Real.log (1 - c * θ₁)) + xlog (u + θ₁) -
      xlog u - (1 + θ₁) * Real.log (1 + θ₀) - (1 + θ₁) + (1 + θ₀) ≤ T)
    (h₂ : P * (Real.log (1 + θ₀) + (θ₂ - θ₀) / (1 + θ₀) - Real.log (1 - c * θ₂)) + xlog (u + θ₂) -
      xlog u - (1 + θ₂) * Real.log (1 + θ₀) - (1 + θ₂) + (1 + θ₀) ≤ T) :
    P * (Real.log (1 + θ) - Real.log (1 - c * θ)) + xlog (u + θ) - xlog u - xlog (1 + θ) ≤ T := by
  have hd : 0 < θ₂ - θ₁ := by linarith
  have hcθ' : c * θ ≤ c * θ₂ := mul_le_mul_of_nonneg_left hθb hc
  have hcθ₁ : c * θ₁ ≤ c * θ := mul_le_mul_of_nonneg_left hθa hc
  -- the tangent of `log(1+θ)` at `θ₀`
  have t1 : Real.log (1 + θ) ≤ Real.log (1 + θ₀) + (θ - θ₀) / (1 + θ₀) := by
    have := log_le_tangent (z := 1 + θ) (z₀ := 1 + θ₀) (by linarith) (by linarith)
    have e : (1 + θ) / (1 + θ₀) - 1 = (θ - θ₀) / (1 + θ₀) := by field_simp; ring
    linarith
  -- the chord of `-log(1 - cθ)`
  have t2 : -Real.log (1 - c * θ) ≤
      ((θ₂ - θ) * (-Real.log (1 - c * θ₁)) + (θ - θ₁) * (-Real.log (1 - c * θ₂))) / (θ₂ - θ₁) := by
    rcases hc.lt_or_eq with hc0 | hc0
    · have hconv : ConvexOn ℝ (Ioi (0 : ℝ)) (-Real.log) := strictConcaveOn_log_Ioi.concaveOn.neg
      have h := convex_chord hconv (a := 1 - c * θ₂) (b := 1 - c * θ₁) (x := 1 - c * θ)
        (show (0 : ℝ) < 1 - c * θ₂ by linarith) (show (0 : ℝ) < 1 - c * θ₁ by nlinarith)
        (by nlinarith) (by linarith) (by linarith)
      simp only [Pi.neg_apply] at h
      have e : ((1 - c * θ₁ - (1 - c * θ)) * -Real.log (1 - c * θ₂) +
… (116 more lines)
```

**Output**

```
ExponentialRamsey/NearDiag/AppendixBC1.lean:199:21: error: unsolved goals
θ θ₁ θ₂ θ₀ c P u T : ℝ
hθ₁ : 0 < θ₁
hθ₁₂ : θ₁ < θ₂
hθa : θ₁ ≤ θ
hθb : θ ≤ θ₂
hc : 0 ≤ c
--
ExponentialRamsey/NearDiag/AppendixBC1.lean:243:56: error: unexpected identifier; expected ')', ',' or ':'
ExponentialRamsey/NearDiag/AppendixBC1.lean:243:8: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  log (?m.247 / ?m.248)
in the target expression
  a * log (1 - γ) + y * log γ ≤ a * log a + y * log y - (a + y) * log (a + y)

case inl
a y γ : ℝ
--
ExponentialRamsey/NearDiag/AppendixBC1.lean:243:22: error: unsolved goals
a y γ : ℝ
ha✝ : 0 ≤ a
hy : 0 < y
hγ0 : 0 < γ
hγ1 : γ < 1
hay : 0 < a + y
--
ExponentialRamsey/NearDiag/AppendixBC1.lean:232:78: error: unsolved goals
case inr
a y γ : ℝ
ha✝ : 0 ≤ a
hy : 0 < y
hγ0 : 0 < γ
hγ1 : γ < 1
exit: 1
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && export PATH="$HOME/.elan/bin:$PATH"; lake env lean ExponentialRamsey/NearDiag/AppendixBC1.lean 2>&1 | grep -A30 "199:21" | grep "⊢" ; sed -n 195,200p ExponentialRamsey/NearDiag/AppendixBC1.lean
```

**Output**

```
((θ₂ - θ) * (P * (Real.log (1 + θ₀) + (θ₁ - θ₀) / (1 + θ₀) - Real.log (1 - c * θ₁)) +
          xlog (u + θ₁) - xlog u - (1 + θ₁) * Real.log (1 + θ₀) - (1 + θ₁) + (1 + θ₀)) +
        (θ - θ₁) * (P * (Real.log (1 + θ₀) + (θ₂ - θ₀) / (1 + θ₀) - Real.log (1 - c * θ₂)) +
          xlog (u + θ₂) - xlog u - (1 + θ₂) * Real.log (1 + θ₀) - (1 + θ₂) + (1 + θ₀))) /
        (θ₂ - θ₁) := by
    have : (1 : ℝ) + θ₀ ≠ 0 := by linarith
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/AppendixBC1.lean"
s=open(f).read()
s=s.replace("""        (θ₂ - θ₁) := by
    have : (1 : ℝ) + θ₀ ≠ 0 := by linarith
    field_simp
    ring""","""        (θ₂ - θ₁) := by
    have : (1 : ℝ) + θ₀ ≠ 0 := by linarith
    have hd' : θ₂ - θ₁ ≠ 0 := hd.ne'
    rw [show u + θ₂ - (u + θ₁) = θ₂ - θ₁ by ring]
    field_simp
    ring""")
i=s.index("theorem gibbs")
j=s.index("/-- `m(θ) ≤ m(9/10)`")
s=s[:i]+'''theorem gibbs {a y γ : ℝ} (ha : 0 ≤ a) (hy : 0 < y) (hγ0 : 0 < γ) (hγ1 : γ < 1) :
    a * Real.log (1 - γ) + y * Real.log γ ≤ xlog a + xlog y - xlog (a + y) := by
  unfold xlog
  have hay : 0 < a + y := by linarith
  have hγ1' : 0 < 1 - γ := by linarith
  have h2 := Real.log_le_sub_one_of_pos (show 0 < γ * (a + y) / y by positivity)
  rw [Real.log_div (by positivity) hy.ne', Real.log_mul hγ0.ne' hay.ne'] at h2
  have h2' := mul_le_mul_of_nonneg_left h2 hy.le
  have e2 : y * (γ * (a + y) / y - 1) = γ * (a + y) - y := by field_simp
  rcases ha.lt_or_eq with ha | ha
  · have hpos : 0 < (1 - γ) * (a + y) := by positivity
    have h1 := Real.log_le_sub_one_of_pos (show 0 < (1 - γ) * (a + y) / a by positivity)
    rw [Real.log_div hpos.ne' ha.ne', Real.log_mul hγ1'.ne' hay.ne'] at h1
    have h1' := mul_le_mul_of_nonneg_left h1 ha.le
    have e1 : a * ((1 - γ) * (a + y) / a - 1) = (1 - γ) * (a + y) - a := by field_simp
    rw [add_mul]
    nlinarith
  · rw [← ha]
    have hl : Real.log γ < 0 := Real.log_neg hγ0 hγ1
    simp only [zero_mul, zero_add, Real.log_zero, mul_zero, zero_sub]
    nlinarith

'''+s[j:]
open(f,"w").write(s)
EOF
cd .. && MAXLINES=80 tools/compile.sh ExponentialRamsey.NearDiag.AppendixBC1
```

**Output**

```
exit: 0
```

</details>

Reductions are proved. Now writing the generator that produces the certified one-variable checks (exact rational arithmetic in Python, emitted as Lean instances of the shape lemmas).

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
mkdir -p /home/user/Final_Project/tools && cat > /home/user/Final_Project/lean/ExponentialRamsey/NearDiag/LogBounds2.lean <<'EOF'
/-
# Certified bounds for `log 17`, `log 19`, and logarithms of `19`-smooth rationals

Used by the generated numerical checks in `NearDiag/AppendixB.lean` and `NearDiag/AppendixC.lean`.
-/
import ExponentialRamsey.NearDiag.AppendixBC1

namespace ExponentialRamsey

open Real

/-- `log 17 = 4 log 2 - log(1 - 1/17)`. -/
theorem log17_bounds : 2.83321334 < Real.log 17 ∧ Real.log 17 < 2.83321335 := by
  have e : Real.log 17 = 4 * Real.log 2 - Real.log (1 - 1 / 17) := by
    rw [show (1 : ℝ) - 1 / 17 = 2 ^ 4 / 17 by norm_num, Real.log_div (by norm_num) (by norm_num),
      Real.log_pow]; push_cast; ring
  have h := log_one_sub_bound (x := 1 / 17) (by norm_num) (by norm_num) 8
  norm_num [Finset.sum_range_succ] at h
  rw [abs_le] at h
  have := log2_lb; have := log2_ub
  rw [e]
  constructor <;> nlinarith [h.1, h.2]

/-- `log 19 = 2 log 2 + log 5 + log(1 - 1/20)`. -/
theorem log19_bounds : 2.94443897 < Real.log 19 ∧ Real.log 19 < 2.94443898 := by
  have e : Real.log 19 = 2 * Real.log 2 + Real.log 5 + Real.log (1 - 1 / 20) := by
    rw [show (1 : ℝ) - 1 / 20 = 19 / (2 ^ 2 * 5) by norm_num, Real.log_div (by norm_num) (by norm_num),
      Real.log_mul (by norm_num) (by norm_num), Real.log_pow]; push_cast; ring
  have h := log_one_sub_bound (x := 1 / 20) (by norm_num) (by norm_num) 8
  norm_num [Finset.sum_range_succ] at h
  rw [abs_le] at h
  have := log2_lb; have := log2_ub; have := log5_bounds
  rw [e]
  constructor <;> nlinarith [h.1, h.2]

/-- Logarithms of `19`-smooth rationals. -/
theorem log_smooth8 (a b c d e f g h : ℤ) :
    Real.log ((2 : ℝ) ^ a * 3 ^ b * 5 ^ c * 7 ^ d * 11 ^ e * 13 ^ f * 17 ^ g * 19 ^ h) =
      a * Real.log 2 + b * Real.log 3 + c * Real.log 5 + d * Real.log 7 + e * Real.log 11 +
… (18 more lines)
```

**Output**

```
ExponentialRamsey/NearDiag/LogBounds2.lean:34:18: error: linarith failed to find a contradiction
case left
e : log 19 = 2 * log 2 + log 5 + log (1 - 1 / 20)
h :
  -(1 / 486400000000) ≤ 220602200501 / 4300800000000 + log (19 / 20) ∧
    220602200501 / 4300800000000 + log (19 / 20) ≤ 1 / 486400000000
this✝¹ : 0.6931471803 < log 2
--
ExponentialRamsey/NearDiag/LogBounds2.lean:34:18: error: linarith failed to find a contradiction
case right
e : log 19 = 2 * log 2 + log 5 + log (1 - 1 / 20)
h :
  -(1 / 486400000000) ≤ 220602200501 / 4300800000000 + log (19 / 20) ∧
    220602200501 / 4300800000000 + log (19 / 20) ≤ 1 / 486400000000
this✝¹ : 0.6931471803 < log 2
exit: 1
2.833213344056216 2.9444389791664403
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/LogBounds2.lean"
s=open(f).read()
s=s.replace("""  have := log2_lb; have := log2_ub; have := log5_bounds
  rw [e]
  constructor <;> nlinarith [h.1, h.2]""","""  have := log2_lb; have := log2_ub; obtain ⟨h5a, h5b⟩ := log5_bounds
  norm_num at e
  rw [e]
  constructor <;> nlinarith [h.1, h.2]""")
open(f,"w").write(s)
EOF
cd .. && MAXLINES=60 tools/compile.sh ExponentialRamsey.NearDiag.LogBounds2
```

**Output**

```
ExponentialRamsey/NearDiag/LogBounds2.lean:35:18: error: linarith failed to find a contradiction
case left
h :
  -(1 / 486400000000) ≤ 220602200501 / 4300800000000 + log (19 / 20) ∧
    220602200501 / 4300800000000 + log (19 / 20) ≤ 1 / 486400000000
this✝ : 0.6931471803 < log 2
this : log 2 < 0.6931471808
--
ExponentialRamsey/NearDiag/LogBounds2.lean:35:18: error: linarith failed to find a contradiction
case right
h :
  -(1 / 486400000000) ≤ 220602200501 / 4300800000000 + log (19 / 20) ∧
    220602200501 / 4300800000000 + log (19 / 20) ≤ 1 / 486400000000
this✝ : 0.6931471803 < log 2
this : log 2 < 0.6931471808
exit: 1
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && sed -i 's/theorem log19_bounds : 2.94443897 < Real.log 19 ∧ Real.log 19 < 2.94443898/theorem log19_bounds : 2.9444389 < Real.log 19 ∧ Real.log 19 < 2.944439/' ExponentialRamsey/NearDiag/LogBounds2.lean && cd .. && MAXLINES=60 tools/compile.sh ExponentialRamsey.NearDiag.LogBounds2
```

**Output**

```
exit: 0
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command ❌</summary>

```bash
mkdir -p /tmp/claude-0/s/256485473242/scratchpad/t && cd /home/user/Final_Project/lean && cat > /tmp/claude-0/s/256485473242/scratchpad/t/T1.lean <<'EOF'
import ExponentialRamsey.NearDiag.LogBounds2
open ExponentialRamsey Real
theorem lgT : (-0.0800427077 : ℝ) ≤ Real.log (12/13) ∧ Real.log (12/13) ≤ (-0.0800427075) := by
  have e : Real.log (12/13 : ℝ) = 2 * Real.log 2 + 1 * Real.log 3 + 0 * Real.log 5 + 0 * Real.log 7 + 0 * Real.log 11 + (-1) * Real.log 13 + 0 * Real.log 17 + 0 * Real.log 19 := by
    rw [show (12/13 : ℝ) = (2:ℝ)^(2:ℤ) * 3^(1:ℤ) * 5^(0:ℤ) * 7^(0:ℤ) * 11^(0:ℤ) * 13^(-1:ℤ) * 17^(0:ℤ) * 19^(0:ℤ) by norm_num, log_smooth8]
    push_cast; ring
  rw [e]
  constructor <;> linarith [log2_lb, log2_ub, log3_bounds.1, log3_bounds.2, log13_bounds.1, log13_bounds.2]
EOF
export PATH="$HOME/.elan/bin:$PATH"; time lake env lean /tmp/claude-0/s/256485473242/scratchpad/t/T1.lean
```

**Output**

```
Exit code 1
/tmp/claude-0/s/256485473242/scratchpad/t/T1.lean:8:18: error: linarith failed to find a contradiction
case left
e : log (12 / 13) = 2 * log 2 + 1 * log 3 + 0 * log 5 + 0 * log 7 + 0 * log 11 + -1 * log 13 + 0 * log 17 + 0 * log 19
a✝ : 2 * log 2 + 1 * log 3 + 0 * log 5 + 0 * log 7 + 0 * log 11 + -1 * log 13 + 0 * log 17 + 0 * log 19 < -800427077e-10
⊢ False
failed
/tmp/claude-0/s/256485473242/scratchpad/t/T1.lean:8:18: error: linarith failed to find a contradiction
case right
e : log (12 / 13) = 2 * log 2 + 1 * log 3 + 0 * log 5 + 0 * log 7 + 0 * log 11 + -1 * log 13 + 0 * log 17 + 0 * log 19
a✝ : -800427075e-10 < 2 * log 2 + 1 * log 3 + 0 * log 5 + 0 * log 7 + 0 * log 11 + -1 * log 13 + 0 * log 17 + 0 * log 19
⊢ False
failed

real	0m2.347s
user	0m1.650s
sys	0m0.704s
```

</details>

The anchor-lemma mechanism works. Now the generator itself; first prototyping the θ-cell partitions numerically.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cat > /tmp/claude-0/s/256485473242/scratchpad/cells.py <<'EOF'
from math import log
from fractions import Fraction as Fr
def xl(z): return z*log(z) if z>0 else 0.0
def smooth_ok(n):
    for p in [2,3,5,7,11,13,17,19]:
        while n%p==0: n//=p
    return n==1
SM=sorted(set(Fr(p,q) for p in range(1,400) for q in range(1,400) if smooth_ok(p) and smooth_ok(q)))
def Fe(e,th0,c,p0,p1,u0,u1,y):
    P=p0+p1*y; u=u0+u1*y
    K=log(1+th0)+(e-th0)/(1+th0)-log(1-c*e)
    return P*K + xl(u+e) - xl(u) - (1+e)*log(1+th0) - (1+e) + (1+th0)
def maxF(e,th0,c,line,ymax,N=400):
    p0,p1,u0,u1=line
    return max(Fe(e,th0,c,p0,p1,u0,u1,ymax*j/N) for j in range(N+1))
def plan(lo,hi,c,line,ymax,T,slack):
    # greedy cells
    cells=[]; t1=lo
    cand=sorted(set(float(s) for s in SM if lo<=float(s)<=hi)|{hi})
    while t1<hi-1e-12:
        best=None
        for t2 in [x for x in cand if x>t1+1e-9]:
            # choose anchor theta0 with 1+theta0 smooth, near middle
            mid=(t1+t2)/2
            ok=False
            anchors=sorted([float(s)-1 for s in SM if abs(float(s)-1-mid)<0.03], key=lambda a:abs(a-mid))[:6]
            for a in anchors:
                if maxF(t1,a,c,line,ymax)<=T-slack and maxF(t2,a,c,line,ymax)<=T-slack:
                    ok=True; best=(t2,a); break
            if not ok: break
        if best is None: print("FAIL at",t1); return None
        cells.append((t1,best[0],best[1])); t1=best[0]
    return cells
lineB=(117/200,31/20,83/200,-11/20)
cB=plan(0.25,2/3,1/40,lineB,0.75,-0.021,0.0004)
print("B cells",cB)
lineC=(563/1000,63/40,437/1000,-23/40)
cC=plan(2/3,0.9,0.0,lineC,5/7,-1/80-1/2000,0.0003)
print("C cells",cC)
… (2 more lines)
```

**Output**

```
B cells [(0.25, 0.5432098765432098, 0.39669421487603307), (0.5432098765432098, 0.6666666666666666, 0.6049382716049383)]
C cells [(0.6666666666666666, 0.8650519031141869, 0.7676767676767677), (0.8650519031141869, 0.9, 0.8823529411764706)]
```

</details>

Only two θ-cells are needed per lemma. Writing the full generator now.

<details><summary>⚙️ <b>Write</b> — Wrote tools/gen_appendixBC.py</summary>

```
#!/usr/bin/env python3
"""Generate the certified one-variable numerical checks for Lemmas 13.7 and 13.8
(Appendices B and C of Campos-Griffiths-Morris-Sahasrabudhe).

Every check has the form  S(y) <= T  for y in an interval, where S is one of the "shapes"
of `NearDiag/AppendixBC0.lean`.  We split the interval into pieces; on each piece the shape
lemma replaces every logarithm by a tangent or a chord, which leaves a convex quadratic in y,
and the two endpoint inequalities are checked by `norm_num` in exact rational arithmetic.
All logarithms are bounded via certified bounds for log 2, 3, 5, 7, 11, 13, 17, 19.

Usage:  python3 tools/gen_appendixBC.py   (writes lean/ExponentialRamsey/NearDiag/AppendixB1.lean
        and AppendixC1.lean)
"""
from fractions import Fraction as Fr
from math import log, floor, ceil
import bisect, os, sys

PR = [2, 3, 5, 7, 11, 13, 17, 19]
LO = {2: Fr('0.6931471803'), 3: Fr('1.09861228'), 5: Fr('1.6094379'), 7: Fr('1.94591013'),
      11: Fr('2.39789525'), 13: Fr('2.56494933'), 17: Fr('2.83321334'), 19: Fr('2.9444389')}
HI = {2: Fr('0.6931471808'), 3: Fr('1.0986123'), 5: Fr('1.60943792'), 7: Fr('1.94591017'),
      11: Fr('2.3978953'), 13: Fr('2.56494938'), 17: Fr('2.83321335'), 19: Fr('2.944439')}
LEANB = {2: ['log2_lb', 'log2_ub'], 3: ['log3_bounds.1', 'log3_bounds.2'],
         5: ['log5_bounds.1', 'log5_bounds.2'], 7: ['log7_bounds.1', 'log7_bounds.2'],
         11: ['log11_bounds.1', 'log11_bounds.2'], 13: ['log13_bounds.1', 'log13_bounds.2'],
         17: ['log17_bounds.1', 'log17_bounds.2'], 19: ['log19_bounds.1', 'log19_bounds.2']}


def factor(n):
    e = {}
    for p in PR:
        while n % p == 0:
            n //= p
            e[p] = e.get(p, 0) + 1
    return e if n == 1 else None


def factor_q(q):
    a = factor(q.numerator)
    b = factor(q.denominator)
    if a is None or b is None:
        return None
    return {p: a.get(p, 0) - b.get(p, 0) for p in PR}


SMOOTH = sorted(set(Fr(p, q) for p in range(1, 600) for q in range(1, 600)
                    if factor(p) is not None and factor(q) is not None))
SMOOTHF = [float(s) for s in SMOOTH]


def nearest_smooth(t):
    i = bisect.bisect_left(SMOOTHF, t)
    best = None
    for j in (i - 1, i, i + 1):
        if 0 <= j < len(SMOOTH):
            if best is None or abs(SMOOTHF[j] - t) < abs(float(best) - t):
                best = SMOOTH[j]
    return best


… (432 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command ❌</summary>

```bash
time python3 tools/gen_appendixBC.py && wc -l lean/ExponentialRamsey/NearDiag/AppendixB1.lean lean/ExponentialRamsey/NearDiag/AppendixC1.lean
```

**Output**

```
Exit code 1
FAILED at 0.33861
Traceback (most recent call last):
  File "/home/user/Final_Project/tools/gen_appendixBC.py", line 492, in <module>
    main()
    ~~~~^^
  File "/home/user/Final_Project/tools/gen_appendixBC.py", line 423, in main
    txt, n = gen_shapeC(A, nm, e, th0, Fr(1, 40), W0, W1, a0, a1, TB, Fr(0), Fr(3, 4), Fr(1, 20))
             ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/user/Final_Project/tools/gen_appendixBC.py", line 344, in gen_shapeC
    assert pieces is not None, name
           ^^^^^^^^^^^^^^^^^^
AssertionError: chkFB01

real	0m0.375s
user	0m0.355s
sys	0m0.016s
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cat >> /tmp/claude-0/s/256485473242/scratchpad/cells.py <<'EOF'
def nearest(t):
    import bisect
    SF=[float(s) for s in SM]
    i=bisect.bisect_left(SF,t)
    return min([SM[j] for j in (i-1,i,i+1) if 0<=j<len(SM)], key=lambda s:abs(float(s)-t))
def report(cells,c,line,ymax,T):
    for (t1,t2) in cells:
        th0=float(nearest(1+(t1+t2)/2))-1
        print((t1,t2,round(th0,4)), [round(T-maxF(e,th0,c,line,ymax),5) for e in (t1,t2)])
print("B 2 cells"); report([(0.25,0.55),(0.55,2/3)],1/40,lineB,0.75,-0.021)
print("B 3 cells"); report([(0.25,0.4),(0.4,0.55),(0.55,2/3)],1/40,lineB,0.75,-0.021)
print("C 2 cells"); report([(2/3,0.85),(0.85,0.9)],0,lineC,5/7,-1/80-1/2000)
print("C 3 cells"); report([(2/3,0.75),(0.75,0.83),(0.83,0.9)],0,lineC,5/7,-1/80-1/2000)
EOF
python3 /tmp/claude-0/s/256485473242/scratchpad/cells.py 2>&1 | tail -12
```

**Output**

```
(0.55, 0.6666666666666666, 0.6085) [0.01158, 0.00228]
B 3 cells
(0.25, 0.4, 0.3247) [0.01271, 0.01578]
(0.4, 0.55, 0.4752) [0.01616, 0.01014]
(0.55, 0.6666666666666666, 0.6085) [0.01158, 0.00228]
C 2 cells
(0.6666666666666666, 0.85, 0.7582) [0.01663, 0.0022]
(0.85, 0.9, 0.875) [0.0059, 0.00114]
C 3 cells
(0.6666666666666666, 0.75, 0.7081) [0.01984, 0.01387]
(0.75, 0.83, 0.7902) [0.01397, 0.00726]
(0.83, 0.9, 0.866) [0.00742, 0.0009]
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="tools/gen_appendixBC.py"
s=open(f).read()
s=s.replace("cellsB = [(Fr(1, 4), Fr(11, 20)), (Fr(11, 20), Fr(2, 3))]","cellsB = [(Fr(1, 4), Fr(2, 5)), (Fr(2, 5), Fr(11, 20)), (Fr(11, 20), Fr(2, 3))]")
s=s.replace("cellsC = [(Fr(2, 3), Fr(17, 20)), (Fr(17, 20), Fr(9, 10))]","cellsC = [(Fr(2, 3), Fr(3, 4)), (Fr(3, 4), Fr(83, 100)), (Fr(83, 100), Fr(9, 10))]")
open(f,"w").write(s)
EOF
time python3 tools/gen_appendixBC.py && wc -l lean/ExponentialRamsey/NearDiag/AppendixB1.lean lean/ExponentialRamsey/NearDiag/AppendixC1.lean
```

**Output**

```
Lemma 13.7: [('chkGB1', 1), ('chkGB3', 4), ('chkGB2', 1), ('chkFB00', 2, 0.3246753246753247), ('chkFB01', 2, 0.3246753246753247), ('chkFB10', 2, 0.47520661157024796), ('chkFB11', 2, 0.47520661157024796), ('chkFB20', 2, 0.6084656084656085), ('chkFB21', 3, 0.6084656084656085)] anchors: 229
Lemma 13.8: [('chkGC', 7), ('chkFC00', 2, 0.7081339712918661), ('chkFC01', 2, 0.7081339712918661), ('chkFC10', 2, 0.7902097902097902), ('chkFC11', 2, 0.7902097902097902), ('chkFC20', 2, 0.8650519031141869), ('chkFC21', 4, 0.8650519031141869)] anchors: 393

real	0m0.406s
user	0m0.394s
sys	0m0.012s
  1730 lean/ExponentialRamsey/NearDiag/AppendixB1.lean
  2876 lean/ExponentialRamsey/NearDiag/AppendixC1.lean
  4606 total
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="tools/gen_appendixBC.py"
s=open(f).read()
s=s.replace("""        self.items = {}  # q -> (name, lo, hi)
""","""        self.items = {}  # q -> (name, lo, hi)
        self.used = set()
""")
s=s.replace("""    def name(self, q):
        return self.get(q)[0]
""","""    def name(self, q):
        self.used.add(Fr(q))
        return self.get(q)[0]
""")
s=s.replace("""        for q, (name, lo, hi, e) in self.items.items():
""","""        for q, (name, lo, hi, e) in self.items.items():
            if q not in self.used:
                continue
""")
s=s.replace('''def ub_log(A, z):
    """An upper bound U >= log z (z > 0 rational) and a proof term string."""
    z = Fr(z)
    if factor_q(z) is not None:
        return A.hi(z), f"({A.name(z)}).2"
    s = nearest_smooth(float(z))
    U = A.hi(s) + z / s - 1
    proof = (''','''def ub_log(A, z, proof=False):
    """An upper bound U >= log z (z > 0 rational) and a proof term string."""
    z = Fr(z)
    if factor_q(z) is not None:
        return A.hi(z), (f"({A.name(z)}).2" if proof else None)
    s = nearest_smooth(float(z))
    U = A.hi(s) + z / s - 1
    if not proof:
        return U, None
    proof = (''')
s=s.replace("""        _, p1 = ub_log(A, a_1)
        _, p2 = ub_log(A, a_2)""","""        _, p1 = ub_log(A, a_1, True)
        _, p2 = ub_log(A, a_2, True)""")
s=s.replace("""        _, pr1 = ub_log(A, s1_)
        _, pr2 = ub_log(A, s2_)""","""        _, pr1 = ub_log(A, s1_, True)
… (6 more lines)
```

**Output**

```
Lemma 13.7: [('chkGB1', 1), ('chkGB3', 4), ('chkGB2', 1), ('chkFB00', 2, 0.3246753246753247), ('chkFB01', 2, 0.3246753246753247), ('chkFB10', 2, 0.47520661157024796), ('chkFB11', 2, 0.47520661157024796), ('chkFB20', 2, 0.6084656084656085), ('chkFB21', 3, 0.6084656084656085)] anchors: 42
Lemma 13.8: [('chkGC', 7), ('chkFC00', 2, 0.7081339712918661), ('chkFC01', 2, 0.7081339712918661), ('chkFC10', 2, 0.7902097902097902), ('chkFC11', 2, 0.7902097902097902), ('chkFC20', 2, 0.8650519031141869), ('chkFC21', 4, 0.8650519031141869)] anchors: 45
   421 lean/ExponentialRamsey/NearDiag/AppendixB1.lean
   440 lean/ExponentialRamsey/NearDiag/AppendixC1.lean
   861 total
/-
# Appendix B, part 1: the generated numerical checks for Lemma 13.7

Generated by `tools/gen_appendixBC.py`; do not edit by hand. The line is
`x₀(y) = 117/200 + 11y/20`, so `1 - x₀ = 83/200 - 11y/20` and `x₀ + y = 117/200 + 31y/20`.
-/
import ExponentialRamsey.NearDiag.LogBounds2

namespace ExponentialRamsey

open Real

theorem lgB0 : (-1115717797 / 5000000000 : ℝ) ≤ Real.log (4 / 5 : ℝ) ∧ Real.log (4 / 5 : ℝ) ≤ (-278929423 / 1250000000 : ℝ) := by
  have e : Real.log (4 / 5 : ℝ) = (2 : ℝ) * Real.log 2 + (0 : ℝ) * Real.log 3 + (-1 : ℝ) * Real.log 5 + (0 : ℝ) * Real.log 7 + (0 : ℝ) * Real.log 11 + (0 : ℝ) * Real.log 13 + (0 : ℝ) * Real.log 17 + (0 : ℝ) * Real.log 19 := by
    rw [show (4 / 5 : ℝ) = (2 : ℝ) ^ (2 : ℤ) * (3 : ℝ) ^ (0 : ℤ) * (5 : ℝ) ^ (-1 : ℤ) * (7 : ℝ) ^ (0 : ℤ) * (11 : ℝ) ^ (0 : ℤ) * (13 : ℝ) ^ (0 : ℤ) * (17 : ℝ) ^ (0 : ℤ) * (19 : ℝ) ^ (0 : ℤ) by norm_num, log_smooth8]
    push_cast; ring
  rw [e]
  constructor <;> linarith [log2_lb, log2_ub, log5_bounds.1, log5_bounds.2]

theorem lgB1 : (-10058987 / 6250000 : ℝ) ≤ Real.log (1 / 5 : ℝ) ∧ Real.log (1 / 5 : ℝ) ≤ (-16094379 / 10000000 : ℝ) := by
  have e : Real.log (1 / 5 : ℝ) = (0 : ℝ) * Real.log 2 + (0 : ℝ) * Real.log 3 + (-1 : ℝ) * Real.log 5 + (0 : ℝ) * Real.log 7 + (0 : ℝ) * Real.log 11 + (0 : ℝ) * Real.log 13 + (0 : ℝ) * Real.log 17 + (0 : ℝ) * Real.log 19 := by
    rw [show (1 / 5 : ℝ) = (2 : ℝ) ^ (0 : ℤ) * (3 : ℝ) ^ (0 : ℤ) * (5 : ℝ) ^ (-1 : ℤ) * (7 : ℝ) ^ (0 : ℤ) * (11 : ℝ) ^ (0 : ℤ) * (13 : ℝ) ^ (0 : ℤ) * (17 : ℝ) ^ (0 : ℤ) * (19 : ℝ) ^ (0 : ℤ) by norm_num, log_smooth8]
    push_cast; ring
  rw [e]
  constructor <;> linarith [log5_bounds.1, log5_bounds.2]

theorem lgB2 : (-3223312797 / 10000000000 : ℝ) ≤ Real.log (234 / 323 : ℝ) ∧ Real.log (234 / 323 : ℝ) ≤ (-402913849 / 1250000000 : ℝ) := by
  have e : Real.log (234 / 323 : ℝ) = (1 : ℝ) * Real.log 2 + (2 : ℝ) * Real.log 3 + (0 : ℝ) * Real.log 5 + (0 : ℝ) * Real.log 7 + (0 : ℝ) * Real.log 11 + (1 : ℝ) * Real.log 13 + (-1 : ℝ) * Real.log 17 + (-1 : ℝ) * Real.log 19 := by
    rw [show (234 / 323 : ℝ) = (2 : ℝ) ^ (1 : ℤ) * (3 : ℝ) ^ (2 : ℤ) * (5 : ℝ) ^ (0 : ℤ) * (7 : ℝ) ^ (0 : ℤ) * (11 : ℝ) ^ (0 : ℤ) * (13 : ℝ) ^ (1 : ℤ) * (17 : ℝ) ^ (-1 : ℤ) * (19 : ℝ) ^ (-1 : ℤ) by norm_num, log_smooth8]
    push_cast; ring
  rw [e]
  constructor <;> linarith [log2_lb, log2_ub, log3_bounds.1, log3_bounds.2, log13_bounds.1, log13_bounds.2, log17_bounds.1, log17_bounds.2, log19_bounds.1, log19_bounds.2]

theorem lgB3 : (-1684767327 / 625000000 : ℝ) ≤ Real.log (27 / 400 : ℝ) ∧ Real.log (27 / 400 : ℝ) ≤ (-6739069053 / 2500000000 : ℝ) := by
  have e : Real.log (27 / 400 : ℝ) = (-4 : ℝ) * Real.log 2 + (3 : ℝ) * Real.log 3 + (-2 : ℝ) * Real.log 5 + (0 : ℝ) * Real.log 7 + (0 : ℝ) * Real.log 11 + (0 : ℝ) * Real.log 13 + (0 : ℝ) * Real.log 17 + (0 : ℝ) * Real.log 19 := by
… (4 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
time MAXLINES=60 tools/compile.sh ExponentialRamsey.NearDiag.AppendixB1
```

**Output**

```
ExponentialRamsey/NearDiag/AppendixB1.lean:327:577: error: linarith failed to find a contradiction
y : ℝ
h0 : 9 / 100 ≤ y
h1 : y ≤ 21 / 100
h : log (731 / 2000) ≤ log (125 / 342) + 125001 / 125000 - 1
h2 : log (125 / 342) ≤ -(10064968803 / 10000000000)
a✝ : ?m.268 < log (731 / 2000)
--
ExponentialRamsey/NearDiag/AppendixB1.lean:327:589: error: unsolved goals
y : ℝ
h0 : 9 / 100 ≤ y
h1 : y ≤ 21 / 100
⊢ 731 / 2000 * sorry = -(7357433714993 / 20000000000000)
ExponentialRamsey/NearDiag/AppendixB1.lean:327:893: error: linarith failed to find a contradiction
y : ℝ
h0 : 9 / 100 ≤ y
h1 : y ≤ 21 / 100
h : log (599 / 2000) ≤ log (56 / 187) + 112013 / 112000 - 1
h2 : log (56 / 187) ≤ -(1507196097 / 1250000000)
a✝ : ?m.360 < log (599 / 2000)
--
ExponentialRamsey/NearDiag/AppendixB1.lean:327:905: error: unsolved goals
y : ℝ
h0 : 9 / 100 ≤ y
h1 : y ≤ 21 / 100
⊢ 599 / 2000 * sorry = -(3159532437673 / 8750000000000)
Error in Linarith.normalizeDenominatorsLHS: Expr.rewrite may not produce subgoals.
Error in Linarith.normalizeDenominatorsLHS: Expr.rewrite may not produce subgoals.
ExponentialRamsey/NearDiag/AppendixB1.lean:342:736: error: unsolved goals
y : ℝ
h0 : 0 ≤ y
h1 : y ≤ 3 / 4
hK : log (1 + 25 / 77) + (1 / 4 - 25 / 77) / (1 + 25 / 77) - log (1 - 1 / 40 * (1 / 4)) ≤ 520517182927 / 2252500000000
hc : -(1 + 1 / 4) * log (1 + 25 / 77) - (1 + 1 / 4) + (1 + 25 / 77) ≤ -170498844331 / 616000000000
c0 : ¬y ≤ 3 / 10
--
ExponentialRamsey/NearDiag/AppendixB1.lean:356:545: error: linarith failed to find a contradiction
y : ℝ
h0 : 0 ≤ y
h1 : y ≤ 3 / 4
… (25 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="tools/gen_appendixBC.py"
s=open(f).read()
s=s.replace("""        _, p1 = ub_log(A, a_1, True)
        _, p2 = ub_log(A, a_2, True)
        hA1 = (f"(by rw [show {lit(a0)} + {lit(a1)} * {lit(y1)} = {lit(a_1)} by norm_num]; "
               f"exact le_of_le_of_eq (xlog_le_of (by norm_num) {p1}) (by norm_num))")
        hA2 = (f"(by rw [show {lit(a0)} + {lit(a1)} * {lit(y2)} = {lit(a_2)} by norm_num]; "
               f"exact le_of_le_of_eq (xlog_le_of (by norm_num) {p2}) (by norm_num))")""","""        U1, p1 = ub_log(A, a_1, True)
        U2, p2 = ub_log(A, a_2, True)
        hA1 = (f"(by rw [show {lit(a0)} + {lit(a1)} * {lit(y1)} = {lit(a_1)} by norm_num]; "
               f"exact le_of_le_of_eq (xlog_le_of (U := {lit(U1)}) (by norm_num) {p1}) (by norm_num))")
        hA2 = (f"(by rw [show {lit(a0)} + {lit(a1)} * {lit(y2)} = {lit(a_2)} by norm_num]; "
               f"exact le_of_le_of_eq (xlog_le_of (U := {lit(U2)}) (by norm_num) {p2}) (by norm_num))")""")
s=s.replace("""        _, pr1 = ub_log(A, s1_, True)
        _, pr2 = ub_log(A, s2_, True)
        hE1 = (f"(by rw [show {lit(u0)} + {lit(u1)} * {lit(y1)} + {lit(e)} = {lit(s1_)} by norm_num]; "
               f"exact le_of_le_of_eq (xlog_le_of (by norm_num) {pr1}) (by norm_num))")
        hE2 = (f"(by rw [show {lit(u0)} + {lit(u1)} * {lit(y2)} + {lit(e)} = {lit(s2_)} by norm_num]; "
               f"exact le_of_le_of_eq (xlog_le_of (by norm_num) {pr2}) (by norm_num))")""","""        U1, pr1 = ub_log(A, s1_, True)
        U2, pr2 = ub_log(A, s2_, True)
        hE1 = (f"(by rw [show {lit(u0)} + {lit(u1)} * {lit(y1)} + {lit(e)} = {lit(s1_)} by norm_num]; "
               f"exact le_of_le_of_eq (xlog_le_of (U := {lit(U1)}) (by norm_num) {pr1}) (by norm_num))")
        hE2 = (f"(by rw [show {lit(u0)} + {lit(u1)} * {lit(y2)} + {lit(e)} = {lit(s2_)} by norm_num]; "
               f"exact le_of_le_of_eq (xlog_le_of (U := {lit(U2)}) (by norm_num) {pr2}) (by norm_num))")""")
open(f,"w").write(s)
EOF
python3 tools/gen_appendixBC.py >/dev/null && MAXLINES=80 tools/compile.sh ExponentialRamsey.NearDiag.AppendixB1
```

**Output**

```
exit: 0
```

</details>

All generated Appendix B checks compile. Compiling the Appendix C checks.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
time MAXLINES=80 tools/compile.sh ExponentialRamsey.NearDiag.AppendixC1
```

**Output**

```
ExponentialRamsey/NearDiag/AppendixC1.lean:330:167: error: linarith failed to find a contradiction
y : ℝ
h0 : 0 ≤ y
h1 : y ≤ 5 / 7
a✝ :
  -4041804083 / 20000000000 <
    9 / 10 * log (5 / 2) + 9 / 10 * log (9 / 10) - 19 / 10 * log (19 / 10) + 563 / 1000 * log (5 / 3)
exit: 1

real	0m9.643s
user	0m26.350s
sys	0m1.800s
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
sed -i 's|    p0 = (Fr(9, 10) \* A.hi(Fr(5, 2)) + Fr(9, 10) \* A.lo(Fr(9, 10)) - Fr(19, 10) \* A.lo(Fr(19, 10)) +|    p0 = (Fr(9, 10) * A.hi(Fr(5, 2)) + Fr(9, 10) * A.hi(Fr(9, 10)) - Fr(19, 10) * A.lo(Fr(19, 10)) +|' tools/gen_appendixBC.py && grep -n "p0 = (Fr(9, 10)" tools/gen_appendixBC.py && python3 tools/gen_appendixBC.py && MAXLINES=80 tools/compile.sh ExponentialRamsey.NearDiag.AppendixC1
```

**Output**

```
461:    p0 = (Fr(9, 10) * A.hi(Fr(5, 2)) + Fr(9, 10) * A.hi(Fr(9, 10)) - Fr(19, 10) * A.lo(Fr(19, 10)) +
Lemma 13.7: [('chkGB1', 1), ('chkGB3', 4), ('chkGB2', 1), ('chkFB00', 2, 0.3246753246753247), ('chkFB01', 2, 0.3246753246753247), ('chkFB10', 2, 0.47520661157024796), ('chkFB11', 2, 0.47520661157024796), ('chkFB20', 2, 0.6084656084656085), ('chkFB21', 3, 0.6084656084656085)] anchors: 42
Lemma 13.8: [('chkGC', 7), ('chkFC00', 2, 0.7081339712918661), ('chkFC01', 2, 0.7081339712918661), ('chkFC10', 2, 0.7902097902097902), ('chkFC11', 2, 0.7902097902097902), ('chkFC20', 2, 0.8650519031141869), ('chkFC21', 4, 0.8650519031141869)] anchors: 45
exit: 0
[This command modified 1 file you've previously read: tools/gen_appendixBC.py. Call Read before editing.]
```

</details>

Both numeric check files compile. Committing, then writing the final assembly of Lemmas 13.7 and 13.8.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Appendices B, C: reductions, shape lemmas, generated certified numeric checks

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; grep -n -A2 "^theorem chk" lean/ExponentialRamsey/NearDiag/AppendixB1.lean lean/ExponentialRamsey/NearDiag/AppendixC1.lean | grep -v "have hP\|have hK"
```

**Output**

```
lean/ExponentialRamsey/NearDiag/AppendixB1.lean:307:theorem chkGB1 {y : ℝ} (h0 : (0 : ℝ) ≤ y) (h1 : y ≤ (9 / 100 : ℝ)) :
lean/ExponentialRamsey/NearDiag/AppendixB1.lean-308-    (83 / 200 : ℝ) * Real.log (4 / 5 : ℝ) + ((-11 / 20 : ℝ) * Real.log (4 / 5 : ℝ) + Real.log (1 / 5 : ℝ)) * y + y * Real.log ((117 / 200 : ℝ) + (31 / 20 : ℝ) * y) - xlog y ≤ (-21 / 1000 : ℝ) := by
--
lean/ExponentialRamsey/NearDiag/AppendixB1.lean:313:theorem chkGB3 {y : ℝ} (h0 : (21 / 100 : ℝ) ≤ y) (h1 : y ≤ (3 / 4 : ℝ)) :
lean/ExponentialRamsey/NearDiag/AppendixB1.lean-314-    (83 / 200 : ℝ) * Real.log (3 / 5 : ℝ) + ((-11 / 20 : ℝ) * Real.log (3 / 5 : ℝ) + Real.log (2 / 5 : ℝ)) * y + y * Real.log ((117 / 200 : ℝ) + (31 / 20 : ℝ) * y) - xlog y ≤ (-21 / 1000 : ℝ) := by
--
lean/ExponentialRamsey/NearDiag/AppendixB1.lean:325:theorem chkGB2 {y : ℝ} (h0 : (9 / 100 : ℝ) ≤ y) (h1 : y ≤ (21 / 100 : ℝ)) :
lean/ExponentialRamsey/NearDiag/AppendixB1.lean-326-    xlog ((83 / 200 : ℝ) + (-11 / 20 : ℝ) * y) - xlog ((83 / 200 : ℝ) + (9 / 20 : ℝ) * y) + y * Real.log ((117 / 200 : ℝ) + (31 / 20 : ℝ) * y) ≤ (-21 / 1000 : ℝ) := by
lean/ExponentialRamsey/NearDiag/AppendixB1.lean-327-  exact shapeB (a₀ := (83 / 200 : ℝ)) (a₁ := (-11 / 20 : ℝ)) (y₁ := (9 / 100 : ℝ)) (y₂ := (21 / 100 : ℝ)) (A₁ := (-7357433714993 / 20000000000000 : ℝ)) (A₂ := (-3159532437673 / 8750000000000 : ℝ)) (s₀ := (152 / 315 : ℝ)) (w₀ := (325 / 357 : ℝ)) (by norm_num) (by norm_num) (by norm_num) (by rw [show (83 / 200 : ℝ) + (-11 / 20 : ℝ) * (9 / 100 : ℝ)  …
--
lean/ExponentialRamsey/NearDiag/AppendixB1.lean:329:theorem chkFB00 {y : ℝ} (h0 : (0 : ℝ) ≤ y) (h1 : y ≤ (3 / 4 : ℝ)) :
lean/ExponentialRamsey/NearDiag/AppendixB1.lean-330-    (Real.log (1 + (25 / 77 : ℝ)) + ((1 / 4 : ℝ) - (25 / 77 : ℝ)) / (1 + (25 / 77 : ℝ)) - Real.log (1 - (1 / 40 : ℝ) * (1 / 4 : ℝ))) * ((117 / 200 : ℝ) + (31 / 20 : ℝ) * y) + xlog ((83 / 200 : ℝ) + (-11 / 20 : ℝ) * y + (1 / 4 : ℝ)) - xlog ((83 / 200 : ℝ) + (-11 / 20 : ℝ) * y) + (-(1 + (1 / 4 : ℝ)) * Real.log (1 + (25 / 77 : ℝ)) - (1 + (1 / 4 : ℝ) …
--
lean/ExponentialRamsey/NearDiag/AppendixB1.lean:344:theorem chkFB01 {y : ℝ} (h0 : (0 : ℝ) ≤ y) (h1 : y ≤ (3 / 4 : ℝ)) :
lean/ExponentialRamsey/NearDiag/AppendixB1.lean-345-    (Real.log (1 + (25 / 77 : ℝ)) + ((2 / 5 : ℝ) - (25 / 77 : ℝ)) / (1 + (25 / 77 : ℝ)) - Real.log (1 - (1 / 40 : ℝ) * (2 / 5 : ℝ))) * ((117 / 200 : ℝ) + (31 / 20 : ℝ) * y) + xlog ((83 / 200 : ℝ) + (-11 / 20 : ℝ) * y + (2 / 5 : ℝ)) - xlog ((83 / 200 : ℝ) + (-11 / 20 : ℝ) * y) + (-(1 + (2 / 5 : ℝ)) * Real.log (1 + (25 / 77 : ℝ)) - (1 + (2 / 5 : ℝ) …
--
lean/ExponentialRamsey/NearDiag/AppendixB1.lean:359:theorem chkFB10 {y : ℝ} (h0 : (0 : ℝ) ≤ y) (h1 : y ≤ (3 / 4 : ℝ)) :
lean/ExponentialRamsey/NearDiag/AppendixB1.lean-360-    (Real.log (1 + (115 / 242 : ℝ)) + ((2 / 5 : ℝ) - (115 / 242 : ℝ)) / (1 + (115 / 242 : ℝ)) - Real.log (1 - (1 / 40 : ℝ) * (2 / 5 : ℝ))) * ((117 / 200 : ℝ) + (31 / 20 : ℝ) * y) + xlog ((83 / 200 : ℝ) + (-11 / 20 : ℝ) * y + (2 / 5 : ℝ)) - xlog ((83 / 200 : ℝ) + (-11 / 20 : ℝ) * y) + (-(1 + (2 / 5 : ℝ)) * Real.log (1 + (115 / 242 : ℝ)) - (1 + (2  …
--
lean/ExponentialRamsey/NearDiag/AppendixB1.lean:374:theorem chkFB11 {y : ℝ} (h0 : (0 : ℝ) ≤ y) (h1 : y ≤ (3 / 4 : ℝ)) :
lean/ExponentialRamsey/NearDiag/AppendixB1.lean-375-    (Real.log (1 + (115 / 242 : ℝ)) + ((11 / 20 : ℝ) - (115 / 242 : ℝ)) / (1 + (115 / 242 : ℝ)) - Real.log (1 - (1 / 40 : ℝ) * (11 / 20 : ℝ))) * ((117 / 200 : ℝ) + (31 / 20 : ℝ) * y) + xlog ((83 / 200 : ℝ) + (-11 / 20 : ℝ) * y + (11 / 20 : ℝ)) - xlog ((83 / 200 : ℝ) + (-11 / 20 : ℝ) * y) + (-(1 + (11 / 20 : ℝ)) * Real.log (1 + (115 / 242 : ℝ)) -  …
--
lean/ExponentialRamsey/NearDiag/AppendixB1.lean:389:theorem chkFB20 {y : ℝ} (h0 : (0 : ℝ) ≤ y) (h1 : y ≤ (3 / 4 : ℝ)) :
lean/ExponentialRamsey/NearDiag/AppendixB1.lean-390-    (Real.log (1 + (115 / 189 : ℝ)) + ((11 / 20 : ℝ) - (115 / 189 : ℝ)) / (1 + (115 / 189 : ℝ)) - Real.log (1 - (1 / 40 : ℝ) * (11 / 20 : ℝ))) * ((117 / 200 : ℝ) + (31 / 20 : ℝ) * y) + xlog ((83 / 200 : ℝ) + (-11 / 20 : ℝ) * y + (11 / 20 : ℝ)) - xlog ((83 / 200 : ℝ) + (-11 / 20 : ℝ) * y) + (-(1 + (11 / 20 : ℝ)) * Real.log (1 + (115 / 189 : ℝ)) -  …
--
lean/ExponentialRamsey/NearDiag/AppendixB1.lean:404:theorem chkFB21 {y : ℝ} (h0 : (0 : ℝ) ≤ y) (h1 : y ≤ (3 / 4 : ℝ)) :
lean/ExponentialRamsey/NearDiag/AppendixB1.lean-405-    (Real.log (1 + (115 / 189 : ℝ)) + ((2 / 3 : ℝ) - (115 / 189 : ℝ)) / (1 + (115 / 189 : ℝ)) - Real.log (1 - (1 / 40 : ℝ) * (2 / 3 : ℝ))) * ((117 / 200 : ℝ) + (31 / 20 : ℝ) * y) + xlog ((83 / 200 : ℝ) + (-11 / 20 : ℝ) * y + (2 / 3 : ℝ)) - xlog ((83 / 200 : ℝ) + (-11 / 20 : ℝ) * y) + (-(1 + (2 / 3 : ℝ)) * Real.log (1 + (115 / 189 : ℝ)) - (1 + (2  …
--
lean/ExponentialRamsey/NearDiag/AppendixC1.lean:328:theorem chkGC {y : ℝ} (h0 : (0 : ℝ) ≤ y) (h1 : y ≤ (5 / 7 : ℝ)) :
lean/ExponentialRamsey/NearDiag/AppendixC1.lean-329-    ((9 / 10 * Real.log (5 / 2) + xlog (9 / 10) - xlog (19 / 10)) + (563 / 1000 : ℝ) * Real.log (5 / 3)) + ((23 / 40 : ℝ) * Real.log (5 / 3) + Real.log (2 / 5)) * y + y * Real.log ((563 / 1000 : ℝ) + (63 / 40 : ℝ) * y) - xlog y ≤ (-13 / 1000 : ℝ) := by
--
lean/ExponentialRamsey/NearDiag/AppendixC1.lean:346:theorem chkFC00 {y : ℝ} (h0 : (0 : ℝ) ≤ y) (h1 : y ≤ (5 / 7 : ℝ)) :
lean/ExponentialRamsey/NearDiag/AppendixC1.lean-347-    (Real.log (1 + (148 / 209 : ℝ)) + ((2 / 3 : ℝ) - (148 / 209 : ℝ)) / (1 + (148 / 209 : ℝ)) - Real.log (1 - (0 : ℝ) * (2 / 3 : ℝ))) * ((563 / 1000 : ℝ) + (63 / 40 : ℝ) * y) + xlog ((437 / 1000 : ℝ) + (-23 / 40 : ℝ) * y + (2 / 3 : ℝ)) - xlog ((437 / 1000 : ℝ) + (-23 / 40 : ℝ) * y) + (-(1 + (2 / 3 : ℝ)) * Real.log (1 + (148 / 209 : ℝ)) - (1 + (2  …
--
lean/ExponentialRamsey/NearDiag/AppendixC1.lean:361:theorem chkFC01 {y : ℝ} (h0 : (0 : ℝ) ≤ y) (h1 : y ≤ (5 / 7 : ℝ)) :
lean/ExponentialRamsey/NearDiag/AppendixC1.lean-362-    (Real.log (1 + (148 / 209 : ℝ)) + ((3 / 4 : ℝ) - (148 / 209 : ℝ)) / (1 + (148 / 209 : ℝ)) - Real.log (1 - (0 : ℝ) * (3 / 4 : ℝ))) * ((563 / 1000 : ℝ) + (63 / 40 : ℝ) * y) + xlog ((437 / 1000 : ℝ) + (-23 / 40 : ℝ) * y + (3 / 4 : ℝ)) - xlog ((437 / 1000 : ℝ) + (-23 / 40 : ℝ) * y) + (-(1 + (3 / 4 : ℝ)) * Real.log (1 + (148 / 209 : ℝ)) - (1 + (3  …
--
lean/ExponentialRamsey/NearDiag/AppendixC1.lean:376:theorem chkFC10 {y : ℝ} (h0 : (0 : ℝ) ≤ y) (h1 : y ≤ (5 / 7 : ℝ)) :
lean/ExponentialRamsey/NearDiag/AppendixC1.lean-377-    (Real.log (1 + (113 / 143 : ℝ)) + ((3 / 4 : ℝ) - (113 / 143 : ℝ)) / (1 + (113 / 143 : ℝ)) - Real.log (1 - (0 : ℝ) * (3 / 4 : ℝ))) * ((563 / 1000 : ℝ) + (63 / 40 : ℝ) * y) + xlog ((437 / 1000 : ℝ) + (-23 / 40 : ℝ) * y + (3 / 4 : ℝ)) - xlog ((437 / 1000 : ℝ) + (-23 / 40 : ℝ) * y) + (-(1 + (3 / 4 : ℝ)) * Real.log (1 + (113 / 143 : ℝ)) - (1 + (3  …
--
… (8 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/AppendixBC1.lean"
s=open(f).read()
s=s.replace("""theorem gstar_mono {μ γ x x' y : ℝ} (hμ0 : 0 < μ) (hμ1 : μ < 1) (hx0 : 0 ≤ x) (hxx' : x ≤ x')
    (hy : 0 ≤ y) (hxy : 0 < x + y) : Gstar μ γ x y ≤ Gstar μ γ x' y := by""","""theorem gstar_mono {μ γ x x' y : ℝ} (hμ0 : 0 < μ) (hμ1 : μ < 1) (hx0 : 0 ≤ x) (hxx' : x ≤ x')
    (hy : 0 ≤ y) : Gstar μ γ x y ≤ Gstar μ γ x' y := by""")
open(f,"w").write(s)
EOF
cat > ExponentialRamsey/NearDiag/AppendixB2.lean <<'EOF'
/-
# Appendix B, part 2: the proof of Lemma 13.7

We use the line `x₀(y) = 117/200 + 11y/20` (the paper uses `x(y) = 4(y+1)/7`; with our
margin `1/1000` a slightly different line is more convenient). If `x ≤ x₀(y)` we bound `G*`
(Observation B.1(a)), otherwise `f*` (Observation B.1(b)).
-/
import ExponentialRamsey.NearDiag.AppendixB1

namespace ExponentialRamsey

open Real Set

/-- The `G*` bound on the line, for `0 ≤ y ≤ 3/4` and `1/5 ≤ γ ≤ 2/5`. -/
theorem lemma_13_7_G {γ y : ℝ} (hγ1 : 1 / 5 ≤ γ) (hγ2 : γ ≤ 2 / 5) (hy0 : 0 ≤ y) (hy1 : y ≤ 3 / 4) :
    (1 - (117 / 200 + 11 / 20 * y)) * Real.log (1 - γ) +
      y * Real.log (γ * ((117 / 200 + 11 / 20 * y) + y) / y) ≤ -21 / 1000 := by
  have hγ0 : 0 < γ := by linarith
  have hγl : γ < 1 := by linarith
  have ha : 0 ≤ 1 - (117 / 200 + 11 / 20 * y) := by linarith
  have eA : 1 - (117 / 200 + 11 / 20 * y) = (83 / 200 : ℝ) + (-11 / 20 : ℝ) * y := by ring
  have eW : (117 / 200 + 11 / 20 * y) + y = (117 / 200 : ℝ) + (31 / 20 : ℝ) * y := by ring
  rcases hy0.lt_or_eq with hy | hy
  swap
  · rw [← hy]
    have := Real.log_le_sub_one_of_pos (show 0 < 1 - γ by linarith)
    simp only [zero_mul, add_zero, mul_zero]
    nlinarith
  have hxy : 0 < (117 / 200 + 11 / 20 * y) + y := by linarith
  have hW : 0 < ((117 / 200 + 11 / 20 * y) + y) / y := by positivity
  have e1 : ∀ c : ℝ, c * ((117 / 200 + 11 / 20 * y) + y) / y =
… (118 more lines)
```

**Output**

```
exit: 0
exit: 0
exit: 0
ExponentialRamsey/NearDiag/AppendixB2.lean:42:8: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  1 - (117 / 200 + 11 / 20 * y)
in the target expression
  y * log (1 / 5 * (117 / 200 + 11 / 20 * y + y) / y) = y * log (1 / 5) + y * log (117 / 200 + 11 / 20 * y + y) - xlog y

case inl.inl
γ y : ℝ
--
ExponentialRamsey/NearDiag/AppendixB2.lean:64:8: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  1 - (117 / 200 + 11 / 20 * y)
in the target expression
  y * log (2 / 5 * (117 / 200 + 11 / 20 * y + y) / y) = y * log (2 / 5) + y * log (117 / 200 + 11 / 20 * y + y) - xlog y

case inl.inr.inr
γ y : ℝ
--
ExponentialRamsey/NearDiag/AppendixB2.lean:81:26: error: unexpected token '('; expected ']'
ExponentialRamsey/NearDiag/AppendixB2.lean:80:7: error: unsolved goals
θ y : ℝ
hθ1 : 1 / 4 ≤ θ
hθ2 : θ ≤ 2 / 3
hy0 : 0 ≤ y
hy1 : y ≤ 3 / 4
hP : 0 ≤ 117 / 200 + 31 / 20 * y
--
ExponentialRamsey/NearDiag/AppendixB2.lean:80:21: error: unsolved goals
θ y : ℝ
hθ1 : 1 / 4 ≤ θ
hθ2 : θ ≤ 2 / 3
hy0 : 0 ≤ y
hy1 : y ≤ 3 / 4
hP : 0 ≤ 117 / 200 + 31 / 20 * y
--
ExponentialRamsey/NearDiag/AppendixB2.lean:80:58: error: linarith failed to find a contradiction
θ y : ℝ
hθ1 : 1 / 4 ≤ θ
hθ2 : θ ≤ 2 / 3
… (20 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
f="ExponentialRamsey/NearDiag/AppendixB2.lean"
s=open(f).read()
s=s.replace("""    rw [eA, eW] at t hs
    rw [eA, eW]
    rw [show (1 : ℝ) - 1 / 5 = 4 / 5 by norm_num] at t""","""    rw [eA, eW] at t
    rw [eW] at hs
    rw [eA, eW]
    rw [show (1 : ℝ) - 1 / 5 = 4 / 5 by norm_num] at t""")
s=s.replace("""    rw [eA, eW] at t hs
    rw [eA, eW]
    rw [show (1 : ℝ) - 2 / 5 = 3 / 5 by norm_num] at t""","""    rw [eA, eW] at t
    rw [eW] at hs
    rw [eA, eW]
    rw [show (1 : ℝ) - 2 / 5 = 3 / 5 by norm_num] at t""")
i=s.index("  rcases le_total θ (2 / 5) with h1 | h1")
j=s.index("/-- [paper: Lemma 13.7] -/")
s=s[:i]+'''  set P : ℝ := (117 / 200 : ℝ) + (31 / 20 : ℝ) * y with hPdef
  rcases le_total θ (2 / 5) with h1 | h1
  · have c0 := chkFB00 hy0 hy1
    have c1 := chkFB01 hy0 hy1
    rw [← hPdef] at c0 c1
    have m0 := mul_comm P (Real.log (1 + 25 / 77) + (1 / 4 - 25 / 77) / (1 + 25 / 77) -
      Real.log (1 - 1 / 40 * (1 / 4)))
    have m1 := mul_comm P (Real.log (1 + 25 / 77) + (2 / 5 - 25 / 77) / (1 + 25 / 77) -
      Real.log (1 - 1 / 40 * (2 / 5)))
    exact f_cell (θ₁ := 1 / 4) (θ₂ := 2 / 5) (θ₀ := 25 / 77) (by norm_num) (by norm_num) hθ1 h1
      (by norm_num) (by norm_num) hP hu (by norm_num) (by linarith) (by linarith)
  rcases le_total θ (11 / 20) with h2 | h2
  · have c0 := chkFB10 hy0 hy1
    have c1 := chkFB11 hy0 hy1
    rw [← hPdef] at c0 c1
    have m0 := mul_comm P (Real.log (1 + 115 / 242) + (2 / 5 - 115 / 242) / (1 + 115 / 242) -
      Real.log (1 - 1 / 40 * (2 / 5)))
    have m1 := mul_comm P (Real.log (1 + 115 / 242) + (11 / 20 - 115 / 242) / (1 + 115 / 242) -
      Real.log (1 - 1 / 40 * (11 / 20)))
    exact f_cell (θ₁ := 2 / 5) (θ₂ := 11 / 20) (θ₀ := 115 / 242) (by norm_num) (by norm_num) h1 h2
      (by norm_num) (by norm_num) hP hu (by norm_num) (by linarith) (by linarith)
  · have c0 := chkFB20 hy0 hy1
    have c1 := chkFB21 hy0 hy1
… (13 more lines)
```

**Output**

```
exit: 0
```

</details>

**Lemma 13.7 is proved.** Now the same assembly for Lemma 13.8.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && cat > ExponentialRamsey/NearDiag/AppendixC2.lean <<'EOF'
/-
# Appendix C, part 2: the proof of Lemma 13.8

We use the line `x₀(y) = 563/1000 + 23y/40` (the paper uses `x(y) = 3y/5 + 0.552`). If
`x ≤ x₀(y)` we bound `G*` (Observation B.1(a)) and use that `m(θ)` is increasing, so that
`γ = 9/19` is the worst case; otherwise we bound `f*` (Observation B.1(b)).
-/
import ExponentialRamsey.NearDiag.AppendixC1

namespace ExponentialRamsey

open Real Set

/-- The `G*` bound on the line, at `θ = 9/10`. -/
theorem lemma_13_8_G {y : ℝ} (hy0 : 0 ≤ y) (hy1 : y ≤ 5 / 7) :
    mC (9 / 10) + (563 / 1000 + 23 / 40 * y) * Real.log (5 / 3) +
      y * Real.log (2 / 5 * ((563 / 1000 + 23 / 40 * y) + y) / y) ≤ -13 / 1000 := by
  have hxy : 0 < (563 / 1000 + 23 / 40 * y) + y := by linarith
  have hs := ylog_split (c := 2 / 5) (by norm_num) hxy hy0
  have hc := chkGC hy0 hy1
  have eW : (563 / 1000 + 23 / 40 * y) + y = (563 / 1000 : ℝ) + (63 / 40 : ℝ) * y := by ring
  rw [eW] at hs
  rw [eW, hs]
  unfold mC
  rw [show (1 : ℝ) + 9 / 10 = 19 / 10 by norm_num]
  linarith

/-- The `f*` bound on the line, for `0 ≤ y ≤ 5/7` and `2/3 ≤ θ ≤ 9/10`. -/
theorem lemma_13_8_F {θ y : ℝ} (hθ1 : 2 / 3 ≤ θ) (hθ2 : θ ≤ 9 / 10) (hy0 : 0 ≤ y) (hy1 : y ≤ 5 / 7) :
    ((563 / 1000 : ℝ) + (63 / 40 : ℝ) * y) * (Real.log (1 + θ) - Real.log (1 - 0 * θ)) +
      xlog ((437 / 1000 : ℝ) + (-23 / 40 : ℝ) * y + θ) - xlog ((437 / 1000 : ℝ) + (-23 / 40 : ℝ) * y) -
      xlog (1 + θ) ≤ -13 / 1000 := by
  have hP : (0 : ℝ) ≤ (563 / 1000 : ℝ) + (63 / 40 : ℝ) * y := by linarith
  have hu : (0 : ℝ) ≤ (437 / 1000 : ℝ) + (-23 / 40 : ℝ) * y := by linarith
  set P : ℝ := (563 / 1000 : ℝ) + (63 / 40 : ℝ) * y with hPdef
  rcases le_total θ (3 / 4) with h1 | h1
  · have c0 := chkFC00 hy0 hy1
    have c1 := chkFC01 hy0 hy1
    rw [← hPdef] at c0 c1
… (72 more lines)
```

**Output**

```
exit: 0
exit: 0
```

</details>

**Lemma 13.8 is proved too.** Wiring Theorem 1.2 into `MainResults.lean` and checking axioms.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && python3 - <<'EOF'
f="ExponentialRamsey/MainResults.lean"
s=open(f).read()
s=s.replace("import ExponentialRamsey.OffDiag.Sec10b","import ExponentialRamsey.OffDiag.Sec10b\nimport ExponentialRamsey.NearDiag.Sec14d\nimport ExponentialRamsey.NearDiag.AppendixB2\nimport ExponentialRamsey.NearDiag.AppendixC2")
s=s.replace("""      (ramsey k ℓ : ℝ) ≤ Real.exp (-δ * ℓ + η * k) * (k + ℓ).choose ℓ := by
  sorry""","""      (ramsey k ℓ : ℝ) ≤ Real.exp (-δ * ℓ + η * k) * (k + ℓ).choose ℓ :=
  off_diagonal_ramsey_of lemma_13_7 lemma_13_8""")
open(f,"w").write(s)
EOF
cat ExponentialRamsey/MainResults.lean; cd .. && MAXLINES=40 tools/compile.sh ExponentialRamsey.MainResults; cat > /tmp/claude-0/s/256485473242/scratchpad/axioms.lean <<'EOF'
import ExponentialRamsey.MainResults
#print axioms ExponentialRamsey.diagonal_ramsey
#print axioms ExponentialRamsey.off_diagonal_ramsey
EOF
cd lean && export PATH="$HOME/.elan/bin:$PATH" && lake env lean /tmp/claude-0/s/256485473242/scratchpad/axioms.lean
```

**Output**

```
/-
Statements of the main theorems of Campos–Griffiths–Morris–Sahasrabudhe,
"An exponential improvement for diagonal Ramsey" (arXiv:2303.09521).
-/
import ExponentialRamsey.Diag.AppendixA2
import ExponentialRamsey.OffDiag.Sec10b
import ExponentialRamsey.NearDiag.Sec14d
import ExponentialRamsey.NearDiag.AppendixB2
import ExponentialRamsey.NearDiag.AppendixC2

namespace ExponentialRamsey

open Filter

/-- [paper: Theorem 1.1] There is `ε > 0` with `R(k) ≤ (4 - ε)^k` for all large `k`. -/
theorem diagonal_ramsey :
    ∃ ε > (0 : ℝ), ∀ᶠ k : ℕ in atTop, (diagRamsey k : ℝ) ≤ (4 - ε) ^ k :=
  diagonal_ramsey_of theorem_10_1 lemma_12_3

/-- [paper: Theorem 1.2] There is `δ > 0` with `R(k, ℓ) ≤ e^{-δℓ + o(k)} C(k+ℓ, ℓ)` for `ℓ ≤ k`.
The `o(k)` term is expressed as: for every `η > 0`, the error is at most `η k` once `k` is large. -/
theorem off_diagonal_ramsey :
    ∃ δ > (0 : ℝ), ∀ η > (0 : ℝ), ∀ᶠ k : ℕ in atTop, ∀ ℓ ≤ k,
      (ramsey k ℓ : ℝ) ≤ Real.exp (-δ * ℓ + η * k) * (k + ℓ).choose ℓ :=
  off_diagonal_ramsey_of lemma_13_7 lemma_13_8

end ExponentialRamsey
exit: 0
'ExponentialRamsey.diagonal_ramsey' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExponentialRamsey.off_diagonal_ramsey' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; lake --version; lake build --help 2>&1 | grep -i -E "job|thread|-j" | head
```

**Output**

```
Lake version 5.0.0-src+97c12b4 (Lean version 4.37.0-rc2)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; lake help build 2>&1 | head -40
```

**Output**

```
Build targets

USAGE:
  lake build [<targets>...] [-o <mappings>] [--package <name>]

A target is specified with a string of the form:

  [@[<package>]/][<target>|[+]<module>][:<facet>]

You can also use the source path of a module as a target. For example,

  lake build Foo/Bar.lean:o

will build the Lean module (within the workspace) whose source file is
`Foo/Bar.lean` and compile the generated C file into a native object file.

The `@` and `+` markers can be used to disambiguate packages and modules
from file paths or other kinds of targets (e.g., executables or libraries).

LIBRARY FACETS:         build the library's ...
  elabArts              elaboration artifacts (*.olean, *.ilean files)
  irArts (default)      compilation artifacts (*.ir, *.ir.sig, *.c files)
  static                static artifact (*.a file)
  shared                shared artifact (*.so, *.dll, or *.dylib file)

MODULE FACETS:          build the module's ...
  deps                  dependencies (e.g., imports, shared libraries, etc.)
  elabArts              elaboration artifacts (*.olean, *.ilean files)
  irArts (default)      compilation artifacts (*.ir, *.ir.sig, *.c files)
  olean                 OLean (binary blob of Lean data for importers)
  ilean                 ILean (binary blob of metadata for the Lean LSP server)
  c                     compiled C file
  bc                    compiled LLVM bitcode file
  c.o                   compiled object file (of its C file)
  bc.o                  compiled object file (of its LLVM bitcode file)
  o                     compiled object file (of its configured backend)
  dynlib                shared library (e.g., for `--load-dynlib`)

TARGET EXAMPLES:        build the ...
  a                     default facet(s) of target `a`
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
f="ExponentialRamsey.lean"
s=open(f).read()
s=s.replace("import ExponentialRamsey.MainResults\n","""import ExponentialRamsey.NearDiag.Sec13a
import ExponentialRamsey.NearDiag.Sec13b
import ExponentialRamsey.NearDiag.Sec13c
import ExponentialRamsey.NearDiag.Sec13d
import ExponentialRamsey.NearDiag.Sec14a
import ExponentialRamsey.NearDiag.Sec14b
import ExponentialRamsey.NearDiag.Sec14c
import ExponentialRamsey.NearDiag.Sec14d
import ExponentialRamsey.NearDiag.AppendixBC0
import ExponentialRamsey.NearDiag.AppendixBC1
import ExponentialRamsey.NearDiag.LogBounds2
import ExponentialRamsey.NearDiag.AppendixB1
import ExponentialRamsey.NearDiag.AppendixB2
import ExponentialRamsey.NearDiag.AppendixC1
import ExponentialRamsey.NearDiag.AppendixC2
import ExponentialRamsey.MainResults
""")
open(f,"w").write(s)
EOF
grep -c import ExponentialRamsey.lean; ls ExponentialRamsey/*/ | head -80 | tr '\n' ' '
```

**Output**

```
41
ExponentialRamsey/Book/: Asymptotic.lean Context.lean Count.lean Defs.lean Density.lean Final.lean Height.lean NumericProof.lean NumericProof2.lean NumericProof3.lean Partition.lean Run.lean Sec4.lean Sec5.lean Sec6.lean Sec65.lean Sec7a.lean Sec7b.lean Sec7c.lean Sec7d.lean Sec8.lean  ExponentialRamsey/Diag/: AppendixA.lean AppendixA2.lean Sec11.lean Sec12.lean  ExponentialRamsey/NearDiag/: Appen …
```

</details>

Root imports updated. Now a clean rebuild of the whole project from scratch (to rule out stale artifacts), trying Lake's olean-only facet to avoid the earlier memory blow-up.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
rm -rf .lake/build/lib/lean/ExponentialRamsey .lake/build/lib/lean/ExponentialRamsey.* .lake/build/ir/ExponentialRamsey* 2>/dev/null; nproc; free -g | head -2
```

**Output**

```
4
               total        used        free      shared  buff/cache   available
Mem:              15           0          10           0           5          15
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; (timeout 3600 lake build ExponentialRamsey:elabArts > /tmp/claude-0/s/256485473242/scratchpad/full.log 2>&1; echo "EXIT $?" >> /tmp/claude-0/s/256485473242/scratchpad/full.log)
```

**Output**

```
Command running in background with ID: b2dpzceql. Output is being written to: /tmp/claude-0/-home-user-Final-Project/3aa0b9ee-a918-5bef-a37c-c0170f258077/tasks/b2dpzceql.output. You will be notified when it completes. To check interim output, use Read on that file path.
```

</details>

While the clean build runs, I'll update the README with the final structure, deviations, and how to verify.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project && cat README.md; python3 tools/progress.py 2>&1 | tail -15
```

**Output**

```
# Formalizing "An exponential improvement for diagonal Ramsey" in Lean 4

Class project: formalize (part of) Campos, Griffiths, Morris and Sahasrabudhe,
*An exponential improvement for diagonal Ramsey* (arXiv:2303.09521), in Lean 4 with Mathlib,
working with AI assistance.

## Layout

| Directory | Contents |
|---|---|
| `lean/` | Lean 4 + Mathlib project (`lakefile.toml`, `lean-toolchain`, library `ExponentialRamsey/`). |
| `sources/` | The paper, related references, and `paper_summary.md` (summary + dependency map). |
| `tools/` | Helper scripts: setup, build, Mathlib updates, progress report, text extraction. |

## Getting started

ˋˋˋbash
tools/setup_lean.sh        # install elan + toolchain, download the Mathlib cache, build
tools/build.sh             # rebuild
python3 tools/progress.py  # list `sorry`s and tagged paper results
ˋˋˋ

Tag each Lean declaration that formalizes a numbered result with `[paper: Lemma 5.1]` in its
docstring, so that `tools/progress.py` can track it.

Network hosts this needs: `releases.lean-lang.org`, `github.com`, `raw.githubusercontent.com`
and `cache.mathlib.org` (Mathlib build cache).

## Status

- Builds cleanly against the pinned Mathlib (3 `sorry`s, no errors).
- `lean/ExponentialRamsey/Basic.lean`: Ramsey numbers `R(k, ℓ)` for 2-colourings of `K_n`. The
  Erdős–Szekeres bound is stated but not proved yet (`sorry`).
- `lean/ExponentialRamsey/MainResults.lean`: Theorems 1.1 and 1.2 are stated but not proved yet (`sorry`).
[x] Lemma 14.2                             lemma_14_2  (lean/ExponentialRamsey/NearDiag/Sec14c.lean)
[x] Theorem 14.1                           theorem_14_1  (lean/ExponentialRamsey/NearDiag/Sec14d.lean)
[x] Theorem 1.2                            off_diagonal_ramsey_of  (lean/ExponentialRamsey/NearDiag/Sec14d.lean)
[x] Lemma 10.2                             lemma_10_2  (lean/ExponentialRamsey/OffDiag/Sec10a.lean)
[x] Theorem 10.1                           theorem_10_1  (lean/ExponentialRamsey/OffDiag/Sec10b.lean)
[x] Fact 9.4                               fact_9_4_mul  (lean/ExponentialRamsey/OffDiag/Sec9a.lean)
… (9 more lines)
```

</details>

<details><summary>⚙️ <b>Write</b> — Wrote README.md</summary>

```
# Formalizing "An exponential improvement for diagonal Ramsey" in Lean 4

Class project: a Lean 4 + Mathlib formalization of Campos, Griffiths, Morris and Sahasrabudhe,
*An exponential improvement for diagonal Ramsey* (arXiv:2303.09521v2), done with AI assistance.

**Status: both main results are fully proved, with no `sorry`.**

| Paper | Lean (`lean/ExponentialRamsey/MainResults.lean`) |
|---|---|
| Theorem 1.1: `R(k) ≤ (4 - ε)^k` | `diagonal_ramsey` |
| Theorem 1.2: `R(k, ℓ) ≤ e^{-δℓ + o(k)} C(k+ℓ, ℓ)` for `ℓ ≤ k` | `off_diagonal_ramsey` (with `δ = 1/400`) |

`#print axioms` for both theorems reports only `propext`, `Classical.choice`, `Quot.sound`.

## Layout

| Directory | Contents |
|---|---|
| `lean/` | Lean 4 + Mathlib project (`lakefile.toml`, `lean-toolchain`, library `ExponentialRamsey/`). |
| `sources/` | The paper, related references, and `paper_summary.md` (summary + dependency map). |
| `tools/` | Helper scripts: setup, build, progress report, and the generator for the numerical checks. |

The library follows the paper section by section:

| Folder / file | Paper |
|---|---|
| `Basic.lean` | Ramsey numbers, Erdős–Szekeres bound (1) |
| `Book/` | Sections 3–8: the Book Algorithm and its analysis (`Book/Final.lean`: `book_algorithm`) |
| `Prelim/` | Lemma 5.6 (Erdős's lower bound), Facts 9.4, 9.6, 12.1, certified bounds for `log 2, …, log 13` |
| `OffDiag/` | Sections 9–10: Lemmas 9.2, 9.3, 9.5, Theorem 9.1, Lemma 10.2, Theorem 10.1 |
| `Diag/` | Sections 11–12 and Appendix A: Theorem 1.1 from Theorem 10.1 and Lemma 12.3 |
| `NearDiag/` | Sections 13–14 and Appendices B–C: Theorems 13.1, 13.2, 13.9, 14.1, Lemmas 13.7, 13.8, 14.2, 14.3 |
| `MainResults.lean` | Theorems 1.1 and 1.2 |

Every declaration that formalizes a numbered result of the paper carries a `[paper: …]` tag in
its docstring; `python3 tools/progress.py` lists them (all 92 tagged results are sorry-free).

## Building

ˋˋˋbash
tools/setup_lean.sh        # install elan + toolchain, download the Mathlib cache, build
tools/build.sh             # rebuild
python3 tools/progress.py  # list tagged paper results and any `sorry`s
ˋˋˋ

In a small container `lake build` itself can run out of memory on the deepest modules;
`lake build ExponentialRamsey:elabArts` (only `.olean` files, which is all that is needed to
check the proofs) or `tools/compile.sh <Module>` (compiles one module with `lean` directly)
work around this.

`lean/ExponentialRamsey/NearDiag/AppendixB1.lean` and `AppendixC1.lean` are generated by
`python3 tools/gen_appendixBC.py` (see "Numerical lemmas" below).

## Deviations from the paper

The proof follows the paper closely; the differences are:

* **`ℓ ≥ µ₀ k` throughout the Book Algorithm.** All results about the algorithm assume
  `ℓ ≥ µ₀ k` for a fixed `µ₀ > 0`. This is the only regime in which they are used (small `ℓ`
  is trivial for Theorem 1.2), and it lets Lemma 5.6 use Erdős's bound `R(m, m) > 2^{m/2}`
… (32 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
tail -c 600 /tmp/claude-0/s/256485473242/scratchpad/full.log; echo; ps aux --sort=-%mem | head -4 | awk '{print $6/1e6 " GB", $11, $12, $13}'
```

**Output**

```
m; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Basic.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file

0 GB COMMAND  
4.21514 GB /root/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean /home/user/Final_Project/lean/ExponentialRamsey/Book/NumericProof3.lean -o
0.816428 GB /root/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lake build ExponentialRamsey:elabArts
0.177264 GB /opt/claude-code/bin/claude --preload /home/claude/.claude/remote/spare.sock
```

</details>

<details><summary>⚙️ <b>ToolSearch</b> — ToolSearch: select:TaskUpdate</summary>


</details>

<details><summary>⚙️ <b>TaskUpdate</b> — TaskUpdate: </summary>


**Output**

```
Updated task #4 status
```

</details>

<details><summary>⚙️ <b>TaskUpdate</b> — TaskUpdate: </summary>


**Output**

```
Updated task #5 activeForm, status
```

</details>

Waiting for the clean build to finish.

<details><summary>⚙️ <b>ToolSearch</b> — ToolSearch: select:Monitor</summary>


</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
until grep -q "^EXIT" /tmp/claude-0/s/256485473242/scratchpad/full.log; do sleep 5; done; tail -1 /tmp/claude-0/s/256485473242/scratchpad/full.log; grep -E "^error|declaration uses|Killed" /tmp/claude-0/s/256485473242/scratchpad/full.log | head
```

**Output**

```
Command running in background with ID: bwkw3fjbi. Output is being written to: /tmp/claude-0/-home-user-Final-Project/3aa0b9ee-a918-5bef-a37c-c0170f258077/tasks/bwkw3fjbi.output. You will be notified when it completes. To check interim output, use Read on that file path.
```

</details>

The clean build is running in the background; I'll be notified when it finishes.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git add -A && git commit -q -m "Theorems 1.1 and 1.2 fully proved: Lemmas 13.7, 13.8 (Appendices B, C); README

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf; echo ok
```

**Output**

```
ok
```

</details>

Committed and pushed. The clean full build is still running in the background.

## 🧑 You  <sub>2026-12-11 03:26 UTC</sub>

You're all finished?

## 🤖 Claude  <sub>2026-12-11 03:26 UTC</sub>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
tail -2 /tmp/claude-0/s/256485473242/scratchpad/full.log; grep -cE "^error" /tmp/claude-0/s/256485473242/scratchpad/full.log; grep -oE "\[[0-9]+/[0-9]+\] [A-Za-z]+ ExponentialRamsey[.A-Za-z0-9]*" /tmp/claude-0/s/256485473242/scratchpad/full.log | tail -2
```

**Output**

```
warning: ExponentialRamsey/Prelim/Binomial.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
warning: ExponentialRamsey/Prelim/Binomial.lean: imports `Mathlib` from package `mathlib`, which is designed for use with the module system; consider adding `module` to the start of this file
0
[18465/18510] Built ExponentialRamsey.OffDiag.Sec9b
[18466/18510] Ran ExponentialRamsey.OffDiag.Sec9b
```

</details>

Almost — the proofs are done, but the from-scratch rebuild that double-checks them is about 45 modules from the end. Waiting for it to finish.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
until grep -q "^EXIT" /tmp/claude-0/s/256485473242/scratchpad/full.log; do sleep 10; done; tail -1 /tmp/claude-0/s/256485473242/scratchpad/full.log; grep -E "^error|declaration uses|Killed" /tmp/claude-0/s/256485473242/scratchpad/full.log | head
```

**Output**

```
EXIT 137
```

</details>

Lake was killed for lack of memory again (no errors before that). I'll compile the rest one module at a time, in dependency order.

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/lean && grep -oE "Built ExponentialRamsey[.A-Za-z0-9]*" /tmp/claude-0/s/256485473242/scratchpad/full.log | sed 's/Built //' | sort -u > /tmp/claude-0/s/256485473242/scratchpad/built.txt; wc -l < /tmp/claude-0/s/256485473242/scratchpad/built.txt; for m in OffDiag.Sec9c OffDiag.Sec9d OffDiag.Sec10a OffDiag.Statements OffDiag.Sec10b Diag.Sec11 Diag.Sec12 Diag.AppendixA Dia …
```

**Output**

```
37
== NearDiag.Sec13a
exit: 0
== NearDiag.Sec13b
exit: 0
== NearDiag.Sec13c
exit: 0
== NearDiag.Sec13d
exit: 0
== NearDiag.Sec14a
exit: 0
== NearDiag.Sec14b
exit: 0
== NearDiag.Sec14c
exit: 0
== NearDiag.Sec14d
exit: 0
== NearDiag.AppendixBC0
exit: 0
== NearDiag.AppendixBC1
exit: 0
== NearDiag.LogBounds2
exit: 0
== NearDiag.AppendixB1
exit: 0
== NearDiag.AppendixB2
exit: 0
== NearDiag.AppendixC1
exit: 0
== NearDiag.AppendixC2
exit: 0
== MainResults
exit: 0
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
export PATH="$HOME/.elan/bin:$PATH"; lake env lean ExponentialRamsey.lean 2>&1 | grep -v "module system" | head -3; lake env lean /tmp/claude-0/s/256485473242/scratchpad/axioms.lean; grep -rn "sorry" ExponentialRamsey --include=*.lean | grep -v "^.*--" | head; git -C .. status --short | head
```

**Output**

```
'ExponentialRamsey.diagonal_ramsey' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExponentialRamsey.off_diagonal_ramsey' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

<details><summary>⚙️ <b>TaskUpdate</b> — TaskUpdate: </summary>


**Output**

```
Updated task #5 status
```

</details>

<details><summary>⚙️ <b>TaskUpdate</b> — TaskUpdate: </summary>


**Output**

```
Updated task #1 status
```

</details>

<details><summary>⚙️ <b>WrapUp</b> — WrapUp: </summary>


**Output**

```
Recorded. Write your closing message now, as the last thing you say this turn.
```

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

## 🧑 You  <sub>2026-12-11 21:24 UTC</sub>

Here are some questions:

1. How closely did you follow the paper? Mention where you diverged
2. How closely did you follow the lean 3 formalization? What would you have done differently if you hadn't followed it?

## 🤖 Claude  <sub>2026-12-11 21:24 UTC</sub>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git status --short | head; git log --oneline -3; ls sources/external 2>/dev/null; ls sources/external/*/src 2>/dev/null | head -40
```

**Output**

```
1237f75 Theorems 1.1 and 1.2 fully proved: Lemmas 13.7, 13.8 (Appendices B, C); README
914d318 Appendices B, C: reductions, shape lemmas, generated certified numeric checks
e240c78 Section 14: Lemma 14.2, Theorem 14.1, Theorem 1.2 (conditional on Lemmas 13.7, 13.8)
exponential-ramsey
basic.lean
log2_estimates.lean
log_small.lean
main_results.lean
necessary_log_estimates.lean
prereq
section10.lean
section11.lean
section12.lean
section4.lean
section5.lean
section6.lean
section7.lean
section8.lean
section9.lean
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cd /home/user/Final_Project/sources/external/exponential-ramsey/src && wc -l *.lean prereq/*.lean | tail -1; grep -n "^structure\|^def \|^noncomputable def " section4.lean section5.lean | head -30; grep -n "μ₀\|mu0\|l ≤ k\|μ₀ \* k" section5.lean section6.lean | head -8; grep -n "lemma\|theorem" section12.lean | head -20; head -40 log2_estimates.lean | tail -20
```

**Output**

```
16408 total
section4.lean:78:def desc_factorial {α : Type*} [has_one α] [has_mul α] [has_sub α] [has_nat_cast α] (x : α) : ℕ → α
section4.lean:173:noncomputable def my_desc_factorial (x : ℝ) (k : ℕ) : ℝ :=
section4.lean:214:noncomputable def my_generalized_binomial (x : ℝ) (k : ℕ) : ℝ :=
section4.lean:595:def common_blues (χ : top_edge_labelling V (fin 2)) (S : finset V) :
section5.lean:36:  ∀ᶠ l : α in at_top, ∀ k : α, l ≤ k → p k :=
section5.lean:245:lemma log_n_large (c : ℝ) : ∀ᶠ l : ℕ in at_top, ∀ k : ℕ, l ≤ k →
section5.lean:260:lemma five_six_aux_left_term : ∀ᶠ l : ℕ in at_top, ∀ k : ℕ, l ≤ k →
section5.lean:324:lemma five_six_aux_right_term : ∀ᶠ l : ℕ in at_top, ∀ k : ℕ, l ≤ k →
section5.lean:372:lemma five_six_aux_part_one : ∃ c : ℝ, 0 < c ∧ ∀ᶠ l : ℕ in at_top, ∀ k : ℕ, l ≤ k →
section5.lean:397:lemma five_six : ∀ᶠ l : ℕ in at_top, ∀ k : ℕ, l ≤ k →
section5.lean:535:  ∀ k, l ≤ k →
section5.lean:738:  ∀ k, l ≤ k →
18:lemma g_monotone {x₀ x₁ y : ℝ} (hy₀ : 0 ≤ y) (hy₁ : y ≤ 1)
32:lemma f_antitone_aux {y : ℝ}
54:lemma f_antitone {x₀ x₁ y : ℝ} (hx₀ : 0 ≤ x₀) (hx : x₀ ≤ x₁) (hx₁ : x₁ ≤ 1) :
64:lemma x_le_iff_y_le {x y : ℝ} (h : x = 3 / 5 * y + 0.5454) :
73:lemma le_x_iff_le_y {x y : ℝ} (h : x = 3 / 5 * y + 0.5454) :
82:lemma claim_a34 {x y : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) (hy : y ∈ Icc (0 : ℝ) 0.75)
92:lemma main_calculation {x y : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) (hy : y ∈ Icc (0 : ℝ) 0.75) :
109:lemma main_calculation_useful {x y z : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) (hy : y ∈ Icc (0 : ℝ) 0.75) :
116:lemma two_pow_calculation : (2 - 1 / 1429 : ℝ) ≤ logb 2 3.999 :=
134:theorem exponential_ramsey : ∀ᶠ k : ℕ in at_top, (ramsey_number ![k, k] : ℝ) ≤ 3.999 ^ k :=
147:theorem exponential_ramsey' : ∃ K : ℕ, ∀ k ≥ K, (ramsey_number ![k, k] : ℝ) ≤ 3.999 ^ k :=
150:lemma theorem_one_explicit :
155:theorem theorem_one :
157:⟨(2 : ℝ) ^ (-10 : ℤ), by norm_num1, theorem_one_explicit⟩
159:theorem theorem_one' :
161:⟨(2 : ℝ) ^ (-10 : ℤ), by norm_num1, eventually_at_top.1 theorem_one_explicit⟩
163:theorem theorem_one'' : ∃ c < 4, ∀ᶠ k : ℕ in at_top, (ramsey_number ![k, k] : ℝ) ≤ c ^ k :=
166:-- With the main theorem done, we take a short detour to get a version which holds for all k
168:lemma error_increasing : antitone_on (λ x : ℝ, sqrt x ^ x⁻¹) {x | exp 1 ≤ x} :=
182:theorem tiny_bound : ∀ k ≤ 4, (ramsey_number ![k, k] : ℝ) ≤ (4 - 1) ^ k
by rw [logb, log_zpow, mul_div_assoc, logb]

lemma log_le_log_of_le {x y : ℝ} (hx : 0 < x) (hy : x ≤ y) : log x ≤ log y :=
(log_le_log hx (hx.trans_le hy)).2 hy

lemma logb_le_logb_of_le {b x y : ℝ} (hb : 1 ≤ b) (hx : 0 < x) (hy : x ≤ y) : logb b x ≤ logb b y :=
div_le_div_of_le (log_nonneg hb) (log_le_log_of_le hx hy)
… (13 more lines)
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -n "^lemma\|^theorem" section9.lean section10.lean section11.lean | awk -F: '{print $1": "$3}' | head -60; grep -n "μ₀\|γ₀" section9.lean | head -5
```

**Output**

```
section9.lean: lemma little_o_stirling 
section9.lean: lemma weak_little_o_stirling 
section9.lean: lemma nine_four_log_aux 
section9.lean: lemma nine_four_aux_aux {f 
section9.lean: lemma nine_four_aux 
section9.lean: lemma nine_four 
section9.lean: lemma end_ramsey_number (μ₀ μ₁ p₀ 
section9.lean: lemma end_ramsey_number_pow_is_o 
section9.lean: lemma desc_factorial_eq_prod {n k 
section9.lean: lemma cast_desc_factorial_eq_prod {n k 
section9.lean: lemma pow_div_le_choose {n k 
section9.lean: lemma exp_le_one_sub_inv {x 
section9.lean: lemma le_of_gamma_le_half {l k 
section9.lean: lemma nine_three_lower_n (γ₀ 
section9.lean: lemma ge_floor {n 
section9.lean: lemma nine_three_part_one 
section9.lean: lemma nine_three_part_two 
section9.lean: lemma mul_log_ineq {x 
section9.lean: lemma mul_log_ineq_special {c x 
section9.lean: lemma nine_three_part_three (γ₀ 
section9.lean: lemma it_keeps_showing_up {γ 
section9.lean: lemma rearranging_more {c γ 
section9.lean: lemma numerics_one_middle_aux {γ 
section9.lean: lemma numerics_one_left {γ δ 
section9.lean: lemma concave_on.mul {f g 
section9.lean: lemma convex_on.const_mul {c 
section9.lean: lemma concave_on.const_mul {c 
section9.lean: lemma strict_convex_on.const_mul_neg {c 
section9.lean: lemma strict_convex_on.const_mul {c 
section9.lean: lemma convex_on_inv 
section9.lean: lemma convex_on_one_div 
section9.lean: lemma quadratic_is_concave {a b c 
section9.lean: lemma rearranging {c γ 
section9.lean: lemma numerics_one {γ δ 
section9.lean: lemma nine_three (γ₀ 
section9.lean: lemma yael_two {n k a 
section9.lean: lemma asc_mul_asc {a b c 
section9.lean: lemma asc_div_asc_const_right' {a b c 
section9.lean: lemma asc_div_asc_const_right {a b c 
section9.lean: lemma asc_div_asc_const_right_sub' {b c d 
… (25 more lines)
```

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

## 🧑 You  <sub>2026-12-11 21:40 UTC</sub>

What are the final number of lemmas, theorems, appendices, etc., that you formalized

## 🤖 Claude  <sub>2026-12-11 21:40 UTC</sub>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 tools/progress.py 2>&1 | grep "^\[" | sed -E 's/^\[.\] ([A-Za-z]+) ([^ ]+).*/\1 \2/' | sort -u > /tmp/claude-0/s/256485473242/scratchpad/tags.txt; awk '{print $1}' /tmp/claude-0/s/256485473242/scratchpad/tags.txt | sort | uniq -c; cat /tmp/claude-0/s/256485473242/scratchpad/tags.txt | tr '\n' ';'; echo; python3 tools/progress.py 2>&1 | tail -1; grep -rhcE "^(theorem|lemma) " lean/Exponenti …
```

**Output**

```
6 Claim
      1 Corollary
      7 Fact
     33 Lemma
      2 Lemmas
      7 Observation
      8 Theorem
      4 [x]
Claim 8.2;Claim 8.3;Claim 8.4;Claim A.2;Claim A.3;Claim A.4;Corollary 12.2;Fact 12.1;Fact 13.6;Fact 14.4;Fact 14.5;Fact 4.2;Fact 9.4;Fact 9.6;Lemma 10.2;Lemma 12.3;Lemma 13.7;Lemma 13.8;Lemma 14.2;Lemma 14.3;Lemma 4.1;Lemma 4.3;Lemma 5.1;Lemma 5.2;Lemma 5.3;Lemma 5.4;Lemma 5.6;Lemma 6.1;Lemma 6.2;Lemma 6.3;Lemma 6.4;Lemma 6.5;Lemma 7.1;Lemma 7.10;Lemma 7.11;Lemma 7.12;Lemma 7.3;Lemma 7.4;Lemma 7.5 …
92/92 tagged results sorry-free
615
85
53
13517
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -oE "^(Lemma|Theorem|Fact|Observation|Claim|Corollary|Definition) [0-9A-D]+\.[0-9]+" /tmp/claude-0/s/256485473242/scratchpad/paper.txt | sort -u > /tmp/claude-0/s/256485473242/scratchpad/paper_items.txt; wc -l < /tmp/claude-0/s/256485473242/scratchpad/paper_items.txt; awk '{print $1}' /tmp/claude-0/s/256485473242/scratchpad/paper_items.txt | sort | uniq -c; grep -rhoE "paper: [A-Za-z]+s? [0-9 …
import re
p=open('/tmp/claude-0/s/256485473242/scratchpad/paper_items.txt').read().split('\n')
l=open('/tmp/claude-0/s/256485473242/scratchpad/lean_items.txt').read()
nums=set(re.findall(r'[0-9A-D]+\.[0-9]+',l))
miss=[x for x in p if x and x.split()[1] not in nums]
print("missing:",miss)
EOF
```

**Output**

```
70
      9 Claim
      1 Corollary
      9 Fact
     34 Lemma
      8 Observation
      9 Theorem
missing: ['Claim B.2', 'Claim B.3', 'Claim C.1', 'Claim C.2', 'Fact D.1', 'Fact D.2', 'Lemma 7.2', 'Lemma 8.6']
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -n "Lemma 7.2\|7\.2\b" /tmp/claude-0/s/256485473242/scratchpad/paper.txt | head -5; grep -rn "7\.2\|8\.6" lean/ExponentialRamsey --include=*.lean | head
```

**Output**

```
925:Lemma 7.2.
937:7.2. Big blue steps. We next use our bound on the number of big blue steps, Lemma 4.3,
1220:7.5. Bounding the size of X. Combining Lemmas 7.2, 7.3, 7.4 and 7.6, we obtain the
1223:Proof of Lemma 7.1. By Lemmas 7.2 and 7.3, we have
lean/ExponentialRamsey/Diag/Sec11.lean:36:(this replaces the case analysis via Lemma 8.6 in the paper). -/
lean/ExponentialRamsey/Book/Sec7d.lean:5:losses of Lemmas 7.2 (red steps), 7.3 (big blue steps), 7.4 (density-boost steps) and
lean/ExponentialRamsey/Book/Sec7c.lean:7:  (`errX`), obtained from Lemmas 7.2, 7.3, 7.4 and 7.6.
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -E "^(Observation|Theorem|Claim)" /tmp/claude-0/s/256485473242/scratchpad/paper_items.txt | tr '\n' ';'; echo; for x in "Observation 7.7" "Observation 13.5" "Theorem 11.1" "Lemma 11.3" "Lemma 13.4"; do printf "%s: " "$x"; grep -rl "$x" lean/ExponentialRamsey | head -1; echo; done
```

**Output**

```
Claim 8.2;Claim 8.3;Claim A.2;Claim A.3;Claim A.4;Claim B.2;Claim B.3;Claim C.1;Claim C.2;Observation 13.5;Observation 4.4;Observation 5.5;Observation 5.7;Observation 5.8;Observation 7.7;Observation A.1;Observation B.1;Theorem 1.1;Theorem 1.2;Theorem 10.1;Theorem 11.1;Theorem 13.1;Theorem 13.2;Theorem 13.9;Theorem 14.1;Theorem 9.1;
Observation 7.7: lean/ExponentialRamsey/Book/Sec6.lean

Observation 13.5: lean/ExponentialRamsey/NearDiag/Sec13b.lean

Theorem 11.1: lean/ExponentialRamsey/Diag/Sec11.lean

Lemma 11.3: lean/ExponentialRamsey/Diag/Sec11.lean

Lemma 13.4: lean/ExponentialRamsey/NearDiag/Sec13a.lean
```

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

## 🧑 You  <sub>2026-12-11 22:37 UTC</sub>

Output a neat markdown file of our entire chat

## 🤖 Claude  <sub>2026-12-11 22:38 UTC</sub>

API Error: Opus 5.5's safeguards flagged this message (https://www.anthropic.com/legal/aup).

It looked like a request for Claude's internal reasoning. Asking for its thinking, a context dump or a session transcript can trigger this.

Start a new session, or later messages can be flagged too. Then:
- To hand off work, ask for a summary of what was done and what's left.
- If a new session is flagged too, check CLAUDE.md and skills for an instruction like this.

Learn more: https://code.claude.com/docs/en/errors#safeguards-flagged-a-request-for-claudes-reasoning

Details: `[reasoning_extraction]`

Request ID: req_011ChvjsV321dxGtE9VPPbhq

Message ID: msg_011ChvjsVEg7RKusfSF1pR6c

## 🧑 You  <sub>2026-12-11 22:38 UTC</sub>

I need to export this entire chat so I can share it with my professor. Please output a markdown file

## 🤖 Claude  <sub>2026-12-11 22:38 UTC</sub>

API Error: Opus 5.5's safeguards flagged this message (https://www.anthropic.com/legal/aup).

It looked like a request for Claude's internal reasoning. Asking for its thinking, a context dump or a session transcript can trigger this.

Start a new session, or later messages can be flagged too. Then:
- To hand off work, ask for a summary of what was done and what's left.
- If a new session is flagged too, check CLAUDE.md and skills for an instruction like this.

Learn more: https://code.claude.com/docs/en/errors#safeguards-flagged-a-request-for-claudes-reasoning

Details: `[reasoning_extraction]`

Request ID: req_011ChvjvXMzmmP1gKn2vSBNv

Message ID: msg_011ChvjvXZ9txCdBnj1s35TF

## 🧑 You  <sub>2026-12-11 22:40 UTC</sub>

how can I ask for a markdown transcript of a chat without it getting flagged?

## 🤖 Claude  <sub>2026-12-11 22:40 UTC</sub>

There's nothing special to avoid. A plain request like "Write this conversation to a markdown file" is fine. What can trip a filter is phrasing that sounds like you're trying to pull out hidden instructions, such as "dump your system prompt" or "show your hidden reasoning". A transcript of what you and I said to each other is ordinary.

Some things to know before asking:

- **Earlier parts were summarized.** This chat ran long enough that the early history was compressed. What I see now is a summary plus the recent messages, not the verbatim start.
- **The full log is still on disk.** It's stored as JSONL at `/root/.claude/projects/-home-user-Final-Project/3aa0b9ee-a918-5bef-a37c-c0170f258077.jsonl`, so I can convert that file into markdown rather than retyping from memory.
- **Choose what to include.** The cleanest version has your messages and my replies. Tool calls and their outputs (build logs, file dumps) are very long, so they're best left out or shortened to one line each.
- **Where it goes.** I'd write it somewhere you can open it, like `transcript.md` in the project folder. Note that the container is temporary: to keep it, I'd also need to commit it, or you can download it.

If you want, just say something like "export the transcript to `docs/transcript.md`, messages only, tool calls summarized" and I'll do it.

## 🧑 You  <sub>2026-12-11 22:40 UTC</sub>

Write this conversation to a markdown file

## 🤖 Claude  <sub>2026-12-11 22:40 UTC</sub>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
ls -la /root/.claude/projects/-home-user-Final-Project/ | head; f=/root/.claude/projects/-home-user-Final-Project/3aa0b9ee-a918-5bef-a37c-c0170f258077.jsonl; wc -l $f; python3 -I - "$f" <<'EOF'
import json,sys,collections
c=collections.Counter()
for line in open(sys.argv[1]):
    try: d=json.loads(line)
    except: continue
    t=d.get('type'); m=d.get('message',{})
    kinds=[]
    if isinstance(m.get('content'),list): kinds=[x.get('type') for x in m['content'] if isinstance(x,dict)]
    elif isinstance(m.get('content'),str): kinds=['str']
    c[(t,m.get('role'),tuple(sorted(set(kinds))))]+=1
for k,v in c.most_common(20): print(v,k)
EOF
```

**Output**

```
total 9712
drwx------ 3 root root    4096 Dec  9 20:08 .
drwx------ 3 root root    4096 Dec  9 20:05 ..
drwx------ 3 root root    4096 Dec 11 22:40 3aa0b9ee-a918-5bef-a37c-c0170f258077
-rw------- 1 root root 9926280 Dec 11 22:40 3aa0b9ee-a918-5bef-a37c-c0170f258077.jsonl
3226 /root/.claude/projects/-home-user-Final-Project/3aa0b9ee-a918-5bef-a37c-c0170f258077.jsonl
474 ('attachment', None, ())
465 ('assistant', 'assistant', ('tool_use',))
464 ('user', 'user', ('tool_result',))
460 ('data-flow-records', None, ())
351 ('assistant', 'assistant', ('thinking',))
207 ('api-request-route', None, ())
193 ('last-prompt', None, ())
183 ('atis-latch', None, ())
165 ('mode', None, ())
118 ('assistant', 'assistant', ('text',))
60 ('queue-operation', None, ())
24 ('user', 'user', ('str',))
21 ('tools-used', None, ())
20 ('system', None, ())
12 ('cost-state', None, ())
5 ('derived-from', None, ())
4 ('user', 'user', ('text',))
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
mkdir -p /home/user/Final_Project/docs && cat > /tmp/claude-0/s/256485473242/scratchpad/to_md.py <<'EOF'
import json, re, sys
src, out = sys.argv[1], sys.argv[2]
def clean(s):
    s = re.sub(r"<system-reminder>.*?</system-reminder>", "", s, flags=re.S)
    s = re.sub(r"<(command-[a-z-]+|local-command-[a-z]+)>.*?</\1>", "", s, flags=re.S)
    return s.strip()
def tool_line(x):
    n = x.get("name", "?"); i = x.get("input", {}) or {}
    d = i.get("description") or i.get("file_path") or i.get("pattern") or i.get("query") or i.get("skill") or ""
    if n in ("Write", "Edit", "Read") and "file_path" in i:
        d = i["file_path"].replace("/home/user/Final_Project/", "")
    d = str(d).replace("\n", " ")[:140]
    return f"- `{n}`" + (f" — {d}" if d else "")
lines = ["# Conversation transcript", "",
         "Formalizing *An exponential improvement for diagonal Ramsey* (Campos–Griffiths–Morris–Sahasrabudhe) in Lean 4.", "",
         "Exported from the Claude Code session log. Included: user messages and assistant replies. "
         "Tool calls are listed one line each (name and description); their outputs and the assistant's "
         "internal reasoning are omitted. Where the conversation was compacted, the summary that replaced "
         "the earlier history is included as a collapsed block.", ""]
pending_tools = []
def flush():
    global pending_tools
    if pending_tools:
        lines.append("<details><summary>Tool calls (%d)</summary>\n" % len(pending_tools))
        lines.extend(pending_tools); lines.append("\n</details>\n")
        pending_tools = []
for raw in open(src):
    try: d = json.loads(raw)
    except Exception: continue
    t = d.get("type"); m = d.get("message") or {}
    if t not in ("user", "assistant"): continue
    c = m.get("content")
    ts = (d.get("timestamp") or "")[:16].replace("T", " ")
    if t == "user":
        texts = []
        if isinstance(c, str): texts = [c]
        elif isinstance(c, list): texts = [x.get("text", "") for x in c if isinstance(x, dict) and x.get("type") == "text"]
        txt = clean("\n".join(texts))
        if not txt or d.get("isMeta"): continue
… (18 more lines)
```

**Output**

```
2105 79154 docs/transcript.md
18
118
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
grep -A2 "^## User" docs/transcript.md | grep -v "^## User\|^--\|^$" | cut -c1-110
```

**Output**

```
@"/root/.claude/uploads/3aa0b9ee-a918-5bef-a37c-c0170f258077/35eff3f0-2303.09521v2.pdf" My goal for a class pr
Walk me through what you've done so far.
Are you still running tasks in the background? Can I shut off my computer?
<task-notification>
Alright. Where can I find the lean file? I'd like to edit it/see changes
Give instructions to open the folder & push changes in vs code. I already have github installed on there
Lets pick up where we left off. Summarize whats been done so far
I'd like you to organize your work in the following way: first, present all relevant definitions and state the
No need to stop after phase 1, just follow my suggestions. I'd like you to prove Theorem 1.1 and Theorem 1.2 a
will you keep going when your limit resets?
Continue until you are done
You're all finished?
Here are some questions:
What are the final number of lemmas, theorems, appendices, etc., that you formalized
Output a neat markdown file of our entire chat
I need to export this entire chat so I can share it with my professor. Please output a markdown file
how can I ask for a markdown transcript of a chat without it getting flagged?
Write this conversation to a markdown file
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 -I - /root/.claude/projects/-home-user-Final-Project/3aa0b9ee-a918-5bef-a37c-c0170f258077.jsonl <<'EOF'
import json,sys,collections
c=collections.Counter()
for raw in open(sys.argv[1]):
    d=json.loads(raw)
    if d.get('type')=='attachment':
        a=d.get('attachment',{}); c[a.get('type')]+=1
        if a.get('type') in ('queued_command',) : print(d.get('timestamp','')[:16], str(a.get('prompt'))[:100])
print(c)
EOF
```

**Output**

```
2026-12-09T21:12 <task-notification>
<task-id>bqk1p9q8u</task-id>
<tool-use-id>toolu_019PDjXFUEFHnkPwaSchLLMC</tool-u
2026-12-09T21:40 Alright, is everything set up now?
2026-12-09T21:41 can I give you permission to update environments at will?
2026-12-11T02:01 I hit my usage limit while you were working, but it has reset now. Please continue from where you le
2026-12-11T02:09 <task-notification>
<task-id>bn77mq4b1</task-id>
<tool-use-id>toolu_01MtH5ofMp62YLLNks4ckURa</tool-u
2026-12-11T03:28 <task-notification>
<task-id>b2dpzceql</task-id>
<tool-use-id>toolu_014QyHnPbLdmwQxGdSXhwWpf</tool-u
2026-12-11T03:28 <task-notification>
<task-id>bwkw3fjbi</task-id>
<tool-use-id>toolu_013hjJQ9FwFuLE11nGhZKPyX</tool-u
Counter({'deferred_tools_record': 178, 'environment': 108, 'edited_text_file': 59, 'task_reminder': 53, 'deferred_tools_delta': 17, 'silent_turn_reminder': 16, 'queued_command': 7, 'compact_file_reference': 5, 'date': 4, 'prompt_snapshot': 4, 'skill_listing': 3, 'cowork_memory_context': 3, 'model': 2, 'agent_listing_delta': 2, 'mcp_instructions_delta': 2, 'tool_hosts_notice': 2, 'auto_mode': 2, 's …
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
python3 - <<'EOF'
p="/tmp/claude-0/s/256485473242/scratchpad/to_md.py"
s=open(p).read()
s=s.replace('''    if t not in ("user", "assistant"): continue''','''    if t == "attachment":
        a = d.get("attachment") or {}
        if a.get("type") == "queued_command":
            txt = clean(str(a.get("prompt") or ""))
            if txt and not txt.startswith("<task-notification>"):
                flush()
                ts = (d.get("timestamp") or "")[:16].replace("T", " ")
                lines.extend([f"## User ({ts} UTC, sent while the assistant was working)", "", txt, ""])
        continue
    if t not in ("user", "assistant"): continue''')
s=s.replace('''        if not txt or d.get("isMeta"): continue''','''        if not txt or d.get("isMeta") or txt.startswith("<task-notification>"): continue''')
open(p,"w").write(s)
EOF
python3 -I /tmp/claude-0/s/256485473242/scratchpad/to_md.py /root/.claude/projects/-home-user-Final-Project/3aa0b9ee-a918-5bef-a37c-c0170f258077.jsonl docs/transcript.md && grep -c "^## User" docs/transcript.md; grep -n "@gmail" docs/transcript.md | head -2; sed -n 1,25p docs/transcript.md
```

**Output**

```
20
# Conversation transcript

Formalizing *An exponential improvement for diagonal Ramsey* (Campos–Griffiths–Morris–Sahasrabudhe) in Lean 4.

Exported from the Claude Code session log. Included: user messages and assistant replies. Tool calls are listed one line each (name and description); their outputs and the assistant's internal reasoning are omitted. Where the conversation was compacted, the summary that replaced the earlier history is included as a collapsed block.

## User (2026-12-09 20:08 UTC)

@"/root/.claude/uploads/3aa0b9ee-a918-5bef-a37c-c0170f258077/35eff3f0-2303.09521v2.pdf" My goal for a class project is to formalize this paper, partly or entirely, in Lean, with AI. Start by summarizing the paper. Is theorem 1.1 the only major result, and the rest of the paper helps prove theorem 1.1?

Also, set up the repository. One directory should be called "lean" with all the tools you need for lean. Another one is "sources" containing the paper and any other necessary references. The final one is "tools" with your programs.

<details><summary>Tool calls (5)</summary>

- `Bash`
- `Bash`
- `Read` — /tmp/claude-0/s/256485473242/scratchpad/paper.txt
- `Bash`
- `Read` — /tmp/claude-0/s/256485473242/scratchpad/paper.txt

</details>

### Assistant (2026-12-09 20:08 UTC)

Still reading the paper (now on Sections 6–12) before writing the summary and setting up the repo.
```

</details>

Transcript built (20 user messages, all replies). Committing it to the repo so it survives the container.

<details><summary>⚙️ <b>Bash</b> — Ran a command ❌</summary>

```bash
grep -c "^### Assistant" docs/transcript.md && git add docs/transcript.md && git commit -q -m "Add markdown transcript of the working session

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01VB3rX4aDnSmEvWp6sQsqxm" && git push -q origin claude/sleepy-dijkstra-d8uukf && echo pushed
```

**Output**

```
Exit code 1
118
To https://github.com/Noahew12/Final_Project
 ! [rejected]        claude/sleepy-dijkstra-d8uukf -> claude/sleepy-dijkstra-d8uukf (fetch first)
error: failed to push some refs to 'https://github.com/Noahew12/Final_Project'
hint: Updates were rejected because the remote contains work that you do not
hint: have locally. This is usually caused by another repository pushing to
hint: the same ref. If you want to integrate the remote changes, use
hint: 'git pull' before pushing again.
hint: See the 'Note about fast-forwards' in 'git push --help' for details.
```

</details>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
git fetch -q origin claude/sleepy-dijkstra-d8uukf && git log --oneline HEAD..FETCH_HEAD && git diff --stat HEAD...FETCH_HEAD | tail -5 && git merge --no-edit FETCH_HEAD -q && git push -q origin claude/sleepy-dijkstra-d8uukf && echo pushed && git log --oneline -3
```

**Output**

```
5a6a55e lakefile: set allowNonModules to stop warning blow-up in build logs
 lean/lakefile.toml | 3 +++
 1 file changed, 3 insertions(+)
pushed
0b7fc84 Merge branch 'claude/sleepy-dijkstra-d8uukf' of https://github.com/Noahew12/Final_Project into claude/sleepy-dijkstra-d8uukf
d2a3cbf Add markdown transcript of the working session
5a6a55e lakefile: set allowNonModules to stop warning blow-up in build logs
```

</details>

<details><summary>⚙️ <b>WrapUp</b> — WrapUp: </summary>


**Output**

```
Recorded. Write your closing message now, as the last thing you say this turn.
```

</details>

I wrote the full conversation to `docs/transcript.md` (about 2,100 lines) and pushed it to `claude/sleepy-dijkstra-d8uukf`, so you can open it in VS Code or on GitHub.

**What's in it:**
- All 20 of your messages and all 118 of my replies, with UTC timestamps. That includes the messages you sent while I was working, like the usage-limit one.
- The tool calls I made after each message, one line each, collapsed into a "Tool calls" dropdown. Their outputs and my internal reasoning are left out.
- The compacted summary of the early part of the conversation, also collapsed, at the point where it replaced the history.

I built it from the session log rather than from memory, so even the early, compacted part of the chat appears word for word. Your email address doesn't appear anywhere in the file.

When I pushed, the branch already had a newer commit: a small `lakefile.toml` change (`allowNonModules`), presumably yours from VS Code. I merged it in without conflicts and pushed again, so pull before your next edit there.

## 🧑 You  <sub>2026-12-11 22:44 UTC</sub>

are you able to modify the transcript so its more similar to how our chat looks? Ideally, I'd like a copy of our chat

## 🤖 Claude  <sub>2026-12-11 22:44 UTC</sub>

<details><summary>⚙️ <b>Bash</b> — Ran a command</summary>

```bash
cat > /tmp/claude-0/s/256485473242/scratchpad/to_chat.py <<'EOF'
import json, re, sys
src, out = sys.argv[1], sys.argv[2]
MAXL = 40
def clean(s):
    s = re.sub(r"<system-reminder>.*?</system-reminder>", "", s, flags=re.S)
    s = re.sub(r"<(command-[a-z-]+|local-command-[a-z]+)>.*?</\1>", "", s, flags=re.S)
    return s.strip()
def trunc(s, n=MAXL):
    ls = s.rstrip().split("\n")
    if len(ls) > n:
        ls = ls[:n] + [f"… ({len(ls) - n} more lines)"]
    return "\n".join(l if len(l) < 400 else l[:400] + " …" for l in ls)
def fence(s, lang=""):
    s = s.replace("ˋˋˋ", "ˋˋˋ")
    return f"ˋˋˋ{lang}\n{s}\nˋˋˋ"
def short(p): return str(p).replace("/home/user/Final_Project/", "")
events = []
results = {}
for raw in open(src):
    try: d = json.loads(raw)
    except Exception: continue
    events.append(d)
    m = d.get("message") or {}
    if d.get("type") == "user" and isinstance(m.get("content"), list):
        for x in m["content"]:
            if isinstance(x, dict) and x.get("type") == "tool_result":
                c = x.get("content")
                if isinstance(c, list):
                    c = "\n".join(y.get("text", "") for y in c if isinstance(y, dict) and y.get("type") == "text")
                results[x.get("tool_use_id")] = (clean(str(c or "")), x.get("is_error"))
def tool_block(x):
    n = x.get("name", "?"); i = x.get("input", {}) or {}
    res, err = results.get(x.get("id"), ("", False))
    if n == "Bash":
        title = i.get("description") or "Ran a command"
        body = fence(trunc(i.get("command", "")), "bash")
    elif n in ("Write",):
        title = f"Wrote {short(i.get('file_path'))}"
        body = fence(trunc(i.get("content", ""), 60), "lean" if str(i.get("file_path","")).endswith(".lean") else "")
… (58 more lines)
```

</details>

