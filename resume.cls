\NeedsTeXFormat{LaTeX2e}[2022-11-01]
\ProvidesClass{resume}[2026/12/15 Dcv resume class]

%% ── Base class ──────────────────────────────────────────────────────────────
\LoadClass{article}

%% ── Packages ────────────────────────────────────────────────────────────────
\RequirePackage{xcolor}
\RequirePackage[T1]{fontenc}
\RequirePackage{fontawesome}
\RequirePackage[hidelinks]{hyperref}
\RequirePackage{array}
\RequirePackage{graphicx}
\RequirePackage{titlesec}
\RequirePackage{xparse}
\RequirePackage{etoolbox}
\RequirePackage{tikz}
\usetikzlibrary{calc, positioning, shapes.misc, decorations.text}

%% ═══════════════════════════════════════════════════════════════════════════
%%  Theme system
%%
%%  \cvDefineTheme maps 10 raw colour names onto the 10 semantic colour roles.
%%  All theme option declarations live in resume-themes.sty.
%%
%%  Roles:
%%    #1 Surface          page background
%%    #2 MutedSurface     subtle panels / sidebar
%%    #3 Primary          header bar, section titles
%%    #4 Secondary        supporting text colour and background badges
%%    #5 Accent           pills, dots, links, badges
%%    #6 Outline          borders, tag outlines, rules
%%    #7 Text             body text
%%    #8 TextMuted        dates, subtitles
%%    #9 TextInverse      text on dark/accent backgrounds
%%    #10 OutlineAccent   variant of outline for accented elements (e.g. pill borders)
%% ═══════════════════════════════════════════════════════════════════════════
\NewDocumentCommand{\cvDefineTheme}{ m m m m m m m m m }{%
  \colorlet{cvSurface}        {#1}%
  \colorlet{cvMutedSurface}   {#2}%
  \colorlet{cvPrimary}        {#3}%
  \colorlet{cvSecondary}      {#4}%
  \colorlet{cvAccent}         {#5}%
  \colorlet{cvOutline}        {#6}%
  \colorlet{cvText}           {#7}%
  \colorlet{cvTextMuted}      {#8}%
  \colorlet{cvTextInverse}    {#9}%
  \cvDefineThemeExtended
}

\NewDocumentCommand{\cvDefineThemeExtended}{ m }{% 1 arg
  \colorlet{cvOutlineAccent}  {#1}%
}

\RequirePackage{resume-themes}

\ExecuteOptions{theme-light}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

%% ═══════════════════════════════════════════════════════════════════════════
%%  Apply Core Colors 
%% ═══════════════════════════════════════════════════════════════════════════
\pagecolor{cvSurface}
\color{cvText}

%% ═══════════════════════════════════════════════════════════════════════════
%%  Spacing
%% ═══════════════════════════════════════════════════════════════════════════
\newlength{\cvEntryGap}    \setlength{\cvEntryGap}{4pt}
\newlength{\cvEntryGapEnd} \setlength{\cvEntryGapEnd}{1pt}

\setlength{\parindent}{0pt}
\setlength{\emergencystretch}{2pt}

%% ═══════════════════════════════════════════════════════════════════════════
%%  Section headings
%% ═══════════════════════════════════════════════════════════════════════════
\NewDocumentCommand{\cvsectionformat}{ m }{%
  \hbox to \linewidth{%
    {\color{cvAccent}\leaders\vrule height 3.5pt depth -0.25ex\hfill\relax}%
    \hspace{6pt}#1\hspace{6pt}%
    {\color{cvAccent}\leaders\vrule height 3.5pt depth -0.25ex\hfill\relax}%
  }%
}

\titleformat{\section}
  {\color{cvPrimary}\scshape\large\bfseries}
  {}{0pt}{\cvsectionformat}
\titlespacing{\section}{0pt}{5pt}{-8pt}

%% ═══════════════════════════════════════════════════════════════════════════
%%  Inline helpers
%% ═══════════════════════════════════════════════════════════════════════════

%% \icon{fa-symbol}{colour}{label}
\NewDocumentCommand{\icon}{ m m m }{%
  {\color{#2}#1}\hspace{3pt}#3\hspace{6pt}%
}

%% \cvtech{text} — filled accent pill (tech stack)
\tikzset{cv@pill/.style={
  rounded corners=3pt,
  inner xsep=0.45em, inner ysep=0.45em,
  minimum height=1.4em,
  text height=0.7em, text depth=0.2em,
  baseline=-0.4ex,
}}


\NewDocumentCommand{\cvtech}{ m }{%
  \tikz\node[cv@pill, fill=cvSecondary, draw=cvOutlineAccent]
    {\color{cvAccent}\bfseries\footnotesize #1};\ \hspace{1pt}%
}

%% \cvLanguage{name}{level}  e.g. \cvLanguage{French}{Native}
\NewDocumentCommand{\cvLanguage}{ m m }{%
  {\color{cvText}\textbf{#1}}~%
  \tikz[baseline=-0.4ex]\node[fill=cvAccent, rounded corners=2pt]{%
    \fontsize{7pt}{7pt}\color{cvTextInverse}%
    \textbf{\MakeUppercase{#2}}%
  };%
}

%% ═══════════════════════════════════════════════════════════════════════════
%%  Profile picture  — circular crop
%% ═══════════════════════════════════════════════════════════════════════════
\NewDocumentCommand{\roundpic}{ m }{%
  \begin{tikzpicture}
    \draw[cvAccent, line width=2pt, path picture={%
      \node at (path picture bounding box.center) [yshift=-0.5cm]
        {\includegraphics[height=5.5cm, keepaspectratio]{#1}};%
    }](0,0) circle (1.7);
  \end{tikzpicture}%
}

%% ═══════════════════════════════════════════════════════════════════════════
%%  Page header
%%
%%  \cvheader{firstname}{lastname}{role}{position}{picture}{contact-block}
%%
%%  contact-block is free-form inline content, e.g.:
%%    \icon{\faAt}{cvAccent}{\href{mailto:you@example.com}{you@example.com}}
%%    \icon{\faPhone}{cvAccent}{+33 6 00 00 00 00}
%% ═══════════════════════════════════════════════════════════════════════════
\NewDocumentCommand{\cvheader}{ m m m m m +m }{%
  \begin{tikzpicture}[remember picture, overlay]
    %% Coloured background bar
    \node[rectangle, fill=cvPrimary, anchor=north,
          minimum width=\paperwidth, minimum height=4.5cm]
      (header) at (current page.north){};

    %% Circular profile picture
    \node[anchor=center, xshift=3.25cm, yshift=-2.25cm]
      (pic) at (header.north west){\roundpic{#5}};

    %% Name — \textbf{Lastname} Firstname
    \node[anchor=west, text=cvTextInverse, inner sep=0pt,
          right=0.5cm of pic, yshift=1.2cm]
      (name){\Huge\textbf{#2}~#1};

    %% Role / title line
    \node[anchor=north west, text=cvTextInverse,
          inner xsep=6pt, inner ysep=6pt, text width=0.72\textwidth]
      (role) at (name.south west){\large #3};

    %% Current position line
    \node[anchor=north west, text=cvTextInverse,
          inner xsep=6pt, inner ysep=0pt, yshift=-0.2cm, text width=0.72\textwidth]
      at (role.south west){\large #4};

    %% Contact row — centred along the bottom of the bar
    \node[anchor=south, text=cvTextInverse,
          inner sep=0pt, yshift=0.4cm, xshift=1.5cm,
          text width=\textwidth, align=center]
      at (header.south){\small #6};
  \end{tikzpicture}%
  \vspace{2.8cm}%
}

%% ═══════════════════════════════════════════════════════════════════════════
%%  Timeline entry commands
%%
%%  Each command produces one or more table rows.  Use inside:
%%    \begin{tabular}{r | p{\cvTimelineTextWidth} c}  ← \cvWorkEvent (3 cols)
%%    \begin{tabular}{r | p{\cvTimelineTextWidth}}     ← others (2 cols)
%%
%%  Separate rows with \\[\cvEntryGap]; use \\[\cvEntryGapEnd] on the last
%%  row so no gap is wasted after the final entry.
%%
%%  The description argument accepts \par (long arg, marked with +m).
%% ═══════════════════════════════════════════════════════════════════════════

%% Small accent dot on the timeline — placed before every entry title
\NewDocumentCommand{\cv@dot}{}{%
  \tikz[baseline=-0.6ex]%
    \draw[fill=cvAccent, draw=none](0,0) circle (3pt);%
}

%% \cvWorkEvent{dates}{company}{role}{city}{description}{logo}{gap}
\NewDocumentCommand{\cvWorkEvent}{ m m m m +m m m }{%
  \parbox[t]{2cm}{%
    \raggedleft
    {\color{cvTextMuted}\footnotesize #1}\par\vspace{10pt}%
    \includegraphics[width=1.2cm, height=1.2cm, keepaspectratio]{#6}%
  } &
  \cv@dot~\textbf{#2}\vspace{2pt}\newline
  \textsc{#3} $\cdot$ \textcolor{cvAccent}{#4~\faMapMarker}\vspace{2pt}\newline
  {\color{cvText}\footnotesize #5}\vspace{#7} &%
}

%% \cvProjectEvent{dates}{title}{status}{description}{gap}
%% status is optional — pass {} to omit it
\NewDocumentCommand{\cvProjectEvent}{ m m m +m m }{%
  \parbox[t]{2cm}{\raggedleft{\color{cvTextMuted}\footnotesize #1}} &
  \cv@dot~\textbf{#2}%
  \ifblank{#3}{}{ $\cdot$ \textcolor{cvAccent}{\footnotesize #3}}%
  \vspace{2pt}\newline
  {\color{cvText}\footnotesize #4}\vspace{#5}%
}

%% \cvEduEvent{dates}{degree}{institution}{description}{gap}
\NewDocumentCommand{\cvEduEvent}{ m m m m m }{%
  \parbox[t]{2cm}{\raggedleft{\color{cvTextMuted}\footnotesize #1}} &
  \cv@dot~\textbf{#2}\vspace{2pt}\newline
  \textsc{#3}\newline
  {\color{cvText}\footnotesize #4}\vspace{#5}%
}
