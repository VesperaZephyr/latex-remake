%% samuel.cls -- re-typeset template for
%%   Pierre Samuel, "Algebraic Theory of Numbers"
%%   Hermann, Paris, 1967 (English translation: Benjamin, 1970; reprint: AMS Chelsea)
%%
%% Layout reproduced from the original:
%%   * paper 141 x 188.5 mm; text block 103 x 152 mm
%%   * Times text + Times math (TeX Gyre Termes)
%%   * chapter opening: centered "Chapter I" (small caps), centered large title,
%%     no running head, no folio
%%   * section heads: bold "1.1  Title" (chapter.section), not underlined
%%   * statements: italic run-in "Theorem 1.  ..." ; separate counters for
%%     theorem / proposition / corollary / lemma / definition, each restarting
%%     inside every section, displayed as bare numbers
%%   * display equations numbered "(n)" per section, flush left
%%   * running heads
%%       verso: folio | CHAPTER TITLE | §§ c.s1--c.s2 (or § c.s)
%%       recto: §§ c.s1--c.s2 | SECTION TITLE | folio
%%   * pages numbered continuously in arabic, matching the printed folios
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{samuel}[2026/10/22 Samuel re-typeset template]
\LoadClass[10pt,twoside,openany]{book}

%% ---------- fonts: Times (TeX Gyre Termes) ----------
\RequirePackage{fontspec}
\setmainfont{texgyretermes}[
  Extension=.otf,
  UprightFont=*-regular, BoldFont=*-bold,
  ItalicFont=*-italic, BoldItalicFont=*-bolditalic,
  SmallCapsFeatures={Letters=SmallCaps},
]
\RequirePackage[leqno]{amsmath}
\RequirePackage{arydshln}
\RequirePackage{unicode-math}
\setmathfont{texgyretermes-math.otf}
\RequirePackage{graphicx}
\RequirePackage{perpage}
\MakePerPage{footnote}
\RequirePackage[english]{babel}
\RequirePackage{enumitem}
\RequirePackage{multicol}
\RequirePackage{needspace}
\setlength{\emergencystretch}{2em}

%% ---------- base type size (measured from the original: 8.5/9.8 pt) ----------
\renewcommand{\normalsize}{\fontsize{8.5}{9.8}\selectfont}
\renewcommand{\small}{\fontsize{7.5}{9}\selectfont}
\renewcommand{\footnotesize}{\fontsize{7}{8.5}\selectfont}
\normalsize

%% ---------- page geometry (measured: text 113 x 158 mm) ----------
\RequirePackage{geometry}
\geometry{
  paperwidth=141.7mm, paperheight=189.2mm,
  textwidth=113mm, textheight=158mm,
  inner=12.5mm, top=18mm,
  headheight=11pt, headsep=4mm, footskip=8mm
}

%% ---------- running heads ----------
\RequirePackage{fancyhdr}
\newcommand{\chaptertitle}{}
\NewMarkClass{sam-section}
\NewMarkClass{sam-title}
\newcommand{\samuelmarks}[2]{%
  \InsertMark{sam-section}{#1}\InsertMark{sam-title}{\unexpanded{#2}}}
\newcommand{\secrange}{%
  \edef\samfirst{\TopMark{sam-section}}%
  \edef\samlast{\LastMark{sam-section}}%
  % The appendix starts partway through the last page of section 2.9.
  \ifx\samlast\empty\ifnum0\chapnum=2\relax\let\samlast\samfirst\fi\fi
  \ifx\samfirst\empty\let\samfirst\samlast\fi
  \ifx\samlast\empty\else
    \ifx\samfirst\samlast
      §\,\samlast
    \else
      §§\,\samfirst--\samlast
    \fi
  \fi
}
\fancypagestyle{samuelchapter}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \fancyhead[LE,RO]{\normalfont\small\thepage}%
  \fancyhead[CE]{\normalfont\scshape\small\chaptertitle}%
  \fancyhead[CO]{\normalfont\scshape\small\LastMark{sam-title}}%
  \fancyhead[RE,LO]{\normalfont\small\secrange}%
}
\fancypagestyle{samueldivision}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \fancyhead[LE,RO]{\normalfont\small\thepage}%
  \fancyhead[CE,CO]{\normalfont\scshape\small\chaptertitle}%
}
\fancypagestyle{plain}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \fancyfoot[C]{\normalfont\small\thepage}%
}
\fancypagestyle{emptyhead}{\fancyhf{}\renewcommand{\headrulewidth}{0pt}}

