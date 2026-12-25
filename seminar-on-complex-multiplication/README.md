# Seminar on Complex Multiplication

[PDF](seminar-on-complex-multiplication.pdf) · [返回书目](../README.md)

## 书目信息与内容简介

| 项目 | 书目信息 |
|---|---|
| 书名 | Seminar on Complex Multiplication |
| 作者或编者 | A. Borel、S. Chowla、C. S. Herz、K. Iwasawa、J.-P. Serre |
| 出版社或来源 | Springer-Verlag |
| 版次与年份 | 1966 年版，源自 1957–1958 年讨论班 |
| 丛书或卷次 | Lecture Notes in Mathematics (LNM) 21 |
| ISBN | 978-3-540-03604-3 |
| 印次 | 未注明 |
| 书目来源 | [查看版本信息](https://doi.org/10.1007/BFb0091550) |

从椭圆函数的周期格和额外自同态出发，讨论具有复乘的椭圆曲线如何产生虚二次域的阿贝尔扩张。

*LaTeX 高保真重排 / high-fidelity LaTeX retypeset* — A. Borel, S. Chowla, C. S. Herz, K. Iwasawa & J.-P. Serre, Lecture Notes in Mathematics 21, Springer-Verlag (1966)

本目录是 **latex-remake（LaTeX 书籍重排合集）** 的一个子项目。

---

## 项目简介 / Project Introduction

本书是 1966 年 Springer《Lecture Notes in Mathematics》第 21 卷的高保真 LaTeX 重排，忠实于原书的分章页码、公式编号与引文。2026 年 12 月完成全书逐页审阅与校勘：恢复卷首与卷末的丛书说明、原目录八项、章节内嵌书目，订正正文符号与多处分式、矩阵和求和式，并按 1966 年扫描图像逐条复核 26 处印本疑误（保留原印读法、以页脚校勘注给出订正）。成品 74 页。

A high-fidelity LaTeX retypeset of LNM 21 (1966), preserving the original per-chapter pagination, equation numbers and citations. A full review in December 2026 restored front/back matter, corrected mathematical notation and formulas, and documented 26 printing errors as editorial footnotes. The final PDF has 74 pages.

---

## 项目特点 / Project Features

- **chapters 独立分页**：沿用原书 I–VIII 章的章内页码格式
- **原生矢量图**：第 II 章基本域用 TikZ 重绘，封面与版权页图像取自底本
- **可点击导航**：目录、章名、引文、书签及注释落点均可跳转
- **校勘注**：印本疑误保留原印文字，订正置于英文 `Editorial note` 脚注

- **Per-chapter pagination**: the original I–VIII chapter page numbering is preserved
- **Vector artwork**: the fundamental domain is drawn with TikZ; cover and imprint are from the source scan
- **Full navigation**: clickable contents, chapters, citations, bookmarks and notes
- **Editorial notes**: printed errors are retained with corrections in English footnotes

---

## 编译方法 / Compilation Instructions

```bash
xelatex -interaction=nonstopmode -halt-on-error main.tex
biber main
xelatex main.tex
xelatex main.tex
```

需要 TeX Live 2023 或更新版本，以及 `ctex`、`babel`（英语/德语/法语）、`biblatex`（`biber`）、`tikz`、`pdfpages`、`hyperref` 等宏包。编译入口为 `book/` 中的 `main.tex`；上传版将 `book/` 的内容置于本目录根部。

Requires TeX Live 2023 or later with `ctex`, `babel` (English/German/French), `biblatex`/`biber`, `tikz`, `pdfpages` and `hyperref`. The entry point is `main.tex`.

---

## 目录结构 / Project Structure

```
seminar-on-complex-multiplication/
├── README.md                        # 本说明 / this file
├── main.tex                         # 主文件 / entry point
├── frontmatter.tex, backmatter.tex, series-notices.tex
├── chapters/ch01.tex … ch08.tex     # 八章正文 / chapters I–VIII
├── figures/                         # 基本域图与底本图像 / artwork
├── refs.bib
└── seminar-on-complex-multiplication.pdf  # 最终编译 PDF / compiled PDF
```

---

## 贡献指南 / Contributing

发现排版或校勘问题欢迎提交 GitHub Issue 或 Pull Request。

Issues and pull requests for typesetting or editorial fixes are welcome.

---

## 许可 / License

原书版权归 Springer 及各位作者所有；本重排稿为非官方学习用途，请遵守出版方的使用条款。

本目录的 LaTeX 源码采用 **CC BY-NC-SA 4.0 国际许可证** 授权（**署名—非商业性—相同方式共享**）。完整许可证文本见本目录 `LICENSE` 文件。

The original work is copyright Springer and the respective authors. The LaTeX source in this directory is licensed under **CC BY-NC-SA 4.0** (Attribution–NonCommercial–ShareAlike); see `LICENSE` for the full text.
