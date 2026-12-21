namespace industry_can_core;

import std;

inline fn pack_first_u16(data: const u8[:], dlc: i64) -> i64 {
    if dlc == 0 { return 0; }
    if dlc == 1 { return data[0] as i64; }
    return (data[0] as i64) * 256 + (data[1] as i64);
}
