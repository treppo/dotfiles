{ ... }:

{
  programs.helix = {
    enable = true;
    settings.theme = "alabaster_light";
  };

  xdg.configFile."helix/themes/alabaster_light.toml".source = ../files/helix/themes/alabaster_light.toml;
}
