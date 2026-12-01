# Class Field Theory（类域论，中文译本）

*LaTeX 中文译本 / Chinese LaTeX translation* — J. S. Milne, *Class Field Theory*, v4.03 (2020-08-06)

本目录是 **latex-remake** 中的中文译本子项目。与合集中其余「不翻译、忠实重排」的英文项目不同，本目录收录的是中文非官方译本，特此说明。

---

## 项目简介 / Project Introduction

以 J. S. Milne《Class Field Theory》v4.03 为底本的中文 LaTeX 译本。2026 年 11 月完成全书逐页审阅，并按审阅结论回填修订：恢复漏排的上同调定义与交换图、订正 Dedekind 定理底环及多处映射方向、补齐目录书签与内部引用、补全书目与名词索引。修订稿共 277 页。

This is an unofficial Chinese LaTeX translation of J. S. Milne's *Class Field Theory* v4.03. A full-book review in November 2026 led to restored diagrams, corrected statements and references, and completed indexes and bookmarks. The revised edition has 277 pages.

---

## 项目特点 / Project Features

- **全书审阅后修订**：正文、公式、图表、脚注、习题逐项对读，修订直接落在活动源码中
- **完整导航**：目录、定理编号、书目回链与名词索引均为可点击链接
- **原生矢量图**：交换图用 `tikz-cd` / `quiver` 排版，不依赖位图
- **独立编译**：所需 `.cls`、`.sty`、`.bib` 与封面照片均在本目录内

- **Reviewed and revised**: the whole book was checked unit by unit; fixes were applied to the active sources
- **Full navigation**: clickable contents, theorem numbers, bibliography back-references and index
- **Vector diagrams**: commutative diagrams drawn with `tikz-cd` / `quiver`
- **Self-contained**: all class, style and bibliography files plus the cover photo are included

---

## 编译方法 / Compilation Instructions

```bash
xelatex main.tex
biber main
xelatex main.tex
texindy -M texindy -I xelatex -C utf8 main.idx
xelatex main.tex
xelatex main.tex
```

需要 TeX Live 2023 或更新版本，以及 `ctex`、`quiver`、`imakeidx`、`biblatex` 等宏包。编译时需启用 `shell-escape`（若希望 `imakeidx` 自动调用 `texindy`）。

Requires TeX Live 2023 or later with `ctex`, `quiver`, `imakeidx` and `biblatex`. Enable `shell-escape` if `imakeidx` should call `texindy` automatically.

---

## 目录结构 / Project Structure

```
milne-class-field-theory/
├── README.md                         # 本说明 / this file
├── main.tex                          # 主文件 / entry point
├── AJbook.cls, mycommand.sty, myarrows.sty
├── font-setup-open.tex, titles-setup.tex
├── cover.tex, coverpage.tex, frontmatter.tex, intro.tex
├── chI.tex … chVIII.tex              # 正文 / chapters
├── references.bib
├── milne-original-cover-photo.jpg    # 封面照片 / cover artwork
└── milne-class-field-theory-cn.pdf   # 最终编译 PDF / compiled PDF
```

---

## 贡献指南 / Contributing

发现译误或排版问题欢迎提交 GitHub Issue 或 Pull Request。

Issues and pull requests for translation or typesetting fixes are welcome.

---

## 许可 / License

原书版权归 J. S. Milne 所有；本中文译本为非官方学习用途，请遵守原作者的使用条款。
The original work is copyright J. S. Milne; this unofficial Chinese translation is for study use, subject to the author's terms.
