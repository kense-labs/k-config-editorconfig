namespace config_editorconfig_core;

import std;

fn trim_line(s: const u8[:]) -> const u8[:] {
    var a: i64 = 0;
    var b = s.len;
    while a < b && (s[a] == 32 || s[a] == 9 || s[a] == 13) {
        a += 1;
    }
    while b > a && (s[b - 1] == 32 || s[b - 1] == 9 || s[b - 1] == 13) {
        b -= 1;
    }
    return s[a..b];
}

fn section_matches(pattern: const u8[:], filename: const u8[:]) -> bool {
    if pattern == "*" {
        return true;
    }
    if starts_with(pattern, "*.") {
        return ends_with(filename, pattern[1..]);
    }
    return pattern == filename;
}

fn parse_pos_int(s: const u8[:]) -> i64, bool {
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
