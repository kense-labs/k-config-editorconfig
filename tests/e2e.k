import std;
import config_editorconfig from "..";

fn main() {
    let cfg = "root = true\n[*]\nindent_style = space\nindent_size = 4\nend_of_line = lf\n[*.k]\nindent_size = 2\n";
    var st = config_editorconfig::Style { .. };
    assert(config_editorconfig::resolve_style(st, cfg, "main.k") == 0);
    assert(st.is_root && st.indent_size == 2 && st.indent_style[..] == "space" && st.matched_sections == 2);

    var st_bad = config_editorconfig::Style { .. };
    let rc = config_editorconfig::resolve_style(st_bad, "[*.k]\nindent_size = 0\n", "main.k");
    assert(rc == 3 && config_editorconfig::editorconfig_diagnostic(rc) == "invalid_indent_size");

    var st_txt = config_editorconfig::Style { .. };
    assert(config_editorconfig::resolve_style(st_txt, cfg, "notes.txt") == 0);
    assert(st_txt.indent_size == 4 && st_txt.matched_sections == 1);
    print("E2E OK");
}
