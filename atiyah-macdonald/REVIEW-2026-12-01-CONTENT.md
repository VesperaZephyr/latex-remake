# 内容保真度专项审阅：原书 ↔ 重排稿逐句对读

- 审阅对象：`F:/LaTeXFiles/LaTeX书籍重排/atiyah-macdonald-latex`（main.tex + 23 章节源文件，重建 main.pdf 203 页）
- 对照底本：`F:\大学\数字资源\数学\代数学\交换代数\Atiyah-MacDonald\Introduction To Commutative Algebra (Michael F. Atiyah, Ian G. MacDonald).pdf`
  （137 物理页，**物理页 = 印刷页 + 9**，文本层由 Adobe Acrobat 9.0 Paper Capture 生成，OCR 噪声较重）
- 审阅日期：2026-12-01
- 关联报告：`REVIEW-2026-12-01.md`（构建/链接/版式），本文件只谈**文字与原书是否一致**
- **状态：第八节清单 1–10 条已全部修复并重新构建验证，记录见第九节**

---

## 一、结论

**用户反馈的"AI 幻觉"问题成立，且高度集中在第 2 章（Modules）。**

第 2 章存在 **8 处漏排**（7 处整句 + 1 处句尾从句），其中 3 处是定义性陈述（子模与商模的对应、f̄ 的命名、A^(I) 记法），
漏排后正文出现"话没说完"的断裂。此外有 1 处**同句重复**、1 处**书名外加标题**、1 处**改写丢符号**。
其余 10 章的对齐相似度为 0.91–0.97，未发现成规模的漏句或改写。

| 章 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 对齐相似度 | .928 | **.927** | .923 | .959 | .943 | .965 | .952 | .910 | .940 | .955 | .940 |

（相似度 = 去停用词、去数学后的 token 序列 `difflib` 比值；OCR 噪声会压低分数，故 0.92 以上即属高度吻合。
第 2 章分数并非最低，但其缺陷全部是**短句整句丢失**，对 token 比值影响很小——这正是纯统计指标会漏判的原因。）

另外发现 **2 处交叉引用实号错误**（指向了别的习题）和 **4 处非原书内容**（编者注、增补解释、删去括注）。

---

## 二、P0：第 2 章 8 处漏排

逐条给出原书页码、原文与当前状态。全部用全文检索复核：这些短语在 23 个 `.tex` 中出现次数为 **0**。

### 2.1 p.17 — Examples 列表失去引导句

> **原文**：The notion of a module is a **common generalization** of several familiar concepts, as the following examples show:
> **Examples.** 1) An ideal a of A is an A-module. …

`chapter02.tex:18` 的 `\begin{examples}` 直接接 "1) An ideal a of A is an A-module."。
`examples` 环境会印出 "Examples." 标题，所以小标题还在，但**引导句整句消失**——
读者看不到"模是若干熟悉概念的共同推广"这一句话，而这是该节的开篇立意。

检索：`common generalization` 在全书 TeX 中 0 次（原书 2 次，另一次在前言 p.6，重排稿前言有）。

### 2.2 p.18 — 商模的自然映射

> **原文**：The A-module M/M′ is the quotient of M by M′. **The natural map of M onto M/M′ is an A-module homomorphism.**

`chapter02.tex:61` 止于 "…is the \emph{quotient} of M by M'." 下一段直接跳到 "If f : M → N is an A-module homomorphism…"。

### 2.3 p.18 — 子模与商模的一一对应（**最严重**）

> **原文**：**There is a one-to-one order-preserving correspondence between submodules of M which contain M′, and submodules of M″** (just as for ideals; the statement for ideals is a special case).

这是模论版的"理想对应定理"。第 1 章 Proposition 1.4 有理想版本，此处应有模版本，
漏排后第 2 章再无此结论，后续引用它的地方（如习题）失去依据。
检索：`order-preserving` 在 TeX 中仅剩 ch1 的 1 次。

### 2.4 p.19 — f̄ 的名称

> **原文**：The kernel of f̄ is Ker(f)/M′. **The homomorphism f̄ is said to be induced by f.** In particular, taking M′ = Ker(f), we have an isomorphism M/Ker(f) ≅ Im(f).

`chapter02.tex:76` 写完 "The kernel of $\bar{f}$ is $\Ker(f)/M'$." 直接接 "In particular…"，
**f̄ 从此没有名字**，但后文（如 2.10 的 ū、v̄）一直在用"induced by"这个说法。

### 2.5 p.19 — cokernel 的补充说明

> **原文**：The cokernel of f is Coker(f) = N/Im(f) **which is a quotient module of N**.

