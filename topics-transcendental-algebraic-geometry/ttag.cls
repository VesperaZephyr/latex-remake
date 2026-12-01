%% ttag.cls -- Topics in Transcendental Algebraic Geometry (Annals of Math. Studies 106)
%% Re-typeset class. Page: 6 1/8 x 9 1/4 in; 10pt/13pt; text width 30pc; leqno.
%% Conventions: UTF-8 (no BOM), CRLF line endings.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ttag}[2026/11/30 v1.1 Annals Studies 106 re-typeset]

\LoadClass[10pt,leqno]{book}

\RequirePackage{geometry}
% amsmath freezes the equation-number position at load time; make sure leqno
% (from the class line above) always reaches it.
\PassOptionsToPackage{leqno}{amsmath}
\RequirePackage{amsmath,amssymb}
\RequirePackage{fancyhdr}
\RequirePackage{tikz}
\RequirePackage{tikz-cd}
\RequirePackage{xcolor}
\RequirePackage[colorlinks=true,linkcolor=blue!70!black,urlcolor=blue!70!black]{hyperref}

% ---------------------------------------------------------------- geometry
\geometry{
  paperwidth=441pt, paperheight=666pt,
  textwidth=30pc,
  textheight=522pt,
  top=48pt, headsep=14pt, headheight=14pt,
  footskip=30pt,
  marginparwidth=0pt, marginparsep=0pt
}

% leading 10/13
\linespread{1.0833}
\setlength{\parindent}{1.5em}
\setlength{\parskip}{0pt}

% ---------------------------------------------------------------- math letter style
% Retain the compact upright summation glyph used in the source.
\let\smallsum\Sigma
% Use the default Latin math italic and the italic uppercase Greek glyphs.
\let\Gamma\varGamma
\let\Delta\varDelta
\let\Theta\varTheta
\let\Lambda\varLambda
\let\Xi\varXi
\let\Pi\varPi
\let\Sigma\varSigma
\let\Upsilon\varUpsilon
\let\Phi\varPhi
\let\Psi\varPsi
\let\Omega\varOmega

% ---------------------------------------------------------------- running heads
% verso (even, folio outer-left): AUTHOR centered
% recto (odd,  folio outer-right): chapter short title centered
\newcommand{\runningheadauthor}{}
\newcommand{\runningheadtitle}{}

\fancypagestyle{main}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \fancyhead[LE]{\footnotesize\thepage}%
  \fancyhead[RO]{\footnotesize\thepage}%
  \fancyhead[CE]{\footnotesize\scshape\runningheadauthor}%
  \fancyhead[CO]{\footnotesize\scshape\runningheadtitle}%
}
\fancypagestyle{plain}{%  chapter openers: folio bottom center, no head
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \fancyfoot[C]{\footnotesize\thepage}%
}
\pagestyle{main}

