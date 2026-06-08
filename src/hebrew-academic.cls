%% hebrew-academic.cls
%% A custom LuaLaTeX document class for bidirectional Hebrew/English academic
%% documents. Built for assignment ex04 (group ido-nn01), course "Advanced AI
%% Systems" (Bar-Ilan, Dr. Yoram Segal).
%%
%% Design goal (lecture L07 §9): separate the document's *behaviour* (layout,
%% fonts, custom commands, BiDi rules) from its *content*. Fix this file once
%% and every document built on it is consistent and reproducible. Compile with:
%%     lualatex main.tex   (run twice for the TOC/references)
%%
%% Copyright (c) 2026 Ido Hershkovitz. Course work.

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{hebrew-academic}[2026/06/07 v1.0 Bidirectional Hebrew/English academic class for LuaLaTeX]

%% ---------------------------------------------------------------------------
%% 1. Base class + options
%% ---------------------------------------------------------------------------
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}
\ProcessOptions\relax
\LoadClass[11pt,oneside]{report}

%% ---------------------------------------------------------------------------
%% 2. Core packages
%% ---------------------------------------------------------------------------
\RequirePackage{geometry}
\geometry{a4paper,margin=2.5cm,headheight=14pt}
\RequirePackage{fontspec}
\RequirePackage[bidi=basic]{babel}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{colortbl}
\RequirePackage{tcolorbox}
\tcbuselibrary{breakable,listings}
\RequirePackage{listings}
\RequirePackage{tikz}
\usetikzlibrary{shapes.geometric,arrows.meta,positioning,fit,backgrounds}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{caption}
\RequirePackage[hidelinks,unicode,pdfencoding=unicode]{hyperref}

%% ---------------------------------------------------------------------------
%% 3. Languages & fonts (BiDi). Main = Hebrew (RTL), other = English (LTR).
%%    Hebrew via Noto (installed through Homebrew); English via Latin Modern.
%% ---------------------------------------------------------------------------
\babelprovide[import, main]{hebrew}
\babelprovide[import]{english}
%% Latin (LTR) fonts for English; Noto for Hebrew (RTL). bidi=basic (set at
%% package load) makes LuaTeX apply the Unicode BiDi algorithm so embedded
%% English runs render left-to-right correctly inside Hebrew text.
\babelfont{rm}{Latin Modern Roman}
\babelfont{tt}{Latin Modern Mono}
\babelfont[hebrew]{rm}[AutoFakeBold=2.0]{Noto Serif Hebrew}
\babelfont[hebrew]{sf}{Noto Sans Hebrew}
\babelfont[hebrew]{tt}{Noto Sans Hebrew}

