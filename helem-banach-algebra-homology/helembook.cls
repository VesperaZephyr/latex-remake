\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{helembook}[2026/11/26 Helemskii Homology of Banach and Topological Algebras Monograph]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}
\ProcessOptions\relax
\LoadClass[10pt,openany]{book}

\RequirePackage[
  paperwidth=155mm,
  paperheight=235mm,
  top=21mm,
  bottom=21mm,
  inner=19mm,
  outer=19mm,
  headheight=14pt,
  headsep=10pt,
  footskip=18pt
]{geometry}

\RequirePackage[no-math]{fontspec}
\RequirePackage{amsmath,amssymb,amsthm,mathtools}
\RequirePackage{mathrsfs}
\RequirePackage{accents}
\RequirePackage{tikz}
\RequirePackage{tikz-cd}
\RequirePackage{enumitem}
\RequirePackage{needspace}
\RequirePackage{fancyhdr}
\RequirePackage{xcolor}
\RequirePackage{etoolbox}
\RequirePackage{tocloft}
\RequirePackage{hyperref}
\RequirePackage{bookmark}

% Fonts: CMU Serif supports Latin, Greek, and Cyrillic cleanly alongside standard TeX math
\setmainfont{cmunrm.otf}[
  ItalicFont = cmunti.otf,
  BoldFont = cmunbx.otf,
  BoldItalicFont = cmunbi.otf
]
\setsansfont{cmunss.otf}[
  BoldFont = cmunsx.otf,
  ItalicFont = cmunsi.otf
]
\setmonofont{cmuntt.otf}
\newfontfamily\cyrillicfont{cmunrm.otf}[
  ItalicFont = cmunti.otf,
  BoldFont = cmunbx.otf,
  BoldItalicFont = cmunbi.otf
]

% Hyperref setup matching rgb(0,0,178) = blue!70!black
\hypersetup{
  colorlinks=true,
  linkcolor=blue!70!black,
  citecolor=blue!70!black,
  urlcolor=blue!70!black,
  bookmarksopen=true,
  bookmarksnumbered=false,
  pdftitle={The Homology of Banach and Topological Algebras},
  pdfauthor={A. Ya. Helemskii}
}

% Page layout & running heads matching original Kluwer layout
\raggedbottom
\setlength{\parindent}{1.5em}
\setlength{\parskip}{0pt}
\emergencystretch=1.2em