`chapter02.tex:71-73` 只到 `\Coker(f) = N/\Image(f).`，后半句丢失。

### 2.6 p.21 — A^(I) 记法

> **原文**：…where each M_i ≅ A (as an A-module). **The notation A^(I) is sometimes used.**

`chapter02.tex:148` 直接从 "…where each $M_i \cong A$ (as an $A$-module)." 跳到 "A finitely generated free A-module…"。
A^(I) 这个记法在全书后文（含习题）出现，但正文从未定义。

### 2.7 p.21 — A^0 的约定

> **原文**：…which is denoted by A^n. **(Conventionally, A^0 is the zero module, denoted by 0.)**

`chapter02.tex:148` 止于 "…which is denoted by $A^n$."，括注丢失。

### 2.8 p.24 — 2.12 的等价说法

> **原文**：…there exists a unique A-linear mapping f′ : T → P such that f = f′∘g **(in other words, every bilinear function on M × N factors through T)**.

`chapter02.tex:324` 止于 "…such that $f = f' \circ g$."。
检索：`factors through` 在全书 TeX 中 0 次（原书 1 次，即此处）。

---

## 三、P0：第 2 章 3 处改写 / 增补

### 3.1 p.18 — 同一句话在同一页出现两次（已在成品 PDF 复核）

原书只有一个句子：

> The set of all A-module homomorphisms from M to N **can be turned into an A-module as follows: we define f + g and af by the rules** … for all x ∈ M. It is a trivial matter to check that the axioms for an A-module are satisfied. **This A-module is denoted by Hom_A(M,N)** (or just Hom(M,N) if there is no ambiguity about the ring A).

重排稿把**首句改写**成 "The set of all A-module homomorphisms from M to N **is denoted by** Hom_A(M, N) (or just Hom(M, N) if there is no ambiguity about the ring A). This is an A-module with addition and scalar multiplication defined by:"，
**却保留了原句末的 "This A-module is denoted by Hom_A(M,N)…"**，于是同一页出现两次同一定义：

```
（成品 PDF 第 40 页，印刷页 32）
The set of all A-module homomorphisms from M to N is denoted by HomA(M, N)
(or just Hom(M, N) if there is no ambiguity about the ring A). This is an A-module
with addition and scalar multiplication defined by: …
for all x ∈ M. It is a trivial matter to check that the axioms for an A-module are
satisfied. This A-module is denoted by HomA(M, N) (or just Hom(M, N) if there is no
ambiguity about the ring A).
```

`chapter02.tex:39` 与 `:44`。这是典型的"改写首句后忘记删原句"。

### 3.2 p.23 — 给 Proposition 2.10 加了原书没有的名字

`chapter02.tex:254`：`\begin{proposition}[Snake Lemma]`

原书 p.23 的陈述**没有名字**，只写 "Proposition 2.10. Let … be a commutative diagram …"。
全文检索：`Snake` 在 137 页扫描件中出现 **0 次**。

这条引理通称 Snake Lemma，加名字在数学上无害，但违反"不凭语义加环境标签/标题"的底线——
读者会以为原书如此称呼。成品 PDF 第 47 页已印出 "Proposition 2.10 (Snake Lemma)."。

### 3.3 p.23 — 2.10 结尾丢符号定义

> **原文**：…in which **ū, v̄** are restrictions of u, v, and **ū′, v̄′** are induced by u′, v′.

`chapter02.tex:275`：`in which the first two maps are restrictions of $u, v$, and the last two are induced by $u', v'$.`

原文用 ū/v̄/ū′/v̄′ 四个带横杠的符号明确指认"哪两个映射"；改写为 "the first two / the last two" 后，
**这四个符号在全书中不再有定义**，而图中标注的正是这些箭头。

---

## 四、P1：交叉引用指向了别的习题（2 处）

原书用 "Chapter N, Exercise M" 硬编号；重排稿改成 `\ref`。核对全书 43 处此类引用，2 处号错：

| 文件:行 | 当前写法 | 渲染结果 | 原书 |
|---|---|---|---|
| `chapter07-exercises.tex:138` | `Chapter \ref{chapter5}, Exercise \ref{exer18-chapter5}` | Chapter 5, Exercise **18** | p.87 作 **Exercise 11** |
| `chapter11-exercises.tex:38` | `By Chapter \ref{chapter4}, Exercise \ref{exer4-chapter7}` | Chapter 4, Exercise **4** | p.126 作 **Exercise 7** |

第二处更麻烦：label 名是 `exer4-chapter7`（第 7 章第 4 题），文字却说 Chapter 4 —— 章号与题号同时错，
正确写法应为 `\ref{exer7-chapter4}`。

