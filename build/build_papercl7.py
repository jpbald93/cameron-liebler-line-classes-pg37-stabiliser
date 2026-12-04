#!/usr/bin/env python3
"""Build the CL7 paper (LaTeX article, the look of Papers L, M and C) from PAPER.md.

Same pipeline as AFM/PaperL/build_paperl.py and AFM/PaperCS/build_paperc.py: Latin Modern,
11 pt, 1 in margins, theorem environments, the \\src macro for Lean anchors, Unicode -> math
outside code, tables, verbatim. The markdown stays the working source; the .tex is the
typeset artifact of record.

Usage: python3 build/build_papercl7.py [SOURCE.md] [OUT.tex]
"""
import re
import subprocess
import sys

SRC = sys.argv[1] if len(sys.argv) > 1 else 'PAPER.md'
OUT = sys.argv[2] if len(sys.argv) > 2 else 'build/cl7.tex'

PREAMBLE = r"""\documentclass[11pt]{article}
\usepackage[margin=1in]{geometry}
\usepackage{amsmath,amssymb,amsthm}
\usepackage{fontspec}
\setmainfont{Latin Modern Roman}
\setsansfont{Latin Modern Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.86]
\usepackage{xcolor}
\usepackage{booktabs}
\usepackage{array}
\usepackage{calc}
\usepackage{longtable}
\usepackage{seqsplit}
\usepackage{fancyvrb}
\usepackage{fvextra}
\fvset{breaklines=true,breakanywhere=true,fontsize=\small}
\usepackage[hidelinks]{hyperref}
\usepackage{url}
\usepackage{caption}
\captionsetup{font=small,labelfont=small}

\providecommand{\textquotesingle}{'}
\providecommand{\textquotedbl}{"}
\providecommand{\tightlist}{\setlength{\itemsep}{0pt}\setlength{\parskip}{0pt}}

\renewcommand{\thesection}{\arabic{section}.}
\renewcommand{\thesubsection}{\arabic{section}.\arabic{subsection}}
\newtheorem{theorem}{Theorem}
\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{proposition}[theorem]{Proposition}
\newtheorem{corollary}[theorem]{Corollary}
\theoremstyle{definition}
\newtheorem{definition}[theorem]{Definition}
\theoremstyle{remark}
\newtheorem{remark}[theorem]{Remark}

% Lean anchors: no public repository yet, so a plain typewriter path:line, exactly as in the paper.
\DeclareUrlCommand\decl{\urlstyle{tt}\def\UrlBreaks{\do\_\do\.}}
\newcommand{\src}[2]{\texttt{\seqsplit{#1}}:\texttt{#2}}

\title{\Large Cameron--Liebler line classes in $\mathrm{PG}(3{,}7)$\\[1pt]
\Large with parameter 18, 21 or 24\\[7pt]
\large have trivial stabiliser}
\author{Josh Bald\\ \small Independent researcher, Ontario, Canada\\ \small\texttt{jpbald93@gmail.com}\\
\small ORCID: \texttt{0009-0002-1317-6489}
\thanks{\copyright~2026 Josh Bald. Licensed under CC BY 4.0
(\url{https://creativecommons.org/licenses/by/4.0/}). The accompanying Lean code is licensed under
the Apache License 2.0.}}
\date{3 December 2026}
\emergencystretch=3em
\begin{document}
\sloppy
\renewcommand{\arraystretch}{1.18}
\maketitle
"""

