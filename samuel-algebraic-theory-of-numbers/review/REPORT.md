# Samuel《Algebraic Theory of Numbers》重排终审

## 重排

采用工作区内 Pierre Samuel 著、Allan J. Silberger 英译、Hermann 出版的 1970 年印刷本。106 页底本的 SHA-256 为 f91776324a561f5e1e58c7d08eb40cfa37b3b12b81f94a72ff50c4f82b83da67。以原书页图裁定印文，OCR 用于检索和找页。采用 latex-book-retypeset 技能的正文对读、数学字体、交叉引用和成品验收流程，上游版本为 ed6f5d1a8f9a0e1d5cd989532d98a3b14997f566。106 页原书与 105 页冻结校样连续双向对读，校样 SHA-256 为 c811bac9019cb476624bff3da0647e23728eef16b7a1c0e5d354e80e3e0bba5d。

终稿共 **105 个 PDF 物理页**，止于印刷页 109，SHA-256 为 c31b9460027af07f203438d3729533e18ae77696002a8cb89f5619b59337115e。六章从印刷页 13、27、46、53、68、86 起，补编、习题、书目和索引始于 94、97、106、108。正文采用自然分页，原书印刷页 26 的结束段接在终稿印刷页 25。第 II 章附录从印刷页 44 起，该页沿用原印的 §2.9 页眉。§4.3 的 Hermite 定理、证明与脚注同页，§6.4 定理 1 的引句与两项结论同页。扉页保留原扫描的 Hermann 标志。矩阵、阵列及展开式按数学内容排印。[终稿 PDF](../main.pdf) · [LaTeX 入口](../main.tex) · [原书与成品页码对照](page-map.tsv)

## 审阅

| 分部 | 原书范围 | 逐页对读记录 |
|---|---|---|
| 卷首、补编、习题、书目与索引 | 物理页 1–9、91–106 | 25 页。核对书前各部分、补编 12 条有号公式、全分部 5 组无号行间式、习题条件及子问、参考文献和索引。[逐页台账](closure-front-back.tsv) · [审阅说明](closure-front-back.md) |
| 第 I、II 章及附录 | 印刷页 13–45 | 33 页。49 条有号数学项、34 组无号行间式。恢复原印行内编号及成组推导，修正 \(p^{s-1}\) 上标和一般环 \(R\) 的字体。[逐项台账](closure-I-II.tsv) · [审阅说明](chapters-I-II.md) |
| 第 III、IV 章及附录 | 印刷页 46–67 | 22 页。39 条有号公式、28 组无号行间式。复核 §3.4 公式组、Hermite 体积脚注及定理、推论和情形的引用。[逐项台账](closure-III-IV.tsv) · [审阅说明](chapters-III-IV.md) |
| 第 V、VI 章 | 印刷页 68–93 | 26 页。21 条有号公式、63 组无号行间式。核对§5.3 的两处同号公式、分块行列式、二次互反律、Frobenius 同余及三次域例。[逐项台账](closure-V-VI.tsv) · [审阅说明](chapters-V-VI.md) |

- 逐题复核 57 道习题和 68 个子题的编号、条件和跨页接续。57 个题号锚点均与成品对应。补齐习题的子题回指、复习题末尾说明及三次域例章际引用。[原书逐题清单](closure-exercises.tsv) · [成品习题落点](exercise-pdf-anchors.tsv) · [卷首卷末公式台账](closure-displays-front-back.tsv)
- 六处正文脚注和一处书目星号注均核对标记、注体及跳转。各章原书核得的 71 处 Q.E.D. 均出现在终稿。单独右齐标记与相邻证明的接续另行复查。[脚注及证毕记录](closure-footnotes-proof.md)
- 四栏索引的 133 个词条和 138 个定位逐项核查。35 个章节目标和一处补编目标均落在相应标题。正文语义按整书审阅深度抽核，并扩查判别式理想的两种原印节号。[索引审阅](index.md) · [全部索引定位](index-inventory.tsv)
- 行内及行间普通变量使用数学斜体。字母表、算子和语义正体经严格审计，630 个出现位置各有判定，按文件、行、配置合并为 525 条。对 9 个分部保留 18 个终稿裁样。英文全角标点扫描发现待转换项 0。[正体例外及理由](math-font-allow.tsv) · [终稿数学字形图证](evidence/glyphs/typography-samples.tsv)

## 终稿验收

- 采用工程入口 latexmk main.tex 和 LuaLaTeX。独立空目录构建与终稿的 105 页渲染、文字、页码、内部链接、书签、命名目标及 .aux、.toc、.out 一致。编译日志无错误、未定义引用、重复目标、缺字或版心溢出。15 个原工程源文件通过 UTF-8 无 BOM 与逐文件换行格式核对。[独立重建对账](closure-build-checks.json)
- 338 项编号一致。453 个 LaTeX 标签均可解析，1,022 项源码引用无缺失，1,111 个成品 PDF 链接逐个核查为有效 GoTo，实测文字颜色全部为 RGB (0,0,178)。剩余扫描候选包含原印列举、外部书章号、索引记法及已链接的跨行文字。[统计](checks.json) · [成品链接](pdf-links.tsv) · [裸引用处置](closure-literal-references.tsv)
- 55 处目录页码及 66 条书签核到可见标题。全部目录项与对应书签共用实际标题锚点，书签落点在标题首行上方 0.30–3.20 pt。通览全 105 页，再打开重分页及修订涉及的实际页图。[目录](pdf-contents.tsv) · [书签视口](bookmark-landing-check.tsv) · [第 II 章附录首页](evidence/closure/final-page-040.png) · [第 VI 章定理页](evidence/closure/final-page-088.png)

## 原印疑误与复原依据

§2.7 三项式推导的常数项疑漏 \(n^n\)，补编 (7)、(8)、(12) 三处内层下标沿用可辨印文，习题 V.9(b) 的 4 503 保留原有空格。分章说明给出推导所需写法，并记录少数沿用的有据校改。回指编号与所指正文冲突处保留其印刷编号，链接通向内容相符的对象。译者序题词的磨损处依原图字形和语境复原。印刷页 70 的受损上标按首一整依赖方程复原为 \(n\)。[题词及卷末疑误](closure-front-back.md) · [第 V–VI 章说明](chapters-V-VI.md)

在工程目录运行 python -X utf8 review/verify_samuel.py 与 python -X utf8 review/audit_index.py 可复验目录、条目、页码及 PDF 落点。[成品核验脚本](verify_samuel.py) · [索引核验脚本](audit_index.py)
