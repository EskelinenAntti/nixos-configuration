{ config, inputs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;

    history = {
      path = "${config.home.homeDirectory}/.zsh_history";
      size = 100000;
      save = 100000;
      expireDuplicatesFirst = true;
      findNoDups = true;
      ignoreAllDups = true;
      ignoreSpace = true;
      saveNoDups = true;
      append = true;
      share = false;
    };

    setOptions = [ "HIST_REDUCE_BLANKS" ];

    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    plugins = [
      {
        name = "zsh-prompt";
        file = "zsh-prompt.zsh";
        src = inputs.zsh-prompt;
      }
    ];
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    defaultOptions = [ "--walker-skip .git,node_modules,target,build" ];
  };
}
