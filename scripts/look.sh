#!/usr/bin/env bash
set -euo pipefail

lockfile="${1:-flake.lock}"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

if [ -t 1 ]; then
  g=$(printf '\033[32m')
  y=$(printf '\033[33m')
  r=$(printf '\033[31m')
  d=$(printf '\033[2m')
  z=$(printf '\033[0m')
else
  g="" y="" r="" d="" z=""
fi

jq_filter='
  .nodes as $n
  | $n.root.inputs
  | to_entries
  | sort_by(.key)[]
  | $n[.value] as $i
  | [
      .key,
      ($i.locked.type // ""),
      ($i.locked.owner // ""),
      ($i.locked.repo // ""),
      ($i.original.ref // "HEAD"),
      ($i.locked.rev // ""),
      ($i.locked.lastModified // 0 | strftime("%Y-%m-%d"))
    ]
  | @tsv
'

while IFS=$'\t' read -r name type owner repo ref rev date; do
  (
    short=${rev:0:7}
    if [ "$type" != "github" ]; then
      printf "%-20s %-18s %s%-24s%s  %sskipped (%s)%s\n" \
        "$name" "$short" "$d" "$date" "$z" "$d" "$type" "$z" > "$tmp/$name"
    elif cmp=$(gh api "repos/$owner/$repo/compare/$rev...$ref?per_page=1" 2>/dev/null); then
      status=$(jq -r .status <<< "$cmp")
      ahead=$(jq -r .ahead_by <<< "$cmp")
      behind=$(jq -r .behind_by <<< "$cmp")
      if [ "$status" = "identical" ] || [ "$ahead" = "0" ]; then
        printf "%-20s %-18s %s%-24s%s  %sup to date%s\n" \
          "$name" "$short" "$d" "$date" "$z" "$g" "$z" > "$tmp/$name"
      else
        head_info=$(gh api "repos/$owner/$repo/commits/$ref" \
          --jq '[.sha[0:7], (.commit.committer.date[0:10])] | @tsv' 2>/dev/null || printf '?\t?')
        IFS=$'\t' read -r hshort hdate <<< "$head_info"
        noun="commits"
        [ "$ahead" = "1" ] && noun="commit"
        extra=""
        [ "$behind" != "0" ] && extra=" (diverged -$behind)"
        printf "%-20s %-18s %s%-24s%s  %s+%s %s%s%s\n" \
          "$name" "$short -> $hshort" "$d" "$date -> $hdate" "$z" "$y" "$ahead" "$noun" "$extra" "$z" > "$tmp/$name"
      fi
    else
      printf "%-20s %-18s %s%-24s%s  %serror%s\n" \
        "$name" "$short" "$d" "$date" "$z" "$r" "$z" > "$tmp/$name"
    fi
  ) &
done < <(jq -r "$jq_filter" "$lockfile")

wait

for f in "$tmp"/*; do
  cat "$f"
done
