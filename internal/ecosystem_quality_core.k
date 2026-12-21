namespace ecosystem_quality_core;

import std;

inline fn count_passed_bits(a: bool, b: bool, c: bool, d: bool) -> i64 {
    return (if a { 1 } else { 0 }) + (if b { 1 } else { 0 }) + (if c { 1 } else { 0 }) + (if d { 1 } else { 0 });
}
