/* _ZNK13ScriptManager7getPropEi
 * ScriptManager::getProp(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66203
 * Address: 0x00306c95  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66203
 * Status: analysis listing
 */

00306c94 <_ZNK13ScriptManager7getPropEi>:
  306c94:	23c9      	movs	r3, #201
  306c96:	009b      	lsls	r3, r3, #2
  306c98:	004a      	lsls	r2, r1, #1
  306c9a:	58c0      	ldr	r0, [r0, r3]
  306c9c:	1851      	adds	r1, r2, r1
  306c9e:	0089      	lsls	r1, r1, #2
  306ca0:	1840      	adds	r0, r0, r1
  306ca2:	4770      	bx	lr
