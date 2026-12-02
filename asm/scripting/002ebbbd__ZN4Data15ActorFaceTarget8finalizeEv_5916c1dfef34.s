/* _ZN4Data15ActorFaceTarget8finalizeEv
 * Data::ActorFaceTarget::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53288
 * Address: 0x002ebbbd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorFaceTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53288
 * Status: analysis listing
 */

002ebbbc <_ZN4Data15ActorFaceTarget8finalizeEv>:
  2ebbbc:	b510      	push	{r4, lr}
  2ebbbe:	1c04      	adds	r4, r0, #0
  2ebbc0:	6900      	ldr	r0, [r0, #16]
  2ebbc2:	2800      	cmp	r0, #0
  2ebbc4:	d004      	beq.n	2ebbd0 <_ZN4Data15ActorFaceTarget8finalizeEv+0x14>
  2ebbc6:	f795 fc27 	bl	281418 <_ZdaPv>
  2ebbca:	2300      	movs	r3, #0
  2ebbcc:	6123      	str	r3, [r4, #16]
  2ebbce:	60e3      	str	r3, [r4, #12]
  2ebbd0:	bd10      	pop	{r4, pc}
