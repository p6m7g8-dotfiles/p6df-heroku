# shellcheck shell=bash
######################################################################
#<
#
# Function: p6df::modules::heroku::deps()
#
#>
######################################################################
p6df::modules::heroku::deps() {
  ModuleDeps=(
    p6m7g8-dotfiles/p6df-js
    ohmyzsh/ohmyzsh:plugins/heroku
  )
}

######################################################################
#<
#
# Function: p6df::modules::heroku::completions::init(_module, _dir)
#
#  Args:
#	_module -
#	_dir -
#
#  Environment:	 HEROKU_AC_ZSH_SETUP_PATH HOME
#>
######################################################################
p6df::modules::heroku::completions::init() {

  local _module="$1"
  local _dir="$2"
  HEROKU_AC_ZSH_SETUP_PATH=$HOME/Library/Caches/heroku/autocomplete/zsh_setup
  p6_file_load "$HEROKU_AC_ZSH_SETUP_PATH"

  p6_return_void
}

######################################################################
#<
#
# Function: p6df::modules::heroku::aliases::init(_module, dir)
#
#  Args:
#	_module -
#	dir -
#
#>
######################################################################
p6df::modules::heroku::aliases::init() {
  local _module="$1"
  local dir="$2"

  p6_alias "heroku" "p6df::modules::heroku::cmd"

  p6_return_void
}

######################################################################
#<
#
# Function: p6df::modules::heroku::external::brews()
#
#>
######################################################################
p6df::modules::heroku::external::brews() {

  p6df::core::homebrew::cmd::brew tap heroku/brew

  p6df::core::homebrew::cmd::brew trust heroku/brew
  p6df::core::homebrew::cli::brew::install heroku

  p6_return_void
}

######################################################################
#<
#
# Function: p6df::modules::heroku::langs()
#
#>
######################################################################
p6df::modules::heroku::langs() {

  command heroku plugins:install heroku-accounts
  command heroku plugins:install heroku-cli-deploy
  command heroku plugins:install heroku-cli-diff
  command heroku plugins:install heroku-connect-plugin
  command heroku plugins:install heroku-dyno-types
  command heroku plugins:install heroku-kafka
  command heroku plugins:install heroku-pg-extras
  command heroku plugins:install heroku-postgresql
  command heroku plugins:install heroku-slugs

  p6_return_void
}

######################################################################
#<
#
# Function: p6df::modules::heroku::vscodes()
#
#>
######################################################################
p6df::modules::heroku::vscodes() {

  p6df::modules::vscode::extension::install ivangabriele.vscode-heroku
  p6df::modules::vscode::extension::install JustBrenny.hero-heroku
  p6df::modules::vscode::extension::install pkosta2005.heroku-command

  p6_return_void
}

######################################################################
#<
#
# Function: p6df::modules::heroku::prompt::context()
#
#  Environment:	 HOME P6_DFZ_HEROKU_APP
#>
######################################################################
p6df::modules::heroku::prompt::context() {

  local str
  if p6_file_exists "$HOME/.netrc"; then
    str=$(p6_file_display "$HOME/.netrc" | p6_filter_row_select "login" | p6_filter_column_pluck 2 | p6_filter_row_last 1)
    if p6_string_blank_NOT "$str"; then
      str="$(p6_string_space_pad "heroku:" 16)$str"
      if p6_string_blank_NOT "$P6_DFZ_HEROKU_APP"; then
        str="$str APP=$P6_DFZ_HEROKU_APP"
      fi
    fi
  fi

  p6_return "$str"
}
