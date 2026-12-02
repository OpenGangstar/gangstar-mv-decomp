/* _ZN4Data25ActorSetTargetDestination8finalizeEv
 * Data::ActorSetTargetDestination::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48222
 * Address: 0x002eb9ad  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetTargetDestination
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48222
 * Status: analysis listing
 */

002eb9ac <_ZN4Data25ActorSetTargetDestination8finalizeEv>:
  2eb9ac:	b510      	push	{r4, lr}
  2eb9ae:	1c04      	adds	r4, r0, #0
  2eb9b0:	68c0      	ldr	r0, [r0, #12]
  2eb9b2:	2800      	cmp	r0, #0
  2eb9b4:	d004      	beq.n	2eb9c0 <_ZN4Data25ActorSetTargetDestination8finalizeEv+0x14>
  2eb9b6:	f795 fd2f 	bl	281418 <_ZdaPv>
  2eb9ba:	2300      	movs	r3, #0
  2eb9bc:	60e3      	str	r3, [r4, #12]
  2eb9be:	60a3      	str	r3, [r4, #8]
  2eb9c0:	bd10      	pop	{r4, pc}
