###-begin-opencode2-completions-###
#
# Static completion script for Bash
#
# Installation:
#   opencode2 --completions bash >> ~/.bashrc
#

if ! type _init_completion &>/dev/null; then
  _init_completion()
  {
    COMPREPLY=()
    cur="${COMP_WORDS[COMP_CWORD]}"
    prev="${COMP_WORDS[COMP_CWORD-1]}"
    words=("${COMP_WORDS[@]}")
    cword=$COMP_CWORD
  }
fi

_opencode2()
{
  local cur prev words cword
  _init_completion || return

  # Subcommand dispatch
  local i cmd
  for ((i = 1; i < cword; i++)); do
    case "${words[i]}" in
      api)
        _opencode2_api
        return
        ;;
      debug)
        _opencode2_debug
        return
        ;;
      migrate)
        _opencode2_migrate
        return
        ;;
      service)
        _opencode2_service
        return
        ;;
      serve)
        _opencode2_serve
        return
        ;;
    esac
  done

  # Build used-flag filter
  local -A _flag_groups
  _flag_groups[--standalone]=0
  _flag_groups[--no-standalone]=0
  local -A _used_groups
  for ((i = 1; i < cword; i++)); do
    local _g="${_flag_groups[${words[i]}]:-}"
    [[ -n "$_g" ]] && _used_groups[$_g]=1
  done
  local _filtered_flags=""
  for _f in --standalone --no-standalone; do
    local _g="${_flag_groups[$_f]:-}"
    [[ -z "$_g" || -z "${_used_groups[$_g]:-}" ]] && _filtered_flags+=" $_f"
  done

  # Complete flags (filtered) and subcommands
  if [[ "$cur" == -* ]]; then
    COMPREPLY=( $(compgen -W "$_filtered_flags" -- "$cur") )
    return
  fi

  COMPREPLY=( $(compgen -W 'api debug migrate service serve' -- "$cur") )
}

_opencode2_api()
{
  local cur prev words cword
  _init_completion || return

  # Flag value completions
  case "$prev" in
  esac

  # Build used-flag filter
  local -A _flag_groups
  _flag_groups[--data]=0
  _flag_groups[-d]=0
  _flag_groups[--header]=1
  _flag_groups[-H]=1
  _flag_groups[--param]=2
  local -A _used_groups
  for ((i = 1; i < cword; i++)); do
    local _g="${_flag_groups[${words[i]}]:-}"
    [[ -n "$_g" ]] && _used_groups[$_g]=1
  done
  local _filtered_flags=""
  for _f in --data -d --header -H --param; do
    local _g="${_flag_groups[$_f]:-}"
    [[ -z "$_g" || -z "${_used_groups[$_g]:-}" ]] && _filtered_flags+=" $_f"
  done

  # Complete flags (filtered) and subcommands
  if [[ "$cur" == -* ]]; then
    COMPREPLY=( $(compgen -W "$_filtered_flags" -- "$cur") )
    return
  fi

}

_opencode2_debug()
{
  local cur prev words cword
  _init_completion || return

  # Subcommand dispatch
  local i cmd
  for ((i = 1; i < cword; i++)); do
    case "${words[i]}" in
      agents)
        _opencode2_debug_agents
        return
        ;;
    esac
  done

  # Complete flags (filtered) and subcommands
  if [[ "$cur" == -* ]]; then
    return
  fi

  COMPREPLY=( $(compgen -W 'agents' -- "$cur") )
}

_opencode2_debug_agents()
{
  local cur prev words cword
  _init_completion || return

}

_opencode2_migrate()
{
  local cur prev words cword
  _init_completion || return

}

_opencode2_service()
{
  local cur prev words cword
  _init_completion || return

  # Subcommand dispatch
  local i cmd
  for ((i = 1; i < cword; i++)); do
    case "${words[i]}" in
      start)
        _opencode2_service_start
        return
        ;;
      restart)
        _opencode2_service_restart
        return
        ;;
      status)
        _opencode2_service_status
        return
        ;;
      stop)
        _opencode2_service_stop
        return
        ;;
      password)
        _opencode2_service_password
        return
        ;;
    esac
  done

  # Complete flags (filtered) and subcommands
  if [[ "$cur" == -* ]]; then
    return
  fi

  COMPREPLY=( $(compgen -W 'start restart status stop password' -- "$cur") )
}

_opencode2_service_start()
{
  local cur prev words cword
  _init_completion || return

}

_opencode2_service_restart()
{
  local cur prev words cword
  _init_completion || return

}

_opencode2_service_status()
{
  local cur prev words cword
  _init_completion || return

}

_opencode2_service_stop()
{
  local cur prev words cword
  _init_completion || return

}

_opencode2_service_password()
{
  local cur prev words cword
  _init_completion || return

}

_opencode2_serve()
{
  local cur prev words cword
  _init_completion || return

  # Flag value completions
  case "$prev" in
  esac

  # Build used-flag filter
  local -A _flag_groups
  _flag_groups[--hostname]=0
  _flag_groups[--port]=1
  _flag_groups[--register]=2
  _flag_groups[--no-register]=2
  _flag_groups[--stdio]=3
  _flag_groups[--no-stdio]=3
  local -A _used_groups
  for ((i = 1; i < cword; i++)); do
    local _g="${_flag_groups[${words[i]}]:-}"
    [[ -n "$_g" ]] && _used_groups[$_g]=1
  done
  local _filtered_flags=""
  for _f in --hostname --port --register --no-register --stdio --no-stdio; do
    local _g="${_flag_groups[$_f]:-}"
    [[ -z "$_g" || -z "${_used_groups[$_g]:-}" ]] && _filtered_flags+=" $_f"
  done

  # Complete flags (filtered) and subcommands
  if [[ "$cur" == -* ]]; then
    COMPREPLY=( $(compgen -W "$_filtered_flags" -- "$cur") )
    return
  fi

}

complete -F _opencode2 opencode2
###-end-opencode2-completions-###
