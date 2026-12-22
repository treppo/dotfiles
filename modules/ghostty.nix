{ ... }:

{
  xdg.configFile."ghostty/config".text = ''
    theme = Alabaster
    font-size = 13
    adjust-cell-height = 12
    window-padding-x = 20
    window-padding-y = 20
    window-height = 35
    window-width = 110
    custom-shader = shaders/cursor_smear.glsl
    custom-shader-animation = true
    keybind = shift+enter=text:\x1b\r
  '';

  xdg.configFile."ghostty/shaders".source = ../files/ghostty/shaders;
}
