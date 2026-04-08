
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{simplehipstercv}[2023/06/22 A New Simple CV Template - Semantic]

\LoadClass[]{article}
\RequirePackage{xcolor}

\newcommand{\iconsize}{\Large}

% ---------------------------------------------------------------------------
% Theme Definition: Semantic & Abstract
% ---------------------------------------------------------------------------
\DeclareOption{theme-light}{
    % Palette
    \definecolor{cvSurface}{HTML}{FFFFFF}          % #FFFFFF Background of the page
    \definecolor{cvMutedSurface}{HTML}{F4F4F7}     % #F4F4F7 Subtle backgrounds (sidebar/dividers)
    \definecolor{cvPrimary}{HTML}{2D3436}          % #2D3436 High-contrast text/elements
    \definecolor{cvSecondary}{HTML}{636E72}        % #636E72 Low-contrast text/metadata
    \definecolor{cvAccent}{HTML}{0984E3}           % #0984E3 Highlights, links, bullet points
    \definecolor{cvOutline}{HTML}{DFE6E9}          % #DFE6E9 Borders and structural separators
    \definecolor{cvText}{HTML}{2D3436}             % #2D3436 Text color
    \definecolor{cvTextMuted}{HTML}{636E72}        % #636E72 Muted text color
    \definecolor{cvTextInverse}{HTML}{FFFFFF}      % #FFFFFF Inverse text color
    
    \newcommand{\paracolbackgroundoptions}{
        \backgroundcolor{c[0](4pt,4pt)(0.5\columnsep,4pt)}{cvMutedSurface}
        \backgroundcolor{c[1](0.5\columnsep,4pt)(4pt,4pt)}{cvSurface}
        \backgroundcolor{C[0](10000pt,10000pt)(0.5\columnsep,10000pt)}{cvMutedSurface}
        \backgroundcolor{C[1](0.5\columnsep,10000pt)(10000pt,10000pt)}{cvSurface}
    }
    \newcommand{\setasidefontcolour}{\color{cvText}}
}

\DeclareOption{theme-dark}{
    % Palette
    \definecolor{cvSurface}{HTML}{2D3436}         % #2D3436 Background of the page
    \definecolor{cvMutedSurface}{HTML}{1E272E}    % #1E272E Subtle backgrounds (sidebar/dividers)
    \definecolor{cvPrimary}{HTML}{FFFFFF}         % #FFFFFF High-contrast text/elements
    \definecolor{cvSecondary}{HTML}{B2BEC3}       % #B2BEC3 Low-contrast text/metadata
    \definecolor{cvAccent}{HTML}{74B9FF}          % #74B9FF Highlights, links, bullet points
    \definecolor{cvOutline}{HTML}{636E72}         % #636E72 Borders and structural separators
    \definecolor{cvText}{HTML}{DFE6E9}            % #DFE6E9 Text color
    \definecolor{cvTextMuted}{HTML}{B2BEC3}       % #B2BEC3 Muted text color
    \definecolor{cvTextInverse}{HTML}{2D3436}     % #2D3436 Inverse text color
    
    \newcommand{\paracolbackgroundoptions}{
        \backgroundcolor{c[0](4pt,4pt)(0.5\columnsep,4pt)}{cvMutedSurface}
        \backgroundcolor{c[1](0.5\columnsep,4pt)(4pt,4pt)}{cvSurface}
        \backgroundcolor{C[0](10000pt,10000pt)(0.5\columnsep,10000pt)}{cvMutedSurface}
        \backgroundcolor{C[1](0.5\columnsep,10000pt)(10000pt,10000pt)}{cvSurface}
    }
    \newcommand{\setasidefontcolour}{\color{cvText}}
}

