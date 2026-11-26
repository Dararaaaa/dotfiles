eval (/home/linuxbrew/.linuxbrew/bin/brew shellenv) # For Linux

# 将rbw-enhanced 加入环境变量
set -x PATH /usr/local/bin $HOME/.cargo/bin $HOME/rbw/target/release $PATH
set -x SSH_AUTH_SOCK $XDG_RUNTIME_DIR/rbw/ssh-agent-socket
set -x XDG_RUNTIME_DIR /run/user/$(id -u)
if status is-interactive
  starship init fish | source

  # Commands to run in interactive sessions can go here
end

set -gx NVM_DIR "$HOME/.nvm"
if test -f "$NVM_DIR/alias/default"
    set -l default_ver (cat "$NVM_DIR/alias/default")
    # 兼容 lts/* 等别名，匹配 versions/node 下的实际目录
    set -l node_bin (ls -d $NVM_DIR/versions/node/*$default_ver*/bin 2>/dev/null | tail -n 1)
    if test -z "$node_bin"
        set node_bin (ls -d $NVM_DIR/versions/node/*/bin 2>/dev/null | tail -n 1)
    end
    if test -d "$node_bin"
        fish_add_path $node_bin
    end
end
