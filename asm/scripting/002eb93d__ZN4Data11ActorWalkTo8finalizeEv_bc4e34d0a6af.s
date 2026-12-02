/* _ZN4Data11ActorWalkTo8finalizeEv
 * Data::ActorWalkTo::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64801
 * Address: 0x002eb93d  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWalkTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64801
 * Status: analysis listing
 */

002eb93c <_ZN4Data11ActorWalkTo8finalizeEv>:
  2eb93c:	b510      	push	{r4, lr}
  2eb93e:	1c04      	adds	r4, r0, #0
  2eb940:	68c0      	ldr	r0, [r0, #12]
  2eb942:	2800      	cmp	r0, #0
  2eb944:	d004      	beq.n	2eb950 <_ZN4Data11ActorWalkTo8finalizeEv+0x14>
  2eb946:	f795 fd67 	bl	281418 <_ZdaPv>
  2eb94a:	2300      	movs	r3, #0
  2eb94c:	60e3      	str	r3, [r4, #12]
  2eb94e:	60a3      	str	r3, [r4, #8]
  2eb950:	6960      	ldr	r0, [r4, #20]
  2eb952:	2800      	cmp	r0, #0
  2eb954:	d004      	beq.n	2eb960 <_ZN4Data11ActorWalkTo8finalizeEv+0x24>
  2eb956:	f795 fd5f 	bl	281418 <_ZdaPv>
  2eb95a:	2300      	movs	r3, #0
  2eb95c:	6163      	str	r3, [r4, #20]
  2eb95e:	6123      	str	r3, [r4, #16]
  2eb960:	bd10      	pop	{r4, pc}
