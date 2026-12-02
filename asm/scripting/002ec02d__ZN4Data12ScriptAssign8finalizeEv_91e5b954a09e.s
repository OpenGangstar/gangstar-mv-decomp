/* _ZN4Data12ScriptAssign8finalizeEv
 * Data::ScriptAssign::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67485
 * Address: 0x002ec02d  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ScriptAssign
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67485
 * Status: analysis listing
 */

002ec02c <_ZN4Data12ScriptAssign8finalizeEv>:
  2ec02c:	b510      	push	{r4, lr}
  2ec02e:	1c04      	adds	r4, r0, #0
  2ec030:	68c0      	ldr	r0, [r0, #12]
  2ec032:	2800      	cmp	r0, #0
  2ec034:	d004      	beq.n	2ec040 <_ZN4Data12ScriptAssign8finalizeEv+0x14>
  2ec036:	f795 f9ef 	bl	281418 <_ZdaPv>
  2ec03a:	2300      	movs	r3, #0
  2ec03c:	60e3      	str	r3, [r4, #12]
  2ec03e:	60a3      	str	r3, [r4, #8]
  2ec040:	6960      	ldr	r0, [r4, #20]
  2ec042:	2800      	cmp	r0, #0
  2ec044:	d004      	beq.n	2ec050 <_ZN4Data12ScriptAssign8finalizeEv+0x24>
  2ec046:	f795 f9e7 	bl	281418 <_ZdaPv>
  2ec04a:	2300      	movs	r3, #0
  2ec04c:	6163      	str	r3, [r4, #20]
  2ec04e:	6123      	str	r3, [r4, #16]
  2ec050:	bd10      	pop	{r4, pc}
