import std;
import config_editorconfig from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for sz_idx in 4 {
        for style_idx in 2 {
            for ext_match in 2 {
                for eol_ok in 2 {
                    let sz_str = if sz_idx == 0 { "0" } else if sz_idx == 1 { "2" } else if sz_idx == 2 { "8" } else { "20" };
                    let sz_want = if sz_idx == 1 { 2 } else if sz_idx == 2 { 8 } else { 4 };
                    var cfg = str("[*]\nindent_size = 4\n[*.k]\nindent_style = ");
                    cfg.append(if style_idx == 0 { "space" } else { "bogus" });
                    cfg.append("\nindent_size = ");
                    cfg.append(sz_str);
                    cfg.append("\nend_of_line = ");
                    cfg.append(if eol_ok == 1 { "lf" } else { "bad" });
                    let fname = if ext_match == 1 { "app.k" } else { "app.md" };
                    let expected = if ext_match == 0 { true } else { style_idx == 0 && (sz_idx == 1 || sz_idx == 2) && eol_ok == 1 };
                    var st = config_editorconfig::default_style();
                    let rc = config_editorconfig::resolve_style(st, cfg[..], fname);
                    let actual = rc == 0;
                    let post = if expected {
                        st.indent_size == (if ext_match == 1 { sz_want } else { 4 }) && !config_editorconfig::uses_tabs(st) && config_editorconfig::eol_bytes(st) == "\n"
                    } else {
                        rc != 0
                    };
                    law(idx, expected, actual, post);
                    idx += 1;
                }
            }
        }
    }
    law(idx, true, config_editorconfig::is_root_config("root = true\n[*]\n"), !config_editorconfig::is_root_config("[*]\nroot = true\n"));
}
