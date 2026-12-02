/* _ZN4Data15ActorWaitGetOut8finalizeEv
 * Data::ActorWaitGetOut::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56731
 * Address: 0x002ebc2d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitGetOut
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56731
 * Status: analysis listing
 */

002ebc2c <_ZN4Data15ActorWaitGetOut8finalizeEv>:
  2ebc2c:	b510      	push	{r4, lr}
  2ebc2e:	1c04      	adds	r4, r0, #0
  2ebc30:	68c0      	ldr	r0, [r0, #12]
  2ebc32:	2800      	cmp	r0, #0
  2ebc34:	d004      	beq.n	2ebc40 <_ZN4Data15ActorWaitGetOut8finalizeEv+0x14>
  2ebc36:	f795 fbef 	bl	281418 <_ZdaPv>
  2ebc3a:	2300      	movs	r3, #0
  2ebc3c:	60e3      	str	r3, [r4, #12]
  2ebc3e:	60a3      	str	r3, [r4, #8]
  2ebc40:	bd10      	pop	{r4, pc}
