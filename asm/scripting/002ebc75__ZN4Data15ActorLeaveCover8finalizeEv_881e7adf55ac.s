/* _ZN4Data15ActorLeaveCover8finalizeEv
 * Data::ActorLeaveCover::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55529
 * Address: 0x002ebc75  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorLeaveCover
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55529
 * Status: analysis listing
 */

002ebc74 <_ZN4Data15ActorLeaveCover8finalizeEv>:
  2ebc74:	b510      	push	{r4, lr}
  2ebc76:	1c04      	adds	r4, r0, #0
  2ebc78:	68c0      	ldr	r0, [r0, #12]
  2ebc7a:	2800      	cmp	r0, #0
  2ebc7c:	d004      	beq.n	2ebc88 <_ZN4Data15ActorLeaveCover8finalizeEv+0x14>
  2ebc7e:	f795 fbcb 	bl	281418 <_ZdaPv>
  2ebc82:	2300      	movs	r3, #0
  2ebc84:	60e3      	str	r3, [r4, #12]
  2ebc86:	60a3      	str	r3, [r4, #8]
  2ebc88:	bd10      	pop	{r4, pc}
