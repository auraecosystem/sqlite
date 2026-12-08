mkdir $HOME/tcl90 ← Binaries will be installed here
mkdir $HOME/tcltk $HOME/tcltk/tcl $HOME/tcltk/tk ← Source trees go here
cd $HOME/tcltk/tcl
fossil clone https://tcl-lang.org/tcl tcl.fossil
fossil open tcl.fossil core-9-0-branch
cd config
./configure --prefix=$HOME/tcl90 CFLAGS=-Os && make install -j16
cd $HOME/tcltk/tk
fossil clone https://tcl-lang.org/tk tk.fossil
fossil open tk.fossil core-9-0-branch
cd config
./configure --with-tcl=$HOME/tcl90/lib
make install -j16
