#!/usr/bin/bash

PREFIX=/opt/python3.12
pushd .

# --------------------------------------------------
# install dependent pacakges
# --------------------------------------------------
sudo apt update
PACKAGES="build-essential libssl-dev zlib1g-dev \
    libncurses5-dev libncursesw5-dev lib readline-dev libsqlite3-dev \
    libgdbm-dev libdb5.3-dev libbz2-dev libexpat1-dev liblzma-dev \
    libffi-dev uuid-dev tk-dev wget"
AVAILABLE=$(for pkg in $PACKAGES; do
    apt-cache show "$pkg" &>/dev/null && echo "$pkg"
done)

sudo apt install -y $AVAILABLE

# --------------------------------------------------
# install python-3.12 for vim at shared location
# --------------------------------------------------
# download and unzip
cd /tmp
wget https://www.python.org/ftp/python/3.12.2/Python-3.12.2.tar.xz
tar -xf Python-3.12.2.tar.xz
# build
cd Python-3.12.2
./configure --prefix=$PREFIX \
            --enable-shared \
            --enable-optimizations \
            --with-lto
make -j$(nproc)
# install
sudo make altinstall
sudo chmod -R 755 $PREFIX
# register shared lib
echo "${PREFIX}/lib" | sudo tee /etc/ld.so.conf.d/python312.conf
sudo ldconfig
PY_VER=$(${PREFIX}/bin/python3.12 --version)
echo "$PY_VER has been installed"

# --------------------------------------------------
# install vim-9.2
# --------------------------------------------------
# download and unzip
cd /tmp
#curl -L http://github.com/vim/vim/archive/refs/tags/v9.2.0.tar.gz -o vim-9.2.tar.gz
#tar -zxf vim-9.2.tar.gz
#cd vim-9.2.0
git clone https://github.com/vim/vim.git vim_repo
cd vim_repo/src
make distclean
# build
LDFLAGS="-L${PREFIX}/lib -Wl,-rpath,${PREFIX}/lib" \
CFLAGS="-I${PREFIX}/include" \
./configure --with-features=huge \
            --enable-multibyte \
            --enable-python3interp=dynamic \
            --with-python3-command=${PREFIX}/bin/python3.12 \
            --prefix=/usr/local
make -j$(nproc)
# install
sudo make uninstall
sudo make install
echo "Install latest Vim complete"
popd
