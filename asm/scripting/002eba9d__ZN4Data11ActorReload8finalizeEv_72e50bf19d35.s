/* _ZN4Data11ActorReload8finalizeEv
 * Data::ActorReload::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56659
 * Address: 0x002eba9d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorReload
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56659
 * Status: analysis listing
 */

002eba9c <_ZN4Data11ActorReload8finalizeEv>:
  2eba9c:	b510      	push	{r4, lr}
  2eba9e:	1c04      	adds	r4, r0, #0
  2ebaa0:	68c0      	ldr	r0, [r0, #12]
  2ebaa2:	2800      	cmp	r0, #0
  2ebaa4:	d004      	beq.n	2ebab0 <_ZN4Data11ActorReload8finalizeEv+0x14>
  2ebaa6:	f795 fcb7 	bl	281418 <_ZdaPv>
  2ebaaa:	2300      	movs	r3, #0
  2ebaac:	60e3      	str	r3, [r4, #12]
  2ebaae:	60a3      	str	r3, [r4, #8]
  2ebab0:	bd10      	pop	{r4, pc}
