import std;
import industry_can from "..";

fn main() {
    let data: const u8[4] = [1, 2, 3, 4];
    let f = industry_can::decode_frame(256, false, 4, data[..]);
    assert(f.ok && f.arb_id == 256 && f.dlc == 4 && f.word0 == 258);

    let bad = industry_can::decode_frame(3000, false, 4, data[..]);
    assert(!bad.ok && bad.rc == 1);
    assert(industry_can::can_diagnostic(bad.rc) == "arbitration_id_out_of_range");

    let b1_ext = industry_can::decode_frame(600000000, true, 4, data[..]);
    assert(!b1_ext.ok && b1_ext.rc == 1);
    let b2 = industry_can::decode_frame(256, false, 9, data[..]);
    assert(!b2.ok && b2.rc == 2);
    let b3 = industry_can::decode_frame(256, false, 8, data[..]);
    assert(!b3.ok && b3.rc == 3);
    assert(industry_can::can_diagnostic(0) == "ok");
    assert(industry_can::can_diagnostic(2) == "invalid_can_dlc");
    assert(industry_can::can_diagnostic(3) == "payload_shorter_than_dlc");
    print("E2E OK");
}
