% Shared style for the EN and IT resumes. Build with LuaLaTeX (see Makefile).
% Palette and body font follow the site's default light theme (src/styles/global.css).
% Every font used here ships with TeX Live, so the CI container can build it.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{resume}[2026/12/15 Single-column resume]
\LoadClass[10pt,a4paper]{article}

\RequirePackage[hmargin=17mm,top=10mm,bottom=9mm]{geometry}
\RequirePackage{fontspec}
\RequirePackage{xcolor}
\RequirePackage{fontawesome5}
\RequirePackage[explicit]{titlesec}
\RequirePackage{enumitem}
\RequirePackage{tikz}
\RequirePackage[hidelinks]{hyperref}

% ---------- Fonts ----------
\setmainfont{Inter}[
  Extension=.otf, Scale=0.92,
  UprightFont=*-Regular, BoldFont=*-SemiBold,
  ItalicFont=*-Italic, BoldItalicFont=*-SemiBoldItalic]
\newfontfamily\namefont{Inter}[Extension=.otf, UprightFont=*-ExtraBold, LetterSpace=-2.5]
\newfontfamily\monofont{CascadiaCode}[
  Extension=.otf, Scale=0.88, Ligatures=TeX, Contextuals=NoAlternate, RawFeature=-calt,
  UprightFont=*-Regular, BoldFont=*-SemiBold]

% ---------- Colours ----------
\definecolor{ink}{HTML}{1E1B4B}     % site light --color-maintext
\definecolor{accent}{HTML}{7C3AED}  % site light --color-accent
\definecolor{pop}{HTML}{EC4899}     % playful second accent, used sparingly
\definecolor{muted}{HTML}{5B5F7A}
\definecolor{band}{HTML}{F5F3FF}    % site light --color-background
\definecolor{pill}{HTML}{EDE9FE}
\definecolor{line}{HTML}{DDD6FE}

\pagestyle{empty}
\setlength{\parindent}{0pt}
\raggedright
\hyphenpenalty=10000
\AtBeginDocument{\color{ink}}

