# Topics in Transcendental Algebraic Geometry

[PDF](topics-transcendental-algebraic-geometry.pdf) · [返回书目](../README.md)

## 书目信息与内容简介

| 项目 | 书目信息 |
|---|---|
| 书名 | Topics in Transcendental Algebraic Geometry |
| 作者或编者 | Phillip Griffiths 主编 |
| 出版社或来源 | Princeton University Press |
| 版次与年份 | 1984 年版 |
| 丛书或卷次 | Annals of Mathematics Studies 106 |
| ISBN | 0-691-08335-5（精装）、0-691-08339-8（平装） |
| 印次 | 未注明 |

各篇从复代数簇的周期积分和 Hodge 结构出发，讨论这些数据在簇的变形中如何变化，以及能从周期映射恢复哪些几何信息。

*LaTeX 高保真重排版 / high-fidelity LaTeX retypeset* — ed. Phillip Griffiths, Annals of Mathematics Studies No. 106, Princeton University Press, 1984

本目录是 **latex-remake（LaTeX 书籍重排合集）** 的一个子项目，对 *Topics in Transcendental Algebraic Geometry*（AM-106）作 LaTeX 高保真重排。全书前置页 i–viii、半标题页 1–2 与第 I–XVII 章正文 3–316 页均逐页对照原书校订；数学变量用斜体，集合隶属统一为 ∈ / ∉，原印异文照录并在审阅记录中说明。无翻译，不改动正文、公式、编号与引用。

This directory is part of the **latex-remake (LaTeX book retypesetting collection)**: a high-fidelity LaTeX retypesetting of *Topics in Transcendental Algebraic Geometry* (AM-106). Front matter, half-title and Chapters I–XVII were proofread page by page against the scan; mathematical variables are italic and set membership is rendered as ∈ / ∉. No translation or alteration of the original content.

## 编译 / Compilation

```bash
xelatex main.tex && xelatex main.tex && xelatex main.tex && xelatex main.tex
```

入口 `main.tex`，文档类 `ttag.cls`；正文分 `front/` 与 `chapters/chap01–17.tex`，不依赖外部图片。源文件为无 BOM 的 UTF-8、CRLF 行尾。

## 目录结构 / Structure

```
topics-transcendental-algebraic-geometry/
├── main.tex / ttag.cls
├── front/            # 丛书页、扉页、版权页、目录、引言
├── chapters/         # chap01–chap17.tex
└── topics-transcendental-algebraic-geometry.pdf   # 最终校样 / final proof
```

构建产物与 OCR 转储（原书 PDF、MinerU / PaddleOCR 输出、逐页裁片）不随仓库分发。

## 许可 / License

原书版权归 Princeton University Press 及各位作者所有；本重排稿为非官方学习用途，请遵守出版方的使用条款。
The original work is copyright Princeton University Press and the respective authors; this retypeset edition is for study use, subject to the publisher's terms.
