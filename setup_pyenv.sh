SHELL_CONFIG="$HOME/.profile"

curl -fsSL https://pyenv.run | bash

echo '' >> $SHELL_CONFIG
echo '### CONFIG PYENV' >> $SHELL_CONFIG
echo 'export PYENV_ROOT="$HOME/.pyenv"' >> $SHELL_CONFIG
echo '[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"' >> $SHELL_CONFIG
echo 'eval "$(pyenv init - bash)"' >> $SHELL_CONFIG