UNICODE = [
    ('ℂ', r'$\mathbb{C}$'), ('ℕ', r'$\mathbb{N}$'), ('ℚ', r'$\mathbb{Q}$'), ('ℝ', r'$\mathbb{R}$'),
    ('ℤ', r'$\mathbb{Z}$'), ('𝔽', r'$\mathbb{F}$'),
    ('⇄', r'$\rightleftarrows$'), ('↔', r'$\leftrightarrow$'), ('⇒', r'$\Rightarrow$'),
    ('→', r'$\to$'), ('←', r'$\leftarrow$'), ('↦', r'$\mapsto$'), ('⇔', r'$\Leftrightarrow$'),
    ('⊤', r'$\top$'), ('⊥', r'$\bot$'), ('⊆', r'$\subseteq$'), ('⊂', r'$\subset$'),
    ('∪', r'$\cup$'), ('∩', r'$\cap$'), ('∅', r'$\varnothing$'),
    ('∀', r'$\forall$'), ('∃', r'$\exists$'), ('∧', r'$\land$'), ('∨', r'$\lor$'),
    ('¬', r'$\neg$'), ('∈', r'$\in$'), ('∉', r'$\notin$'), ('∤', r'$\nmid$'),
    ('≤', r'$\le$'), ('≥', r'$\ge$'), ('≠', r'$\ne$'), ('≡', r'$\equiv$'), ('≢', r'$\not\equiv$'),
    ('≈', r'$\approx$'), ('∼', r'$\sim$'), ('≅', r'$\cong$'), ('∝', r'$\propto$'),
    ('∘', r'$\circ$'), ('·', r'$\cdot$'), ('−', r'$-$'), ('×', r'$\times$'), ('∞', r'$\infty$'),
    ('⊗', r'$\otimes$'), ('⊕', r'$\oplus$'), ('∑', r'$\sum$'), ('∏', r'$\prod$'),
    ('⟨', r'$\langle$'), ('⟩', r'$\rangle$'), ('‖', r'$\|$'), ('√', r'$\surd$'),
    ('⌊', r'$\lfloor$'), ('⌋', r'$\rfloor$'), ('⋯', r'$\cdots$'),
    ('α', r'$\alpha$'), ('β', r'$\beta$'), ('γ', r'$\gamma$'), ('δ', r'$\delta$'),
    ('ε', r'$\varepsilon$'), ('ζ', r'$\zeta$'), ('η', r'$\eta$'), ('θ', r'$\theta$'),
    ('κ', r'$\kappa$'), ('λ', r'$\lambda$'), ('μ', r'$\mu$'), ('ν', r'$\nu$'), ('ξ', r'$\xi$'),
    ('π', r'$\pi$'), ('ρ', r'$\rho$'), ('σ', r'$\sigma$'), ('τ', r'$\tau$'),
    ('φ', r'$\varphi$'), ('χ', r'$\chi$'), ('ψ', r'$\psi$'), ('ω', r'$\omega$'),
    ('Γ', r'$\Gamma$'), ('Δ', r'$\Delta$'), ('Θ', r'$\Theta$'), ('Λ', r'$\Lambda$'),
    ('Ξ', r'$\Xi$'), ('Π', r'$\Pi$'), ('Σ', r'$\Sigma$'), ('Φ', r'$\Phi$'),
    ('Ψ', r'$\Psi$'), ('Ω', r'$\Omega$'),
    ('²', r'$^2$'), ('³', r'$^3$'), ('⁴', r'$^4$'), ('⁺', r'$^{+}$'),
    ('₀', r'$_0$'), ('₁', r'$_1$'), ('₂', r'$_2$'), ('₃', r'$_3$'), ('₄', r'$_4$'),
    ('₅', r'$_5$'), ('₆', r'$_6$'), ('₇', r'$_7$'), ('′', r"$'$"),
    ('—', '---'), ('–', '--'), ('…', r'\ldots{}'), ('§', r'\S{}'), ('ℓ', r'$\ell$'),
    ('□', r'$\square$'), ('◻', r'$\square$'),
]


def strip_source(text):
    """Return (body, abstract, title_block): drop the H1, keep the abstract and the provenance line.

    The provenance line is required by check_paper_format.py and therefore stays in PAPER.md, but it
    must never reach the typeset pages (Papers B and C print the same title page without it). So the
    match is mandatory: if the block is reworded into another shape, abort instead of printing it.
    """
    text = re.sub(r'\A# .*?\n', '', text, count=1)
    m = re.search(r'\n\*Final version,[^*]*\*\n', text, flags=re.S)
    if not m:
        raise SystemExit('build: the *Final version, ...* provenance block was not found in '
                         f'{SRC}; it would be printed on the title page. Fix its shape first.')
    title_block = m.group(0).strip().strip('*')
    text = text[:m.start()] + text[m.end():]
    m = re.search(r'\n## Abstract\n\n(.*?)\n\n(?=## )', text, flags=re.S)
    abstract = None
    if m:
        abstract = m.group(1)
        text = text[:m.start()] + text[m.end():]
    return text, abstract, title_block


