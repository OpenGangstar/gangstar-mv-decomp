/* _ZN4Data14ActorSneakFrom8finalizeEv
 * Data::ActorSneakFrom::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51173
 * Address: 0x002ebc8d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSneakFrom
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51173
 * Status: analysis listing
 */

002ebc8c <_ZN4Data14ActorSneakFrom8finalizeEv>:
  2ebc8c:	b510      	push	{r4, lr}
  2ebc8e:	1c04      	adds	r4, r0, #0
  2ebc90:	6900      	ldr	r0, [r0, #16]
  2ebc92:	2800      	cmp	r0, #0
  2ebc94:	d004      	beq.n	2ebca0 <_ZN4Data14ActorSneakFrom8finalizeEv+0x14>
  2ebc96:	f795 fbbf 	bl	281418 <_ZdaPv>
  2ebc9a:	2300      	movs	r3, #0
  2ebc9c:	6123      	str	r3, [r4, #16]
  2ebc9e:	60e3      	str	r3, [r4, #12]
  2ebca0:	bd10      	pop	{r4, pc}
