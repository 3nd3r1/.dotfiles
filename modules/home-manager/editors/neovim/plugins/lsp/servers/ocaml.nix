{
  programs.nixvim.plugins.lsp.servers.ocamllsp = {
    enable = true;
    packageFallback = true;
  };
}