%% \folio{n}: advance the page counter to the original printed folio n,
%% never rewind (so repeated builds stay stable if we run long).
\newcommand{\folio}[1]{\ifnum\value{page}<#1\relax\setcounter{page}{#1}\fi}

%% ---------- chapter opening ----------
%% \chapterhead{<arabic>}{<roman>}{<Title>}{<TITLE IN CAPS>}
\newcommand\chapterhead[4]{%
  \clearpage
  \pagestyle{samuelchapter}%
  \setcounter{section}{0}%
  \renewcommand{\chapnum}{#1}%
  \renewcommand{\seclabelprefix}{#1.}%
  \renewcommand{\chaptertitle}{#4}%
  \samuelmarks{}{}%
  \thispagestyle{emptyhead}%
  \samuelopening
  \phantomsection
  \samuelbookmark{0}{Chapter #2: #3}%
  \edef\@currentlabel{#2}%
  \label{chap:#2}%
  \ifnum#1=4\relax\addtocontents{toc}{\protect\tocnextpage}\fi
  \addtocontents{toc}{\string\chlc{#2}{#3}{\thepage}{chap:#2}}%
  \begingroup
    \centering
    {\normalsize Chapter \textsc{#2}\par}\vspace{1.6\baselineskip}
    {\Large #3\par}
  \endgroup
  \ifnum#1=1\relax\vspace{84pt}%
  \else\ifnum#1=6\relax\vspace{84pt}%
  \else\vspace{96pt}\fi\fi
  \@afterheading
}
\newcommand{\chapnum}{1}

%% ---------- front-matter division heading ----------
%% \fmhead{<title>}{<running head>}{<toc anchor>}
\newcommand{\samuelopening}{\vspace*{-17pt}}
\newcommand{\divisiontitle}[1]{{\centering\Large #1\par}}
\newcommand\fmhead[3]{%
  \clearpage
  \renewcommand{\chapnum}{}%
  \renewcommand{\chaptertitle}{#2}%
  \pagestyle{samueldivision}%
  \thispagestyle{emptyhead}%
  \samuelopening
  \phantomsection
  \samuelbookmark{0}{#1}%
  \edef\@currentlabel{\thepage}%
  \label{fm:#3}%
  \addtocontents{toc}{\string\fml{#1}{\thepage}{fm:#3}}%
  \divisiontitle{#1}%
  \@afterheading
}

%% ---------- bold unnumbered division head (Supplement subsections) ----------
\newcommand\divhead[1]{%
  \par\medskip
  \noindent
  \phantomsection
  \samuelbookmark{1}{#1}%
  \InsertMark{sam-title}{#1}%
  {\bfseries #1}%
  \par\nobreak\vspace{0.4\baselineskip}%
  \@afterheading
}

%% ---------- section headings ----------
\newcommand{\seclabelprefix}{?}
\newcommand{\seccodeof}[1]{\seclabelprefix#1}
%% \sechead{<section>}{<Title for ToC/recto head>}{<TITLE FOR RUNNING HEAD>}
\newcommand\sechead[3]{%
  \par\bigskip
  \stepcounter{section}%
  \noindent
  \phantomsection
  \edef\@currentlabel{#1}%
  \edef\@seclab{\chapnum.#1}%
  \samuelbookmark{1}{#1. #3}%
  \label{sec:\@seclab}%
  \samuelmarks{\@seclab}{#3}%
  \addtocontents{toc}{\string\chls{#1}{#2}{\thepage}{sec:\@seclab}}%
  {\bfseries \@seclab\quad #2}%
  \par\nobreak\vspace{0.5\baselineskip}%
  \@afterheading
}
%% \subsechead{<code>}{<Title>}   e.g. (a), (b) ; not in ToC
\newcommand\subsechead[2]{%
  \par\medskip
  \phantomsection
  \ifx\relax#1\relax
    \noindent{\itshape #2}%
  \else
    \edef\@seclab{\chapnum.#1}%
    \label{sec:\@seclab}%
    \noindent{\itshape #1\quad #2}%
  \fi
  \par\nobreak\vspace{0.35\baselineskip}%
  \@afterheading
}
%% \annexhead{<Title>}{<TITLE FOR RUNNING HEAD>} -- unnumbered Appendix
\newcommand\annexhead[2]{%
  \par\bigskip
  \phantomsection
  \edef\@seclab{\chapnum.Appendix}%
  \samuelbookmark{1}{Appendix: #1}%
  \label{sec:\@seclab}%
  \samuelmarks{}{APPENDIX}%
  \addtocontents{toc}{\string\chlapp{}{#1}{\thepage}{sec:\@seclab}}%
  {\centering\scshape Appendix\par}\nobreak\vspace{0.8\baselineskip}%
  \noindent{\bfseries #1\par}\nobreak\vspace{0.8\baselineskip}\@afterheading
}
%% \apphead{<code>}{<Title>}{<TITLE FOR RUNNING HEAD>}
\newcommand\apphead[3]{%
  \par\bigskip
  \phantomsection
  \edef\@seclab{\chapnum.Appendix}%
  \label{sec:\@seclab}%
  \InsertMark{sam-title}{#3}%
  \addtocontents{toc}{\string\chlapp{#1}{#2}{\thepage}{sec:\@seclab}}%
  \noindent{\bfseries Appendix.\quad #2}%
  \par\nobreak\vspace{0.5\baselineskip}%
  \@afterheading
}

%% ---------- statements: italic run-in, bare numbers per section ----------
\makeatletter
\newcounter{stmt}
\newcounter{theorem}
\newcounter{proposition}
\newcounter{corollary}
\newcounter{lemma}
\newcounter{definition}
\newcounter{conjecture}
\newcounter{example}
\newcounter{remark}
\counterwithin{theorem}{section}
\counterwithin{proposition}{section}
\counterwithin{corollary}{section}
\counterwithin{lemma}{section}
\counterwithin{definition}{section}
\counterwithin{conjecture}{section}
\counterwithin{example}{section}
\counterwithin{remark}{section}
\def\thetheorem{\arabic{theorem}}
\def\theproposition{\arabic{proposition}}
\def\thecorollary{\arabic{corollary}}
\def\thelemma{\arabic{lemma}}
\def\thedefinition{\arabic{definition}}
\def\theconjecture{\arabic{conjecture}}
\def\theexample{\arabic{example}}
\def\theremark{\arabic{remark}}

%% \begin{theorem}[<name>] ... renders "Theorem N (name)." with a normal
%% number, as in the original ("Theorem 2 (Chevalley)." etc.)
\newenvironment{samstatement}[3]{%
  \par\addvspace{0.2\baselineskip}%
  \refstepcounter{#1}%
  \noindent{\itshape #2\ \csname the#1\endcsname\ifx\\#3\\\else{} (#3)\fi.\ }%
  \ignorespaces
  \itshape
}{%
  \par\addvspace{0.1\baselineskip}%
}
\makeatother
\newenvironment{theorem}[1][]{\begin{samstatement}{theorem}{Theorem}{#1}}{\end{samstatement}}
\newenvironment{proposition}[1][]{\begin{samstatement}{proposition}{Proposition}{#1}}{\end{samstatement}}
\newenvironment{corollary}[1][]{\begin{samstatement}{corollary}{Corollary}{#1}}{\end{samstatement}}
\newenvironment{lemma}[1][]{\begin{samstatement}{lemma}{Lemma}{#1}}{\end{samstatement}}
\newenvironment{definition}[1][]{\begin{samstatement}{definition}{Definition}{#1}}{\end{samstatement}}
\newenvironment{conjecture}[1][]{\begin{samstatement}{conjecture}{Conjecture}{#1}}{\end{samstatement}}
\newenvironment{example}[1][]{\begin{samstatement}{example}{Example}{#1}}{\end{samstatement}}
\newenvironment{remark}[1][]{\begin{samstatement}{remark}{Remark}{#1}}{\end{samstatement}}
\newenvironment{unnumremark}{\begin{samstatement}{remark}{Remark}{}}{\end{samstatement}}
%% generic unnumbered statement with an arbitrary label, e.g.
%% \begin{statement}{Corollary of theorem 1} ... \end{statement}
\newenvironment{statement}[1]{%
  \par\addvspace{0.2\baselineskip}\noindent{\itshape #1.\ }\itshape
}{%
  \par\addvspace{0.1\baselineskip}%
}

%% ---------- proofs: place the mark only where it appears in the source ----------
\newenvironment{proof}[1][Proof]{%
  \par\addvspace{0.5\baselineskip}\noindent
  {\itshape #1.}\hspace{0.5em}\ignorespaces
}{\par\addvspace{0.25\baselineskip}}
\newcommand{\qed}{Q.E.D.}
\newcommand{\proofend}{%
  \ifmmode\qquad\text{\qed}\else\leavevmode\unskip\nobreak\hspace{0.7em}\qed\fi}
\newcommand{\proofendline}{\par\nobreak\noindent\hfill\qed\par}

%% ---------- lists ----------
\newlist{alist}{enumerate}{2}
\setlist[alist,1]{label=(\alph*),leftmargin=2.0em,itemsep=0.1ex,topsep=0.3ex}
\newlist{nlist}{enumerate}{2}
\setlist[nlist,1]{label=\arabic*),leftmargin=2.0em,itemsep=0.1ex,topsep=0.3ex}
\newlist{rlist}{enumerate}{2}
\setlist[rlist,1]{label=(\roman*),leftmargin=2.0em,itemsep=0.1ex,topsep=0.3ex}
\setlist[itemize,1]{label=--,leftmargin=2.0em,topsep=0.3ex}

%% ---------- equation numbering ----------
\AtBeginDocument{%
  \numberwithin{equation}{section}%
  \renewcommand{\theequation}{\arabic{equation}}%
  \renewcommand{\theHequation}{\ifx\chapnum\empty supp\else\chapnum.\arabic{section}\fi.\arabic{equation}}%
}

%% ---------- ToC ----------
\RequirePackage{xcolor}
\RequirePackage{hyperref}
\renewcommand{\theHsection}{\ifx\chapnum\empty supp\else\chapnum\fi.\arabic{section}}
\hypersetup{colorlinks=true,linkcolor=blue!70!black,citecolor=blue!70!black,
  urlcolor=blue!70!black,
  pdftitle={Algebraic Theory of Numbers},pdfauthor={Pierre Samuel}}
\makeatletter
%% Use the heading's existing destination for the PDF outline and in-text links.
\newcommand{\samuelbookmark}[2]{%
  \Hy@writebookmark{}{#2}{\@currentHref}{#1}{toc}%
}
\renewcommand{\tableofcontents}{%
  \clearpage
  \pagestyle{samueldivision}%
  \thispagestyle{emptyhead}%
  \samuelopening
  \phantomsection
  \samuelbookmark{0}{Contents}%
  \divisiontitle{Contents}%
  \vspace{120pt}%
  \@starttoc{toc}%
}
\newcommand{\tocnextpage}{\clearpage}
\newcommand{\unnumberedlabel}[1]{%
  \phantomsection\begingroup\def\@currentlabel{}\label{#1}\endgroup}
\newcommand{\hyperpage@samuel}[2]{%
  \@ifundefined{r@#2}{#1}{\hyperref[#2]{#1}}}
\newcommand{\tocline@samuel}[4]{%
  \par\noindent {#1}\dotfill\ \hyperpage@samuel{#2}{#3}\par}
\newcommand{\fml}[3]{%
  \addvspace{0.23\baselineskip}%
  \tocline@samuel{\bfseries\scshape #1}{#2}{#3}{}}
\newcommand{\chlc}[4]{%
  \addvspace{0.65\baselineskip}%
  \tocline@samuel{\bfseries \textsc{Chapter #1}\quad #2}{#3}{#4}{}}
\newcommand{\chls}[4]{%
  \nobreak
  \par\noindent\hspace{2em}#1.\quad #2\dotfill\ \hyperpage@samuel{#3}{#4}\par}
\newcommand{\chlapp}[4]{%
  \nobreak
  \par\noindent\hspace{2em}Appendix\quad #2\dotfill\ \hyperpage@samuel{#3}{#4}\par}
\newcommand{\chlu}[4]{%
  \par\noindent\hspace{3.5em}{\itshape #1\quad #2}\dotfill\ \hyperpage@samuel{#3}{#4}\par}
\makeatother

%% ---------- math shortcuts ----------
\newcommand{\Z}{\mathbf{Z}}
\newcommand{\Q}{\mathbf{Q}}
\newcommand{\R}{\mathbf{R}}
\newcommand{\C}{\mathbf{C}}
\newcommand{\N}{\mathbf{N}}
\newcommand{\F}{\mathbf{F}}
\newcommand{\A}{\mathbf{A}}
\newcommand{\Gal}{\mathrm{Gal}}
\newcommand{\Aut}{\mathrm{Aut}}
\newcommand{\Hom}{\mathrm{Hom}}
\newcommand{\End}{\mathrm{End}}
\newcommand{\GL}{\mathrm{GL}}
\newcommand{\SL}{\mathrm{SL}}
\newcommand{\Spec}{\mathrm{Spec}}
\newcommand{\Ker}{\mathrm{Ker}}
\newcommand{\Coker}{\mathrm{Coker}}
\newcommand{\Ima}{\mathrm{Im}}
\newcommand{\Tr}{\mathrm{Tr}}
\DeclareMathOperator{\Norm}{N}
\DeclareMathOperator{\disc}{D}

\endinput
