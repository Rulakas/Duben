% SPDX-License-Identifier: MIT
% !TeX program = xelatex
% !TeX encoding = UTF-8
\NeedsTeXFormat{LaTeX2e}[2022-06-01]
\ProvidesClass{duben}[2026/12/06 v0.2.0 Duben Chinese humanities typesetting]
\RequirePackage{iftex}
\RequireXeTeX
\def\DubenFontset{texlive}
\newif\ifDubenNumbered
\newif\ifDubenOpenRight
\newif\ifDubenTwoSide
\DeclareOption{fontset=libre}{\def\DubenFontset{libre}}
\DeclareOption{fontset=texlive}{\def\DubenFontset{texlive}}
\DeclareOption{fontset=classic}{\def\DubenFontset{classic}}
\DeclareOption{numbered}{\DubenNumberedtrue}
\DeclareOption{unnumbered}{\DubenNumberedfalse}
\DeclareOption{oneside}{\DubenTwoSidefalse}
\DeclareOption{twoside}{\DubenTwoSidetrue}
\DeclareOption{openright}{\DubenOpenRighttrue}
\DeclareOption{openany}{\DubenOpenRightfalse}
\DeclareOption{a4paper}{}
\DeclareOption*{\ClassError{duben}{Unknown option `\CurrentOption'}{Supported options: fontset=texlive, fontset=libre, fontset=classic, numbered, unnumbered, oneside, twoside, openany, openright, a4paper.}}
\ProcessOptions*\relax
\ifDubenTwoSide\PassOptionsToClass{twoside}{ctexart}\else\PassOptionsToClass{oneside}{ctexart}\fi
\ifDubenOpenRight\ifDubenTwoSide\else
  \ClassError{duben}{openright requires twoside}{Use twoside,openright or openany.}
\fi\fi
\LoadClass[UTF8,scheme=plain,fontset=none,zihao=-4,a4paper]{ctexart}
\RequirePackage{duben-design}
\RequirePackage{geometry}
\geometry{a4paper,left=\DubenSideMargin,right=\DubenSideMargin,
  top=\DubenTopMargin,bottom=\DubenBottomMargin}
\ifDubenTwoSide
  \geometry{inner=\dimexpr\DubenSideMargin+\DubenDuplexShift\relax,outer=\dimexpr\DubenSideMargin-\DubenDuplexShift\relax}
\fi
\RequirePackage{fontspec}
\RequirePackage{amsmath}
\RequirePackage{graphicx}
\RequirePackage{adjustbox}
\RequirePackage{array,tabularx,booktabs,longtable,multirow}
\RequirePackage{siunitx}
\RequirePackage{caption,subcaption}
\RequirePackage{pdflscape}
\RequirePackage{enumitem}
\RequirePackage{needspace}
\RequirePackage[bottom]{footmisc}
\RequirePackage{xurl}
\RequirePackage[unicode,hidelinks,bookmarksdepth=0]{hyperref}
\urlstyle{same}
\RequirePackage{duben-fonts}
\newcommand{\DubenArticleBreak}{%
  \clearpage
  \ifDubenOpenRight
    \ifodd\value{page}\else\hbox{}\thispagestyle{empty}\newpage\fi
  \fi}

\makeatletter
\renewcommand{\normalsize}{%
  \@setfontsize\normalsize{\DubenBodySize}{\DubenBodyLeading}%
  \abovedisplayskip=10bp \belowdisplayskip=10bp
  \abovedisplayshortskip=0bp \belowdisplayshortskip=6bp
}
\renewcommand{\small}{\@setfontsize\small{\DubenSmallSize}{\DubenSmallLeading}}
\renewcommand{\footnotesize}{\@setfontsize\footnotesize{\DubenNoteSize}{\DubenNoteLeading}}
\makeatother
\linespread{1}
\AtBeginDocument{%
  \normalsize
  \setlength{\parindent}{\DubenIndent}%
  \setlength{\parskip}{0bp}%
  \setlength{\topskip}{15.2bp}%
  \setlength{\emergencystretch}{1em}%
}
\ifDubenNumbered\pagestyle{plain}\else\pagestyle{empty}\fi
\raggedbottom
\clubpenalty=1500
\widowpenalty=1500
\displaywidowpenalty=1500
\interfootnotelinepenalty=1000

\newif\ifBookContentsPages
\BookContentsPagestrue
\newcommand{\BookNumberedPages}{\pagestyle{plain}\BookContentsPagestrue}

\RequirePackage{duben-contents}
\RequirePackage{duben-notes}
\RequirePackage{duben-materials}
\RequirePackage{duben-media}
\endinput
