eval (/home/linuxbrew/.linuxbrew/bin/brew shellenv) # For Linux

# 将rbw-enhanced 加入环境变量
set -x PATH /usr/local/bin $HOME/.cargo/bin $HOME/rbw/target/release $PATH
set -x SSH_AUTH_SOCK $XDG_RUNTIME_DIR/rbw/ssh-agent-socket
set -x XDG_RUNTIME_DIR /run/user/$(id -u)
if status is-interactive
  starship init fish | source

  # Commands to run in interactive sessions can go here
end