%% Inline LTR English inside Hebrew text: \en{...}
\newcommand{\en}[1]{\foreignlanguage{english}{#1}}
%% Inline Hebrew inside English text: \he{...}
\newcommand{\he}[1]{\foreignlanguage{hebrew}{#1}}
%% An "english" (LTR) environment so \begin{english}...\end{english} keeps working.
\newenvironment{english}{\begin{otherlanguage}{english}}{\end{otherlanguage}}
%% A Hebrew font for tcolorbox titles (tcolorbox renders titles outside babel's
%% language hooks, so we force a Hebrew face here; AutoFakeBold gives weight).
\newfontfamily\hebtitlefont[Script=Hebrew,AutoFakeBold=2.2]{Noto Serif Hebrew}

%% Make our custom macros transparent when hyperref builds PDF bookmark strings,
%% so titles become clean Unicode bookmarks instead of being typeset (which
%% would drop Hebrew glyphs to a Latin fallback font and warn).
\pdfstringdefDisableCommands{%
  \let\en\@firstofone
  \let\he\@firstofone
  \let\textbf\@firstofone
  \let\mixedcell\@firstofone
  \let\hc\@firstofone
}

%% ---------------------------------------------------------------------------
%% 4. Palette
%% ---------------------------------------------------------------------------
\definecolor{accent}{HTML}{1F3B73}     % deep blue
\definecolor{accentlight}{HTML}{E8EEF7}
\definecolor{warn}{HTML}{B23A48}       % red
\definecolor{warnlight}{HTML}{F7E8EA}
\definecolor{olive}{HTML}{8A8B3C}
\definecolor{olivelight}{HTML}{F3F3DF}
\definecolor{codebg}{HTML}{F4F4F4}
\definecolor{codeframe}{HTML}{C9C9C9}

%% ---------------------------------------------------------------------------
%% 5. Headers / footers (BiDi-aware)
%% ---------------------------------------------------------------------------
\pagestyle{fancy}
\fancyhf{}
\fancyhead[R]{\small\nouppercase{\rightmark}}
\fancyhead[L]{\small\thepage}
\renewcommand{\headrulewidth}{0.4pt}
\fancyfoot[C]{\small\en{ido-nn01-ex04}}

%% ---------------------------------------------------------------------------
%% 6. Section styling
%% ---------------------------------------------------------------------------
\titleformat{\chapter}[display]
  {\bfseries\Huge\color{accent}}
  {\chaptertitlename\ \thechapter}{10pt}{\Huge}
\titlespacing*{\chapter}{0pt}{0pt}{20pt}
\titleformat{\section}{\bfseries\Large\color{accent}}{\thesection}{0.6em}{}
\titleformat{\subsection}{\bfseries\large}{\thesubsection}{0.5em}{}

%% ---------------------------------------------------------------------------
%% 7. Custom boxes (tcolorbox)
%%    \begin{notebox}{title} ... \end{notebox}     -- blue informational
%%    \begin{warningbox}{title} ... \end{warningbox} -- red caution
%%    \begin{keybox}{title} ... \end{keybox}        -- olive key idea
%% ---------------------------------------------------------------------------
\newtcolorbox{notebox}[1]{breakable,colback=accentlight,colframe=accent,
  fonttitle=\hebtitlefont\bfseries,title={#1},left=2mm,right=2mm,top=1mm,bottom=1mm,
  boxrule=0.6pt,arc=1mm}
\newtcolorbox{warningbox}[1]{breakable,colback=warnlight,colframe=warn,
  fonttitle=\hebtitlefont\bfseries,title={#1},left=2mm,right=2mm,top=1mm,bottom=1mm,
  boxrule=0.6pt,arc=1mm}
\newtcolorbox{keybox}[1]{breakable,colback=olivelight,colframe=olive,
  fonttitle=\hebtitlefont\bfseries,title={#1},left=2mm,right=2mm,top=1mm,bottom=1mm,
  boxrule=0.6pt,arc=1mm}

%% ---------------------------------------------------------------------------
%% 8. Code box: \begin{pythonbox}{caption} ... \end{pythonbox}
%%    LTR, monospaced, light background. Good for code in an RTL document.
%% ---------------------------------------------------------------------------
\lstdefinestyle{hastyle}{
  basicstyle=\ttfamily\small,
  backgroundcolor=\color{codebg},
  frame=single,rulecolor=\color{codeframe},
  breaklines=true,columns=fullflexible,keepspaces=true,
  showstringspaces=false,numbers=left,numberstyle=\tiny\color{gray},
  xleftmargin=2em,framexleftmargin=1.5em,
}
\lstset{style=hastyle}
% A code environment that forces LTR so code reads correctly in an RTL doc.
\lstnewenvironment{pythonbox}[1][code]
  {\smallskip\noindent{\small\bfseries\en{#1}}\lstset{language=Python}}
  {\smallskip}

%% ---------------------------------------------------------------------------
%% 9. Tables: a "fancytable" with a coloured header row.
%%    Use \fancyhdrow inside the first row.
%% ---------------------------------------------------------------------------
% \fancyhdrow goes ONCE at the very start of a header row (it issues \rowcolor).
\newcommand{\fancyhdrow}{\rowcolor{accent}}
% \hc{...} formats each header cell: white text on the accent row.
% (No \bfseries: a coloured cell context can drop the Hebrew bold glyphs to a
%  Latin fallback font; the white-on-accent contrast already marks the header.)
\newcommand{\hc}[1]{{\color{white}#1}}
\newcommand{\mixedcell}[1]{\begin{english}#1\end{english}} % LTR cell content

%% ---------------------------------------------------------------------------
%% 10. Title-page helper: \makecoverpage
%% ---------------------------------------------------------------------------
\newcommand{\doctitle}{}
\newcommand{\docsubtitle}{}
\newcommand{\docauthor}{}
\newcommand{\docdate}{}
\newcommand{\settitleinfo}[4]{%
  \renewcommand{\doctitle}{#1}\renewcommand{\docsubtitle}{#2}%
  \renewcommand{\docauthor}{#3}\renewcommand{\docdate}{#4}}
\newcommand{\makecoverpage}{%
  \begin{titlepage}\centering
    \vspace*{3cm}
    {\bfseries\Huge\color{accent}\doctitle\par}
    \vspace{1cm}
    {\Large\docsubtitle\par}
    \vspace{2cm}
    {\large\docauthor\par}
    \vspace{0.5cm}
    {\large\docdate\par}
    \vfill
  \end{titlepage}}

%% ---------------------------------------------------------------------------
%% 11. IEEE-style bibliography helper (numeric [n]). Reproducible: no external
%%     bibtex/biber tool needed. Use \begin{ieeebib} \bibitem{key} ... \end{ieeebib}
%% ---------------------------------------------------------------------------
\newenvironment{ieeebib}
  {\begin{english}\begin{thebibliography}{99}\setlength{\itemsep}{2pt}}
  {\end{thebibliography}\end{english}}

\endinput