\DeclareOption{theme-midnight}{
    % Palette
    \definecolor{cvSurface}{HTML}{F9F9FB}          % #F9F9FB Crisp off-white paper
    \definecolor{cvMutedSurface}{HTML}{EBEEF2}     % #EBEEF2 Soft foggy gray-blue
    \definecolor{cvPrimary}{HTML}{1A2A3A}          % #1A2A3A Deep midnight teal
    \definecolor{cvSecondary}{HTML}{6B7C93}        % #6B7C93 Muted slate blue
    \definecolor{cvAccent}{HTML}{B76E79}           % #B76E79 Rose gold / antique pink
    \definecolor{cvOutline}{HTML}{D8DCE4}          % #D8DCE4 Dusty lavender-gray
    \definecolor{cvText}{HTML}{1A2A3A}             % #1A2A3A Midnight teal text
    \definecolor{cvTextMuted}{HTML}{6B7C93}        % #6B7C93 Slate blue muted
    \definecolor{cvTextInverse}{HTML}{F9F9FB}      % #F9F9FB Off-white inverse
    
    \newcommand{\paracolbackgroundoptions}{
        \backgroundcolor{c[0](4pt,4pt)(0.5\columnsep,4pt)}{cvMutedSurface}
        \backgroundcolor{c[1](0.5\columnsep,4pt)(4pt,4pt)}{cvSurface}
        \backgroundcolor{C[0](10000pt,10000pt)(0.5\columnsep,10000pt)}{cvMutedSurface}
        \backgroundcolor{C[1](0.5\columnsep,10000pt)(10000pt,10000pt)}{cvSurface}
    }
    \newcommand{\setasidefontcolour}{\color{cvText}}
}

\DeclareOption{theme-garden}{
    % Palette
    \definecolor{cvSurface}{HTML}{FEF9F2}          % #FEF9F2 Warm cream / eggshell
    \definecolor{cvMutedSurface}{HTML}{EDF0EA}     % #EDF0EA Pale sage mist
    \definecolor{cvPrimary}{HTML}{3A5C4A}          % #3A5C4A Deep sage green
    \definecolor{cvSecondary}{HTML}{8B7B6B}        % #8B7B6B Warm taupe / stone
    \definecolor{cvAccent}{HTML}{D36B46}           % #D36B46 Burnt terracotta
    \definecolor{cvOutline}{HTML}{DFDCD5}          % #DFDCD5 Soft mushroom gray
    \definecolor{cvText}{HTML}{2C3E32}             % #2C3E32 Forest green-black
    \definecolor{cvTextMuted}{HTML}{8B7B6B}        % #8B7B6B Taupe muted
    \definecolor{cvTextInverse}{HTML}{FEF9F2}      % #FEF9F2 Cream inverse
    
    \newcommand{\paracolbackgroundoptions}{
        \backgroundcolor{c[0](4pt,4pt)(0.5\columnsep,4pt)}{cvMutedSurface}
        \backgroundcolor{c[1](0.5\columnsep,4pt)(4pt,4pt)}{cvSurface}
        \backgroundcolor{C[0](10000pt,10000pt)(0.5\columnsep,10000pt)}{cvMutedSurface}
        \backgroundcolor{C[1](0.5\columnsep,10000pt)(10000pt,10000pt)}{cvSurface}
    }
    \newcommand{\setasidefontcolour}{\color{cvText}}
}

