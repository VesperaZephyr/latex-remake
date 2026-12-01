# Schémas en groupes I（SGA1，中文译本）

*LaTeX 中文译本 / Chinese LaTeX translation* — A. Grothendieck, *Séminaire de Géométrie Algébrique du Bois Marie*, Vol. 1

本目录是 **latex-remake** 中的中文译本子项目。与合集中其余「不翻译、忠实重排」的英文项目不同，本目录收录的是中文译本，特此说明。

---

## 项目简介 / Project Introduction

SGA1《群概形》的中文 LaTeX 译本，涵盖 Exposé I–XIII（原书缺 Exposé VII）。以 Springer《Lecture Notes in Mathematics》第 224 卷 (1971) 及 arXiv:math/0206203v2 为底本。2026 年 11–12 月完成全书审阅与修订：订正公式编号、跨卷引用、脚注与术语/记号索引，并复核目录与书签落点。

A Chinese LaTeX translation of SGA1 (*Schémas en groupes*), Exposés I–XIII (Exposé VII is absent in the source). Based on LNM 224 (1971) and arXiv:math/0206203v2. A full review in late 2026 corrected equation numbers, cross-references, footnotes and both indexes, and verified the bookmarks.

---

## 项目特点 / Project Features

- **分节独立编号**：每个 Exposé 使用独立的 `refsection`，与原书一致
- **双索引**：术语索引用 `truexindy`，记号索引用 `makeindex`
- **完整导航**：目录、定理编号、文献回链与索引页码均可点击
- **原生矢量图**：交换图用 `tikz-cd` 排版

- **Per-exposé numbering**: each Exposé uses its own `refsection`, as in the original
- **Two indexes**: terminology via `truexindy`, notation via `makeindex`
- **Full navigation**: clickable contents, theorem numbers, citations and index pages
- **Vector diagrams**: commutative diagrams drawn with `tikz-cd`

---

## 编译方法 / Compilation Instructions

```bash
xelatex -shell-escape main.tex
biber main
xelatex -shell-escape main.tex
makeindex notations.idx
xelatex -shell-escape main.tex
xelatex -shell-escape main.tex
```

需要 TeX Live 2023 或更新版本，以及 `ctex`、`stmaryrd`、`tikz-cd`、`imakeidx`、`biblatex` 等宏包。术语索引由 `imakeidx` 调用 `truexindy` 自动生成。

Requires TeX Live 2023 or later with `ctex`, `stmaryrd`, `tikz-cd`, `imakeidx` and `biblatex`; `imakeidx` invokes `truexindy` for the terminology index.

---

## 目录结构 / Project Structure

```
sga1/
├── README.md                    # 本说明 / this file
├── main.tex                     # 主文件 / entry point
├── front.tex                    # 卷首 / front matter
├── expose01.tex … expose13.tex  # 各讲（无 expose07）/ exposés
├── AJbook.cls, mycommand.sty, myarrows.sty
├── font-setup-open.tex, titles-setup.tex
├── references.bib
└── sga1-cn.pdf                  # 最终编译 PDF / compiled PDF
```

---

## 贡献指南 / Contributing

发现译误或排版问题欢迎提交 GitHub Issue 或 Pull Request。

Issues and pull requests for translation or typesetting fixes are welcome.

---

## 许可 / License

原书版权归 A. Grothendieck 及 Springer / 法国数学会所有；本中文译本为非官方学习用途，请遵守原作者与出版方的使用条款。
The original work is copyright A. Grothendieck and Springer / SMF; this unofficial Chinese translation is for study use, subject to their terms.
