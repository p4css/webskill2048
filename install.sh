#!/bin/sh
set -eu

fail() {
  printf '%s\n' "$1" >&2
  exit 1
}

usage='Usage: sh install.sh {codex|claude} [--user]'
[ "$#" -ge 1 ] && [ "$#" -le 2 ] || fail "$usage"

case "$1" in
  codex) config_name=.agents ;;
  claude) config_name=.claude ;;
  *) fail "$usage" ;;
esac

scope=$PWD
if [ "$#" -eq 2 ]; then
  [ "$2" = '--user' ] || fail "$usage"
  scope=${HOME:?Set HOME to install user skills.}
fi

config_dir=$scope/$config_name
skills_dir=$config_dir/skills
package_dir=$skills_dir/webskill2048
[ "$1" = codex ] || package_dir=$config_dir/webskill2048
skill_names='large-image-scroll taiwan-area-map dot-storytelling'

mkdir -p "$skills_dir"
lock_dir=$config_dir/.webskill2048-install.lock
mkdir "$lock_dir" || fail "Could not start installation at $lock_dir."
trap 'rm -rf "$lock_dir"' EXIT
trap 'exit 1' HUP INT TERM

if [ "$1" = claude ]; then
  for skill in $skill_names; do
    link=$skills_dir/$skill
    target=../webskill2048/skills/$skill
    if [ -e "$link" ] || [ -L "$link" ]; then
      if [ ! -L "$link" ] || [ "$(readlink "$link")" != "$target" ]; then
        fail "A skill already exists at $link. Move it to a different location before installing."
      fi
    fi
  done
fi

if [ -e "$package_dir" ] || [ -L "$package_dir" ]; then
  package_source=$package_dir
else
  package_source=$(CDPATH='' cd "$(dirname "$0")" && pwd)
  if [ ! -f "$package_source/install.sh" ] || [ ! -f "$package_source/skills/large-image-scroll/SKILL.md" ]; then
    git clone --depth 1 https://github.com/p4css/webskill2048.git "$lock_dir/source"
    package_source=$lock_dir/source
  fi
fi

for skill in $skill_names; do
  [ -f "$package_source/skills/$skill/SKILL.md" ] || fail "Missing $skill in $package_source."
done
[ -f "$package_source/assets/site.css" ] && [ -f "$package_source/assets/story.js" ] ||
  fail "Missing shared demo assets in $package_source."

if [ "$package_source" != "$package_dir" ]; then
  mkdir "$lock_dir/package"
  cp -R "$package_source/README.md" "$package_source/install.sh" \
    "$package_source/index.html" "$package_source/style.css" "$package_source/app.js" \
    "$package_source/assets" "$package_source/skills" "$lock_dir/package/"
  mv "$lock_dir/package" "$package_dir"
fi

if [ "$1" = claude ]; then
  for skill in $skill_names; do
    link=$skills_dir/$skill
    [ -L "$link" ] || ln -s "../webskill2048/skills/$skill" "$link"
  done
fi

printf 'Web Skills 2048 is ready at %s\n' "$package_dir"
