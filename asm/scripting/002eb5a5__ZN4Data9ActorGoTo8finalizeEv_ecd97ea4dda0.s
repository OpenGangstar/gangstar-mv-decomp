/* _ZN4Data9ActorGoTo8finalizeEv
 * Data::ActorGoTo::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49570
 * Address: 0x002eb5a5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorGoTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49570
 * Status: analysis listing
 */

002eb5a4 <_ZN4Data9ActorGoTo8finalizeEv>:
  2eb5a4:	b510      	push	{r4, lr}
  2eb5a6:	1c04      	adds	r4, r0, #0
  2eb5a8:	68c0      	ldr	r0, [r0, #12]
  2eb5aa:	2800      	cmp	r0, #0
  2eb5ac:	d004      	beq.n	2eb5b8 <_ZN4Data9ActorGoTo8finalizeEv+0x14>
  2eb5ae:	f795 ff33 	bl	281418 <_ZdaPv>
  2eb5b2:	2300      	movs	r3, #0
  2eb5b4:	60e3      	str	r3, [r4, #12]
  2eb5b6:	60a3      	str	r3, [r4, #8]
  2eb5b8:	bd10      	pop	{r4, pc}
