/* _ZN4Data15ActorWaitAndSet8finalizeEv
 * Data::ActorWaitAndSet::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63993
 * Address: 0x002eb90d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitAndSet
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63993
 * Status: analysis listing
 */

002eb90c <_ZN4Data15ActorWaitAndSet8finalizeEv>:
  2eb90c:	b510      	push	{r4, lr}
  2eb90e:	1c04      	adds	r4, r0, #0
  2eb910:	6900      	ldr	r0, [r0, #16]
  2eb912:	2800      	cmp	r0, #0
  2eb914:	d004      	beq.n	2eb920 <_ZN4Data15ActorWaitAndSet8finalizeEv+0x14>
  2eb916:	f795 fd7f 	bl	281418 <_ZdaPv>
  2eb91a:	2300      	movs	r3, #0
  2eb91c:	6123      	str	r3, [r4, #16]
  2eb91e:	60e3      	str	r3, [r4, #12]
  2eb920:	bd10      	pop	{r4, pc}
