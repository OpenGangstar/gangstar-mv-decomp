/* _ZN13ScriptManager16setCurrentDialogEP14IScriptCommand
 * ScriptManager::setCurrentDialog(IScriptCommand*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54531
 * Address: 0x00306db9  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54531
 * Status: analysis listing
 */

00306db8 <_ZN13ScriptManager16setCurrentDialogEP14IScriptCommand>:
  306db8:	23c6      	movs	r3, #198
  306dba:	009b      	lsls	r3, r3, #2
  306dbc:	50c1      	str	r1, [r0, r3]
  306dbe:	4770      	bx	lr
