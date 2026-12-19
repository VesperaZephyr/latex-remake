\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{iversen}[2026/11/16 v0.1 Retypeset class for B. Iversen,
  Cohomology of Sheaves (Universitext 1986)]

% ============================================================
% 基类：book（leqno = 编号公式号在左页边，与原书一致）
% ============================================================
\LoadClass[11pt]{book}
% \LoadClass 不传播 leqno；unicode-math 无参加载 amsmath，
% 故先给 amsmath 预传 leqno（amsmath 的 \tagsleft@true 才是左编号的开关），
% 再显式加载内核 leqno.clo 兜底
\PassOptionsToPackage{leqno}{amsmath}
\input{leqno.clo}

\RequirePackage{geometry}
\geometry{paperwidth=170mm, paperheight=244mm,
          hmargin=63pt, tmargin=62pt, bmargin=80pt,
          headheight=19pt, headsep=8pt, footskip=7pt}

% ============================================================
% 字体：正文/数学 = 默认 Computer Modern（Latin Modern）
% （2026-11-17 用户规定：不用打字机体，采用默认 CM 字体）
% 大标题 = TeX Gyre Termes（对应原书章头 Times 体）
% 扉页 = TeX Gyre Heros（对应原书 Helvetica）
% ============================================================
\RequirePackage{fontspec}
\newcommand\serifheadfont{\fontspec{TeX Gyre Termes}\selectfont}
\newcommand\sffont{\fontspec{TeX Gyre Heros}\selectfont}
% 前置部分大标题（Introduction / Bibliography 等，衬线，同原书；首页无页码）
\newcommand\frontchaphead[1]{%
  \clearpage\thispagestyle{empty}%
  \par\addvspace{18.3pt}%
  {\serifheadfont\fontsize{17.28pt}{22pt}\selectfont #1\par}%
  \addvspace{55pt}%
}

\RequirePackage{unicode-math}
\setmathfont{Latin Modern Math}
% 变量为 CM 默认斜体；算子名 \mathrm{...} 直立

% ============================================================
% 字号：正文 10.5pt / 行距 18.3pt（实测原书基线距 18.1-18.7pt）
% ============================================================
\renewcommand\normalsize{%
  \@setfontsize\normalsize{10.5pt}{18.3pt}%
  \abovedisplayskip=12pt plus 3pt minus 6pt
  \belowdisplayskip=12pt plus 3pt minus 6pt
  \abovedisplayshortskip=6pt plus 2pt
  \belowdisplayshortskip=7pt plus 2pt minus 2pt
  \smallskipamount=5pt plus 1pt minus 1pt
  \medskipamount=9pt plus 2pt minus 2pt
  \bigskipamount=18.3pt plus 4pt minus 4pt
}
\normalsize
\setlength{\parindent}{27pt}   % 原书段落首行缩进 27pt（实测）
\setlength{\parskip}{0pt}

% ============================================================
% 页码：外上角，无页眉线（原书无 running head）
% ============================================================
\RequirePackage{fancyhdr}
\pagestyle{fancy}
\fancyhf{}
\fancyhead[RO,LE]{\thepage}
\renewcommand{\headrulewidth}{0pt}
\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyhead[RO,LE]{\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
}

% ============================================================
% 编号体系：陈述与编号公式共享计数器 ivitem，按节重启，印裸号 sec.item
% ============================================================
\newcounter{ivitem}[section]
\renewcommand\theivitem{\arabic{section}.\arabic{ivitem}}
\renewcommand\thesection{\arabic{section}}
\renewcommand\thechapter{\Roman{chapter}}
% 终审（2026-11-20）：hyperref 锚点唯一化——\thesection/\theivitem 是裸号，
% 各章 section/item 同号会同名冲突；\\ref 链接化前必须给 hyperref 唯一锚名。
\renewcommand{\theHsection}{\arabic{chapter}.\arabic{section}}
\renewcommand{\theHivitem}{\arabic{chapter}.\arabic{section}.\arabic{ivitem}}

% 空参数检测
\newcommand\IfEmptyTF[1]{\def\@ivtemp{#1}\ifx\@ivtemp\@empty\expandafter\@firstoftwo\else\expandafter\@secondoftwo\fi}

% 陈述环境（用户规定：陈述头一律 \textbf，不用下划线）
%   \begin{stmt}{Proposition}                    → Proposition 1.4.
%   \begin{stmt}[Snake Lemma]{}                  → Snake Lemma 1.6.（名前号后）
%   \begin{stmt*}[Mapping property of lim Fa]{}  → 0.2 Mapping property of lim Fa.（号前名后）
\NewDocumentEnvironment{stmt}{s O{} m}{%
  \par\refstepcounter{ivitem}%
  \IfBooleanTF{#1}%
    {\textbf{\theivitem~#2.}\ }%
    {\IfEmptyTF{#2}{\textbf{#3~\theivitem.}\ }{\textbf{#2~\theivitem.}\ }}%
  \ignorespaces
}{\par}

\NewDocumentEnvironment{definition}{}{\begin{stmt}{Definition}}{\end{stmt}}
\NewDocumentEnvironment{proposition}{}{\begin{stmt}{Proposition}}{\end{stmt}}
\NewDocumentEnvironment{lemma}{}{\begin{stmt}{Lemma}}{\end{stmt}}
\NewDocumentEnvironment{theorem}{}{\begin{stmt}{Theorem}}{\end{stmt}}
\NewDocumentEnvironment{corollary}{}{\begin{stmt}{Corollary}}{\end{stmt}}
\NewDocumentEnvironment{example}{}{\begin{stmt}{Example}}{\end{stmt}}
\NewDocumentEnvironment{remark}{}{\begin{stmt}{Remark}}{\end{stmt}}

% 号前名后式（如 "0.2 Mapping property of lim Fa."）。
% 注意：xparse 的星号参数不能写成 \begin{stmt*}，故单独定义环境名 stmt*
% （NewDocumentEnvironment 的 stmt 星式无效，Ch I §8-11 代理实测确认）
\newenvironment{stmt*}[2][]{%
  \par\refstepcounter{ivitem}%
  \IfEmptyTF{#1}{\textbf{\theivitem~#2.}\ }{\textbf{\theivitem~#1.}\ }%
  \ignorespaces
}{\par}

% 裸编号事实（原书 "1.1  Any neighbourhood..."：号在行首、正文悬挂缩进、无强调）
\newenvironment{fact}{%
  \par\refstepcounter{ivitem}%
  \noindent\hangindent=35pt\hangafter=1 \theivitem.\quad\ignorespaces
}{\par}

% 编号公式（左页边裸号 1.1，无括号——原书样式；推进 ivitem 计数器）
\newenvironment{iveq}{%
  \begin{equation}\refstepcounter{ivitem}\tag*{\theivitem}\ignorespaces
}{\end{equation}}

% 证明结束记号（原书右对齐 Q.E.D.）
\newcommand\qed{\hfill Q.E.D.\par}

% 常用算子
\newcommand\dlim{\underset{\textstyle\to}{\mathrm{lim}}}   % 正向极限 lim→
\newcommand\ilim{\underset{\textstyle\leftarrow}{\mathrm{lim}}} % 逆向极限 lim←
% 原书左上撇号对象：'Z / 'L（印作左上标 prime）
\newcommand\pZ{{}^{\prime}Z}
\newcommand\pL{{}^{\prime}L}

% ============================================================
% 章与节标题（章头衬线；节头粗体 CM）
% ============================================================
\RequirePackage{titlesec}
\titleclass{\chapter}{straight}   % 章头不强制新页（原书章与章连续排）
\titleformat{\chapter}[block]
  {\serifheadfont\fontsize{14.4pt}{18pt}\selectfont}{\thechapter.}{0.5em}{}
\titlespacing*{\chapter}{0pt}{18.3pt plus 6pt}{27.5pt plus 4pt}

\titleformat{\section}[hang]
  {\normalfont\bfseries}{\thechapter.\arabic{section}}{0.55em}{}
\titlespacing*{\section}{0pt}{18.3pt plus 4pt minus 2pt}{9pt plus 1pt}

% 章从新页顶部开始（原书 \clearpage 而非 cleardoublepage：Ch II 起于偶页 74），
% 章首页无页码（原书章首与 Bibliography 首页均无 folio）
\let\ivchapter\chapter
\RenewDocumentCommand\chapter{s O{} m}{%
  \clearpage\thispagestyle{empty}%
  \IfBooleanTF{#1}%
    {\ivchapter*{#3}}%
    {\IfEmptyTF{#2}{\ivchapter{#3}}{\ivchapter[#2]{#3}}}%
}

% ============================================================
% 目录格式：章行大写、无页码；节行缩进、右缘页码、无引导点（同原书 Contents）
% ============================================================
% \numberline 追加句点（原书目录 "1." / "I." 均带句点），占用 \tempdima 宽度盒
\renewcommand*\numberline[1]{\hb@xt@\@tempdima{#1.\hss}}

\renewcommand*{\l@chapter}[2]{%
  \addvspace{9.15pt}%
  \setlength{\@tempdima}{27pt}%
  \noindent\hspace*{27pt}{\MakeUppercase{#1}}\par
  \addvspace{4.55pt}%
}
\renewcommand*{\l@section}[2]{%
  \setlength{\@tempdima}{27pt}%
  \noindent\hspace*{63pt}{#1}\hfill\mbox{#2}\par
}

% ============================================================
% 交换图（原书大量小交换图，统一 tikz-cd）
% ============================================================
\RequirePackage{tikz-cd}
\usetikzlibrary{decorations.pathmorphing}   % 波浪箭头（原书 θ 同伦记号等）
% 全局波浪箭头样式：\arrow[r,ivwavy] 或 \arrow[r,ivwavy']
\tikzset{ivwavy/.style={decorate,decoration={snake,amplitude=.4mm,segment length=1.2mm,post length=0.6mm,pre length=0.6mm}},
         ivwavy'/.style={ivwavy}}

% ============================================================
% 文献表：无编号、字母序、悬挂缩进（同原书 Bibliography）
% ============================================================
\newenvironment{ivbib}{%
  \begingroup
  \setlength{\parindent}{0pt}%
}{\endgroup}
\newcommand\bibentry[1]{\par\noindent\hangindent=23pt\hangafter=1 #1\par\addvspace{9.15pt}}

% ============================================================
% 杂项
% ============================================================
\setlength{\columnseprule}{0pt}
\emergencystretch=4em  % 终审：3em 后 \mathcal{H} 加宽致 2 处 1-2pt 段落 Overfull，再提至 4em（2026-11-20）
\endinput
