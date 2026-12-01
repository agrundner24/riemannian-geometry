# Source this before using lean / lake on Levante:   source env.sh
#
# Levante (RHEL 8) has glibc 2.28. The clang bundled with Lean >= 4.36 needs glibc >= 2.30, so
# compiling *executables* (e.g. Mathlib's `cache` tool) fails with the bundled clang. Workaround:
# compile with GCC from the module system and link against Lean's own libc++/libuv.
# Elaborating .lean files (lake build of a library, the VS Code server) does not need a C compiler.
# (Adapted from eqdisc_identifiability/lean/env.sh; the toolchain is read from ./lean-toolchain.)

export ELAN_HOME=/work/bd1179/b309170/.elan
export PATH=$ELAN_HOME/bin:$PATH

_here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
_lean_tc=$ELAN_HOME/toolchains/$(sed -e 's|/|--|; s|:|---|' "$_here/lean-toolchain")
module load gcc/13.4.0-gcc-13.4.0 >/dev/null 2>&1
export LEAN_CC=$(command -v gcc)
export LIBRARY_PATH=$_lean_tc/lib:$_lean_tc/lib/lean${LIBRARY_PATH:+:$LIBRARY_PATH}
export LD_LIBRARY_PATH=$_lean_tc/lib:$_lean_tc/lib/lean${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}
unset _here _lean_tc
