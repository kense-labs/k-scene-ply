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
    print("E2E OK");
}
