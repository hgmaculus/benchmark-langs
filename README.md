# benchmark-langs
Benchmarks of differents languajes
===================================



Debian / Ubuntu (y derivadas como Devuan o Linux Mint)
======================================================
sudo apt update
sudo apt install -y clang gcc g++ default-jdk fpc rustc cargo nasm

Fedora
======
sudo dnf install -y clang gcc gcc-c++ java-latest-openjdk-devel fpc rust cargo nasm


openSUSE (Leap y Tumbleweed)
============================
sudo zypper install -y clang gcc gcc-c++ java-21-openjdk-devel fpc rust cargo nasm

Arch Linux
==========
sudo pacman -Syu --needed clang gcc jdk-openjdk fpc rust nasm


Gentoo
======
emerge --ask sys-devel/clang sys-devel/gcc virtual/jdk dev-lang/fpc dev-lang/rust nasm


Verificación rápida
====================
gcc --version
g++ --version
clang --version
clang++ --version
javac -version
fpc -iV
rustc --version
cargo --version
nasm --version


