export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"

export AGENT="pi"

# Keep tools out of $HOME (checked with xdg-ninja).
export CARGO_HOME="$XDG_DATA_HOME/cargo"
export RUSTUP_HOME="$XDG_DATA_HOME/rustup"
export GOPATH="$XDG_DATA_HOME/go"
export GRADLE_USER_HOME="$XDG_DATA_HOME/gradle"
# One user-owned SDK; AGP breaks on a root-owned one.
export ANDROID_HOME="$XDG_DATA_HOME/android/sdk"
unset ANDROID_SDK_ROOT
[[ ":$PATH:" == *":$ANDROID_HOME/platform-tools:"* ]] || export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$PATH"
export DOTNET_CLI_HOME="$XDG_DATA_HOME/dotnet"
export CUDA_CACHE_PATH="$XDG_CACHE_HOME/nv"
export NPM_CONFIG_INIT_MODULE="$XDG_CONFIG_HOME/npm/config/npm-init.js"
export NPM_CONFIG_CACHE="$XDG_CACHE_HOME/npm"
export DOCKER_CONFIG="$XDG_CONFIG_HOME/docker"
export AWS_CONFIG_FILE="$XDG_CONFIG_HOME/aws/config"
export WAKATIME_HOME="$XDG_CONFIG_HOME/wakatime"
export CODEX_HOME="$XDG_CONFIG_HOME/codex"
export CLAUDE_CONFIG_DIR="$XDG_CONFIG_HOME/claude"
export PI_CODING_AGENT_DIR="$XDG_CONFIG_HOME/pi/agent"
export XINITRC="$XDG_CONFIG_HOME/X11/xinitrc"
export XCOMPOSEFILE="$XDG_CONFIG_HOME/X11/xcompose"

export PYTHON_HISTORY="$XDG_STATE_HOME/python_history"
export NODE_REPL_HISTORY="$XDG_STATE_HOME/node_repl_history"
export PSQL_HISTORY="$XDG_STATE_HOME/psql_history"
