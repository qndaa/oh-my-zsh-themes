# lighty.zsh-theme — clean light Oh My Zsh theme (JetBrains Mono compatible)
# Save as: ~/.oh-my-zsh/custom/themes/lighty.zsh-theme
# Then set ZSH_THEME="lighty" in ~/.zshrc and restart your shell.

autoload -U colors && colors
setopt prompt_subst

# ---------- helper functions ----------
git_branch() {
  [[ -d .git || -n $(git rev-parse --git-dir 2>/dev/null) ]] || return 1
  git symbolic-ref --quiet --short HEAD 2>/dev/null || \
  git rev-parse --quiet --short HEAD 2>/dev/null
}

git_dirty() {
  local git_status_output
  git_status_output=$(git status --porcelain 2>/dev/null) || return 1
  [[ -n $git_status_output ]] && echo "✗"  # dirty indicator
}

# ---------- colors (optimized for light background) ----------
local DARK_GRAY="%F{242}"
local BLUE="%F{33}"       # deep blue
local TEAL="%F{37}"       # cyan
local GREEN="%F{2}"
local RED="%F{1}"
local ORANGE="%F{166}"
local RESET="%f"
local BOLD="%B"
local BOLD_OFF="%b"

# ---------- prompt symbols (JetBrains Mono friendly) ----------
local ICON_USER=""       # user icon
local ICON_DIR=""        # folder
local ICON_GIT=""        # git branch
local ICON_ARROW=""      # arrow before cursor
local ICON_CLEAN=""      # clean repo
local ICON_ERROR=""      # error icon
local ICON_CLOCK=""      # clock

# ---------- exit-status indicator ----------
precmd() { EXIT_STATUS=$? }
exit_code_prompt() {
  [[ $EXIT_STATUS -ne 0 ]] && echo "${RED}${ICON_ERROR} ${EXIT_STATUS}${RESET} "
}

# ---------- prompt ----------
PROMPT='$(exit_code_prompt)'                         # show exit code if non-zero
PROMPT+="${DARK_GRAY}${ICON_USER}${RESET} ${BOLD}%n${BOLD_OFF}"   # username
PROMPT+=" ${BLUE}@%m${RESET} "                       # host
PROMPT+="${TEAL}${ICON_DIR} %~${RESET}"              # current dir with icon
PROMPT+='$( \
  local br=$(git_branch); \
  if [[ -n $br ]]; then \
    local d=$(git_dirty); \
    if [[ -n $d ]]; then \
      echo " ${ORANGE}${ICON_GIT}${RESET} ${RED}${br}${RESET} ${RED}${d}${RESET}"; \
    else \
      echo " ${GREEN}${ICON_GIT}${RESET} ${GREEN}${br} ${ICON_CLEAN}${RESET}"; \
    fi; \
  fi \
)'
PROMPT+=" ${DARK_GRAY}${ICON_ARROW}${RESET} "        # end symbol, keep cursor on same line

# ---------- right prompt ----------
RPROMPT='%(?..${RED}${ICON_ERROR}%?${RESET} )${DARK_GRAY}${ICON_CLOCK} %*${RESET}'