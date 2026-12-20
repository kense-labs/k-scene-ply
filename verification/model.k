import std;
import scene_ply from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let vcs:  i64[2] = [0, 10];
    let bpvs: i64[2] = [8, 12];
    for hi in 0..2 {
        for vi in 0..2 {
            for bi in 0..2 {
                let hdr = if hi == 1 { "ply\nend_header" } else { "bad" };
                let vc = vcs[vi];
                let bpv = bpvs[bi];
                var p = scene_ply::PlySpec { vertex_count: vc, face_count: 2, bytes_per_vertex: bpv };
                let res = scene_ply::read_points(hdr, p);
                let exp = (hi == 1) && (vc > 0) && (bpv >= 12);
                let post = if exp {
                    res.rc == 0 && res.vertex_bytes == vc * bpv
                } else {
                    res.rc > 0 && res.vertex_bytes == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