\DeclareOption{theme-aurora}{
    % Palette
    \definecolor{cvSurface}{HTML}{F4F2FA}          % #F4F2FA Ghost lavender
    \definecolor{cvMutedSurface}{HTML}{E6E0F0}     % #E6E0F0 Wisteria whisper
    \definecolor{cvPrimary}{HTML}{1C1B2E}          % #1C1B2E Deep violet-black
    \definecolor{cvSecondary}{HTML}{6E6A8B}        % #6E6A8B Cool periwinkle
    \definecolor{cvAccent}{HTML}{00E5FF}           % #00E5FF Electric cyan / turquoise
    \definecolor{cvOutline}{HTML}{D4CEE8}          % #D4CEE8 Soft lavender-gray
    \definecolor{cvText}{HTML}{1C1B2E}             % #1C1B2E Violet-black text
    \definecolor{cvTextMuted}{HTML}{6E6A8B}        % #6E6A8B Periwinkle muted
    \definecolor{cvTextInverse}{HTML}{F4F2FA}      % #F4F2FA Lavender ghost inverse
    
    \newcommand{\paracolbackgroundoptions}{
        \backgroundcolor{c[0](4pt,4pt)(0.5\columnsep,4pt)}{cvMutedSurface}
        \backgroundcolor{c[1](0.5\columnsep,4pt)(4pt,4pt)}{cvSurface}
        \backgroundcolor{C[0](10000pt,10000pt)(0.5\columnsep,10000pt)}{cvMutedSurface}
        \backgroundcolor{C[1](0.5\columnsep,10000pt)(10000pt,10000pt)}{cvSurface}
    }
    \newcommand{\setasidefontcolour}{\color{cvText}}
}

\DeclareOption{theme-plum}{
    % Palette
    \definecolor{cvSurface}{HTML}{FFFBFA}          % #FFFBFA Soft pinkish white
    \definecolor{cvMutedSurface}{HTML}{F6F0F5}     % #F6F0F5 Pale lavender-mist
    \definecolor{cvPrimary}{HTML}{2D1B36}          % #2D1B36 Deep plum/eggplant
    \definecolor{cvSecondary}{HTML}{786878}        % #786878 Muted mauve-gray
    \definecolor{cvAccent}{HTML}{C4734F}           % #C4734F Soft terracotta/amber
    \definecolor{cvOutline}{HTML}{E6DCE6}          % #E6DCE6 Dusty lavender
    \definecolor{cvText}{HTML}{2D1B36}             % #2D1B36 Plum
    \definecolor{cvTextMuted}{HTML}{786878}        % #786878 Mauve-gray
    \definecolor{cvTextInverse}{HTML}{FFFBFA}      % #FFFBFA Soft white
    
    \newcommand{\paracolbackgroundoptions}{
        \backgroundcolor{c[0](4pt,4pt)(0.5\columnsep,4pt)}{cvMutedSurface}
        \backgroundcolor{c[1](0.5\columnsep,4pt)(4pt,4pt)}{cvSurface}
        \backgroundcolor{C[0](10000pt,10000pt)(0.5\columnsep,10000pt)}{cvMutedSurface}
        \backgroundcolor{C[1](0.5\columnsep,10000pt)(10000pt,10000pt)}{cvSurface}
    }
    \newcommand{\setasidefontcolour}{\color{cvText}}
}

\DeclareOption{theme-forest}{
    % Palette
    \definecolor{cvSurface}{HTML}{FEFCF5}          % #FEFCF5 Ivory with warmth
    \definecolor{cvMutedSurface}{HTML}{F0F2EA}     % #F0F2EA Pale sage mist
    \definecolor{cvPrimary}{HTML}{1A3B2B}          % #1A3B2B Deep forest emerald
    \definecolor{cvSecondary}{HTML}{6B7C6F}        % #6B7C6F Muted moss gray
    \definecolor{cvAccent}{HTML}{D4A53A}           % #D4A53A Warm honey/gold (not neon)
    \definecolor{cvOutline}{HTML}{E2E2D6}          % #E2E2D6 Soft birch
    \definecolor{cvText}{HTML}{1A3B2B}             % #1A3B2B Forest green
    \definecolor{cvTextMuted}{HTML}{6B7C6F}        % #6B7C6F Moss gray
    \definecolor{cvTextInverse}{HTML}{FEFCF5}      % #FEFCF5 Ivory
    
    \newcommand{\paracolbackgroundoptions}{
        \backgroundcolor{c[0](4pt,4pt)(0.5\columnsep,4pt)}{cvMutedSurface}
        \backgroundcolor{c[1](0.5\columnsep,4pt)(4pt,4pt)}{cvSurface}
        \backgroundcolor{C[0](10000pt,10000pt)(0.5\columnsep,10000pt)}{cvMutedSurface}
        \backgroundcolor{C[1](0.5\columnsep,10000pt)(10000pt,10000pt)}{cvSurface}
    }
    \newcommand{\setasidefontcolour}{\color{cvText}}
}

