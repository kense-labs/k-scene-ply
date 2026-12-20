import std;
import scene_ply from "..";

fn main() {
    var p = scene_ply::PlySpec { vertex_count: 100, face_count: 50, bytes_per_vertex: 12 };
    let r = scene_ply::read_points("ply\nformat ascii 1.0\nend_header", p);
    assert(r.ok && r.vertex_bytes == 1200 && r.face_count == 50);

    var bad = scene_ply::PlySpec { vertex_count: 0, face_count: 0, bytes_per_vertex: 12 };
    let e = scene_ply::read_points("ply\nend_header", bad);
    assert(!e.ok && e.rc == 2);
    assert(scene_ply::ply_diagnostic(e.rc) == "invalid_vertex_count");
    assert(scene_ply::ply_diagnostic(0) == "ok");
    assert(scene_ply::ply_diagnostic(1) == "invalid_ply_header");
    assert(scene_ply::ply_diagnostic(2) == "invalid_vertex_count");
    assert(scene_ply::ply_diagnostic(3) == "invalid_vertex_stride_or_faces");
    assert(scene_ply::ply_diagnostic(99) == "unknown_error");
    var cov_s_1 = scene_ply::PlySpec { vertex_count: 100, face_count: 50, bytes_per_vertex: 11 };
    let cov_r_1 = scene_ply::read_points("ply\nformat ascii 1.0\nend_header", cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 3);
    let cov_e1 = scene_ply::read_points("not_ply", p);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    print("E2E OK");
}
