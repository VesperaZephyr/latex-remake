# Introduction to Commutative Algebra

[PDF](main.pdf) · [返回书目](../README.md)

## 书目信息与内容简介

| 项目 | 书目信息 |
|---|---|
| 书名 | Introduction to Commutative Algebra |
| 作者或编者 | M. F. Atiyah、I. G. Macdonald |
| 出版社或来源 | Addison-Wesley |
| 版次与年份 | 1969 年初版 |
| 丛书或卷次 | Addison-Wesley Series in Mathematics |
| ISBN | 0-201-00361-9 |
| 印次 | 未注明 |

以素理想和局部化为起点，研究模、整扩张、准素分解和完备化。书中的习题承接正文，逐步引出赋值环和维数理论。

*LaTeX 重排版* — 高保真重排 / high-fidelity LaTeX retypeset

本目录是 **latex-remake（LaTeX 书籍重排合集）** 的一个子项目。

---

## 项目简介 / Project Introduction

本目录是 **latex-remake（LaTeX 书籍重排合集）** 中的一本：对经典数学教材《Introduction to Commutative Algebra》的 LaTeX 高保真重排。我们逐句对照原书重排，校正录入偏差，并以编者注标明原书明显的印刷笔误；正文、公式、编号与引用均以原书为准。

This directory is part of the **latex-remake (LaTeX book retypesetting collection)**: a high-fidelity LaTeX retypesetting of the classic textbook *Introduction to Commutative Algebra*. The text was checked sentence by sentence against the original scan; transcription deviations were corrected and obvious misprints in the source are flagged with editor's notes. Text, formulas, numbering and references follow the original book.

---

## 项目特点 / Project Features

- **对照原书校正**：版式、公式、定理编号、习题安排均严格遵从原版；录入偏差已修正，原书笔误以 `〔编者注〕` 脚注指出
- **专业 LaTeX 排版**：数学公式清晰锐利，选用与原书风格相近的现代字体
- **优化的阅读体验**：行距与页边距经仔细调整，适合屏幕阅读与打印
- **完整的超链接支持**：目录、引用、定理编号、索引页码均为可点击链接
- **开源**：所有 LaTeX 源以 CC BY-NC-SA 4.0 国际许可证托管，可自由获取与改进

- **Checked against the source**: layout, formulas, theorem numbering and exercise arrangement follow the original; transcription deviations were corrected and source misprints are flagged in `〔编者注〕` footnotes
- **Professional LaTeX typesetting**: crisp and sharp mathematical formulas with modern fonts
- **Optimized reading experience**: carefully adjusted line spacing and margins for screen and print
- **Full hyperlink support**: table of contents, citations, theorem numbers and index page numbers are clickable
- **Open source**: all LaTeX source is hosted under the CC BY-NC-SA 4.0 International License

---

## 编译方法 / Compilation Instructions

本项目使用 XeLaTeX 编译器。建议通过 `latexmk` 自动完成多轮编译：

This project uses the XeLaTeX compiler. We recommend `latexmk` for multiple passes:

```bash
# 推荐顺序 / recommended sequence
xelatex main.tex
makeindex main.idx
xelatex main.tex
xelatex main.tex

# 一键编译 / one-shot
latexmk -xelatex main.tex
```

### 编译环境要求 / Environment Requirements

- TeX Live 2023 或更高版本 / TeX Live 2023 or later
- 已安装 ctex 宏包（中文支持）/ ctex package installed (Chinese support)
- 已安装 amsmath、amssymb、graphicx 等常用数学与图形宏包

---

## 项目结构 / Project Structure

```
atiyah-macdonald/
├── chapter01-exercises.tex
├── chapter01.tex
├── chapter02-exercises.tex
├── chapter02.tex
├── chapter03-exercises.tex
├── chapter03.tex
├── chapter04-exercises.tex
├── chapter04.tex
├── chapter05-exercises.tex
├── chapter05.tex
├── chapter06-exercises.tex
├── chapter06.tex
├── chapter07-exercises.tex
├── chapter07.tex
├── chapter08-exercises.tex
├── chapter08.tex
├── chapter09-exercises.tex
├── chapter09.tex
├── chapter10-exercises.tex
├── chapter10.tex
├── chapter11-exercises.tex
├── chapter11.tex
├── introduction.tex
├── main.tex
├── main.pdf
└── math-font-allowlist.tsv
```

> 说明：上表为源码与成品 PDF 概要；被 `\includegraphics` 实际引用的插图（如 `figs/`、`figures/`）一并纳入。除 `main.pdf` 外的构建产物（`*.aux`、`*.log` 等）不随仓库分发。

---

### 编者注 / Editor's notes

凡以 **〔编者注〕** 开头的脚注均为重排版所加，用于指出原书明显的印刷笔误；其余脚注为原书自带。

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

## 致谢 / Acknowledgments

- 由衷感谢《Introduction to Commutative Algebra》的原作者 **M. F. Atiyah & I. G. Macdonald** 写下这部著作。
- 感谢所有为本子项目贡献力量与建议的数学爱好者。

- Sincere thanks to **M. F. Atiyah & I. G. Macdonald** for writing *Introduction to Commutative Algebra*.
- Thanks to all mathematics enthusiasts who contributed to this sub-project.
