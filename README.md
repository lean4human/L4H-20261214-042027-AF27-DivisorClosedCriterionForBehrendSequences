# Erdős Problem 691 on a criterion for Behrend sequences

## Original statement

Let $A\subseteq\mathbb{Z}_{>0}$, and let $M_A$ be the set of positive multiples of members of $A$.

$$M_A=\{n\in\mathbb{Z}_{>0}: a\mid n \text{ for some } a\in A\}.$$

The set $A$ is called a Behrend sequence if $M_A$ has natural density one, meaning that along positive integers $x$,

$$\lim_{x\to\infty}\frac{\lvert M_A\cap\{1,\ldots,x\}\rvert}{x}=1.$$

Show that $A$ is a Behrend sequence if and only if $A$ meets at least one level of every admissible family $(\ell_k,S_k)_{k\ge 0}$ defined below. In other words, $A\cap\bigcup_{k\ge 0}S_k\ne\varnothing$ holds for every such family.

## Source or original work

Paul Erdős, Some unconventional problems in number theory, Astérisque 61 (1979), printed page 77 after equation (4). The explicit divisor-closed criterion is given in Theorem 1.1 and Definition 1.2 of the version 1 preprint by Will Howe, Grant Huffman, Jensen Kohlmeyer and Liam Kruer.

## Definitions and assumptions

List the primes as $p_1<p_2<\cdots$. For a positive integer $n$, let $v_p(n)$ be the exponent of $p$ in $n$. For $j\ge 0$, define the projection onto the first $j$ primes by

$$\pi_j(n)=\prod_{i=1}^{j}p_i^{v_{p_i}(n)}.$$

For $0\le r\le s$, let $H_{r,s}$ be the set of positive integers whose prime factors are among the $p_i$ with $r<i\le s$, and put

$$Q_{r,s}=\prod_{r<i\le s}\left(1-\frac{1}{p_i}\right).$$

The integer $1$ belongs to every $H_{r,s}$, and an empty product equals $1$.

An admissible family consists of cutoffs $0\le\ell_0<\ell_1<\cdots$ and finite sets $S_k$ of positive integers indexed by $k\ge 0$, with $S_0=\{1\}$. At every level $k\ge1$ the following conditions hold.

1. The set $S_k$ is closed under taking positive divisors and satisfies $S_k\subseteq H_{\ell_0,\ell_k}$.
2. The projection sends $S_k$ into the previous level, that is, $\pi_{\ell_{k-1}}(S_k)\subseteq S_{k-1}$.
3. For each $m\in S_{k-1}$, the permitted multipliers form the finite set

$$F_k(m)=\{n\in H_{\ell_{k-1},\ell_k}:mn\in S_k\}.$$

   Its reciprocal sum satisfies

$$Q_{\ell_{k-1},\ell_k}\sum_{n\in F_k(m)}\frac{1}{n}\ \ge\ 1-2^{-k-2}.$$

## Source attribution

Authors: Paul Erdős

Location: Astérisque 61 (1979), printed page 77, paragraph after equation (4) on the necessary and sufficient condition for general sets of multiples to have density one.

Paul Erdős posed the question. Will Howe, Grant Huffman, Jensen Kohlmeyer and Liam Kruer state and prove the divisor-closed criterion in version 1 of their preprint, Theorem 1.1 and Definition 1.2.

Previous manuscript commit: `bd1b86e888a9f8d0efdeea3dcdbe60b045d06985`

## 中文题名

Erdős 第 691 题中的贝伦德数列判据

## 中文题面

给定正整数集合 $A\subseteq\mathbb{Z}_{>0}$，记 $M_A$ 为其中元素的所有正整数倍所组成的集合。

$$M_A=\{n\in\mathbb{Z}_{>0}:\exists a\in A,\ a\mid n\}.$$

若 $M_A$ 的自然密度为一，就称 $A$ 为贝伦德数列。这里的自然密度为一是指沿正整数 $x$ 有

$$\lim_{x\to\infty}\frac{\lvert M_A\cap\{1,\ldots,x\}\rvert}{x}=1.$$

证明 $A$ 是贝伦德数列，当且仅当对下文定义的每个容许族 $(\ell_k,S_k)_{k\ge 0}$，$A$ 都与该族的至少一层相交，即 $A\cap\bigcup_{k\ge 0}S_k\ne\varnothing$。

## 中文假设

将素数依次记作 $p_1<p_2<\cdots$。对于正整数 $n$，记 $v_p(n)$ 为 $p$ 在 $n$ 的素因数分解中的指数。对于 $j\ge0$，定义投影，保留素数表中前 $j$ 项对应的素数幂

