/* _ZN4Data9IBehavior8finalizeEv
 * Data::IBehavior::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56463
 * Address: 0x002c909d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: explicit Data record responsibility:IBehavior:Data::IBehavior
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56463
 * Status: analysis listing
 */

002c909c <_ZN4Data9IBehavior8finalizeEv>:
  2c909c:	b510      	push	{r4, lr}
  2c909e:	1c04      	adds	r4, r0, #0
  2c90a0:	68c0      	ldr	r0, [r0, #12]
  2c90a2:	2800      	cmp	r0, #0
  2c90a4:	d004      	beq.n	2c90b0 <_ZN4Data9IBehavior8finalizeEv+0x14>
  2c90a6:	f7b8 f9b7 	bl	281418 <_ZdaPv>
  2c90aa:	2300      	movs	r3, #0
  2c90ac:	60e3      	str	r3, [r4, #12]
  2c90ae:	60a3      	str	r3, [r4, #8]
  2c90b0:	bd10      	pop	{r4, pc}
