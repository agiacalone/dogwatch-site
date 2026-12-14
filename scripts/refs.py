#!/usr/bin/env python3
"""Link the technical references in the site's Markdown to their sources.

    scripts/refs.py < IN.md > OUT.md    # as a filter, for refresh-from-game.sh
    scripts/refs.py FILE...             # in place

The pages copied from the game (the manual, the guide to game files) cite
standards, papers and web pages in plain text, as the game shows them in
the terminal. On the site each becomes a link: RFC 8439, arXiv 1906.12314,
JAIR, WCAG 2.2, Shlomi Fish's Freecell Solver, a bare https:// address and
the solitaire analysts' sites, named by their domains. Text already in a
link, in inline code or in a code block is left alone, so running it twice
changes nothing.

scripts/check.py imports REFS to find a reference left unlinked.
"""
import re
import sys

# (pattern, address): the first group, or the whole match, is the link text.
REFS = [
    (r"\bRFC 8439\b", "https://www.rfc-editor.org/rfc/rfc8439"),
    (r"\barXiv 1906\.12314\b", "https://arxiv.org/abs/1906.12314"),
    (r"\bJAIR(?: 85)?\b", "https://doi.org/10.1613/jair.1.17167"),
    (r"\bWCAG 2\.2\b", "https://www.w3.org/TR/WCAG22/"),
    (r"\bFreecell Solver\b", "https://fc-solve.shlomifish.org/"),
]

# Sites named by their domain, with or without a path.
SITES = r"\b((?:www\.)?(?:politaire|solitairelaboratory|solitairewinrates)\.com(?:/[\w.-]+)*)"

# A bare address, its parentheses balanced (Wikipedia's "Golf_(patience)").
BARE = r"(?<!<)\bhttps://[^\s()<>]+(?:\([^\s()<>]*\)[^\s()<>]*)*"

# What is never touched: code blocks, inline code, links and autolinks.
KEEP = re.compile(
    r"```.*?```|`[^`\n]*`|\[[^\]\n]*\]\([^)\n]*(?:\([^)\n]*\)[^)\n]*)*\)|<https?://[^>\s]+>|<a\b[^>]*>.*?</a>",
    re.S,
)


def site_url(domain_path):
    host = domain_path.split("/")[0]
    if host == "solitairelaboratory.com":
        domain_path = "www." + domain_path
    return "https://" + domain_path


def link_run(text):
    # Each rule works on what the rules before it left unlinked.
    rules = [(BARE, lambda m: "<" + m.group(0) + ">")]
    rules += [(p, (lambda u: lambda m: "[%s](%s)" % (m.group(0), u))(u)) for p, u in REFS]
    rules.append((SITES, lambda m: "[%s](%s)" % (m.group(1), site_url(m.group(1)))))
    for pattern, repl in rules:
        text = "".join(
            piece if keep else re.sub(pattern, repl, piece)
            for keep, piece in split(text)
        )
    return text


def split(text):
    """The text in pieces, each marked whether it is to be kept as it is."""
    at = 0
    for m in KEEP.finditer(text):
        yield False, text[at:m.start()]
        yield True, m.group(0)
        at = m.end()
    yield False, text[at:]


def link(text):
    # Front matter is YAML, not Markdown: leave it.
    m = re.match(r"---\n.*?\n---\n", text, re.S)
    head = m.group(0) if m else ""
    return head + link_run(text[len(head):])


def main(argv):
    if not argv:
        sys.stdout.write(link(sys.stdin.read()))
        return 0
    for name in argv:
        with open(name, encoding="utf-8") as f:
            old = f.read()
        new = link(old)
        if new != old:
            with open(name, "w", encoding="utf-8") as f:
                f.write(new)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
