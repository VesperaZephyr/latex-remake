# Hodge Cycles, Motives, and Shimura Varieties

*LaTeX 高保真重排版 / high-fidelity LaTeX retypeset* — P. Deligne, J. S. Milne, A. Ogus & K.-y. Shih, 1982 / corrected printing 1989

本目录是 **latex-remake（LaTeX 书籍重排合集）** 的一个子项目，对《Hodge Cycles, Motives, and Shimura Varieties》（Princeton University Press / IHES，1982；1989 修订印刷）作 LaTeX 高保真重排，忠实于原书版式与内容，不翻译、不改动正文、公式、编号与引用。

This directory is part of the **latex-remake (LaTeX book retypesetting collection)**: a high-fidelity LaTeX retypesetting of *Hodge Cycles, Motives, and Shimura Varieties*, faithful to the original layout and content, without translation or alteration of text, formulas, numbering or references.

## 编译 / Compilation

```bash
xelatex main.tex && xelatex main.tex
```

需要 XeLaTeX、`unicode-math`、`babel` 与 `tikz-cd`；图片底稿位于 `review/plates/`（封面与版权页）与 `review/diagrams/`。

## 目录结构 / Structure

```
deligne-hodge-cycles-motives-shimura/
├── main.tex                  # 入口 / entry point
├── front.tex / introduction.tex / notation.tex / back.tex
├── generated/                # 六篇文章的正文入口 / article inputs
├── review/pages/             # 逐页转录 / per-page transcription
├── review/diagrams/          # 交换图与图示 / diagrams
├── review/plates/            # 编译所需底本图版 / required plates
└── deligne-hodge-cycles-motives-shimura.pdf   # 最终校样 / final proof
```

最终 PDF 为 `deligne-hodge-cycles-motives-shimura.pdf`；构建产物（`*.aux`、`*.log`、`*.xdv` 等）与 OCR 转储不随仓库分发。

## 许可 / License

原书版权归 Springer 及各位作者所有；本重排稿为非官方学习用途，请遵守出版方的使用条款。
The original work is copyright Springer and the respective authors; this retypeset edition is for study use, subject to the publisher's terms.
