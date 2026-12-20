import std;
import industry_can from "..";

fn main() {
    let data: const u8[4] = [1, 2, 3, 4];
    let f = industry_can::decode_frame(256, false, 4, data[..]);
    assert(f.ok && f.arb_id == 256 && f.dlc == 4 && f.word0 == 258);

    let bad = industry_can::decode_frame(3000, false, 4, data[..]);
    assert(!bad.ok && bad.rc == 1);
    assert(industry_can::can_diagnostic(bad.rc) == "arbitration_id_out_of_range");
    print("E2E OK");
}
