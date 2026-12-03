if [[ ! -o login ]]; then
  if [[ -z "${__HM_ZSH_SESS_VARS_SOURCED-}" ]]; then
    if [[ -r "/etc/profiles/per-user/$USER/etc/profile.d/hm-session-vars.sh" ]]; then
      . "/etc/profiles/per-user/$USER/etc/profile.d/hm-session-vars.sh"
      export __HM_ZSH_SESS_VARS_SOURCED=1
    elif [[ -r "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh" ]]; then
      . "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh"
      export __HM_ZSH_SESS_VARS_SOURCED=1
    fi
  fi
fi
