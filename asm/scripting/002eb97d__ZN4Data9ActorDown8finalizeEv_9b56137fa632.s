/* _ZN4Data9ActorDown8finalizeEv
 * Data::ActorDown::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52427
 * Address: 0x002eb97d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDown
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52427
 * Status: analysis listing
 */

002eb97c <_ZN4Data9ActorDown8finalizeEv>:
  2eb97c:	b510      	push	{r4, lr}
  2eb97e:	1c04      	adds	r4, r0, #0
  2eb980:	68c0      	ldr	r0, [r0, #12]
  2eb982:	2800      	cmp	r0, #0
  2eb984:	d004      	beq.n	2eb990 <_ZN4Data9ActorDown8finalizeEv+0x14>
  2eb986:	f795 fd47 	bl	281418 <_ZdaPv>
  2eb98a:	2300      	movs	r3, #0
  2eb98c:	60e3      	str	r3, [r4, #12]
  2eb98e:	60a3      	str	r3, [r4, #8]
  2eb990:	bd10      	pop	{r4, pc}