% ---------- Sections: "// experience ────────" ----------
\titleformat{\section}{\monofont\large\bfseries\color{accent}}{}{0pt}
  {\textcolor{pop}{//}\,\MakeLowercase{#1}\hspace{0.6em}{\color{line}\leaders\vrule height 0.42em depth -0.32em\hfill}}
\titlespacing*{\section}{0pt}{5pt}{2.5pt}

\setlist[itemize]{leftmargin=1.1em,itemsep=0pt,topsep=1pt,parsep=0pt,
  label={\tikz[baseline=-0.55ex]\fill[accent] (0,0) circle (1.4pt);}}

% ---------- Small pieces ----------
% Rounded tag: \pill{text}
\newcommand{\pill}[1]{\tikz[baseline=(p.base)]\node[fill=pill,text=accent,rounded corners=5.5pt,
  inner xsep=5pt,inner ysep=2.2pt,font=\monofont\small](p){\strut #1};}
% Skill chip: \chip{text}
\newcommand{\chip}[1]{\tikz[baseline=(c.base)]\node[fill=band,draw=line,line width=0.6pt,
  rounded corners=3pt,inner xsep=4.5pt,inner ysep=1.6pt,font=\small](c){\strut #1};}

% ---------- Header band ----------
% \resumeheader{name}{title}{contact lines}
\newsavebox\hdrbox
\newlength\bandheight
\newcommand{\resumeheader}[3]{%
  % build/photo.jpg is made by the Makefile when a profile picture exists.
  \IfFileExists{build/photo.jpg}{\def\textshare{\dimexpr\textwidth-34mm\relax}}%
    {\def\textshare{\textwidth}}%
  \sbox\hdrbox{\parbox[b]{\textshare}{%
    {\namefont\fontsize{30}{32}\selectfont #1}\par\vspace{5pt}
    {\monofont\large\color{accent}\textcolor{pop}{>}\ #2\,%
      \tikz[baseline=-0.25ex]\fill[pop] (0,-0.2ex) rectangle (0.45em,1.6ex);}\par\vspace{8pt}
    {\small #3}}}%
  \setlength\bandheight{\dimexpr 10mm+\ht\hdrbox+\dp\hdrbox+4mm\relax}%
  \begin{tikzpicture}[remember picture,overlay]
    \fill[band] (current page.north west) rectangle ([yshift=-\bandheight]current page.north east);
    \begin{scope}
      \clip (current page.north west) rectangle ([yshift=-\bandheight]current page.north east);
      \fill[accent,opacity=0.10] ([xshift=-22mm,yshift=-4mm]current page.north east) circle (26mm);
      \fill[pop,opacity=0.10] ([xshift=-48mm,yshift=-\bandheight+2mm]current page.north east) circle (13mm);
      \fill[accent,opacity=0.18] ([xshift=-62mm,yshift=-12mm]current page.north east) circle (2.2mm);
    \end{scope}
    \shade[left color=accent,right color=pop]
      ([yshift=-\bandheight]current page.north west) rectangle ([yshift=-\bandheight-1.3mm]current page.north east);
    \IfFileExists{build/photo.jpg}{%
      \coordinate (photo) at ([xshift=-31mm,yshift=-0.5*\bandheight]current page.north east);
      \begin{scope}
        \clip (photo) circle (14mm);
        \node[inner sep=0pt] at (photo) {\includegraphics[width=28mm]{build/photo.jpg}};
      \end{scope}
      \draw[accent,line width=1pt] (photo) circle (14mm);
    }{}%
  \end{tikzpicture}%
  \usebox\hdrbox\par
  \vspace{4.5mm}%
}
\newcommand{\contact}[2]{\mbox{\textcolor{accent}{\faIcon{#1}}\,\ #2}}
\newcommand{\contactsep}{\hspace{1.3em}}

% ---------- Entries ----------
% \job{position}{company}{location}{dates}
\newcommand{\job}[4]{%
  \par\addvspace{3.5pt}
  {\bfseries\large #1}\hfill\pill{#4}\par\nopagebreak\vspace{1pt}
  {\bfseries\color{accent}#2}{\color{muted}\enspace·\enspace#3}\par\nopagebreak
}
% \client{client and scope}{role}{dates}: one engagement inside a \job
\newcommand{\client}[3]{%
  \par\addvspace{3pt}
  {\bfseries #1}{\color{muted}\enspace·\enspace}{\color{accent}#2}\hfill
  {\monofont\small\color{muted}#3}\par\nopagebreak
}
% \project{name}{role}: undated entry on a single line, followed by a short paragraph
\newcommand{\project}[2]{%
  \par\addvspace{3.5pt}
  {\bfseries\large #1}{\color{muted}\enspace·\enspace#2}\par\nopagebreak\vspace{2pt}
}
% \degree{title}{school}{year}
\newcommand{\degree}[3]{%
  {\bfseries\large #1}\hfill\pill{#3}\par\vspace{1pt}
  {\bfseries\color{accent}#2}\par
}

% \skillrow{category}{comma-separated items}
\ExplSyntaxOn
\NewDocumentCommand{\skillrow}{mm}{%
  \par\noindent
  \parbox[t]{38mm}{\raggedright\leavevmode\monofont\small\color{muted}\strut\MakeLowercase{#1}}%
  \parbox[t]{\dimexpr\textwidth-38mm\relax}{\raggedright\leavevmode\lineskip=3pt
    \clist_map_inline:nn {#2} {\chip{##1}\hspace{3pt plus 1pt}}\strut}\par\vspace{1pt}
}
\ExplSyntaxOff

% \lang{language}{level}{dots out of 5}; put three in a row
\newcommand{\lang}[3]{%
  \parbox[t]{0.333\textwidth}{%
    {\bfseries #1}\enspace
    \tikz[baseline=-0.55ex]{\foreach \i in {1,...,5}{%
      \ifnum\i>#3\relax\fill[line] (\i*7.5pt,0) circle (2.4pt);%
      \else\fill[accent] (\i*7.5pt,0) circle (2.4pt);\fi}}\par
    {\small\color{muted}#2}}%
}

\newcommand{\consent}[1]{\par\vfill{\footnotesize\color{muted}#1\par}}
