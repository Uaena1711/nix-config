{ pkgs, ... }:
let
  copy = pkgs.writeShellScript "tmux-copy" ''
    if command -v pbcopy >/dev/null; then exec pbcopy
    elif [ -n "$WAYLAND_DISPLAY" ]; then exec wl-copy
    elif [ -n "$DISPLAY" ]; then exec xclip -selection clipboard
    else exec cat >/dev/null # over SSH, tmux copies through the terminal instead
    fi
  '';
in
{
  programs.tmux = {
    enable = true;
    shell = "${pkgs.fish}/bin/fish";
    terminal = "screen-256color";
    prefix = "C-a";
    keyMode = "vi";
    mouse = true;
    baseIndex = 1;

    plugins = with pkgs.tmuxPlugins; [
      vim-tmux-navigator
      resurrect # prefix + C-s saves, prefix + C-r restores
      {
        plugin = catppuccin;
        extraConfig = ''
          set -g @catppuccin_flavor "mocha"
          set -g @catppuccin_window_status_style "basic"
          set -g @catppuccin_window_text " #W"
          set -g @catppuccin_window_current_text " #{b:pane_current_path}"
          set -g status-right-length 80
          set -g status-left " #S "
        '';
      }
      {
        # Needs catppuccin loaded first, and status-right set before it runs.
        plugin = cpu;
        extraConfig = ''
          set -gF status-right "#{E:@catppuccin_status_cpu}"
          set -ag status-right " %m/%d %H:%M"
        '';
      }
    ];

    extraConfig = ''
      set -g renumber-windows on
      set -g set-clipboard on

      unbind %
      bind '\' split-window -h -c '#{pane_current_path}'
      unbind '"'
      bind - split-window -v -c '#{pane_current_path}'
      bind c new-window -c '#{pane_current_path}'
      bind -r v split-window -h -c '#{pane_current_path}' nvim
      bind r source-file ~/.config/tmux/tmux.conf

      bind -r j resize-pane -D 5
      bind -r k resize-pane -U 5
      bind -r h resize-pane -L 5
      bind -r l resize-pane -R 5
      bind -r m resize-pane -Z

      bind -T copy-mode-vi v send -X begin-selection
      bind -T copy-mode-vi V send -X select-line
      bind -T copy-mode-vi C-v send -X rectangle-toggle
      bind -T copy-mode-vi y send -X copy-pipe-and-cancel "${copy}"
      bind -T copy-mode-vi Enter send -X copy-pipe-and-cancel "${copy}"
      bind -T copy-mode-vi MouseDragEnd1Pane send -X copy-pipe-and-cancel "${copy}"
    '';
  };
}
