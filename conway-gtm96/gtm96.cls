% ==============================================================================
% gtm96.cls -- Document class for Graduate Texts in Mathematics, Vol. 96:
%              A Course in Functional Analysis (John B. Conway, 2nd Edition)
% Retypesetting matching the original Springer-Verlag book layout and typography.
% ==============================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{gtm96}[2026/10/04 v1.0 Springer GTM 96 Book Class]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}
\ProcessOptions\relax
\LoadClass[10pt,twoside,openright,final]{book}

% ------------------------------------------------------------------------------
% 1. Page Geometry (Authentic Springer GTM trim size 155mm x 235mm)
% ------------------------------------------------------------------------------
\RequirePackage{geometry}
\geometry{
  paperwidth  = 155mm,
  paperheight = 235mm,
  inner       = 18mm,
  outer       = 18mm,
  top         = 20mm,
  bottom      = 15mm,
  headheight  = 13pt,
  headsep     = 15pt,
  footskip    = 18pt,
  heightrounded
}

% ------------------------------------------------------------------------------
% 2. Font Setup (XeLaTeX + Times Text + MathTime Pro 2)
% ------------------------------------------------------------------------------
\RequirePackage[T1]{fontenc}
\RequirePackage[leqno]{amsmath}
\RequirePackage{amsthm}
\RequirePackage{newtxtext}
\RequirePackage[lite,uprightGreek,uprightoperators,curlybraces]{mtpro2}

% Math alphabets for MathTime Pro 2
\DeclareMathAlphabet{\mathcal} {U}{mt2ms}{m}{it}
\SetMathAlphabet   {\mathcal} {bold}{U}{mt2ms}{b}{it}
\DeclareMathAlphabet{\mathbcal}{U}{mt2ms}{b}{it}
\let\mathscr\mathcal
\DeclareMathAlphabet{\mathbb}  {U}{mt2bb}{m}{n}
\SetMathAlphabet   {\mathbb}  {bold}{U}{mt2bb}{b}{n}
\DeclareMathAlphabet{\mathfrak}{U}{mt2mf}{m}{n}
\SetMathAlphabet   {\mathfrak}{bold}{U}{mt2mf}{b}{n}

\RequirePackage{amssymb}
\RequirePackage{microtype}
\RequirePackage{bm}
% Body density calibrated against the line-length/leading ratio of the printed pages.
\renewcommand\normalsize{%
  \@setfontsize\normalsize{10.5pt}{12.4pt}%
  \abovedisplayskip 7pt plus 2pt minus 3pt%
  \belowdisplayskip 7pt plus 2pt minus 3pt%
  \abovedisplayshortskip 2pt plus 2pt%
  \belowdisplayshortskip 5pt plus 2pt minus 2pt%
  \let\@listi\@listI}
\DeclareMathSizes{10.5}{10.5}{7.5}{5.5}
\AtBeginDocument{\normalsize\setlength{\parindent}{12pt}\emergencystretch=2.5em\tolerance=1000\raggedbottom}

% ------------------------------------------------------------------------------
% 3. Graphics, Colors, and Cover Assets
% ------------------------------------------------------------------------------
\RequirePackage{xcolor}
\RequirePackage{graphicx}
\RequirePackage{tikz}
\usetikzlibrary{calc,arrows.meta}
\RequirePackage{tikz-cd}
\RequirePackage{fontspec}

\definecolor{gtmyellow}{RGB}{255, 222, 64}
\definecolor{springerblue}{RGB}{30, 32, 50}

\newfontfamily{\gtmtitlefont}{texgyreheros}[Extension=.otf, UprightFont=*-regular, BoldFont=*-bold, ItalicFont=*-italic, BoldItalicFont=*-bolditalic]

% ------------------------------------------------------------------------------
% 4. Section & Chapter Headings
% ------------------------------------------------------------------------------
\RequirePackage{titlesec}
\RequirePackage{titletoc}

