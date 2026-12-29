{ pkgs ? import <nixpkgs> { } }:

let
  xkbRoot = "${pkgs.xkeyboard-config}/share/X11/xkb";
in
pkgs.mkShell {
  buildInputs = with pkgs; [
    cargo rustc pkg-config
    wayland libxkbcommon
    libx11 libxcursor libxrandr libxi libxinerama
    alsa-lib udev pulseaudio
    openssl
    fontconfig freetype vulkan-loader
    xkeyboard-config
    stdenv.cc.cc.lib
  ];

  shellHook = ''
    export XKB_CONFIG_ROOT="${xkbRoot}"
    export LD_LIBRARY_PATH="${pkgs.vulkan-loader}/lib:${pkgs.libxkbcommon}/lib:$LD_LIBRARY_PATH"
    if [ -d /run/opengl-driver/share/vulkan/icd.d ]; then
      icds=$(ls /run/opengl-driver/share/vulkan/icd.d/*.json 2>/dev/null | tr '\n' ':' | sed 's/:$//')
      if [ -n "$icds" ]; then
        export VK_ICD_FILENAMES="$icds"
      fi
    fi
  '';
}
