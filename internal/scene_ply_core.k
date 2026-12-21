namespace scene_ply_core;

import std;

inline fn has_ply_framing(hdr: const u8[:]) -> bool {
    let n = hdr.len;
    if n < 10 || hdr[0] != 112 || hdr[1] != 108 || hdr[2] != 121 { return false; }
    let suf: const u8[:] = "end_header";
    let base = n - suf.len;
    for i in 0..suf.len {
        let k = base + i;
        if k < 0 || k >= n || hdr[k] != suf[i] { return false; }
    }
    return true;
}
