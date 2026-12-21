namespace industry_can;

import std;
import .internal.industry_can_core;

struct CanFrame {
    ok:       bool = false,
    rc:       i64  = 0,
    arb_id:   i64  = 0,
    extended: bool = false,
    dlc:      i64  = 0,
    word0:    i64  = 0,
}

inline fn can_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "arbitration_id_out_of_range"; }
    if rc == 2 { return "invalid_can_dlc"; }
    return "payload_shorter_than_dlc";
}

inline fn decode_frame(arb_id: i64, extended: bool, dlc: i64, payload: const u8[:]) -> CanFrame {
    if !extended && (arb_id < 0 || arb_id > 2047) {
        return CanFrame { ok: false, rc: 1, .. };
    }
    if extended && (arb_id < 0 || arb_id > 536870911) {
        return CanFrame { ok: false, rc: 1, .. };
    }
    if dlc < 0 || dlc > 8 {
        return CanFrame { ok: false, rc: 2, .. };
    }
    if payload.len < dlc {
        return CanFrame { ok: false, rc: 3, .. };
    }
    return CanFrame { ok: true, rc: 0, arb_id: arb_id, extended: extended, dlc: dlc, word0: industry_can_core::pack_first_u16(payload, dlc) };
}