$$\pi_j(n)=\prod_{i=1}^{j}p_i^{v_{p_i}(n)}.$$

给定 $0\le r\le s$，令 $H_{r,s}$ 为所有素因子均在指标范围 $r<i\le s$ 的 $p_i$ 中的正整数集合，并定义

$$Q_{r,s}=\prod_{r<i\le s}\left(1-\frac{1}{p_i}\right).$$

每个 $H_{r,s}$ 都包含 $1$，空积等于 $1$。

一个容许族由截点 $0\le\ell_0<\ell_1<\cdots$ 和从 $k=0$ 开始编号的正整数有限集 $S_k$ 组成，其中 $S_0=\{1\}$。每一层 $k\ge1$ 都满足以下条件。

1. $S_k$ 对取正约数封闭，且 $S_k\subseteq H_{\ell_0,\ell_k}$。
2. 投影把 $S_k$ 中的元素送到上一层，即 $\pi_{\ell_{k-1}}(S_k)\subseteq S_{k-1}$。
3. 对每个 $m\in S_{k-1}$，所允许的乘子组成有限集

$$F_k(m)=\{n\in H_{\ell_{k-1},\ell_k}:mn\in S_k\}.$$

   这些乘子的倒数和满足

$$Q_{\ell_{k-1},\ell_k}\sum_{n\in F_k(m)}\frac{1}{n}\ \ge\ 1-2^{-k-2}.$$

## 中文来源说明

Paul Erdős，《数论中的一些非常规问题》，Astérisque 61（1979），印本第 77 页式（4）之后。具体的约数封闭判据见 Will Howe、Grant Huffman、Jensen Kohlmeyer 和 Liam Kruer 预印本第 1 版的定理 1.1 与定义 1.2。

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

# Lean4Human Proof Workspace

