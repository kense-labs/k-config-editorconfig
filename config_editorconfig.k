namespace config_editorconfig;

import std;
import .internal.config_editorconfig_core;

struct Style {
    indent_style:     u8[..15] = "space",
    indent_size:      i64      = 4,
    end_of_line:      u8[..7]  = "lf",
    is_root:          bool     = false,
    matched_sections: i64      = 0,
}

inline fn default_style() -> Style {
    return Style { .. };
}

inline fn uses_tabs(st: Style&) -> bool {
    return st.indent_style[..] == "tab";
}

inline fn eol_bytes(st: Style&) -> const u8[:] {
    if st.end_of_line[..] == "crlf" {
        return "\r\n";
    }
    if st.end_of_line[..] == "cr" {
        return "\r";
    }
    return "\n";
}

inline fn is_root_config(cfg: const u8[:]) -> bool {
    for raw in split(cfg, '\n') {
        let line = config_editorconfig_core::trim_line(raw);
        if line.len == 0 || line[0] == 35 || line[0] == 59 {
            continue;
        }
        if line[0] == 91 {
            return false;
        }
        let k_raw, v_raw, ok = split_once(line, '=');
        if ok && config_editorconfig_core::trim_line(k_raw) == "root" {
            return config_editorconfig_core::trim_line(v_raw) == "true";
        }
    }
    return false;
}

inline fn editorconfig_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 {
        return "ok";
    }
    if rc == 1 {
        return "invalid_section";
    }
    if rc == 2 {
        return "invalid_indent_style";
    }
    if rc == 3 {
        return "invalid_indent_size";
    }
    return "invalid_eol";
}

fn resolve_style(out: Style&, cfg: const u8[:], filename: const u8[:]) -> i64 {
    var next = Style { .. };
    var in_section = false;
    var active = false;
    for raw in split(cfg, '\n') {
        let line = config_editorconfig_core::trim_line(raw);
        if line.len == 0 || line[0] == 35 || line[0] == 59 {
            continue;
        }
        if line[0] == 91 {
            if line.len < 3 || line[line.len - 1] != 93 {
                return 1;
            }
            let pat = line[1..line.len - 1];
            in_section = true;
            active = config_editorconfig_core::section_matches(pat, filename);
            if active {
                next.matched_sections += 1;
            }
            continue;
        }
        let k_raw, v_raw, ok = split_once(line, '=');
        if !ok {
            return 1;
        }
        let k = config_editorconfig_core::trim_line(k_raw);
        let v = config_editorconfig_core::trim_line(v_raw);
        if !in_section && k == "root" {
            next.is_root = v == "true";
            continue;
        }
        if !active {
            continue;
        }
        if k == "indent_style" {
            if v != "space" && v != "tab" {
                return 2;
            }
            next.indent_style = v;
        } else if k == "indent_size" {
            let size, ok_n = config_editorconfig_core::parse_pos_int(v);
            if !ok_n {
                return 3;
            }
            if size < 1 || size > 16 {
                return 3;
            }
            next.indent_size = size;
        } else if k == "end_of_line" {
            if v != "lf" && v != "crlf" && v != "cr" {
                return 4;
            }
            next.end_of_line = v;
        }
    }
    out = next;
    return 0;
}
