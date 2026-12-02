/* _ZN4Data13ActorWaitStop8finalizeEv
 * Data::ActorWaitStop::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51416
 * Address: 0x002ebc45  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51416
 * Status: analysis listing
 */

002ebc44 <_ZN4Data13ActorWaitStop8finalizeEv>:
  2ebc44:	b510      	push	{r4, lr}
  2ebc46:	1c04      	adds	r4, r0, #0
  2ebc48:	68c0      	ldr	r0, [r0, #12]
  2ebc4a:	2800      	cmp	r0, #0
  2ebc4c:	d004      	beq.n	2ebc58 <_ZN4Data13ActorWaitStop8finalizeEv+0x14>
  2ebc4e:	f795 fbe3 	bl	281418 <_ZdaPv>
  2ebc52:	2300      	movs	r3, #0
  2ebc54:	60e3      	str	r3, [r4, #12]
  2ebc56:	60a3      	str	r3, [r4, #8]
  2ebc58:	bd10      	pop	{r4, pc}
