# Cohomology of Sheaves（层上同调）

*LaTeX 重排版* — 高保真重排 / high-fidelity LaTeX retypeset

本目录是 **latex-remake（LaTeX 书籍重排合集）** 的一个子项目。

---

## 项目简介 / Project Introduction

本目录是 **latex-remake（LaTeX 书籍重排合集）** 中的一本：对 Birger Iversen 的
《Cohomology of Sheaves》（Universitext, Springer-Verlag, 1986）的 LaTeX 高保真重排。
我们忠实于原书版式与内容，仅以 LaTeX 重新排版，不改动任何正文、公式、编号与引用。

This directory is part of the **latex-remake (LaTeX book retypesetting collection)**: a
high-fidelity LaTeX retypesetting of *Cohomology of Sheaves* by Birger Iversen
(Universitext, Springer-Verlag, 1986). We stay faithful to the original layout and
content, re-typesetting it in LaTeX without altering any text, formulas, numbering,
or references.

原书以打字机体排印，陈述（定理/命题/引理/定义…）与编号公式**共享同一计数器、按节
重启、印裸节号**（如 "Proposition 2.8"、页边公式号 "8.2"），公式号置于**左页边**
（`leqno` 体例）。本重排以自定义文档类 `iversen.cls` 复刻了这套编号与版面体系。

The original was printed in a typewriter face, with statements (theorems, propositions,
lemmas, definitions, ...) and numbered equations **sharing a single counter, reset per
section and printed as bare section numbers** (e.g. "Proposition 2.8", margin equation
numbers such as "8.2" on the **left margin**, `leqno` style). A custom document class
`iversen.cls` reproduces this numbering and page layout.

---

## 成品 PDF / Final PDF

本书最终编译 PDF 为 [`main.pdf`](main.pdf)，随源码一并分发，可直接在 GitHub 页面打开阅读；其余构建产物（`*.aux`、`*.log` 等）不随仓库分发。
The final compiled PDF is [`main.pdf`](main.pdf), distributed alongside the sources for direct reading on GitHub. Other build artifacts are not distributed.

---

## 项目特点 / Project Features

- **忠实原书**：正文、公式、编号、习题与文献表严格遵从原版；原书排印笔误一律照录，不做无声修正
- **裸编号体系复刻**：陈述与编号公式共享计数器、按节重启、公式号左页边（`leqno`）；含原书自身的跳号与 "2.6°/2.7°" 式特殊编号
- **完整的超链接支持**：全书交叉引用逐条链接化——1120 个可点击内部链接，目录、陈述引用、公式引用与页码引用均可跳转；PDF 书签 102 条
- **图形全部重绘**：交换图、三角形与八面体图以 `tikz-cd` 原生重绘，无位图
- **可复现构建**：357 页成品、0 编译错误、0 未定义引用、0 overfull

- **Faithful to the source**: text, formulas, numbering, exercises and the bibliography
  strictly follow the original; misprints in the original are reproduced verbatim, not
  silently corrected
- **Bare numbering reproduced**: statements and numbered equations share one counter,
  reset per section, with margin equation numbers on the left (`leqno`); the book's own
  skipped numbers and special "2.6°/2.7°" numbering are preserved
- **Full hyperlink support**: every cross-reference is linked — 1120 clickable internal
  links; TOC, statement, equation and page references all jump; 102 PDF bookmarks
- **All figures redrawn**: commutative diagrams, triangles and octahedra are natively
  redrawn with `tikz-cd`; no bitmaps
- **Reproducible build**: 357 pages, 0 LaTeX errors, 0 undefined references, 0 overfull

---

## 编译方法 / Compilation Instructions

本项目使用 XeLaTeX 编译器。交叉引用与书签需要多轮编译，建议通过 `latexmk` 自动完成：

This project uses the XeLaTeX compiler. Cross-references and bookmarks require multiple
passes; `latexmk` is recommended:

```bash
# 基础编译（三遍）/ basic (three passes)
xelatex main.tex
xelatex main.tex
xelatex main.tex

# 一键编译 / one-shot
latexmk -xelatex main.tex
```

### 编译环境要求 / Environment Requirements

- TeX Live 2023 或更高版本 / TeX Live 2023 or later
- 依赖宏包：`geometry`、`fontspec`、`unicode-math`、`fancyhdr`、`titlesec`、`tikz-cd`、`hyperref`
  / Required packages: `geometry`, `fontspec`, `unicode-math`, `fancyhdr`, `titlesec`,
  `tikz-cd`, `hyperref`（TeX Live 均自带 / all bundled with TeX Live）

---

## 项目结构 / Project Structure

```
iversen-cohomology-of-sheaves/
├── iversen.cls        # 自定义文档类（编号体系与版面） / custom class
├── main.tex
├── front/  (3 个 .tex)   # 扉页、导言、目录 / title pages, introduction, contents
├── chapters/  (11 个 .tex) # 正文 11 章 / the eleven chapters
└── back/   (1 个 .tex)   # 文献表 / bibliography
```

> 说明：除 `main.pdf` 外的构建产物（`*.aux` 等）不随仓库分发；原书扫描件亦不包含在内。
> Note: build artifacts (`*.pdf`, `*.aux`, ...) are not distributed; the scanned original
> is not included either.

---

## 贡献指南 / Contributing

我们非常欢迎任何形式的贡献！若在阅读中发现排版错误、印刷错误、内容疏漏或可改进之处，请通过以下方式参与：

We warmly welcome contributions of any kind! If you find typesetting errors, typos, omissions or improvements, please contribute via:

1. 提交 GitHub Issue 详细描述问题 / Submit a GitHub Issue describing the problem
2. Fork 本仓库，修改后提交 Pull Request / Fork and submit a Pull Request
3. 发送邮件至 vesperazephyr2006@gmail.com

---

## 许可证 | License

本作品采用 **CC BY-NC-SA 4.0 国际许可证** 授权。

This work is licensed under the **CC BY-NC-SA 4.0 International License**.

[![CC BY-NC-SA 4.0](https://licensebuttons.net/l/by-nc-sa/4.0/88x31.png)](https://creativecommons.org/licenses/by-nc-sa/4.0/)

您可以自由地：**分享**（复制、发行本作品）与 **改编**（二次创作），但须遵守：

You are free to **Share** (copy and redistribute) and **Adapt** (remix, transform), subject to:

- **署名 (Attribution)**：给出适当署名，提供许可证链接，并标明是否改动
- **非商业性 (NonCommercial)**：不得将本作品用于商业目的
- **相同方式共享 (ShareAlike)**：二次创作须采用相同许可证分发

完整许可证文本见本目录 `LICENSE` 文件。

Full license text: see the `LICENSE` file in this directory.

> 如果您愿意支持本项目持续制作更多高质量数学教材的重排与中文翻译，请参见仓库顶层 README 的 **「支持作者 / Support the Authors」** 一节：`../README.md#支持作者--support-the-authors`。

---

## 免责声明 / Disclaimer

本项目为**非官方**重排，仅供学习与研究交流使用。原书《Cohomology of Sheaves》的
著作权归 **Birger Iversen** 与 **Springer-Verlag** 所有。若需引用原书内容，请查阅
Springer 的正式出版物。

This is an **unofficial** retypesetting for study and research purposes only. The
copyright of the original book *Cohomology of Sheaves* belongs to **Birger Iversen**
and **Springer-Verlag**. Please refer to the official Springer publication when citing
the original work.

---

## 致谢 / Acknowledgments

- 由衷感谢《Cohomology of Sheaves》的原作者 **Birger Iversen** 写下这部著作。
- 感谢所有为本子项目贡献力量与建议的数学爱好者。

- Sincere thanks to **Birger Iversen** for writing *Cohomology of Sheaves*.
- Thanks to all mathematics enthusiasts who contributed to this sub-project.
