/* _ZN4Data18ActorStopForObject8finalizeEv
 * Data::ActorStopForObject::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56895
 * Address: 0x002eb72d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStopForObject
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56895
 * Status: analysis listing
 */

002eb72c <_ZN4Data18ActorStopForObject8finalizeEv>:
  2eb72c:	b510      	push	{r4, lr}
  2eb72e:	1c04      	adds	r4, r0, #0
  2eb730:	68c0      	ldr	r0, [r0, #12]
  2eb732:	2800      	cmp	r0, #0
  2eb734:	d004      	beq.n	2eb740 <_ZN4Data18ActorStopForObject8finalizeEv+0x14>
  2eb736:	f795 fe6f 	bl	281418 <_ZdaPv>
  2eb73a:	2300      	movs	r3, #0
  2eb73c:	60e3      	str	r3, [r4, #12]
  2eb73e:	60a3      	str	r3, [r4, #8]
  2eb740:	bd10      	pop	{r4, pc}
