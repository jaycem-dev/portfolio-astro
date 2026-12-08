{
  pkgs,
  lib,
  config,
  inputs,
  ...
}: {
  # https://devenv.sh/basics/
  # Astro 7 requires Node >= 22.23.4 (Odd-numbered versions are not supported)
  languages.javascript = {
    enable = true;
    package = pkgs.nodejs_24;
  };
  languages.typescript.enable = true;

  # https://devenv.sh/packages/
  packages = with pkgs; [
    git

    # Formatters (Prettier plugins come from the project's node_modules)
    prettier
    alejandra # Nix formatter (for devenv.nix itself)
    editorconfig-checker

    # Language servers (for Neovim / VS Code / etc.)
    astro-language-server
    tailwindcss-language-server
    typescript-language-server
    vscode-langservers-extracted # CSS, JSON, HTML
    marksman # Markdown
    nixd # Nix (for devenv.nix)
  ];

  # https://devenv.sh/scripts/
  scripts = {
    dev.exec = "npm run dev";
    build.exec = "npm run build";
    format.exec = "prettier --write src astro.config.mjs package.json tsconfig.json .prettierrc.mjs";
    format-check.exec = "prettier --check src astro.config.mjs package.json tsconfig.json .prettierrc.mjs";
  };

  # https://devenv.sh/basics/
  enterShell = ''
    if [ ! -d node_modules ]; then
      echo "Installing npm dependencies..."
      npm install
    fi
  '';

  # https://devenv.sh/tests/
  enterTest = ''
    node --version | grep -q "v24" || { echo "Expected Node 24"; exit 1; }
    for bin in prettier astro-ls tailwindcss-language-server typescript-language-server nixd marksman editorconfig-checker; do
      command -v "$bin" >/dev/null || { echo "Missing binary: $bin"; exit 1; }
    done
    echo "All devenv tooling present"
  '';
}
