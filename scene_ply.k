namespace scene_ply;

import std;
import .internal.scene_ply_core;

struct PlySpec {
    vertex_count:     i64 = 10,
    face_count:       i64 = 4,
    bytes_per_vertex: i64 = 12,
}

struct PlyCloud {
    ok:           bool = false,
    rc:           i64  = 0,
    vertex_count: i64  = 0,
    face_count:   i64  = 0,
    vertex_bytes: i64  = 0,
}

inline fn ply_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_ply_header"; }
    if rc == 2 { return "invalid_vertex_count"; }
    if rc == 3 { return "invalid_vertex_stride_or_faces"; }
    return "unknown_error";
}

inline fn read_points(hdr: const u8[:], req: PlySpec&) -> PlyCloud {
    if !scene_ply_core::has_ply_framing(hdr) {
        return PlyCloud { ok: false, rc: 1, .. };
    }
    if req.vertex_count <= 0 || req.vertex_count > 1000000 {
        return PlyCloud { ok: false, rc: 2, .. };
    }
    if req.bytes_per_vertex < 12 || req.face_count < 0 {
        return PlyCloud { ok: false, rc: 3, .. };
    }
    return PlyCloud {
        ok:           true,
        rc:           0,
        vertex_count: req.vertex_count,
        face_count:   req.face_count,
        vertex_bytes: req.vertex_count * req.bytes_per_vertex,
    };
}