\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyfoot[C]{\small\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

\fancypagestyle{helemfancy}{%
  \fancyhf{}%
  \fancyhead[LE]{\small\thepage}%
  \fancyhead[CE]{\small\leftmark}%
  \fancyhead[CO]{\small\rightmark}%
  \fancyhead[RO]{\small\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
\pagestyle{helemfancy}

% Reset footnotes per chapter (including Intro, Appendices, Postscript)
\@addtoreset{footnote}{chapter}
\renewcommand{\footnoterule}{%
  \kern -3pt
  \hrule width \textwidth height 0.4pt
  \kern 2.6pt
}

% Part heading printed inline above Chapter 0 / Chapter III as in original
\newcommand{\bookpart}[2][]{%
  \clearpage
  \thispagestyle{plain}%
  \ifstrempty{#1}{\phantomsection}{\phantomsection\label{#1}}%
  \addcontentsline{toc}{part}{#2}%
  \noindent\textbf{#2}\par
  \vspace{2.2\baselineskip}%
}

% Chapter / Division heading without forcing clearpage if preceded by \bookpart
\newcommand{\bookchapter}[4][]{%
  % #1 = optional label, #2 = left running head (e.g. CHAPTER 0),
  % #3 = right running head (e.g. ALGEBRAS, MODULES, COMPLEXES), #4 = full title
  \ifstrempty{#2}{\relax}{%
    \markboth{\MakeUppercase{#2}}{\MakeUppercase{#3}}%
  }%
  \ifstrempty{#1}{\phantomsection}{\phantomsection\label{#1}}%
  \refstepcounter{chapter}%
  \setcounter{footnote}{0}%
  \setcounter{figure}{0}%
  \thispagestyle{plain}%
  \noindent{\large\textbf{#2}}\par
  \ifstrempty{#4}{}{%
    \vspace{0.5\baselineskip}%
    {\raggedright\large\textbf{#4}\par}%
  }%
  \vspace{1.2\baselineskip}%
  \ifstrempty{#4}{%
    \addcontentsline{toc}{chapter}{#2}%
  }{%
    \addcontentsline{toc}{chapter}{#2. #4}%
  }%
}

\newcommand{\bookchapterafterpart}[4][]{%
  % Same as \bookchapter but without extra \clearpage when following \bookpart
  \markboth{\MakeUppercase{#2}}{\MakeUppercase{#3}}%
  \ifstrempty{#1}{\phantomsection}{\phantomsection\label{#1}}%
  \refstepcounter{chapter}%
  \setcounter{footnote}{0}%
  \setcounter{figure}{0}%
  \thispagestyle{plain}%
  \noindent{\large\textbf{#2}}\par
  \ifstrempty{#4}{}{%
    \vspace{0.5\baselineskip}%
    {\raggedright\large\textbf{#4}\par}%
  }%
  \vspace{1.2\baselineskip}%
  \ifstrempty{#4}{%
    \addcontentsline{toc}{chapter}{#2}%
  }{%
    \addcontentsline{toc}{chapter}{#2. #4}%
  }%
}

\newcommand{\booksection}[3][]{%
  % #1 = label, #2 = e.g. §1., #3 = Title
  \par\addvspace{1.4\baselineskip}%
  \Needspace{4\baselineskip}%
  \ifstrempty{#1}{\phantomsection}{\phantomsection\label{#1}}%
  \addcontentsline{toc}{section}{#2\ #3}%
  {\raggedright\textbf{#2\quad #3}\par}%
  \addvspace{0.7\baselineskip}%
  \@afterheading
}

\newcommand{\booksubsection}[3][]{%
  % #1 = label, #2 = e.g. 1.1., #3 = Title
  \par\addvspace{1.0\baselineskip}%
  \Needspace{3\baselineskip}%
  \ifstrempty{#1}{\phantomsection}{\phantomsection\label{#1}}%
  \addcontentsline{toc}{subsection}{#2\ #3}%
  {\raggedright\textit{#2\quad #3}\par}%
  \addvspace{0.5\baselineskip}%
  \@afterheading
}

\newcommand{\notessection}[1][]{%
  \par\addvspace{1.5\baselineskip}%
  \Needspace{4\baselineskip}%
  \ifstrempty{#1}{\phantomsection}{\phantomsection\label{#1}}%
  \addcontentsline{toc}{section}{Notes}%
  \noindent\textbf{Notes}\par
  \addvspace{0.7\baselineskip}%
  \@afterheading
}

% Degree sub-subsections 1°, 2°, ... anchored for Index links
\newcommand{\degsub}[2]{%
  % #1 = e.g. 1^{\circ}., #2 = label e.g. deg:0.1.4.1
  \par\addvspace{0.45\baselineskip}%
  \Needspace{2.5\baselineskip}%
  \phantomsection\label{#2}%
  \indent$#1$\quad\ignorespaces
}

% Statement environments with manual original number + hidden anchor counter
\newcounter{stmtanchor}
\renewcommand{\thestmtanchor}{\arabic{stmtanchor}}

\NewDocumentEnvironment{stmt}{O{} m m}{%
  % #1 = optional attribution/note e.g. (Dieudonné) or [3; §1], #2 = KIND, #3 = printed num
  \par\addvspace{0.6\baselineskip}%
  \refstepcounter{stmtanchor}%
  \IfBlankF{#3}{\def\@currentlabel{#3}}%
  \indent\textup{#2\IfBlankF{#3}{ #3}\IfBlankF{#1}{ #1}.}\quad\ignorespaces
}{%
  \par\addvspace{0.6\baselineskip}%
}

\NewDocumentEnvironment{itstmt}{O{} m m}{%
  \par\addvspace{0.6\baselineskip}%
  \refstepcounter{stmtanchor}%
  \IfBlankF{#3}{\def\@currentlabel{#3}}%
  \indent\textup{#2\IfBlankF{#3}{ #3}\IfBlankF{#1}{ #1}.}\quad\itshape\ignorespaces
}{%
  \par\addvspace{0.6\baselineskip}%
}

\NewDocumentEnvironment{theorem}{O{} m}{\begin{itstmt}[#1]{THEOREM}{#2}}{\end{itstmt}}
\NewDocumentEnvironment{proposition}{O{} m}{\begin{itstmt}[#1]{PROPOSITION}{#2}}{\end{itstmt}}
\NewDocumentEnvironment{lemma}{O{} m}{\begin{itstmt}[#1]{LEMMA}{#2}}{\end{itstmt}}
\NewDocumentEnvironment{corollary}{O{} m}{\begin{itstmt}[#1]{COROLLARY}{#2}}{\end{itstmt}}

\NewDocumentEnvironment{definition}{O{} m}{\begin{stmt}[#1]{DEFINITION}{#2}}{\end{stmt}}
\NewDocumentEnvironment{assertion}{O{} m}{\begin{stmt}[#1]{ASSERTION}{#2}}{\end{stmt}}
\NewDocumentEnvironment{example}{O{} m}{\begin{stmt}[#1]{EXAMPLE}{#2}}{\end{stmt}}
\NewDocumentEnvironment{remark}{O{} m}{\begin{stmt}[#1]{REMARK}{#2}}{\end{stmt}}
\NewDocumentEnvironment{exercise}{O{} m}{\begin{stmt}[#1]{EXERCISE}{#2}}{\end{stmt}}

% Proofs: ► ... ■
\newenvironment{hproof}{%
  \par\addvspace{0.35\baselineskip}%
  \indent$\blacktriangleright$\quad\ignorespaces
}{%
  \unskip\nobreak\hspace{0.6em}$\blacksquare$\par\addvspace{0.6\baselineskip}%
}
\newcommand{\immediateproof}{\nobreak\hspace{0.5em}$\blacktriangleright\blacksquare$}

% Small-print technical digression blocks (original ┌ ... └ passages)
\newenvironment{smallblock}{%
  \par\addvspace{0.5\baselineskip}%
  \begingroup\small
}{%
  \par\endgroup\addvspace{0.5\baselineskip}%
}

% Diagrams (Diagram 1 .. Diagram 13)
\NewDocumentEnvironment{nameddiagram}{m m}{%
  % #1 = caption e.g. Diagram 1, #2 = label e.g. diag:1
  \par\addvspace{0.7\baselineskip}%
  \begin{center}%
  \phantomsection\label{#2}%
}{%
  \par\vspace{0.35\baselineskip}%
  {\small #1}%
  \end{center}%
  \par\addvspace{0.7\baselineskip}%
}

% Special Math Macros matching Helemskii's notation
\newcommand{\cat}[1]{\textup{\textbf{\sffamily #1}}}
\newcommand{\algU}{\mathfrak{U}}
\newcommand{\Schatten}{\mathfrak{S}}
\newcommand{\hatotimes}{\mathbin{\overset{\wedge}{\otimes}}}
\newcommand{\barotimes}{\mathbin{\overset{-}{\otimes}}}
\newcommand{\hatotimessub}[1]{\mathbin{\underset{#1}{\overset{\wedge}{\otimes}}}}
\newcommand{\barotimessub}[1]{\mathbin{\underset{#1}{\overset{-}{\otimes}}}}
\newcommand{\otimessub}[1]{\mathbin{\underset{#1}{\otimes}}}
\newcommand{\iotimes}{\mathbin{\otimes_i}}
\newcommand{\potimes}{\mathbin{\otimes_p}}
\newcommand{\wotimes}{\mathbin{\otimes_w}}
\newcommand{\utilde}[1]{\underaccent{\sim}{#1}}
\newcommand{\boxedpi}{\boxed{\pi}}
\newcommand{\funh}{\mathsf{h}}
\newcommand{\Imop}{\operatorname{Im}}
\newcommand{\Kerop}{\operatorname{Ker}}
\newcommand{\Cokerop}{\operatorname{Coker}}
\newcommand{\cokerop}{\operatorname{coker}}
\newcommand{\Span}{\operatorname{Span}}
\newcommand{\Rad}{\operatorname{Rad}}
\newcommand{\Inv}{\operatorname{Inv}}
\newcommand{\Sp}{\operatorname{Sp}}
\newcommand{\Cen}{\operatorname{Cen}}
\newcommand{\Ann}{\operatorname{Ann}}
\newcommand{\Alg}{\operatorname{Alg}}
\newcommand{\Tot}{\operatorname{Tot}}
\newcommand{\Kos}{\operatorname{Kos}}
\newcommand{\Ext}{\operatorname{Ext}}
\newcommand{\Tor}{\operatorname{Tor}}
\newcommand{\St}{\operatorname{St}}
\newcommand{\dhdim}{\operatorname{dh}}
\newcommand{\dbdim}{\operatorname{db}}
\newcommand{\dgdim}{\operatorname{dg}}
\newcommand{\dmdim}{\operatorname{dm}}
\newcommand{\dsdim}{\operatorname{ds}}
\newcommand{\ott}{\operatorname{ott}}
\newcommand{\ess}{\operatorname{ess}}
\newcommand{\un}{\operatorname{un}}
\newcommand{\op}{\operatorname{op}}
\newcommand{\Tr}{\operatorname{Tr}}
\newcommand{\tr}{\operatorname{tr}}
\newcommand{\Gr}{\operatorname{Gr}}

% TOC formatting
\renewcommand{\cfttoctitlefont}{\large\bfseries}
\renewcommand{\cftpartfont}{\bfseries}
\renewcommand{\cftchapfont}{\bfseries}
\renewcommand{\cftsecfont}{\normalfont}
\renewcommand{\cftsubsecfont}{\normalfont\small}
\setlength{\cftbeforepartskip}{1.0em}
\setlength{\cftbeforechapskip}{0.6em}
\setlength{\cftbeforesecskip}{0.25em}
\setlength{\cftbeforesubsecskip}{0.1em}
\setcounter{tocdepth}{2}

% Index formatting
\newcommand{\idxrow}[2]{%
  \par\noindent\hangindent=2em\hangafter=1 #1\quad #2\par
}
\newcommand{\idxgroup}{%
  \par\vspace{0.7\baselineskip}%
}
\newcommand{\idxlink}[2]{%
  \ifcsname r@#1\endcsname\hyperref[#1]{#2}\else #2\fi
}

\endinput
