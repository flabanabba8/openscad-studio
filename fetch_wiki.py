#!/usr/bin/env python3
"""
Fetch wiki pages and save them as markdown.
Usage: .venv/bin/python fetch_wiki.py <url> [url2 ...] [--out raw/subdir/]
"""

import re
import argparse
from pathlib import Path
from curl_cffi import requests
from bs4 import BeautifulSoup
import html2text

SCRIPT_DIR = Path(__file__).parent

def url_to_filename(url: str) -> str:
    slug = url.rstrip("/").split("/")[-1]
    slug = re.sub(r"[^a-zA-Z0-9_-]", "-", slug)
    slug = re.sub(r"-+", "-", slug).strip("-").lower()
    return f"{slug}.md"

def fetch_article(url: str) -> str:
    r = requests.get(url, impersonate="chrome", timeout=20)
    r.raise_for_status()
    soup = BeautifulSoup(r.text, "html.parser")
    for tag in soup.select("script, style, .navbox, .toc, #toc, .mw-editsection, "
                           ".mw-jump-link, .printfooter, #catlinks, footer, nav"):
        tag.decompose()
    article = (soup.select_one(".mw-parser-output") or
               soup.select_one("#content") or
               soup.select_one("main") or
               soup.body)
    return str(article) if article else r.text

def html_to_markdown(html: str, source_url: str) -> str:
    converter = html2text.HTML2Text()
    converter.ignore_links = False
    converter.ignore_images = True
    converter.ignore_tables = False
    converter.body_width = 0
    md = converter.handle(html)
    md = re.sub(r"\n{3,}", "\n\n", md).strip()
    header = f"# Raw Source: {source_url}\n\n**Status:** Immutable — do not edit after initial save.\n\n---\n\n"
    return header + md

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("urls", nargs="+")
    parser.add_argument("--out", default="raw/", help="Output directory")
    args = parser.parse_args()

    out_dir = SCRIPT_DIR / args.out
    out_dir.mkdir(parents=True, exist_ok=True)

    for url in args.urls:
        print(f"Fetching: {url}")
        try:
            html = fetch_article(url)
            md = html_to_markdown(html, url)
            out_path = out_dir / url_to_filename(url)
            out_path.write_text(md, encoding="utf-8")
            print(f"  Saved: {out_path.relative_to(SCRIPT_DIR)} ({len(md):,} chars)")
        except Exception as e:
            print(f"  ERROR: {e}")

if __name__ == "__main__":
    main()
