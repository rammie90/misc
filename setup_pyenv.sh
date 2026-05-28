SHELL_CONFIG="$HOME/.profile"

sudo apt update
PACKAGES="build-essential libssl-dev zlib1g-dev \
    libbz2-dev libreadline-dev libsqlite3-dev curl \
    libncursesw5-dev xz-utils tk-dev libxml2-dev libxmlsec1-dev \
    libffi-dev liblzma-dev"
AVAILABLE=$(for pkg in $PACKAGES; do
    apt-cache show "$pkg" &>/dev/null && echo "$pkg"
done)

sudo apt install -y $AVAILABLE

curl -fsSL https://pyenv.run | bash

echo '' >> $SHELL_CONFIG
echo '### CONFIG PYENV' >> $SHELL_CONFIG
echo 'export PYENV_ROOT="$HOME/.pyenv"' >> $SHELL_CONFIG
echo '[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"' >> $SHELL_CONFIG
echo 'eval "$(pyenv init - bash)"' >> $SHELL_CONFIG
