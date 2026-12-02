/* _ZN4Data14ActorWaitGetIn8finalizeEv
 * Data::ActorWaitGetIn::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49523
 * Address: 0x002ebc05  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitGetIn
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49523
 * Status: analysis listing
 */

002ebc04 <_ZN4Data14ActorWaitGetIn8finalizeEv>:
  2ebc04:	b510      	push	{r4, lr}
  2ebc06:	1c04      	adds	r4, r0, #0
  2ebc08:	68c0      	ldr	r0, [r0, #12]
  2ebc0a:	2800      	cmp	r0, #0
  2ebc0c:	d004      	beq.n	2ebc18 <_ZN4Data14ActorWaitGetIn8finalizeEv+0x14>
  2ebc0e:	f795 fc03 	bl	281418 <_ZdaPv>
  2ebc12:	2300      	movs	r3, #0
  2ebc14:	60e3      	str	r3, [r4, #12]
  2ebc16:	60a3      	str	r3, [r4, #8]
  2ebc18:	6960      	ldr	r0, [r4, #20]
  2ebc1a:	2800      	cmp	r0, #0
  2ebc1c:	d004      	beq.n	2ebc28 <_ZN4Data14ActorWaitGetIn8finalizeEv+0x24>
  2ebc1e:	f795 fbfb 	bl	281418 <_ZdaPv>
  2ebc22:	2300      	movs	r3, #0
  2ebc24:	6163      	str	r3, [r4, #20]
  2ebc26:	6123      	str	r3, [r4, #16]
  2ebc28:	bd10      	pop	{r4, pc}