def convert(text):
    body = subprocess.run(['pandoc', '-f', 'markdown', '-t', 'latex', '--wrap=preserve',
                           '--no-highlight'], input=text, capture_output=True, text=True,
                          check=True).stdout
    body = body.replace('\\subsubsection{', '\\PAPERCLSUB{')
    body = body.replace('\\subsection{', '\\section{')
    body = body.replace('\\PAPERCLSUB{', '\\subsection{')
    body = re.sub(r'\\(section|subsection)\{(\d+(?:\.\d+)?)[. ]+\s*', r'\\\1{', body)
    body = body.replace('\\section{References}', '\\section*{References}')
    # table captions already carry their number ("Table 3.1. ..."): print them unnumbered
    body = body.replace('\\caption{Table ', '\\caption*{Table ')
    body = body.replace('\\begin{longtable}', '{\\footnotesize\\begin{longtable}')
    body = body.replace('\\end{longtable}', '\\end{longtable}}')
    body = body.replace('\\begin{verbatim}', '\\begin{Verbatim}')
    body = body.replace('\\end{verbatim}', '\\end{Verbatim}')
    body = body.replace('\\textasciitilde{}', '\\textasciitilde')

    # `CL7/Count.lean:18` -> \src{CL7/Count.lean}{18}
    body = re.sub(r'\\texttt\{([A-Za-z0-9_][A-Za-z0-9_./-]*\.lean)\s*:\s*(\d+)\}',
                  lambda m: r'\src{' + m.group(1) + '}{' + m.group(2) + '}', body)
    return body


def sup_runs(text):
    SUP = str.maketrans('⁰¹²³⁴⁵⁶⁷⁸⁹', '0123456789')
    text = re.sub(r'⁻([⁰¹²³⁴⁵⁶⁷⁸⁹]+)', lambda m: '$^{-%s}$' % m.group(1).translate(SUP), text)
    return re.sub(r'([⁰¹²³⁴⁵⁶⁷⁸⁹]+)', lambda m: '$^{%s}$' % m.group(1).translate(SUP), text)


def latexify_unicode(text):
    parts = re.split(r'(\\begin\{Verbatim\}.*?\\end\{Verbatim\}|\\\[.*?\\\]|\\\(.*?\\\)'
                     r'|\$[^$]*\$|\\texttt\{[^{}]*\}|\\src\{[^{}]*\}\{[^{}]*\})', text, flags=re.S)
    out = []
    for part in parts:
        if (part.startswith(('\\begin{Verbatim}', '\\texttt{', '\\src{', '\\[', '\\('))
                or (part.startswith('$') and part.endswith('$'))):
            out.append(part)
            continue
        part = sup_runs(part)
        for ch, rep in UNICODE:
            part = part.replace(ch, rep)
        out.append(part)
    return ''.join(out)


def main():
    raw = open(SRC, encoding='utf-8').read()
    text, abstract, title_block = strip_source(raw)
    body = latexify_unicode(convert(text))
    abstract_tex = latexify_unicode(convert(abstract)).strip() if abstract else ''
    out = PREAMBLE
    # The provenance line stays in PAPER.md but is not printed: Papers B and C strip it the
    # same way, and the title page must match theirs (title, author, date, abstract).
    if abstract_tex:
        out += '\\begin{abstract}\n' + abstract_tex + '\n\\end{abstract}\n\n'
    out += body + '\n\\end{document}\n'
    for stray in ('Final version', 'Publication of the repository', 'publication of the archive'):
        if stray in out:
            raise SystemExit(f'build: {stray!r} reached the typeset source; the title page would '
                             'carry the provenance paragraph. Aborting.')
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write(out)
    print(f'wrote {OUT}')


if __name__ == '__main__':
    main()
