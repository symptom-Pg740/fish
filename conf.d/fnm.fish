if test -d ~/.local/share/fnm
    set -gx PATH ~/.local/share/fnm $PATH
    fnm env --use-on-cd | source
end
