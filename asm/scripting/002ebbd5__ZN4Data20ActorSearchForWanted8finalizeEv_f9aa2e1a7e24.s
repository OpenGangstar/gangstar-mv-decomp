/* _ZN4Data20ActorSearchForWanted8finalizeEv
 * Data::ActorSearchForWanted::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69440
 * Address: 0x002ebbd5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSearchForWanted
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69440
 * Status: analysis listing
 */

002ebbd4 <_ZN4Data20ActorSearchForWanted8finalizeEv>:
  2ebbd4:	b510      	push	{r4, lr}
  2ebbd6:	1c04      	adds	r4, r0, #0
  2ebbd8:	68c0      	ldr	r0, [r0, #12]
  2ebbda:	2800      	cmp	r0, #0
  2ebbdc:	d004      	beq.n	2ebbe8 <_ZN4Data20ActorSearchForWanted8finalizeEv+0x14>
  2ebbde:	f795 fc1b 	bl	281418 <_ZdaPv>
  2ebbe2:	2300      	movs	r3, #0
  2ebbe4:	60e3      	str	r3, [r4, #12]
  2ebbe6:	60a3      	str	r3, [r4, #8]
  2ebbe8:	bd10      	pop	{r4, pc}
