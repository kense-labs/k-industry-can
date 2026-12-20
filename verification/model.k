import std;
import industry_can from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ids:  const i64[4]  = [-1, 100, 2048, 50000];
    let exts: const bool[2] = [false, true];
    let dlcs: const i64[2]  = [2, 9];
    let data: const u8[8]   = [1, 44, 0, 0, 0, 0, 0, 0];
    for ii in 0..4 {
        for ei in 0..2 {
            for di in 0..2 {
                let id_ok = ids[ii] >= 0 && (exts[ei] || ids[ii] <= 2047);
                let exp = id_ok && dlcs[di] <= 8;
                let r = industry_can::decode_frame(ids[ii], exts[ei], dlcs[di], data[..]);
                let post = if exp { r.rc == 0 && r.word0 == 300 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
