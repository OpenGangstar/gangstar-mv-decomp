/* _ZN4Data10ObjectStop8finalizeEv
 * Data::ObjectStop::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60679
 * Address: 0x002ebecd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60679
 * Status: analysis listing
 */

002ebecc <_ZN4Data10ObjectStop8finalizeEv>:
  2ebecc:	b510      	push	{r4, lr}
  2ebece:	1c04      	adds	r4, r0, #0
  2ebed0:	68c0      	ldr	r0, [r0, #12]
  2ebed2:	2800      	cmp	r0, #0
  2ebed4:	d004      	beq.n	2ebee0 <_ZN4Data10ObjectStop8finalizeEv+0x14>
  2ebed6:	f795 fa9f 	bl	281418 <_ZdaPv>
  2ebeda:	2300      	movs	r3, #0
  2ebedc:	60e3      	str	r3, [r4, #12]
  2ebede:	60a3      	str	r3, [r4, #8]
  2ebee0:	bd10      	pop	{r4, pc}
