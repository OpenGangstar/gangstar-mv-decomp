/* _ZN4Data15ActorFollowPath8finalizeEv
 * Data::ActorFollowPath::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71742
 * Address: 0x002eb7cd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorFollowPath
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71742
 * Status: analysis listing
 */

002eb7cc <_ZN4Data15ActorFollowPath8finalizeEv>:
  2eb7cc:	b510      	push	{r4, lr}
  2eb7ce:	1c04      	adds	r4, r0, #0
  2eb7d0:	68c0      	ldr	r0, [r0, #12]
  2eb7d2:	2800      	cmp	r0, #0
  2eb7d4:	d004      	beq.n	2eb7e0 <_ZN4Data15ActorFollowPath8finalizeEv+0x14>
  2eb7d6:	f795 fe1f 	bl	281418 <_ZdaPv>
  2eb7da:	2300      	movs	r3, #0
  2eb7dc:	60e3      	str	r3, [r4, #12]
  2eb7de:	60a3      	str	r3, [r4, #8]
  2eb7e0:	bd10      	pop	{r4, pc}
