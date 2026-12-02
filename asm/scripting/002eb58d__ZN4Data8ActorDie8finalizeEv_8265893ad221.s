/* _ZN4Data8ActorDie8finalizeEv
 * Data::ActorDie::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67823
 * Address: 0x002eb58d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDie
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67823
 * Status: analysis listing
 */

002eb58c <_ZN4Data8ActorDie8finalizeEv>:
  2eb58c:	b510      	push	{r4, lr}
  2eb58e:	1c04      	adds	r4, r0, #0
  2eb590:	6900      	ldr	r0, [r0, #16]
  2eb592:	2800      	cmp	r0, #0
  2eb594:	d004      	beq.n	2eb5a0 <_ZN4Data8ActorDie8finalizeEv+0x14>
  2eb596:	f795 ff3f 	bl	281418 <_ZdaPv>
  2eb59a:	2300      	movs	r3, #0
  2eb59c:	6123      	str	r3, [r4, #16]
  2eb59e:	60e3      	str	r3, [r4, #12]
  2eb5a0:	bd10      	pop	{r4, pc}
