# Soft-float analysis and incomplete Ghidra flow

The pinned Miami image uses integer-register helper calls for the selected
floating-point functions. Actual caller instructions and compiler comparisons
govern the recovered behavior. Ghidra's inferred floating-point pseudocode
can instead show uninitialized VFP registers or omit arguments.

The live MCP program initially reported the ARM PLT entry at retail
0x27e8a4 (Ghidra0x28e8a4) as `undefined __aeabi_fsub(void)` and treated
calls to it as nonreturning. The selected UpdateFrame(float) retail symbol
is140bytes, while Ghidra's function body stops after132bytes. The omitted
eight bytes contain the frame-result store, a backbranch and the50.0f
literal. The complete pinned symbol memory was retrieved through MCP and
independently decoded before reconstruction; truncated pseudocode was
never used as the complete implementation.

## Confirmed register-level prototype view

The coordinator used the supported MCP prototype setter:

```json
{
  "function_address": "0x28e8a4",
  "prototype": "unsigned int __aeabi_fsub(unsigned int leftBits, unsigned int rightBits)"
}
```

Readback confirms `uint __aeabi_fsub(uint leftBits, uint rightBits)`.
This is an analysis view of32-bit floating-point bit patterns transported
in integer registers, not a claim that the mathematical operation or
original C source uses unsigned arithmetic. Caller instructions supply
the operands in r0/r1 and consume the returned bits from r0. This view
avoids assigning unproved VFP storage through the current compiler model.

The prototype update did **not** clear the separate nonreturn condition.
Fresh decompilation still warns that the helper does not return and omits
the continuation. The available MCP tools expose no explicit no-return or
function-body repair operation. Calling-convention metadata also remains
`unknown`. No repaired control-flow or complete floating-type recovery is
claimed. The confirmed ABI view and unresolved flow issue are retained in
Ghidra comments and per-function evidence.

Continue using full retail symbol boundaries, MCP memory, independently
decoded tail instructions and their references. A future flow repair must
be verified by fresh body/decompiler readback; a successful prototype-setter
response alone is insufficient evidence of repaired analysis. The same
limitation affects PlayPolicy_Loop and other callers of this helper.
