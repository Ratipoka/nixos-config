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
            nil
            nixfmt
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
            language-server.nil.config.nil.formatting.command = [
                "nixfmt"
                "--indent=4"
            ];
            language = [
                {
                    name = "nix";
                    auto-format = true;
                    indent = {
                        tab-width = 4;
                        unit = "    ";
                    };
                }
            ];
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
