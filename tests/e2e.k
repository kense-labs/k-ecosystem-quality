import std;
import ecosystem_quality from "..";

fn main() {
    let ok = ecosystem_quality::evaluate_gate(true, true, true, true, 0);
    assert(ok.ok && ok.passed_checks == 4);

    let esc = ecosystem_quality::evaluate_gate(true, true, true, true, 1);
    assert(!esc.ok && esc.rc == 1);
    assert(ecosystem_quality::quality_diagnostic(esc.rc) == "escape_hatches_nonzero");
    print("E2E OK");
}
