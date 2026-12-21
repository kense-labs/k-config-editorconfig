import std;
import config_editorconfig from "..";

fn main() {
    let cfg = "root = true\n[*]\nindent_style = space\nindent_size = 4\nend_of_line = lf\n[*.k]\nindent_size = 2\n";
    var st = config_editorconfig::default_style();
    assert(!config_editorconfig::uses_tabs(st) && config_editorconfig::eol_bytes(st) == "\n");
    assert(config_editorconfig::is_root_config(cfg) && !config_editorconfig::is_root_config("[*]\nindent_size = 2\n"));
    assert(config_editorconfig::resolve_style(st, cfg, "main.k") == 0);
    assert(st.is_root && st.indent_size == 2 && st.indent_style[..] == "space" && st.matched_sections == 2);

    var st_bad = config_editorconfig::Style { .. };
    let rc = config_editorconfig::resolve_style(st_bad, "[*.k]\nindent_size = 0\n", "main.k");
    assert(rc == 3 && config_editorconfig::editorconfig_diagnostic(rc) == "invalid_indent_size");

    var st_txt = config_editorconfig::Style { .. };
    assert(config_editorconfig::resolve_style(st_txt, cfg, "notes.txt") == 0);
    assert(st_txt.indent_size == 4 && st_txt.matched_sections == 1);

    // Exact filename section, malformed syntax, invalid style/size/eol & diagnostics
    assert(config_editorconfig::resolve_style(st_txt, "[Makefile]\nindent_style = tab\nend_of_line = crlf\n", "Makefile") == 0 && config_editorconfig::uses_tabs(st_txt) && config_editorconfig::eol_bytes(st_txt) == "\r\n");
    assert(config_editorconfig::resolve_style(st_txt, "[*]\nend_of_line = cr\n", "a") == 0 && config_editorconfig::eol_bytes(st_txt) == "\r");
    assert(config_editorconfig::resolve_style(st_bad, "[unclosed\n", "a.k") == 1);
    assert(config_editorconfig::resolve_style(st_bad, "[*]\nno_equals\n", "a.k") == 1);
    assert(config_editorconfig::resolve_style(st_bad, "[*]\nindent_style = bad\n", "a.k") == 2);
    assert(config_editorconfig::resolve_style(st_bad, "[*]\nindent_size = \n", "a.k") == 3);
    assert(config_editorconfig::resolve_style(st_bad, "[*]\nindent_size = ab\n", "a.k") == 3);
    assert(config_editorconfig::resolve_style(st_bad, "[*]\nend_of_line = bad\n", "a.k") == 4);
    assert(config_editorconfig::editorconfig_diagnostic(0) == "ok");
    assert(config_editorconfig::editorconfig_diagnostic(1) == "invalid_section");
    assert(config_editorconfig::editorconfig_diagnostic(2) == "invalid_indent_style");
    assert(config_editorconfig::editorconfig_diagnostic(4) == "invalid_eol");
    print("E2E OK");
}
