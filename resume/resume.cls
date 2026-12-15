% Shared style for the EN and IT resumes. Build with LuaLaTeX (see Makefile).
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{resume}[2026/12/15 Minimal single-column resume]
\LoadClass[10pt,a4paper]{article}

\RequirePackage[hmargin=18mm,vmargin=15mm]{geometry}
\RequirePackage{fontspec}
\RequirePackage[default]{sourcesans}
\RequirePackage{xcolor}
\RequirePackage{fontawesome5}
\RequirePackage{titlesec}
\RequirePackage{enumitem}
\RequirePackage[hidelinks]{hyperref}

\definecolor{accent}{HTML}{14406B}
\definecolor{muted}{HTML}{555F6B}

\pagestyle{empty}
\setlength{\parindent}{0pt}
\raggedright
\hyphenpenalty=10000

\titleformat{\section}{\color{accent}\large\bfseries\scshape}{}{0pt}{}[\vspace{-1pt}\titlerule]
\titlespacing*{\section}{0pt}{9pt}{5pt}
\setlist[itemize]{leftmargin=1.1em,itemsep=1pt,topsep=2pt,parsep=0pt,label=\textcolor{accent}{\textbullet}}

% \resumeheader{name}{title}
\newcommand{\resumeheader}[2]{%
  {\fontsize{26}{30}\selectfont\bfseries #1}\par\vspace{2pt}
  {\large\color{accent} #2}\par\vspace{4pt}
}
\newcommand{\contact}[2]{\mbox{\textcolor{accent}{\faIcon{#1}}\ #2}}
\newcommand{\contactsep}{\hspace{1.1em}}

% \job{position}{company}{location}{dates}
\newcommand{\job}[4]{%
  \par\addvspace{6pt}
  \textbf{#1}\hfill{\color{muted}#4}\par\nopagebreak
  {\color{accent}#2}{\color{muted}\ \textbullet\ #3}\par\nopagebreak
}

% \skillrow{category}{items}
\newcommand{\skillrow}[2]{\textbf{#1:} #2\par\vspace{1pt}}

\newcommand{\consent}[1]{\par\vfill{\footnotesize\color{muted}#1\par}}
