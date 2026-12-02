/* _ZN4Data12ActorStunned8finalizeEv
 * Data::ActorStunned::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52249
 * Address: 0x002eb995  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStunned
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52249
 * Status: analysis listing
 */

002eb994 <_ZN4Data12ActorStunned8finalizeEv>:
  2eb994:	b510      	push	{r4, lr}
  2eb996:	1c04      	adds	r4, r0, #0
  2eb998:	68c0      	ldr	r0, [r0, #12]
  2eb99a:	2800      	cmp	r0, #0
  2eb99c:	d004      	beq.n	2eb9a8 <_ZN4Data12ActorStunned8finalizeEv+0x14>
  2eb99e:	f795 fd3b 	bl	281418 <_ZdaPv>
  2eb9a2:	2300      	movs	r3, #0
  2eb9a4:	60e3      	str	r3, [r4, #12]
  2eb9a6:	60a3      	str	r3, [r4, #8]
  2eb9a8:	bd10      	pop	{r4, pc}