% folio locking: only forward, per Samuel-style discipline
\newcommand{\setfolio}[1]{%
  \ifnum#1>\value{page}\setcounter{page}{#1}\fi}

% ---------------------------------------------------------------- chapter machinery
\newcounter{chapabs}                    % never reset; used for unique hyperref anchors
\renewcommand{\theHequation}{\arabic{chapabs}.\arabic{equation}}

% \chaphead{I}{VARIATION OF HODGE STRUCTURE}{Phillip Griffiths}{Written by Loring Tu}{Variation of Hodge Structure}{Phillip Griffiths}{3}
%   #1 chapter numeral as printed   #2 title (may contain \\)
%   #3 author line                  #4 optional "written by" line ({} = none)
%   #5 running head title           #6 running head author
%   #7 original printed folio for the chapter opening page (folio lock)
\newcommand{\chaphead}[7]{%
  \clearpage\thispagestyle{plain}%
  \setfolio{#7}%
  \stepcounter{chapabs}%
  \setcounter{equation}{0}%
  \phantomsection\label{chap:#1}%
  \pdfbookmark[0]{Chapter #1. #5}{chap:#1}%
  \begingroup
    \centering
    {\normalsize Chapter #1\par}
    \vspace{\baselineskip}
    {\normalsize #2\par}
    \vspace{\baselineskip}
    {\normalsize #3\par}
    \ifx\\#4\\
    \else
      \vspace{\baselineskip}
      {\normalsize #4\par}
    \fi
    \vspace{1.5\baselineskip}
  \endgroup
  \@afterindentfalse\@afterheading
  \renewcommand{\runningheadauthor}{#6}%
  \renewcommand{\runningheadtitle}{#5}%
}

% ---------------------------------------------------------------- sections
% \secp{1}{Hodge structures}{I.1}  ->  "§1. *Hodge structures*" + label sec:I.1
\newcommand{\secp}[3]{%
  \par\vspace{\baselineskip}%
  {\noindent\normalsize\phantomsection\label{sec:#3}%
   \pdfbookmark[1]{\S#1. #2}{sec:#3}%
   \S#1.~\textit{#2}\par}%
  \nobreak\vspace{0.5\baselineskip}\nopagebreak
}
% unnumbered run-in style heading:  \subhead*{Introduction}{key}  (italic, as in Donagi)
\newcommand{\subhead}[3][2]{%
  \par\vspace{\baselineskip}%
  {\noindent\phantomsection\label{sec:#3}%
   \pdfbookmark[#1]{#2}{sec:#3}%
   \textit{#2}\par}%
  \nobreak\vspace{0.5\baselineskip}\nopagebreak
}

% Anchor a hand-set marker without borrowing the previous counter value.
\newcommand{\anchoredlabel}[2]{%
  \phantomsection
  \begingroup\def\@currentlabel{#2}\label{#1}\endgroup
}

% ---------------------------------------------------------------- statements (manual numbers + hidden anchors)
% \begin{stmt}{THEOREM 1.14 (Lefschetz Theorem on (1,1)-Classes).}{I.14}{1.14}
%   #1 full printed head (bold), #2 label key -> stmt:#2, #3 what \ref prints
\newenvironment{stmt}[3]{%
  \par\addvspace{\medskipamount}%
  \begingroup\noindent
  \phantomsection
  \edef\@currentlabel{#3}%
  \label{stmt:#2}%
  \textbf{#1}\hspace{0.5em}\itshape
}
 {\par\endgroup\addvspace{\medskipamount}}

% \rt -- inside a stmt: resume roman text after a display (the original sets
% statement lead-ins in italic and continuation text after displays in roman).
\newcommand{\rt}{\normalfont}

% unnumbered statement-like paragraph (OPEN QUESTIONS. / PROBLEM. / EXAMPLES OF ...):
% \begin{stmtstar}{EXAMPLES OF HODGE STRUCTURES.} ... \end{stmtstar}
\newenvironment{stmtstar}[1]{%
  \par\addvspace{\medskipamount}%
  \begingroup\noindent\textbf{#1}\hspace{0.5em}%
}
 {\par\endgroup\addvspace{\medskipamount}}

% ---------------------------------------------------------- Ch III house style
% \sphead{TEXT} -- Monotype letterspaced caps (normal weight). Word gaps must be
% written as \space (undelimited arg scanning skips raw spaces); every braced
% group / control sequence counts as one token (no tracking inside it).
\newcommand{\sphead}[1]{\sphead@i#1\@nil}
\def\sphead@i#1#2\@nil{%
  \ifx#1\space\space\else#1\fi
  \ifx\@nil#2\@nil\else
    \ifx#1\space\else\hspace{0.08em}\fi
    \sphead@i#2\@nil
  \fi}
% stmtR -- Ch III numbered statement: letterspaced-caps head (normal weight),
% ROMAN body (no \itshape). \begin{stmtR}{OBSERVATION\space 1.}{III.1}{1}
\newenvironment{stmtR}[3]{%
  \par\addvspace{\medskipamount}%
  \begingroup\noindent
  \phantomsection
  \edef\@currentlabel{#3}%
  \label{stmt:#2}%
  \sphead{#1}\hspace{0.5em}%
}
 {\par\endgroup\addvspace{\medskipamount}}
% stmtstarR -- Ch III unnumbered head (EXPLANATION. / NOTATION. / CONSTRUCTION #n.),
% roman body, italic runs via \textit.
\newenvironment{stmtstarR}[1]{%
  \par\addvspace{\medskipamount}%
  \begingroup\noindent\sphead{#1}\hspace{0.5em}%
}
 {\par\endgroup\addvspace{\medskipamount}}

% ---------------------------------------------------------------- proof
% "Proof." italic head, roman body, no QED mark (as printed).
% proofx    : unindented run-in start (Ch I, Ch XIII style)
% proofxind : starts like an indented paragraph (Ch IV style, per original)
\newenvironment{proofx}{%
  \par\noindent\begingroup\textit{Proof.}\hspace{0.5em}\ignorespaces
}
 {\par\endgroup}
\newenvironment{proofxind}{%
  \par\indent\begingroup\textit{Proof.}\hspace{0.5em}\ignorespaces
}
 {\par\endgroup}

% ---------------------------------------------------------------- per-chapter references
% \referenceshead  -- centered REFERENCES heading
\newcommand{\referenceshead}{%
  \par\addvspace{\bigskipamount}%
  {\centering REFERENCES\par}%
  \nobreak\vspace{0.5\baselineskip}\nopagebreak
}
% \bibentry{I.1}{1} -- bracketed entry, anchor for \hyperref[bib:I.1]{[1]}
% body text follows on the same line; hanging indent aligns under the text.
\newcommand{\bibentry}[2]{%
  \par\addvspace{3pt}%
  \noindent\hangindent=2em\hangafter=1
  \anchoredlabel{bib:#1}{#2}%
  \makebox[2em][l]{[#2]}\ignorespaces
}

% ---------------------------------------------------------------- equations
% Chapter I convention: statements silently consume the equation counter so that
% numbered equations print (8),(9),... sharing one chapter-wide sequence.
\renewcommand{\theequation}{\arabic{equation}}
% \stmtconsume  -- advance the equation counter without printing (inside stmt envs when needed)
\newcommand{\stmtconsume}{\stepcounter{equation}}

% ---------------------------------------------------------------- front-matter titlepage helpers
\newenvironment{centerpage}{%
  \clearpage\thispagestyle{plain}\begingroup\centering\vspace*{\fill}%
}
 {\vspace*{\fill}\endgroup\clearpage}

\endinput
