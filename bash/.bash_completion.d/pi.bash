# shellcheck shell=bash
# Bash completion for `pi` (Pi coding agent).
#
# pi itself ships no `completions` subcommand yet (see
# https://github.com/earendil-works/pi/issues/4776), so this is hand-written
# from `pi --help`. If pi gains a native generator, prefer that and delete this.
# Flags/modes/tool-names must be kept in sync with `pi --help` if they change.

# Comma-separated list completion (e.g. --tools read,write).
_pi_comma() {
  local words="$1" realcur prefix
  realcur="${cur##*,}"
  prefix="${cur%"$realcur"}"
  local -a matches
  matches=( $(compgen -W "$words" -- "$realcur") )
  local i
  for ((i = 0; i < ${#matches[@]}; i++)); do matches[i]="$prefix${matches[i]}"; done
  COMPREPLY=( "${matches[@]}" )
  compopt -o nospace 2>/dev/null
}

# Complete against on-disk session files (basename, no .jsonl extension).
_pi_sessions() {
  local dir="${PI_CODING_AGENT_SESSION_DIR:-$HOME/.pi/agent/sessions}"
  local -a sess=()
  if [[ -d "$dir" ]]; then
    while IFS= read -r f; do
      [[ -n "$f" ]] && sess+=( "$(basename "$f" .jsonl)" )
    done < <(find "$dir" -maxdepth 2 -name '*.jsonl' 2>/dev/null | head -50)
  fi
  COMPREPLY=( $(compgen -W "${sess[*]}" -- "$cur") )
}

_pi_completion() {
  local cur prev
  COMPREPLY=()
  cur="${COMP_WORDS[COMP_CWORD]}"
  prev="${COMP_WORDS[COMP_CWORD - 1]}"

  local subcommands="install remove uninstall update list config"
  local modes="text json rpc"
  local think_levels="off minimal low medium high xhigh"
  local tools="read write edit bash grep find ls"
  local providers="google anthropic openai deepseek openrouter gemini groq xai mistral moonshot together cerebras fireworks opencode claude"
  # Path/file-taking flags offered to readline as filenames.
  local path_flags="--session-dir --extension -e --skill --prompt-template --theme --export --system-prompt --append-system-prompt"

  # Value completion driven by the previous token.
  case "$prev" in
    --mode)
      COMPREPLY=( $(compgen -W "$modes" -- "$cur") ); return ;;
    --thinking)
      COMPREPLY=( $(compgen -W "$think_levels" -- "$cur") ); return ;;
    --provider)
      COMPREPLY=( $(compgen -W "$providers" -- "$cur") ); return ;;
    --tools|-t|--exclude-tools|-xt)
      _pi_comma "$tools"; return ;;
    --models)
      _pi_comma "$providers"; return ;;
    --resume|-r|--session|--session-id|--fork)
      _pi_sessions; return ;;
    $path_flags)
      compopt -o filenames
      COMPREPLY=( $(compgen -f -- "$cur") ); return ;;
  esac

  # Subcommand-specific arguments (second word).
  if [[ $COMP_CWORD -ge 2 ]]; then
    case "${COMP_WORDS[1]}" in
      install|remove|uninstall)
        COMPREPLY=( $(compgen -W "-l" -- "$cur") )
        compopt -o filenames 2>/dev/null
        COMPREPLY+=( $(compgen -f -- "$cur") )
        return ;;
      update)
        COMPREPLY=( $(compgen -W "self pi all --all --extensions --self --extension --force" -- "$cur") )
        return ;;
      list|config)
        COMPREPLY=( $(compgen -W "-h --help" -- "$cur") )
        return ;;
    esac
  fi

  # `@file` attachment completion (pi attaches files with @path).
  if [[ "$cur" == @* ]]; then
    compopt -o filenames
    COMPREPLY=( $(compgen -f -P '@' -- "${cur#@}") )
    return
  fi

  # Default: offer flags, subcommands, and files. Also list flags on bare
  # "-" or "--" so `pi --<Tab>` and `pi -<Tab>` enumerate options.
  if [[ "$cur" == -* || "$prev" == "--" ]]; then
    COMPREPLY=( $(compgen -W "--provider --model --api-key --system-prompt --append-system-prompt --mode --print -p --continue -c --resume -r --session --session-id --fork --session-dir --no-session --name -n --models --no-tools -nt --no-builtin-tools -nbt --tools -t --exclude-tools -xt --thinking --extension -e --no-extensions -ne --skill --no-skills -ns --prompt-template --no-prompt-templates -np --theme --no-themes --no-context-files -nc --export --list-models --verbose --approve -a --no-approve -na --offline --help -h --version -v" -- "$cur") )
  else
    COMPREPLY=( $(compgen -W "$subcommands" -- "$cur") )
    compopt -o filenames 2>/dev/null
    COMPREPLY+=( $(compgen -f -- "$cur") )
  fi
}

complete -F _pi_completion pi
