/* _ZN4Data26ActorWaitCurrentAnimAndSet8finalizeEv
 * Data::ActorWaitCurrentAnimAndSet::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49977
 * Address: 0x002eb925  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitCurrentAnimAndSet
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49977
 * Status: analysis listing
 */

002eb924 <_ZN4Data26ActorWaitCurrentAnimAndSet8finalizeEv>:
  2eb924:	b510      	push	{r4, lr}
  2eb926:	1c04      	adds	r4, r0, #0
  2eb928:	6940      	ldr	r0, [r0, #20]
  2eb92a:	2800      	cmp	r0, #0
  2eb92c:	d004      	beq.n	2eb938 <_ZN4Data26ActorWaitCurrentAnimAndSet8finalizeEv+0x14>
  2eb92e:	f795 fd73 	bl	281418 <_ZdaPv>
  2eb932:	2300      	movs	r3, #0
  2eb934:	6163      	str	r3, [r4, #20]
  2eb936:	6123      	str	r3, [r4, #16]
  2eb938:	bd10      	pop	{r4, pc}
