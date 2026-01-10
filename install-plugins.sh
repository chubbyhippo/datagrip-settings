#!/usr/bin/env sh

# plugins
cmd=datagrip
if uname | grep -q "^MINGW"; then
  if command -v datagrip.cmd >/dev/null 2>&1; then
    cmd=datagrip.cmd
  elif command -v datagrip64 >/dev/null 2>&1; then
    cmd=datagrip64
  else
    echo "Warning: neither datagrip.cmd nor datagrip64 found, falling back to datagrip"
  fi
fi
$cmd installPlugins \
  IdeaVIM \
  StringToolsPlugin \
  com.fwdekker.randomness \
  com.joshestein.ideavim-quickscope \
  com.julienphalip.ideavim.peekaboo \
  com.joshestein.ideavim-quickscope \
  eu.theblob42.idea.whichkey \
  indent-rainbow.indent-rainbow \
  izhangzhihao.rainbow.brackets.lite \
  org.asciidoctor.intellij.asciidoc