/* _ZN4Data11ActorFollow8finalizeEv
 * Data::ActorFollow::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70457
 * Address: 0x002eb7a5  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorFollow
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70457
 * Status: analysis listing
 */

002eb7a4 <_ZN4Data11ActorFollow8finalizeEv>:
  2eb7a4:	b510      	push	{r4, lr}
  2eb7a6:	1c04      	adds	r4, r0, #0
  2eb7a8:	68c0      	ldr	r0, [r0, #12]
  2eb7aa:	2800      	cmp	r0, #0
  2eb7ac:	d004      	beq.n	2eb7b8 <_ZN4Data11ActorFollow8finalizeEv+0x14>
  2eb7ae:	f795 fe33 	bl	281418 <_ZdaPv>
  2eb7b2:	2300      	movs	r3, #0
  2eb7b4:	60e3      	str	r3, [r4, #12]
  2eb7b6:	60a3      	str	r3, [r4, #8]
  2eb7b8:	6960      	ldr	r0, [r4, #20]
  2eb7ba:	2800      	cmp	r0, #0
  2eb7bc:	d004      	beq.n	2eb7c8 <_ZN4Data11ActorFollow8finalizeEv+0x24>
  2eb7be:	f795 fe2b 	bl	281418 <_ZdaPv>
  2eb7c2:	2300      	movs	r3, #0
  2eb7c4:	6163      	str	r3, [r4, #20]
  2eb7c6:	6123      	str	r3, [r4, #16]
  2eb7c8:	bd10      	pop	{r4, pc}
