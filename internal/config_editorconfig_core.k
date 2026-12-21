namespace config_editorconfig_core;

import std;

inline fn _k_sub(b: const u8[:], a: i64, c: i64) -> const u8[:] {
    let lo = if a < 0 { 0 } else if a > b.len { b.len } else { a };
    let hi = if c < lo { lo } else if c > b.len { b.len } else { c };
    return b[lo..hi];
}
inline fn trim_line(s: const u8[:]) -> const u8[:] {
    var a: i64 = 0;
    var b = s.len;
    while a < b && (s[a] == 32 || s[a] == 9 || s[a] == 13) {
        a += 1;
    }
    while b > a && b > 0 && b <= s.len && (s[b - 1] == 32 || s[b - 1] == 9 || s[b - 1] == 13) {
        b -= 1;
    }
    return _k_sub(s[..], a, b);
}

inline fn section_matches(pattern: const u8[:], filename: const u8[:]) -> bool {
    if pattern == "*" {
        return true;
    }
    if starts_with(pattern, "*.") {
        return ends_with(filename, _k_sub(pattern[..], 1, pattern.len));
    }
    return pattern == filename;
}

inline fn parse_pos_int(s: const u8[:]) -> i64, bool {
    if s.len == 0 {
        return 0, false;
    }
    var acc: i64 = 0;
    for i in s.len {
        if s[i] < 48 || s[i] > 57 {
            return 0, false;
        }
        acc = acc * 10 + (s[i] as i64 - 48);
    }
    return acc, true;
}
