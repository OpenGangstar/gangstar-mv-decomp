/* _ZN4Data20ActorDriveRecklessly8finalizeEv
 * Data::ActorDriveRecklessly::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58704
 * Address: 0x002eb675  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDriveRecklessly
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58704
 * Status: analysis listing
 */

002eb674 <_ZN4Data20ActorDriveRecklessly8finalizeEv>:
  2eb674:	b510      	push	{r4, lr}
  2eb676:	1c04      	adds	r4, r0, #0
  2eb678:	6900      	ldr	r0, [r0, #16]
  2eb67a:	2800      	cmp	r0, #0
  2eb67c:	d004      	beq.n	2eb688 <_ZN4Data20ActorDriveRecklessly8finalizeEv+0x14>
  2eb67e:	f795 fecb 	bl	281418 <_ZdaPv>
  2eb682:	2300      	movs	r3, #0
  2eb684:	6123      	str	r3, [r4, #16]
  2eb686:	60e3      	str	r3, [r4, #12]
  2eb688:	bd10      	pop	{r4, pc}