\DeclareOption{theme-coral}{
    % Palette
    \definecolor{cvSurface}{HTML}{FFFFFF}          % #FFFFFF Pure white (max contrast)
    \definecolor{cvMutedSurface}{HTML}{F7F3F0}     % #F7F3F0 Warm alabaster
    \definecolor{cvPrimary}{HTML}{1A2A44}          % #1A2A44 Deep indigo-navy
    \definecolor{cvSecondary}{HTML}{5A6B7C}        % #5A6B7C Muted blue-gray
    \definecolor{cvAccent}{HTML}{E85D4A}           % #E85D4A Coral sunset (vibrant but accessible)
    \definecolor{cvOutline}{HTML}{E2DCD8}          % #E2DCD8 Warm stone
    \definecolor{cvText}{HTML}{1A2A44}             % #1A2A44 Deep indigo
    \definecolor{cvTextMuted}{HTML}{5A6B7C}        % #5A6B7C Blue-gray
    \definecolor{cvTextInverse}{HTML}{FFFFFF}      % #FFFFFF White
    
    \newcommand{\paracolbackgroundoptions}{
        \backgroundcolor{c[0](4pt,4pt)(0.5\columnsep,4pt)}{cvMutedSurface}
        \backgroundcolor{c[1](0.5\columnsep,4pt)(4pt,4pt)}{cvSurface}
        \backgroundcolor{C[0](10000pt,10000pt)(0.5\columnsep,10000pt)}{cvMutedSurface}
        \backgroundcolor{C[1](0.5\columnsep,10000pt)(10000pt,10000pt)}{cvSurface}
    }
    \newcommand{\setasidefontcolour}{\color{cvText}}
}

\DeclareOption{theme-amethyst}{
    % Palette
    \definecolor{cvSurface}{HTML}{FFFFFF}          % White Background
    \definecolor{cvMutedSurface}{HTML}{F8F7FA}     % Very Light Lavender Sidebar
    \definecolor{cvPrimary}{HTML}{3B3141}          % Dark Plum Primary
    \definecolor{cvSecondary}{HTML}{665E6B}        % Muted Violet-Grey
    \definecolor{cvAccent}{HTML}{7A5C91}           % Soft Amethyst
    \definecolor{cvOutline}{HTML}{E8E6EB}          % Silver-Lilac Outline
    \definecolor{cvText}{HTML}{2D2430}             % Deepest Purple Text
    \definecolor{cvTextMuted}{HTML}{827B87}        % Soft Purple-Grey Text
    \definecolor{cvTextInverse}{HTML}{2D2430}      % Dark Text on Light Sidebar
    
    \newcommand{\paracolbackgroundoptions}{
        \backgroundcolor{c[0](4pt,4pt)(0.5\columnsep,4pt)}{cvMutedSurface}
        \backgroundcolor{c[1](0.5\columnsep,4pt)(4pt,4pt)}{cvSurface}
        \backgroundcolor{C[0](10000pt,10000pt)(0.5\columnsep,10000pt)}{cvMutedSurface}
        \backgroundcolor{C[1](0.5\columnsep,10000pt)(10000pt,10000pt)}{cvSurface}
    }
    \newcommand{\setasidefontcolour}{\color{cvText}}
}