**English** · [简体中文](#简体中文)

Lean4Human discovers open propositions and builds the **kernel-verified Human Knowledge Graph**. Logical space provides the philosophical foundation for this shared graph. Every intelligible structure has a logic. A claim that can be stated clearly as a closed Lean 4 proposition `P` can be formalized in the graph and settled by a Lean kernel-checked proof of `P` or `¬P` under its registered assumptions.

Use this template to host one closed formalizable Lean 4 proposition `P`. The target registry starts empty. A maintainer registers the source, its exact location and the Lean statement. Contributors can then submit a proof of either `P` or `¬ P`. To see which versions of the Books template and the Mathesis layer are installed, run `./tbook template status` from the repository root.

**Mathematics** and **Quantum & Theoretical Physics** lead the catalogue. Mathematical topics span number theory, combinatorics, graph theory, algebra, geometry, analysis, and probability. Physics topics include quantum information, Bell nonlocality, quantum channels, mathematical physics, bosonic Hamiltonian spectra, and statistical mechanics. Computation and any axiomatic science can contribute claims under the same closed-proposition criterion.

Each topic repository contributes one frozen proposition `P` to the Human Knowledge Graph. Its permanent problem ID leads back to the exact source and location. Inventories map relationships across a work’s statements, including reuse of existing results and derivation from other statements in the same work. Offline Lean 4 and NanoDa verify the submitted proof and produce a receipt.

Browse the Lean4Human problem catalog. [English catalog](https://lean4human.org/en/problems) · [简体中文题库](https://lean4human.org/zh/problems)

## Set up a workspace

The template already contains the proof workflows and pinned Lean environment. If you used **Use this template** to create a repository, bind the empty registry and both tool configuration files to its repository name before registering a target. Then check the installed layout from the repository root. [Instance setup](PROJECT.md#merge-rules-for-proof-prs) · [How to register a proposition](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

The layout check reads `lean/targets.json`. With an empty registry, it reports `workspace-installed` and `research_ready: false`. Proof submissions open once the maintainer registers the target and marks it ready. The proposition is undecided while there is no verified solution, including after a failed build. A verified proof of the proposition gives `proved`. A verified proof of its negation gives `disproved`.

A proof can opt into the official trureturing library. The proof workflow resolves the version requested in the solution. [Choose an upstream version](lean/PROOF_SUBMISSION.md#use-a-theorem-from-trureturing)

## Try the examples

- Copy the Mathesis LaTeX manuscript to your writing directory and supply your authors, statement and references. [Sample manuscript](docs/layer-mathesis/manuscript/note.tex)
- With Lean installed, run `lake exe cache get && lake build Solution` inside `lean/demo/` to compile a proof of the binomial square identity for all integers. The demo is a standalone practice exercise. [Demo statement](lean/demo/Target.lean) · [Worked proof](lean/demo/Solution.lean)

## Submit a proof

1. Find the ready target ID and source location in `lean/targets.json`. Read the exact proposition in `lean/targets/<id>/Target.lean`.
2. To prepare a local editor workspace, run `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` from the repository root, using the registered ID.
3. Import `Target` in `lean/proofs/<id>/Solution.lean`. To prove the proposition, declare `wishpool_solution : wishpool_target_prop`. To disprove it, declare `wishpool_disproof : ¬ wishpool_target_prop`. If you have a counterexample, use it to derive the negation in Lean. Place any helper modules under `lean/proofs/<id>/Modules/`.
4. Enable Actions in your fork and push the branch containing your solution and helpers. In your fork’s Actions tab, open the **Paper target contribution** run for the commit you pushed and check the **Fork proof precheck** job. Once it passes for your latest commit, open a pull request against `main`. If you opened one early, close it and open a new PR from the same branch. You can also reopen the original PR to keep its discussion. Read **Mathesis paper proof** on the current PR commit. Open the linked run to see the original proof receipt. In a Lean4Human topic, the portal records whether Lean verified the proposition or its negation.

For a worked submission and the repository's branch and PR conventions, see the [proof submission guide](lean/PROOF_SUBMISSION.md) and [contributing guide](PROJECT.md#contributing). Contributors confirm CC BY 4.0 for original proof contributions in the PR body. [Content contribution terms](PROJECT.md#content-contribution-terms)

In a Lean4Human topic repository, the first verified proof or disproof merged into protected `main` settles the proposition. Lean4Human permanently records the author's GitHub identity in its ledger using the account's immutable numeric ID, and the author becomes the topic maintainer. After that merge, only the first author or users with write, maintain, or admin access to the topic repository may submit CI-verified updates. Lean4Human automatically closes PRs targeting `main` from other authors. [Attribution and merge rules](https://github.com/the-omega-institute/lean4human/issues/133)

Read how Lean4Human verifies proofs and assigns credit. Explore inventories of complete works and their links to propositions. The Honors Hall recognizes first verified solutions on Lean4Human and contributions to paper mapping. [Story](https://lean4human.org/en/story) · [Charted Papers & Works](https://lean4human.org/en/papers) · [Honors Hall](https://lean4human.org/en/leaderboard)

Link the GitHub account you use to submit proofs to see your first accepted solutions and later verified PRs under **My verified solutions**. [Account Honors & Verified Solutions](https://lean4human.org/en/account)

To correct credit for a proof or disproof, select **Report an attribution error on GitHub (public)** on its problem page.

In the A008365 example, the maintainer registered Detlefs's conjecture and a contributor used 17 as a counterexample. The solution-only PR received a `disproved` receipt. GitHub blocked a separate PR that also changed the target. [Registered proposition](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [Verified disproof](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [Rejected target change](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)

## 简体中文

[English](#lean4human-proof-workspace) · **简体中文**

Lean4Human 致力于发现未知命题，共同构建**机器可核验的人类知识图谱**。逻辑空间是这张统一图谱的哲学基础。每一种可理解的结构都有其逻辑。能够清楚表述为闭合 Lean 4 命题 `P` 的主张都可以形式化并纳入图谱，由 Lean 内核核验 `P` 或 `¬P` 的证明，在已登记的假设下确定结论。

这个模板供每个下游项目承载一个可形式化为闭合 Lean 4 命题的 `P`。模板自带空的目标登记表。创建项目后，维护者提交命题原文、出处和 Lean 陈述，贡献者可以用 Lean 证明 `P` 或 `¬ P`。克隆后，在仓库根目录用 `./tbook template status` 查看书库和 Mathesis 两层的安装状态。

**数学**与**量子及理论物理**是题库的主要领域。数学涵盖数论、组合数学、图论、代数、几何、分析和概率。物理涵盖量子信息、Bell 非定域性、量子信道、数理物理、玻色哈密顿量的谱和统计力学。计算科学和其他公理化科学的主张也适用同一闭合命题准入条件。

每个题仓在 Lean4Human 的人类知识图谱中保存一个已冻结的命题 `P`。通过永久题号可回查命题的确切来源及原文定位。作品清单记录陈述之间的关系，包括复用已有结果和从同一作品的其他条目推导。离线 Lean 4 与 NanoDa 核验提交的证明并生成回执。

可在 Lean4Human 题库浏览命题。[简体中文题库](https://lean4human.org/zh/problems) · [English catalog](https://lean4human.org/en/problems)

### 初始化与本地检查

模板已包含证明工作流和固定版本的 Lean 环境。手动从模板建仓后，先将空的命题登记表和两份工具配置绑定到新仓，再从仓库根目录检查布局。[实例初始化](PROJECT.md#命题-pr-的合并规则) · [命题准备指南](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

布局检查读取 `lean/targets.json`。登记表为空时，安装报告为 `workspace-installed`、`research_ready: false`。维护者登记并开放唯一命题后才接受证明。登记后，解答可以暂空，结论为待定。Lean 验证原命题后记为成立（`proved`），验证同一命题的否定后记为不成立（`disproved`）。编译失败时仍为待定。

解答可以按需启用 trureturing 官方库。证明工作流在验证本次提交时解析解答指定的版本。[选择上游版本](lean/PROOF_SUBMISSION.md#使用-trureturing-定理)

### 本地样稿与 Lean demo

- `docs/layer-mathesis/manuscript/note.tex` 是 Mathesis 的 LaTeX 样稿。复制到自己的写作目录，填写实际作者、陈述和参考文献。
- `lean/demo/` 是初始化安装的独立 Lean 练习。已安装 Lean 的贡献者可以在该目录运行 `lake exe cache get && lake build Solution`，编译对任意整数成立的完全平方公式。这个练习的命题与解答只用于演示。[命题](lean/demo/Target.lean) · [解答](lean/demo/Solution.lean)

### 提交证明

1. 从 `lean/targets.json` 找到已开放的命题 ID 与原文定位，并阅读 `lean/targets/<id>/Target.lean`。
2. 可在仓库根目录运行 `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` 生成供编辑器使用的 Lake 工作区。将 `<id>` 换成登记表中的 ID。
3. 在 `lean/proofs/<id>/Solution.lean` 导入 `Target`，选择一个方向。证明原命题时声明 `wishpool_solution : wishpool_target_prop`，否证时声明 `wishpool_disproof : ¬ wishpool_target_prop`。给出反例时，用它推出原命题的否定。需要辅助模块时放在 `lean/proofs/<id>/Modules/`。
4. 在自己的 fork 启用 Actions，推送只包含解答及辅助模块的分支。在 fork 的 Actions 页面打开本次提交的 **Paper target contribution** 运行，确认最新提交的 **Fork proof precheck** 通过后，向题仓的 `main` 发起 PR。如果已经提前开了 PR，关闭后从同一分支新开一个即可。想保留讨论，也可以重新打开原 PR。查看当前提交的 **Mathesis paper proof** 检查结果。打开对应运行可查看原始回执。在 Lean4Human 题仓中，门户记录 Lean 验证的是原命题还是其否定。

具体示例见 [Mathesis 解答提交指南](lean/PROOF_SUBMISSION.md)。提交人在 PR 正文确认对原创证明贡献采用 CC BY 4.0。[内容共创协议](PROJECT.md#内容共创协议) · [贡献与协作规范](CONTRIBUTING.md)

在 Lean4Human 题仓中，首个通过验证并合入受保护 `main` 分支的证明或否证确定命题的结论。Lean4Human 用作者 GitHub 账号不可变的数字 ID 将其身份永久记入账本，作者成为题仓维护者。此后，只有首证作者或拥有该题仓 `write`、`maintain` 或 `admin` 权限的用户可以提交经 CI 验证的更新。Lean4Human 会自动关闭其他作者发往 `main` 的 PR。[署名与合并规则](https://github.com/the-omega-institute/lean4human/issues/133)

了解 Lean4Human 如何核验证明和记录署名，并查阅完整作品的清单及其关联命题。荣耀殿堂表彰本站首解和文献测绘贡献。[故事](https://lean4human.org/zh/story) · [文献测绘成果](https://lean4human.org/zh/papers) · [荣耀殿堂](https://lean4human.org/zh/leaderboard)

绑定提交证明时使用的 GitHub 账户，即可在「我的已验证解答」中查看获接纳的首解和后续通过验证的 PR。[个人荣誉与已验证解答](https://lean4human.org/zh/account)

如需更正证明或否证的署名，请在对应题页选择「向 GitHub 公开反馈署名错误」。

A008365 示例先固定 Detlefs 猜想，再用 17 构造反例。只提交解答的 PR 得到了 `disproved` 回执；另一条 PR 同时改动了目标文件，GitHub 阻止了合并。[登记命题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [提交否证](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [拒绝改题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)
