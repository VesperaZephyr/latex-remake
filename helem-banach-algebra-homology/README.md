# The Homology of Banach and Topological Algebras

原作者：A. Ya. Helemskii。1989 年英文版 LaTeX 重排源码。

## 源码结构

从 [main.tex](main.tex) 进入。front/ 存放卷首，chapters/ 存放正文、附录及后记，back/ 存放参考文献和索引。

## 编译

在本目录使用 TeX Live 的 XeLaTeX。

```sh
xelatex main.tex
xelatex main.tex
```

生成文件为 main.pdf。

---

## 成品 PDF / Final PDF

本书最终编译 PDF 为 [`main.pdf`](main.pdf)，随源码一并分发，可直接在 GitHub 页面打开阅读；其余构建产物（`*.aux`、`*.log` 等）不随仓库分发。
The final compiled PDF is [`main.pdf`](main.pdf), distributed alongside the sources for direct reading on GitHub. Other build artifacts are not distributed.
