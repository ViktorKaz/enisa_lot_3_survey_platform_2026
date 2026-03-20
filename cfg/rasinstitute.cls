\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{rasinstitute}[23/03/2021 Example LaTeX class]




%\RequirePackage{titlesec}
%\newcommand{\hsp}{\hspace{8pt}}
%\titleformat{\chapter}[display]
%
%%Chapters formatting
%{\normalfont\bfseries\color{rasblue}}
%{
%	\begin{tikzpicture}
%		\draw[fill=rasblue] (0,0) rectangle (2,2) node[pos=0.5]{	
%			{\Huge \color{white} \thechapter}
%		};
%	\end{tikzpicture}
%}
%{0pt}
%{\Huge}

%font

\RequirePackage[T1]{fontenc}
%\RequirePackage[russian,english]{babel} % for cyrillic
%\RequirePackage[eb]{ebgaramond} % defailt english font

%colors
\RequirePackage[table]{xcolor}

\definecolor{rasblue}{HTML}{31486F}
\definecolor{rasblue2}{HTML}{2375FF}
%\definecolor{rasgold}{HTML}{BEA34D}
\definecolor{rasgold}{HTML}{8E7A3A}
\definecolor{rasgold2}{HTML}{E5b40F}
\definecolor{rasgrey}{HTML}{EBEBEB}

%extend report class


\LoadClass{report}

% -----figure and table captions----
% used by fancycaptions option 
\RequirePackage{caption}
\DeclareCaptionFont{rasblue}{\sffamilycondensed \color{rasblue}}
\captionsetup{justification=raggedright,singlelinecheck=false}

%chapters

\RequirePackage{titlesec}
%option 1 with chapter numbers
\DeclareOption{academic}{
\titleformat{\chapter}[display]
{\normalfont \sffamily \bfseries\color{rasblue}}
{
	\begin{tikzpicture}
		\draw[fill=rasblue] (0,0) rectangle (2,2) node[pos=0.5]{	
		{\Huge \color{white} \thechapter}
	};
 \end{tikzpicture}
}
{0pt}
{\Huge}
}
%option 2 without chapter numbers
\DeclareOption{business}{
	\titleformat{\chapter}[display]
	{\Huge \raggedright \chapterfont \color{rasblue}}
	{ \thechapter.} % remove \thechapter to get rid of chapter numbers
	{0pt}
	{\Huge}
}




% figures and tables caption formatting --------
\DeclareOption{fancycaptions}{
\captionsetup[figure]{labelfont={rasblue, bf}}
\captionsetup[table]{labelfont={rasblue, bf}}
}
\ProcessOptions\relax

%sections
\titleformat{\section}{\sffamily \bfseries \color{rasblue}}{\thesection}{1em}{}
\titleformat{\subsection}{\sffamily \bfseries \color{rasblue}}{\thesubsection}{1em}{}
\titleformat{\subsubsection}{\sffamily \bfseries}{\thesubsubsection}{1em}{}

%\renewcommand{\normalsize}{\fontsize{12}{14}\selectfont}
%\setlength{\textwidth}{17.5cm}
%\setlength{\textheight}{22cm}

%font------------
\RequirePackage{fontspec}


\setmainfont{GaramondPremrPro}[
Path = fonts/GaramondPremrPro/,
%SizeFeatures={Size=12},
Extension = .otf ,
UprightFont = *,
ItalicFont = *-It,
%SmallCapsFont = *-Capt,
Contextuals=NoAlternate, % switches off long Q tails
BoldFont = *-Bd ]


\setsansfont{HelveticaLTStd}[
Path = fonts/Helvetica/,
Extension = .otf ,
UprightFont = *-Roman ,
ItalicFont = *-CondObl ,
BoldFont = *-Blk,
%SmallCapsFont = *-Roman,
]

\newfontface{\rmfamilytitle}{GaramondPremrPro}[
	Path = fonts/GaramondPremrPro/,
	Extension = .otf,
	UprightFont = *-Disp,
]

%\newfontface{\sffamilylight}{GillSansMTPro}[
%Path = fonts/GillSansMTPro/,
%Extension = .otf,
%UprightFont = *-Light,
%]

\newfontface{\sffamilycondensed}{HelveticaInseratLTStd}[
Path = fonts/Helvetica/,
Extension = .otf,
UprightFont = *-Roman,
]

\newfontface{\sffamilylight}{HelveticaLTStd}[
Path = fonts/Helvetica/,
Extension = .otf,
UprightFont = *-Light,
]

\newfontface{\chapterfont}{BodoniStd}[
Path = fonts/BodoniStd/,
Extension = .otf,
UprightFont = *,
]


\newfontfamily{\alternativesans}{TheinhardtPan}[
Path = fonts/Theinhardt/,
Extension = .otf,
UprightFont = *Regular,
ItalicFont = *RegularItalic,
BoldFont = *Bold,
Ligatures=TeX,
]