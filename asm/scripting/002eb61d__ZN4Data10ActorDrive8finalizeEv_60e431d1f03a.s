/* _ZN4Data10ActorDrive8finalizeEv
 * Data::ActorDrive::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65574
 * Address: 0x002eb61d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDrive
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65574
 * Status: analysis listing
 */

002eb61c <_ZN4Data10ActorDrive8finalizeEv>:
  2eb61c:	b510      	push	{r4, lr}
  2eb61e:	1c04      	adds	r4, r0, #0
  2eb620:	68c0      	ldr	r0, [r0, #12]
  2eb622:	2800      	cmp	r0, #0
  2eb624:	d004      	beq.n	2eb630 <_ZN4Data10ActorDrive8finalizeEv+0x14>
  2eb626:	f795 fef7 	bl	281418 <_ZdaPv>
  2eb62a:	2300      	movs	r3, #0
  2eb62c:	60e3      	str	r3, [r4, #12]
  2eb62e:	60a3      	str	r3, [r4, #8]
  2eb630:	bd10      	pop	{r4, pc}