其余 41 处（含 ch3 的 Ch2 Ex21、ch2 的 Ch3 Ex15 这类写法顺序不同的）逐条核对，与原书一致。

---

## 五、P1：非原书内容（4 处）

### 5.1 英文书中插入中文编者注，且注释本身有误

`chapter11-exercises.tex:23`：

```latex
Reformulate \eqref{thm:hilbert-serre} in terms of the Grothendieck group $K(A_0)$
(Chapter \ref{chapter7}, Exercise \ref{exer26-chapter7}\footnote{原文为Exercise \ref{exer25-chapter7}, 显然有误.}).
```

原书 p.126 明写 "Chapter 7, Exercise 26"。脚注声称"原文为 Exercise 25"**与原书不符**——
即这条编者注把正确内容判成了错误。建议直接删掉该脚注。

### 5.2 p.113 — 删去括注导致 A、B 失去定义

原书 ch10 习题 1：

> …and let α: A → B be the direct sum of all the α_n **(where A is a countable direct sum of copies of Z/pZ, and B is the direct sum of the Z/p^nZ)**. Show that the p-adic completion of A is just A but that …

`chapter10-exercises.tex:7` 写成 "…the direct sum of all $\alpha_n$." 后直接进入结论，
**A 和 B 是什么没有任何交代**，该习题无法求解。（结论部分"direct product of infinitely many copies of Z/pZ"是忠实改写，无问题。）

### 5.3 p.92 — 增补原书没有的解释

`chapter08-exercises.tex:23`：原书 "ii) A is a finite k-algebra." 被写成
"A is a finite $k$-algebra **(i.e., a finite-dimensional vector space over $k$)**"。
属于有益增补，但严格说不是原书文字，若要保留建议改为脚注或明确标注。

### 5.4 p.92 — 改写并引入非标准记号

`chapter08-exercises.tex:30`、`:32`：原书 "ii) the fibres of f* are discrete subspaces of Spec(B)"，
被展开为 "For every $\mathfrak{p} \in \Spec(A)$, the fiber $f^{*-1}(\mathfrak{p})$ is a discrete subspace of $\Spec(B)$"，
并新造记号 `f^{*-1}` 表示 f* 的原像（书中并无此记号，通常写作 `f^{*-1}` 也易与逆映射混淆）。

---

## 六、P2：排版级文字错误

| 位置 | 问题 | 渲染 |
|---|---|---|
| `chapter02.tex:63` | `\emph{kernel}of` 缺空格 | 成品 PDF 第 41 页印作 "**kernelof**" |

全书仅此 1 处 `\emph{…}` 后直接接字母。

---

## 七、已核实为"忠实"的项目（撤回早期误判）

上一轮报告基于纯结构证据做过几处怀疑，本次拿到扫描件后逐条核对，**结论均为忠实，不再列为缺陷**：

| 早期怀疑 | 核对结果 |
|---|---|
| 16 处 `\qed` 写在陈述内部 | **忠实**。原书对无证明的短陈述确实直接印 ∎，如 p.4 "Corollary 1.5. Every non-unit of A is contained in a maximal ideal. ■" |
| ch2 tensor product 的 `remark` 包住 Corollary 2.13 | **忠实**。原书 p.25 确为 "Remarks. i) … ii) … However, there is the following result: Corollary 2.13 … Proof … iii) … iv) …"，结构完全一致 |
| ch9 "A ring satisfying the conditions of (9.3) is called a Dedekind domain." 疑为插入 | **原文 p.95 有** |
| ch3 开头 `exercise*` / `remark` 块疑为插入 | **原文 p.37 有** "Exercise. Verify that…" 与 "Remark. If A is an integral domain…" |
| ch11 二项式系数脚注疑为插入 | **原文 p.116 有** |
| ch1 "satisfy the axioms for closed sets" / "is said to be regular" 疑似漏排 | **存在**于 `chapter01-exercises.tex`（习题 15、19），是早期检索漏了习题文件 |
| ch4 "We shall say that a is decomposable…" 疑似漏排 | **存在**，`chapter04.tex` 内；早期检索被 `\index{}` 内容干扰 |
| 原书跳号（Corollary 5.8、Proposition 7.8 缺失） | **原书本身如此**，重排稿同样跳过，正确 |

**章节结构核对**：11 章共 43 个节标题，与原书逐一对齐，无缺无增。
其中 ch4、ch6、ch8 原书**没有**节标题（只有章标题作页眉），重排稿同样没有——这一点容易误判为漏排，实际正确。

---

## 八、修复清单（按影响排序）

