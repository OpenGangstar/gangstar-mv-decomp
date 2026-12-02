/* _ZN4Data10ActorGetIn8finalizeEv
 * Data::ActorGetIn::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61975
 * Address: 0x002eb635  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorGetIn
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61975
 * Status: analysis listing
 */

002eb634 <_ZN4Data10ActorGetIn8finalizeEv>:
  2eb634:	b510      	push	{r4, lr}
  2eb636:	1c04      	adds	r4, r0, #0
  2eb638:	6900      	ldr	r0, [r0, #16]
  2eb63a:	2800      	cmp	r0, #0
  2eb63c:	d004      	beq.n	2eb648 <_ZN4Data10ActorGetIn8finalizeEv+0x14>
  2eb63e:	f795 feeb 	bl	281418 <_ZdaPv>
  2eb642:	2300      	movs	r3, #0
  2eb644:	6123      	str	r3, [r4, #16]
  2eb646:	60e3      	str	r3, [r4, #12]
  2eb648:	69a0      	ldr	r0, [r4, #24]
  2eb64a:	2800      	cmp	r0, #0
  2eb64c:	d004      	beq.n	2eb658 <_ZN4Data10ActorGetIn8finalizeEv+0x24>
  2eb64e:	f795 fee3 	bl	281418 <_ZdaPv>
  2eb652:	2300      	movs	r3, #0
  2eb654:	61a3      	str	r3, [r4, #24]
  2eb656:	6163      	str	r3, [r4, #20]
  2eb658:	bd10      	pop	{r4, pc}
