{ pkgs, ... }:
let
    # Keybindings shared between normal and select mode
    sharedKeys = {
        z = {
            f = ":write";
            l = ":reflow 80";
        };
        g = {
            k = "goto_file_start";
            j = "goto_last_line";
        };
        "C-k" = "page_cursor_half_up";
        "C-j" = "page_cursor_half_down";
        "C-h" = "@25h";
        "C-l" = "@25l";
        "_" = {
            d = "goto_next_diag";
            g = "goto_next_change";
            f = "goto_next_function";
            p = "goto_next_parameter";
            c = "goto_next_comment";
        };
    };
in
{
    # because of comments_pop
    catppuccin.helix.enable = false;

    programs.helix = {
        enable = true;
        defaultEditor = true;
        extraPackages = with pkgs; [
            # not rust-analyzer because using flakes for rust projects
            nil
            nixfmt
            ruff
            basedpyright
            superhtml
            tinymist
        ];

        settings = {
            theme = "comments_pop";

            editor = {
                rulers = [ 80 ];

                cursor-shape = {
                    insert = "bar";
                };
            };

            keys = {
                insert = {
                    j.k = "normal_mode";
                };

                select = sharedKeys;
                normal = sharedKeys;
            };
        };

        languages = {
            language = [
                {
                    name = "nix";
                    auto-format = true;
                    indent = {
                        tab-width = 4;
                        unit = "    ";
                    };
                }
                {
                    name = "rust";
                    auto-format = true;
                    roots = [
                        "Cargo.toml"
                        "Cargo.lock"
                    ];
                }
                {
                    name = "typst";
                }
                {
                    name = "markdown";
                    text-width = 80;
                    soft-wrap = {
                        enable = true;
                        wrap-at-text-width = true;
                    };
                }
                {
                    name = "python";
                    language-servers = [
                        "basedpyright"
                        "ruff"
                    ];
                    auto-format = true;
                }
                {
                    name = "html";
                    language-servers = [ "superhtml" ];
                    auto-format = true;
                    indent = {
                        tab-width = 4;
                        unit = "    ";
                    };
                }
                {
                    name = "lean";
                    language-servers = [ "lean" ];
                    auto-format = true;
                }
            ];

            language-server = {
                nil.config.nil.formatting.command = [
                    "nixfmt"
                    "--indent=4"
                ];
                rust-analyzer.config.check.command = "clippy";
                ruff = {
                    command = "ruff";
                    args = [ "server" ];
                };
                basedpyright = {
                    command = "basedpyright-langserver";
                    args = [ "--stdio" ];
                };
                tinymist = {
                    command = "tinymist";
                    config.exportPdf = "onSave";
                };
                lean = {
                    command = "lean-helix-view";
                    args = [
                        "proxy"
                        "--"
                        "lake"
                        "serve"
                    ];
                };
            };
        };

        themes.comments_pop = {
            inherits = "catppuccin_frappe";

            # Make comments stand out more…
            comment = {
                fg = "#db9020";
                modifiers = [ "bold" ];
            };

            # ...but not documentation comments
            "comment.line.documentation.fg" = "#7c9a80";
            "comment.block.documentation.fg" = "#7c9a80";
        };
    };
}