% Table-of-contents chapter number box.
% book.cls sets \@tempdima to 1.5em inside \l@chapter, and \numberline typesets the
% Roman numeral into a box of that width. "VII" already fills 1.5em exactly (the
% title then butts against the numeral with no gap), and "VIII" overflows it by
% 3.89pt. Chapters run up to XII in this book, so reserve 2.6em: enough for the
% widest numeral (XII) plus a visible gap before the title.
% NOTE: do NOT use a bare \makeatletter / \makeatother pair here. The rest of this
% class file (\def\tagform@ at l.184, \renewenvironment{proof} at l.221) is written
% ASSUMING that @ still has catcode 11, which it inherits from an earlier
% \RequirePackage. A trailing \makeatother silently downgraded @ to catcode 12 and
% shredded \p@ / \@plus inside the proof environment (822 errors). Hence a group +
% \global: the outer catcode state is left exactly as it was.
\begingroup\makeatletter
\global\long\def\numberline#1{\hb@xt@ 2.6em{#1\ttl@idot\hfil}\leftprotrusion}
\endgroup

% Printed GTM: flush-left uppercase chapter label and large title;
% the chapter text begins low on the opening leaf.
\renewcommand{\thechapter}{\Roman{chapter}}
\titleformat{\chapter}[display]
  {\normalfont\raggedright}
  {\fontsize{12.5}{15}\selectfont\bfseries\MakeUppercase{\chaptertitlename}\ \thechapter}
  {10pt}
  {\fontsize{19}{23}\selectfont}
\titlespacing*{\chapter}{0pt}{-23pt}{174pt}

% Unnumbered chapter formatting (Preface, Bibliography, List of Symbols, Index: flush left, bold)
\titleformat{name=\chapter,numberless}[hang]
  {\normalfont\fontsize{19}{23}\selectfont}
  {}
  {0pt}
  {}
\titlespacing*{name=\chapter,numberless}{0pt}{-23pt}{168pt}

% Section formatting (§1. <Title>, bold section sign & bold italic title)
\renewcommand{\thesection}{\arabic{section}}
\titleformat{\section}
  {\normalfont\fontsize{14}{17}\selectfont\raggedright}
  {\S\thesection.}
  {0.5em}
  {}
\titlespacing*{\section}{0pt}{19pt plus 2pt minus 2pt}{8pt plus 2pt}

% Unnumbered subsections
\titleformat{name=\subsection,numberless}
  {\normalfont\normalsize\bfseries}
  {}
  {0pt}
  {}
\titlespacing*{name=\subsection,numberless}{0pt}{12pt plus 3pt minus 2pt}{4pt}

% ------------------------------------------------------------------------------
% 5. Running Headers and Footers
% ------------------------------------------------------------------------------
\RequirePackage{fancyhdr}
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0pt}

% Even pages: [folio] ... [Chapter Title]
\fancyhead[LE]{\normalsize\thepage}
\fancyhead[RE]{\gtmheader{\leftmark}}

