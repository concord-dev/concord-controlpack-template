package concord.__FRAMEWORK__.example

import rego.v1

# Concord evaluates a control by collecting `deny` messages: the control PASSES
# when `deny` is empty and FAILS otherwise. `warn` messages are advisory and
# never change the verdict. Evidence collected under an evidence `id` is
# available as input.<id> — here input.example, the id declared in the control.

# Fail closed when the evidence was not collected at all.
deny contains msg if {
	not input.example
	msg := "no example evidence collected"
}

# Replace this with the real check. This example fails any record whose status
# is not "ok".
deny contains msg if {
	input.example.status != "ok"
	msg := sprintf("example status is %q, expected \"ok\"", [input.example.status])
}
