namespace scene_ply_core;

import std;

fn has_ply_framing(hdr: const u8[:]) -> bool {
    return starts_with(hdr, "ply") && ends_with(hdr, "end_header");
}
