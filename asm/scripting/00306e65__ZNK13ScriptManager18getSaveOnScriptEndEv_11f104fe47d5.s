/* _ZNK13ScriptManager18getSaveOnScriptEndEv
 * ScriptManager::getSaveOnScriptEnd() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46811
 * Address: 0x00306e65  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46811
 * Status: analysis listing
 */

00306e64 <_ZNK13ScriptManager18getSaveOnScriptEndEv>:
  306e64:	23c8      	movs	r3, #200
  306e66:	009b      	lsls	r3, r3, #2
  306e68:	58c0      	ldr	r0, [r0, r3]
  306e6a:	4770      	bx	lr