**必须修（内容错误）**

1. `chapter02.tex` 补回 8 处漏句（第二节 2.1–2.8），位置：
   - `:18` 前补 Examples 引导句
   - `:61` 后补 "The natural map of M onto M/M′ …"
   - `:61` 后补 "There is a one-to-one order-preserving correspondence …"
   - `:76` 前补 "The homomorphism f̄ is said to be induced by f."
   - `:71` 补 "which is a quotient module of N"
   - `:148` 补 "The notation A^(I) is sometimes used." 与 "(Conventionally, A^0 is the zero module, denoted by 0.)"
   - `:324` 补 "(in other words, every bilinear function on M × N factors through T)"
2. `chapter02.tex:39-44` 删掉重复的 "This A-module is denoted by Hom_A(M,N)…"，并把首句改回原书的 "can be turned into an A-module as follows: we define f + g and af by the rules"。
3. `chapter02.tex:254` 去掉 `[Snake Lemma]`。
4. `chapter02.tex:275` 改回 "in which $\bar u, \bar v$ are restrictions of $u, v$, and $\bar u', \bar v'$ are induced by $u', v'$"，并在图后补这四个符号的定义。
5. `chapter10-exercises.tex:7` 补回 "(where $A$ is a countable direct sum of copies of $\Z/p\Z$, and $B$ is the direct sum of the $\Z/p^n\Z$)"。
6. `chapter07-exercises.tex:138` `exer18-chapter5` → `exer11-chapter5`。
7. `chapter11-exercises.tex:38` `Chapter \ref{chapter4}, Exercise \ref{exer4-chapter7}` → `Chapter \ref{chapter4}, Exercise \ref{exer7-chapter4}`。

**建议修（体例）**

8. 删 `chapter11-exercises.tex:23` 的中文脚注（内容与原书不符）。
9. `chapter02.tex:63` `\emph{kernel}of` → `\emph{kernel} of`。
10. `chapter08-exercises.tex:23`、`:30/32` 的增补与改写，按"是否保留编者增补"的体例统一处理；
    若保留，建议加"编者注"标记，避免与原文混淆。

**回归验证**

修完重跑：`audit_internal_links.py`（改 label 后）、`audit_bare_xrefs.py`，并重新构建核对页数与 overfull 数量。

---

## 附：本次使用的判定方法与可复现脚本

原书 OCR 噪声大（如 `frespects`、`a/o`、`rea)` 之类），单靠字符串比对会大量误报，
因此用了四种互补方法，任一方法报出的候选都必须回到扫描页人工确认后才计入结论。

| 方法 | 作用 | 脚本 |
|---|---|---|
| 章节级 token 序列对齐（去停用词、去数学） | 抓整段漏排/改写，输出 orig-only / tex-only 块 | `C:/tmp/align2.py` |
| 稀有词共现检验（每句取 5 个最稀有词，要求 ≥3 个在 28-token 窗口内共现） | 抓短句漏排，抗 OCR 噪声 | `C:/tmp/rare.py` |
| 整书重复 n-gram / 重复句检测 | 抓"改写后忘删原句"类重复 | `C:/tmp/dup.py` |
| 交叉引用实号核对（原书 "Chapter N, Exercise M" vs 渲染号） | 抓 `\ref` 指向错 | 原书侧正则抽取 + `main.aux` 解析 |

预处理要点（早期误判全部源于此处）：
- `\index{…}` 必须整块剥离，否则索引词混进正文导致假漏排；
- `\footnote{…}` 必须**保留**内容（早期剥离，导致脚注被误判为漏排）；
- 原书页眉必须只剥离"页码"和"页码+页眉"行，**不能**剥离纯大写行（节标题也是大写）；
- OCR 连字符断行要还原（`decomposi- tion` → `decomposition`），否则大量假阳性。

---

## 九、修复记录（2026-12-01）

### 9.1 已改动文件与内容

