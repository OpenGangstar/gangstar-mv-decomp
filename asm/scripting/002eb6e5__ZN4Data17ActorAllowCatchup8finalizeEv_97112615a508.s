/* _ZN4Data17ActorAllowCatchup8finalizeEv
 * Data::ActorAllowCatchup::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68823
 * Address: 0x002eb6e5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorAllowCatchup
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68823
 * Status: analysis listing
 */

002eb6e4 <_ZN4Data17ActorAllowCatchup8finalizeEv>:
  2eb6e4:	b510      	push	{r4, lr}
  2eb6e6:	1c04      	adds	r4, r0, #0
  2eb6e8:	68c0      	ldr	r0, [r0, #12]
  2eb6ea:	2800      	cmp	r0, #0
  2eb6ec:	d004      	beq.n	2eb6f8 <_ZN4Data17ActorAllowCatchup8finalizeEv+0x14>
  2eb6ee:	f795 fe93 	bl	281418 <_ZdaPv>
  2eb6f2:	2300      	movs	r3, #0
  2eb6f4:	60e3      	str	r3, [r4, #12]
  2eb6f6:	60a3      	str	r3, [r4, #8]
  2eb6f8:	bd10      	pop	{r4, pc}