\DeclareOption{theme-arasaka}{
    % Palette
    \definecolor{cvSurface}{HTML}{FFFFFF}          % Clean White Main Background
    \definecolor{cvMutedSurface}{HTML}{1A1A1B}     % Total Black Sidebar
    \definecolor{cvPrimary}{HTML}{1A1A1B}          % "Chrome" Black
    \definecolor{cvSecondary}{HTML}{4B4B4B}        % Dark Concrete
    \definecolor{cvAccent}{HTML}{E50914}           % Arasaka Red (Vibrant)
    \definecolor{cvOutline}{HTML}{2D2D2D}          % Dark Steel Border
    \definecolor{cvText}{HTML}{1A1A1B}             % Main Text
    \definecolor{cvTextMuted}{HTML}{666666}        % Subdued Metadata
    \definecolor{cvTextInverse}{HTML}{F2F2F2}      % White for Dark Sidebar
    
    \newcommand{\paracolbackgroundoptions}{
        \backgroundcolor{c[0](4pt,4pt)(0.5\columnsep,4pt)}{cvMutedSurface}
        \backgroundcolor{c[1](0.5\columnsep,4pt)(4pt,4pt)}{cvSurface}
        \backgroundcolor{C[0](10000pt,10000pt)(0.5\columnsep,10000pt)}{cvMutedSurface}
        \backgroundcolor{C[1](0.5\columnsep,10000pt)(10000pt,10000pt)}{cvSurface}
    }
    \newcommand{\setasidefontcolour}{\color{cvTextInverse}}
}

\DeclareOption{theme-neon}{
    % Palette
    \definecolor{cvSurface}{HTML}{FFFFFF}          % White Background
    \definecolor{cvMutedSurface}{HTML}{000D16}     % Deep Deep Navy Sidebar
    \definecolor{cvPrimary}{HTML}{001F3F}          % Cyber Navy Primary
    \definecolor{cvSecondary}{HTML}{00D4FF}        % Holo Blue
    \definecolor{cvAccent}{HTML}{FCEE09}           % Cyberpunk Yellow
    \definecolor{cvOutline}{HTML}{D1D1D1}          % Light Grey Outline
    \definecolor{cvText}{HTML}{000D16}             % Navy Text
    \definecolor{cvTextMuted}{HTML}{4E5D6C}        % Muted Blue-Grey
    \definecolor{cvTextInverse}{HTML}{00D4FF}      % Holo Blue for Sidebar Text
    
    \newcommand{\paracolbackgroundoptions}{
        \backgroundcolor{c[0](4pt,4pt)(0.5\columnsep,4pt)}{cvMutedSurface}
        \backgroundcolor{c[1](0.5\columnsep,4pt)(4pt,4pt)}{cvSurface}
        \backgroundcolor{C[0](10000pt,10000pt)(0.5\columnsep,10000pt)}{cvMutedSurface}
        \backgroundcolor{C[1](0.5\columnsep,10000pt)(10000pt,10000pt)}{cvSurface}
    }
    \newcommand{\setasidefontcolour}{\color{cvTextInverse}}
}

\DeclareOption{theme-ghost}{
    % Palette
    \definecolor{cvSurface}{HTML}{FFFFFF}          % White Background
    \definecolor{cvMutedSurface}{HTML}{202225}     % Charcoal Sidebar
    \definecolor{cvPrimary}{HTML}{202225}          % Dark Charcoal Primary
    \definecolor{cvSecondary}{HTML}{3A444B}        % Muted Slate
    \definecolor{cvAccent}{HTML}{00FF9F}           % Matrix/Neon Green
    \definecolor{cvOutline}{HTML}{E2E2E2}          % Soft Border
    \definecolor{cvText}{HTML}{202225}             % Main Text
    \definecolor{cvTextMuted}{HTML}{6E767D}        % Muted Text
    \definecolor{cvTextInverse}{HTML}{00FF9F}      % Green Accents for Sidebar
    
    \newcommand{\paracolbackgroundoptions}{
        \backgroundcolor{c[0](4pt,4pt)(0.5\columnsep,4pt)}{cvMutedSurface}
        \backgroundcolor{c[1](0.5\columnsep,4pt)(4pt,4pt)}{cvSurface}
        \backgroundcolor{C[0](10000pt,10000pt)(0.5\columnsep,10000pt)}{cvMutedSurface}
        \backgroundcolor{C[1](0.5\columnsep,10000pt)(10000pt,10000pt)}{cvSurface}
    }
    \newcommand{\setasidefontcolour}{\color{cvTextInverse}}
}

