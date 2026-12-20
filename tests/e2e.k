import std;
import ecosystem_quality from "..";

fn main() {
    let ok = ecosystem_quality::evaluate_gate(true, true, true, true, 0);
    assert(ok.ok && ok.passed_checks == 4);

    let esc = ecosystem_quality::evaluate_gate(true, true, true, true, 1);
    assert(!esc.ok && esc.rc == 1);
    assert(ecosystem_quality::quality_diagnostic(esc.rc) == "escape_hatches_nonzero");

    let e2 = ecosystem_quality::evaluate_gate(true, true, true, false, 0);
    assert(!e2.ok && e2.rc == 2 && e2.passed_checks == 3);
    assert(ecosystem_quality::quality_diagnostic(0) == "ok");
    assert(ecosystem_quality::quality_diagnostic(2) == "mandatory_quality_gate_failed");
    print("E2E OK");
}
