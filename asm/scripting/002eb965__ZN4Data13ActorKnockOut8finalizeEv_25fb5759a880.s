/* _ZN4Data13ActorKnockOut8finalizeEv
 * Data::ActorKnockOut::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46214
 * Address: 0x002eb965  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorKnockOut
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46214
 * Status: analysis listing
 */

002eb964 <_ZN4Data13ActorKnockOut8finalizeEv>:
  2eb964:	b510      	push	{r4, lr}
  2eb966:	1c04      	adds	r4, r0, #0
  2eb968:	68c0      	ldr	r0, [r0, #12]
  2eb96a:	2800      	cmp	r0, #0
  2eb96c:	d004      	beq.n	2eb978 <_ZN4Data13ActorKnockOut8finalizeEv+0x14>
  2eb96e:	f795 fd53 	bl	281418 <_ZdaPv>
  2eb972:	2300      	movs	r3, #0
  2eb974:	60e3      	str	r3, [r4, #12]
  2eb976:	60a3      	str	r3, [r4, #8]
  2eb978:	bd10      	pop	{r4, pc}