\DeclareOption{theme-amber}{
    % Palette
    \definecolor{cvSurface}{HTML}{FFFFFF}          % Clean White Main
    \definecolor{cvMutedSurface}{HTML}{121212}     % Matte Black Sidebar
    \definecolor{cvPrimary}{HTML}{121212}          % Dark Primary
    \definecolor{cvSecondary}{HTML}{535353}        % Dark Grey
    \definecolor{cvAccent}{HTML}{FFB300}           % High-Contrast Amber (Accessible)
    \definecolor{cvOutline}{HTML}{E0E0E0}          % Light Grey Outline
    \definecolor{cvText}{HTML}{121212}             % Main Text
    \definecolor{cvTextMuted}{HTML}{616161}        % Muted Text
    \definecolor{cvTextInverse}{HTML}{FFB300}      % Amber Text on Dark Sidebar
    
    \newcommand{\paracolbackgroundoptions}{
        \backgroundcolor{c[0](4pt,4pt)(0.5\columnsep,4pt)}{cvMutedSurface}
        \backgroundcolor{c[1](0.5\columnsep,4pt)(4pt,4pt)}{cvSurface}
        \backgroundcolor{C[0](10000pt,10000pt)(0.5\columnsep,10000pt)}{cvMutedSurface}
        \backgroundcolor{C[1](0.5\columnsep,10000pt)(10000pt,10000pt)}{cvSurface}
    }
    \newcommand{\setasidefontcolour}{\color{cvTextInverse}}
}

\DeclareOption{theme-orchid}{
    % Palette
    \definecolor{cvSurface}{HTML}{FFFFFF}          % White Main
    \definecolor{cvMutedSurface}{HTML}{2D0D2D}     % Deep Plum/Black Sidebar
    \definecolor{cvPrimary}{HTML}{2D0D2D}          % Deep Plum Primary
    \definecolor{cvSecondary}{HTML}{5E545E}        % Muted Mauve
    \definecolor{cvAccent}{HTML}{9C27B0}           % Rich Orchid Purple
    \definecolor{cvOutline}{HTML}{F3E5F5}          % Very Light Purple Border
    \definecolor{cvText}{HTML}{212121}             % Near Black Text
    \definecolor{cvTextMuted}{HTML}{757575}        % Muted Grey
    \definecolor{cvTextInverse}{HTML}{FFFFFF}      % Crisp White for Dark Sidebar
    
    \newcommand{\paracolbackgroundoptions}{
        \backgroundcolor{c[0](4pt,4pt)(0.5\columnsep,4pt)}{cvMutedSurface}
        \backgroundcolor{c[1](0.5\columnsep,4pt)(4pt,4pt)}{cvSurface}
        \backgroundcolor{C[0](10000pt,10000pt)(0.5\columnsep,10000pt)}{cvMutedSurface}
        \backgroundcolor{C[1](0.5\columnsep,10000pt)(10000pt,10000pt)}{cvSurface}
    }
    \newcommand{\setasidefontcolour}{\color{cvTextInverse}}
}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

% ---------------------------------------------------------------------------
% Layout and Spatial Relationships
% ---------------------------------------------------------------------------
\newlength{\cvGutter}
\setlength{\cvGutter}{24pt}

\newlength{\cvSectionGap}
\setlength{\cvSectionGap}{20pt}

\newlength{\cvEntryGap}
\setlength{\cvEntryGap}{12pt}

\newlength{\cvContentPadding}
\setlength{\cvContentPadding}{8pt}

\usepackage{simplehipstercv}