| # | 文件:行 | 改动 |
|---|---|---|
| 1 | `chapter02.tex:18` 前 | 补回 "The notion of a module is a common generalization of several familiar concepts, as the following examples show:" |
| 2 | `chapter02.tex:63` | 补回 "The natural map of $M$ onto $M/M'$ is an $A$-module homomorphism." 与 "There is a one-to-one order-preserving correspondence between submodules of $M$ which contain $M'$, and submodules of $M''$…"（分作两段） |
| 3 | `chapter02.tex:65` | `\emph{kernel}of` → `\emph{kernel} of` |
| 4 | `chapter02.tex:73` | cokernel 显示式后补 ", which is a quotient module of $N$." |
| 5 | `chapter02.tex:78` | 补回 "The homomorphism $\bar f$ is said to be \emph{induced by} $f$." |
| 6 | `chapter02.tex:150` | 补回 "The notation $A^{(I)}$ is sometimes used." 与 "(Conventionally, $A^0$ is the zero module, denoted by $0$.)" |
| 7 | `chapter02.tex:41` | Hom 段首句改回原书 "can be turned into an $A$-module as follows: we define $f + g$ and $af$ by the rules"，**消除重复句** |
| 8 | `chapter02.tex:259` | 删去 `[Snake Lemma]` |
| 9 | `chapter02.tex:278-280` | 精确列给箭头加标注 $\bar u,\bar v,d,\bar u',\bar v'$，末句改回 "in which $\bar u, \bar v$ are restrictions of $u, v$, and $\bar u', \bar v'$ are induced by $u', v'$" |
| 10 | `chapter02.tex:326` | 2.12 补回 "(in other words, every bilinear function on $M \times N$ factors through $T$)" |
| 11 | `chapter10-exercises.tex:7` | 补回 "(where $A$ is a countable direct sum of copies of $\Z/p\Z$, and $B$ is the direct sum of the $\Z/p^n\Z$)" |
| 12 | `chapter07-exercises.tex:138` | `exer18-chapter5` → `exer11-chapter5` |
| 13 | `chapter11-exercises.tex:38` | `Chapter \ref{chapter4}, Exercise \ref{exer4-chapter7}` → `…\ref{exer7-chapter4}` |
| 14 | `chapter11-exercises.tex:23` | 删除中文脚注「原文为Exercise 25, 显然有误」 |
| 15 | `chapter08-exercises.tex:23` | 删去增补的 "(i.e., a finite-dimensional vector space over $k$)" |
| 16 | `chapter08-exercises.tex:30-37` | 恢复原书表述 "the fibres of $f^*$ are discrete subspaces of $\Spec(B)$" 等，去掉逐点改写与新造记号 |

关于第 2 条的一个细节：原书此处印作 `submodules of M″`（不是 `M/M′`）。
同一页前面的 `M/M'` 被 OCR 读成 `MIM'`，而这里是 `M"`，可见原书确实印 `M″`（学界公认为笔误，但**忠于原书**予以保留，未作更正）。

### 9.2 重新构建与回归

| 检查项 | 结果 |
|---|---|
| 编译 | `xelatex ×3 + makeindex`，exit 0，**203 页**（与修改前一致） |
| LaTeX Error | 0 |
| Missing character | 0 |
| Undefined reference / citation | 0 / 0 |
| Multiply defined labels | 0 |
| `audit_internal_links.py` | 898 labels / 610 links / **0 missing** |
| `audit_bare_xrefs.py` | STMT 3 / PAREN 16 / EXERC 12 —— **与修改前完全相同**（未新增裸引用） |
| Overfull hbox | **仍为 9 处，数值逐条相同**（无新增；2.10 显示式原本 4.85pt 溢出未变，因 `\stackrel` 标签窄于箭头，不增加宽度） |
| PDF 文本层 `??` | 0 |
| 二次编译告警 | 0 |

### 9.3 保真度复测

| 指标 | 修改前 | 修改后 |
|---|---|---|
| 第 2 章对齐相似度 | 0.9273 | **0.9544** |
| 第 2 章 TeX token 数 | 1814 | 1847（+33，与补回文字量吻合） |
| 第 2 章 TeX 侧新增/替换块（≥3 token） | 6 | **0** |
| 第 2 章漏排候选（稀有词法） | 2（真） | **0** |

复测后第 2 章的相似度已与其他章节（0.91–0.97）齐平，剩余 2 条稀有词候选均为误报（"Interchanging the roles…"、"Since (2) is exact…" 经查均在正文中）。

### 9.4 后续收尾（同日完成）

本节原列“未处理项”均已由 `REVIEW-2026-12-01.md` 第十、十一节闭环：

- P0：索引 3 条死链、5 个带页眉空白页已修复。
- P1：16 处裸引用、9 处 overfull、页眉不对称与 `urlcolor` 已修复。
- 其他：`mailto:`、`\today`、OCR 数学字体、行间公式段落界、内容审阅正反页表与页图证据、
  索引语义抽查均已补齐或登记例外。
- `main.pdf` 与 aux 产物已用最终干净 4 遍构建覆盖；
  SHA-256 `1966ecffd063a8033373fb3bb3c26c98b0f72e0f3ded47d77eb1057cfa886fba`。

仍未改动的非缺陷性 P2：label 前缀混用、13 个含空格 label、`inputenc`/`enumerate` 清理。
