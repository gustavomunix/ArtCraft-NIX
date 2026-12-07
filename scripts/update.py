#!/usr/bin/env python3
"""Atualiza data/apps.json a partir do GitHub Releases (latest stable)."""
import base64
import json
import os
import sys
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA = os.path.join(ROOT, "data", "apps.json")

def api(url, token=None):
    req = urllib.request.Request(url, headers={"Accept": "application/vnd.github+json"})
    if token:
        req.add_header("Authorization", f"Bearer {token}")
    with urllib.request.urlopen(req, timeout=60) as r:
        return json.load(r)

def sri_hex(h):
    return "sha256-" + base64.b64encode(bytes.fromhex(h.strip())).decode()

def main():
    token = os.environ.get("GITHUB_TOKEN")
    with open(DATA) as f:
        data = json.load(f)
    pkgs = data["packages"]
    by_repo = {}
    for name, meta in pkgs.items():
        by_repo.setdefault(meta["repo"], []).append(name)
    changed = []
    for repo, names in sorted(by_repo.items()):
        rel = api(f"https://api.github.com/repos/{repo}/releases/latest", token)
        tag = rel["tag_name"]
        version = tag.removeprefix("artcraft-v").removeprefix("v")
        assets = {a["name"]: a for a in rel.get("assets", [])}
        sums_url = None
        for a in assets:
            if a == "SHA256SUMS.txt":
                sums_url = assets[a]["browser_download_url"]
        sums = {}
        if sums_url:
            with urllib.request.urlopen(sums_url, timeout=60) as r:
                for line in r.read().decode().splitlines():
                    parts = line.strip().split()
                    if len(parts) == 2:
                        sums[parts[1]] = parts[0]
        for name in names:
            meta = pkgs[name]
            asset = f"{name}-{version}-linux-x86_64.tar.gz"
            if asset not in assets:
                print(f"pula {name}: {asset} ausente em {tag}", file=sys.stderr)
                continue
            url = assets[asset]["browser_download_url"]
            size = assets[asset].get("size", meta.get("size", 0))
            hexhash = sums.get(asset)
            if not hexhash:
                print(f"sem sha em SHA256SUMS para {name} {tag}", file=sys.stderr)
                continue
            new_hash = sri_hex(hexhash)
            if meta.get("tag") != tag or meta.get("hash") != new_hash:
                meta.update({"tag": tag, "version": version, "asset": asset, "url": url, "hash": new_hash, "size": size})
                changed.append(f"{name} {tag}")
    if changed:
        with open(DATA, "w") as f:
            json.dump(data, f, indent=2, ensure_ascii=False)
            f.write("\n")
        print("atualizados: " + ", ".join(changed))
    else:
        print("nada a atualizar")
    with open(os.environ.get("GITHUB_OUTPUT", "/dev/null"), "a") as o:
        o.write(f"changed={'true' if changed else 'false'}\n")

if __name__ == "__main__":
    main()
