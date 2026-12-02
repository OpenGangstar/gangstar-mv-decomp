/* _ZN13ScriptManager18setSaveOnScriptEndEPK6Script
 * ScriptManager::setSaveOnScriptEnd(Script const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65695
 * Address: 0x00306e6d  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65695
 * Status: analysis listing
 */

00306e6c <_ZN13ScriptManager18setSaveOnScriptEndEPK6Script>:
  306e6c:	23c8      	movs	r3, #200
  306e6e:	009b      	lsls	r3, r3, #2
  306e70:	50c1      	str	r1, [r0, r3]
  306e72:	4770      	bx	lr
