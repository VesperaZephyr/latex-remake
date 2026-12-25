# Algebraic Topology

[PDF](spanier-algebraic-topology.pdf) · [返回书目](../README.md)

## 书目信息与内容简介

| 项目 | 书目信息 |
|---|---|
| 书名 | Algebraic Topology |
| 作者或编者 | Edwin H. Spanier |
| 出版社或来源 | Springer-Verlag |
| 版次与年份 | 1966 年初版，Springer 重印本 |
| 丛书或卷次 | 未列丛书 |
| ISBN | 978-0-387-94426-5（Springer 精装本） |
| 印次 | 未注明 |
| 书目来源 | [查看版本信息](https://doi.org/10.1007/978-1-4684-9322-1) |

从同伦、覆盖空间与基本群入手，建立同调和上同调理论。乘积、对偶与同伦群提供了区分空间和研究连续映射的进一步手段。

*LaTeX 高保真重排版 / high-fidelity LaTeX retypeset* — Edwin H. Spanier, First Corrected Springer Edition (1989 printing; original McGraw-Hill 1966)

本目录是 **latex-remake（LaTeX 书籍重排合集）** 的一个子项目，对 Spanier《Algebraic Topology》作 LaTeX 高保真重排。底本为 544 物理页扫描件（印刷正文 1–528 对应物理页 17–544），前 16 页为卷首与导论分隔页。正文为英文原文，节内陈述、示例与各组习题沿用原印裸号；有号与无号公式按原图区分，原印存疑处照录。无翻译、无内容改动。

This directory is part of the **latex-remake (LaTeX book retypesetting collection)**: a high-fidelity LaTeX retypesetting of Spanier's *Algebraic Topology*, based on the First Corrected Springer Edition (544 scanned pages; printed pp. 1-528 = physical pp. 17-544). The text remains in English; statements, examples and exercise groups keep their original numbering, and doubtful readings are transcribed as printed.

## 编译 / Compilation

```bash
latexmk -xelatex -outdir=build main.tex
```

入口 `main.tex` 依次 `\input` 目录 `tex/` 下的 93 个 `.tex` 文件；使用 TeX Gyre Termes 与 `fontspec`、`amsmath`、`tikz-cd`、`xparse` 等宏包。唯一外部图片为 `tex/front-device.png`。源文件为 UTF-8 无 BOM、LF 行尾。

## 目录结构 / Structure

```
spanier-algebraic-topology/
├── main.tex                 # 入口 / entry point
├── tex/                     # 卷首、导论、九章正文、习题与索引
└── spanier-algebraic-topology.pdf   # 最终校样 / final proof
```

构建产物（`build/` 下的 `*.aux`、`*.log`、`*.xdv`、中间 PDF 等）、底本扫描与 OCR 转储不随仓库分发。

## 许可 / License

原书版权归 Springer 及 Edwin H. Spanier 所有；本重排稿为非官方学习用途，请遵守出版方的使用条款。
The original work is copyright Springer and Edwin H. Spanier; this retypeset edition is for study use, subject to the publisher's terms.