% Odd pages: [Section Title] ... [folio]
\newsavebox{\gtmheaderbox}
\newcommand{\gtmheader}[1]{%
  \sbox{\gtmheaderbox}{\normalsize\nouppercase{#1}}%
  \ifdim\wd\gtmheaderbox>.89\textwidth
    \resizebox{.89\textwidth}{!}{\usebox{\gtmheaderbox}}%
  \else \usebox{\gtmheaderbox}\fi}
\fancyhead[LO]{\gtmheader{\rightmark}}
\fancyhead[RO]{\normalsize\thepage}

\fancypagestyle{plain}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  % As in the source, chapter openings have no printed folio.%
}

\renewcommand{\chaptermark}[1]{\markboth{\thechapter.\enspace #1}{}}
\renewcommand{\sectionmark}[1]{\markright{\S\thesection.\enspace #1}}

% ------------------------------------------------------------------------------
% 6. Unified Numbering Scheme for Theorems, Definitions & Equations
% ------------------------------------------------------------------------------
% Section resets per chapter
\counterwithin*{section}{chapter}

% Single item counter per section (s.1, s.2, s.3 ...)
\newcounter{gtmitem}[section]
\renewcommand{\thegtmitem}{\arabic{section}.\arabic{gtmitem}}

% Custom theorem styles matching Conway GTM 96:
% "s.i Theorem." or "s.i Cantor's Theorem." (bold head with dot), body italic
\newtheoremstyle{gtmplain}%
  {8pt plus 2pt minus 2pt}% Space above
  {8pt plus 2pt minus 2pt}% Space below
  {\itshape}% Body font
  {0pt}% Indent amount
  {\bfseries}% Theorem head font
  {.}% Punctuation after theorem head
  {0.5em}% Space after theorem head
  {\thmnumber{#2.\enspace}\thmname{\if\relax\detokenize{#3}\relax#1\else#3\fi}}% Head spec: e.g. "2.7 Theorem." or "3.7 Cantor's Theorem."

% "s.i Definition." (bold head with dot), body upright
\newtheoremstyle{gtmdefinition}%
  {8pt plus 2pt minus 2pt}% Space above
  {8pt plus 2pt minus 2pt}% Space below
  {\normalfont}% Body font
  {0pt}% Indent amount
  {\bfseries}% Theorem head font
  {.}% Punctuation after theorem head
  {0.5em}% Space after theorem head
  {\thmnumber{#2.\enspace}\thmname{\if\relax\detokenize{#3}\relax#1\else#3\fi}}% Head spec: e.g. "2.5 Definition."

\theoremstyle{gtmplain}
\newtheorem{theorem}[gtmitem]{Theorem}
\newtheorem{proposition}[gtmitem]{Proposition}
\newtheorem{lemma}[gtmitem]{Lemma}
\newtheorem{corollary}[gtmitem]{Corollary}
\newtheorem*{theorem*}{Theorem}

% Chapter IX needs a numbered Claim inside a proof (3.7); it shares the
% unified gtmitem counter like every other numbered statement.
\newtheorem{claim}[gtmitem]{Claim}

% Chapter II uses an UNNUMBERED "Claim." heading inside a proof
% (Claims 4.4, 5.9, 6.9) -- these must not advance the gtmitem counter.
\newtheorem*{claim*}{Claim}

\theoremstyle{gtmdefinition}
\newtheorem{definition}[gtmitem]{Definition}
\newtheorem{example}[gtmitem]{Example}
\newtheorem{remark}[gtmitem]{Remark}
\newtheorem*{remark*}{Remark}

% Unlabelled numbered statement / item (e.g. 1.7 Let S be any set...)
\newcommand{\gtmitem}{\refstepcounter{gtmitem}\par\medskip\noindent\textbf{\thegtmitem.}\enspace}

% Displayed equation tagged with gtmitem
% Authentic Springer Conway GTM style: bold tag flush left without parentheses in display, but in text referenced with parentheses (e.g. (4.4))
\def\tagform@#1{\maketag@@@{\textbf{\ignorespaces#1\unskip\@@italiccorr}}}
\renewcommand{\eqref}[1]{\textup{(\ref{#1})}}

\newcommand{\gtmtag}{\refstepcounter{gtmitem}\tag{\thegtmitem}}
\newenvironment{gtmeq}{%
  \refstepcounter{gtmitem}%
  \begin{equation}%
  \tag{\thegtmitem}%
}{%
  \end{equation}%
}

% Lettered continuation display (e.g. 1.19a): reuses the CURRENT gtmitem number
% with a letter suffix and does NOT advance the counter. Used when the original
% book inserts an extra numbered display immediately after a numbered statement.
\newcounter{gtmitemsub}
\renewcommand{\thegtmitemsub}{\alph{gtmitemsub}}
\newenvironment{gtmeqsub}{%
  \refstepcounter{gtmitemsub}%
  \begin{equation}%
  \tag{\thegtmitem\thegtmitemsub}%
}{%
  \end{equation}%
  \setcounter{gtmitemsub}{0}%
}

% Multi-line numbered display. `align` cannot be nested inside `equation`
% (amsmath error), so for multi-line derivations we expose a counter-stepping
% macro and let the chapter use a bare `align` with an explicit `\tag{\thegtmitem}`.
% Usage:
%   \refstepcounter{gtmitem}
%   \begin{align}
%     ... \tag{\thegtmitem}\label{eq:x.y.z}
%   \end{align}
\newcommand{\gtmitemnum}{\thegtmitem}

% Proof environment with solid square QED
\renewenvironment{proof}[1][Proof]{\par\pushQED{\qed}\normalfont\topsep6\p@\@plus4\p@\relax
  \trivlist\item[\hskip\labelsep\scshape #1.]\ignorespaces
}{%
  \popQED\endtrivlist\@endpefalse
}
\renewcommand{\qedsymbol}{\ensuremath{\blacksquare}}

% Exercises environment
\RequirePackage[shortlabels]{enumitem}
\setlist[enumerate,1]{leftmargin=1.6em,labelsep=.5em,align=left,
  topsep=3pt,partopsep=0pt,parsep=0pt,itemsep=1pt}
\newenvironment{exercises}[1][Exercises]{%
  \par\vspace{21pt plus 2pt minus 2pt}%
  \noindent{\normalfont\fontsize{12}{14}\selectfont\bfseries #1}\par\vspace{6pt}%
  \begin{enumerate}[label=\arabic*., ref=\arabic*, leftmargin=*, itemsep=4pt, topsep=2pt, parsep=0pt]%
}{%
  \end{enumerate}%
  \par\vspace{12pt plus 3pt minus 2pt}%
}

% Bibliography environment (hanging indentation, authentic GTM styling)
\def\@gtmbibitem[#1]#2{%
  \par\hangindent=1.5em\hangafter=1\noindent
  \Hy@raisedlink{\hyper@anchorstart{cite.#2}\hyper@anchorend}%
  \protected@write\@auxout{}{\string\bibcite{#2}{#1}}%
  \ignorespaces
}
\def\@@gtmbibitem#1{\@gtmbibitem[#1]{#1}}
\newenvironment{gtmbib}{%
  \par
  \begingroup
  % GTM 96 sets the bibliography in a slightly smaller size with tighter
  % leading (original: font ~0.947x body, leading ~10.3pt vs body 12pt).
  \fontsize{9.5}{10.3}\selectfont
  \setlength{\parindent}{0pt}%
  \emergencystretch=2.5em
  \let\bibitem\@gtmbibitem
}{%
  \par
  \endgroup
}

% Hyperlinked page cross-reference system for List of Symbols and Index
%  * \origpage/\gtmpageref : keyed by original printed page number
%  * \gtmtarget/\gtmref   : keyed by a per-entry slug (one anchor per indexed
%    term/symbol, placed at the first paragraph where it occurs)
\newcommand{\origpage}[1]{\Hy@raisedlink{\hyper@anchorstart{origpage.#1}\hyper@anchorend}}
\newcommand{\gtmpageref}[1]{\hyperlink{origpage.#1}{#1}}
\newcommand{\gtmtarget}[1]{\Hy@raisedlink{\hyper@anchorstart{idx.#1}\hyper@anchorend}}
\newcommand{\gtmref}[2]{\hyperlink{idx.#1}{#2}}

% List of Symbols environment (flush left, mathematical notation with page pointers)
\newenvironment{gtmsymbols}{%
  \par
  \begingroup
  \setlength{\parindent}{0pt}%
  \emergencystretch=1.5em
  \setlength{\parskip}{0.3pt}%
}{%
  \par
  \endgroup
}

% Index environment (two columns, authentic GTM layout)
\RequirePackage{multicol}
\newenvironment{gtmindex}{%
  \par
  \fontsize{9.5}{11.3}\selectfont\begin{multicols}{2}
  \setlength{\parindent}{0pt}%
  \setlength{\parskip}{0pt}%
  \emergencystretch=1.5em
  \raggedright
}{%
  \end{multicols}%
}

% ------------------------------------------------------------------------------
% 7. Mathematical Symbols & Conveniences
% ------------------------------------------------------------------------------
% Conway's empty set symbol is a square box (\square)
\newcommand{\eset}{\ensuremath{\square}}

% Operators
\DeclareMathOperator{\Real}{Re}
\DeclareMathOperator{\Imag}{Im}
\DeclareMathOperator{\diam}{diam}
\DeclareMathOperator{\dist}{dist}
\DeclareMathOperator{\res}{Res}
\DeclareMathOperator{\cis}{cis}
\DeclareMathOperator{\ann}{ann}
\DeclareMathOperator{\ran}{ran}
\DeclareMathOperator{\id}{id}
\DeclareMathOperator{\adj}{adj}

% Hyperref for high-quality PDF links and bookmarks
\RequirePackage[colorlinks=true,linkcolor=blue,citecolor=red,urlcolor=blue,pdfencoding=auto,psdextra,bookmarksnumbered=true]{hyperref}

% ------------------------------------------------------------------------------
% 8. Authentic GTM Cover Command (\makegtmcover)
% ------------------------------------------------------------------------------
\RequirePackage{emptypage}
\newcommand{\makegtmcover}{%
  \hypersetup{pageanchor=false}%
  \begin{titlepage}
  \thispagestyle{empty}
  \begin{tikzpicture}[remember picture, overlay]
    % 1. White background
    \fill[white] (current page.south west) rectangle (current page.north east);

    % 2. Yellow field for lower 72.5% of page
    \coordinate (splitLeft) at ($(current page.south west)!0.725!(current page.north west)$);
    \coordinate (splitRight) at ($(current page.south east)!0.725!(current page.north east)$);
    \fill[gtmyellow] (current page.south west) rectangle (splitRight);

    % 3. Top Masthead: High-res authentic GTM "Graduate Texts in Mathematics"
    \node[anchor=south west, inner sep=0pt] at ($(splitLeft) + (6mm, 4.5mm)$) {
      \includegraphics[width=143mm, height=58mm, keepaspectratio]{assets/gtm_masthead_warm.png}
    };

    % 4. Yellow field contents
    % Author
    \node[anchor=north west, inner sep=0pt] at ($(splitLeft) + (32mm, -16mm)$) {
      {\gtmtitlefont\bfseries\fontsize{24}{28}\selectfont\color{black} John B. Conway}
    };

    % Book Title
    \node[anchor=north west, inner sep=0pt] at ($(splitLeft) + (32mm, -39mm)$) {
      \begin{minipage}{115mm}
        \linespread{0.92}\selectfont
        {\gtmtitlefont\bfseries\fontsize{32}{36}\selectfont\color{black}
        A Course in\\[10pt]
        Functional\\[10pt] Analysis}
      \end{minipage}
    };

    % Edition
    \node[anchor=north west, inner sep=0pt] at ($(splitLeft) + (32mm, -90mm)$) {
      {\gtmtitlefont\bfseries\fontsize{17}{20}\selectfont\color{black} Second Edition}
    };

    % 5. Bottom Logo & Publisher
    % Springer Knight Logo
    \node[anchor=south west, inner sep=0pt] (logo) at ($(current page.south west) + (24mm, 9mm)$) {
      \includegraphics[width=1.0cm, keepaspectratio]{assets/original-front-knight.png}
    };

    % Publisher Text
    \node[anchor=south west, inner sep=0pt] at ($(logo.south east) + (4mm, 1.5mm)$) {
      \begin{minipage}{90mm}
        \linespread{1.08}\selectfont
        {\rmfamily\bfseries\fontsize{15}{17}\selectfont\color{black}
        Springer}
      \end{minipage}
    };
  \end{tikzpicture}
  \end{titlepage}
  \cleardoublepage
  \hypersetup{pageanchor=true}%
}

\endinput