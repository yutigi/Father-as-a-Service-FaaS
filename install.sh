#!/usr/bin/env sh
# พ่อมึง — Father-as-a-Service (FaaS) installer
# Usage: ./install.sh [claude|codex|all] [--project] [--force]
#   claude  -> ~/.claude/skills/por-mueng       (or .claude/skills with --project)
#   codex   -> ~/.agents/skills/por-mueng       (or .agents/skills with --project)
#   all     -> both (default when no target given)

set -e

SKILL_NAME="por-mueng"
SRC="$(cd "$(dirname "$0")" && pwd)/SKILL.md"

TARGET="all"
SCOPE="user"
FORCE=0

for arg in "$@"; do
  case "$arg" in
    claude|codex|all) TARGET="$arg" ;;
    --project) SCOPE="project" ;;
    --force|-f) FORCE=1 ;;
    -h|--help)
      sed -n '2,8p' "$0" | sed 's/^# \{0,1\}//'
      exit 0 ;;
    *)
      echo "unknown argument: $arg" >&2
      exit 1 ;;
  esac
done

if [ ! -f "$SRC" ]; then
  echo "SKILL.md not found next to install.sh ($SRC)" >&2
  exit 1
fi

install_to() {
  base="$1"
  dest="$base/$SKILL_NAME"
  if [ -e "$dest/SKILL.md" ] && [ "$FORCE" -eq 0 ]; then
    printf 'overwrite %s? [y/N] ' "$dest/SKILL.md"
    read -r reply </dev/tty || reply=""
    case "$reply" in
      y|Y|yes|YES) ;;
      *) echo "skipped $dest"; return 0 ;;
    esac
  fi
  mkdir -p "$dest"
  cp "$SRC" "$dest/SKILL.md"
  echo "installed -> $dest/SKILL.md"
}

if [ "$SCOPE" = "project" ]; then
  CLAUDE_BASE=".claude/skills"
  CODEX_BASE=".agents/skills"
else
  CLAUDE_BASE="$HOME/.claude/skills"
  CODEX_BASE="$HOME/.agents/skills"
fi

case "$TARGET" in
  claude) install_to "$CLAUDE_BASE" ;;
  codex)  install_to "$CODEX_BASE" ;;
  all)    install_to "$CLAUDE_BASE"; install_to "$CODEX_BASE" ;;
esac

echo
echo "เสร็จแล้วลูก เปิด agent ใหม่แล้วเรียก /por-mueng หรือ /พ่อมึง ได้เลย"
