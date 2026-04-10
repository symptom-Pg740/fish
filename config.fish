if status is-interactive
    # Commands to run in interactive sessions can go here
end

# a command named d to go to desktop
function d
    cd ~/Desktop
end


# OpenClaw Completion
source "/home/yasser/.openclaw/completions/openclaw.fish"

# pnpm
set -gx PNPM_HOME "/home/yasser/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
  set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end
