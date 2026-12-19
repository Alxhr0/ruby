{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:

{
  # https://devenv.sh/packages/
  packages = with pkgs; [ shellcheck shfmt black ];

  languages.shell = {
    enable = true;
    lsp.enable = true;
  };

  # https://devenv.sh/languages/
  # languages.rust.enable = true;
}
