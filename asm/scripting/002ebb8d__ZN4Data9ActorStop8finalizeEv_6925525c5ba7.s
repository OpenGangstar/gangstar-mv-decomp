/* _ZN4Data9ActorStop8finalizeEv
 * Data::ActorStop::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47555
 * Address: 0x002ebb8d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47555
 * Status: analysis listing
 */

002ebb8c <_ZN4Data9ActorStop8finalizeEv>:
  2ebb8c:	b510      	push	{r4, lr}
  2ebb8e:	1c04      	adds	r4, r0, #0
  2ebb90:	68c0      	ldr	r0, [r0, #12]
  2ebb92:	2800      	cmp	r0, #0
  2ebb94:	d004      	beq.n	2ebba0 <_ZN4Data9ActorStop8finalizeEv+0x14>
  2ebb96:	f795 fc3f 	bl	281418 <_ZdaPv>
  2ebb9a:	2300      	movs	r3, #0
  2ebb9c:	60e3      	str	r3, [r4, #12]
  2ebb9e:	60a3      	str	r3, [r4, #8]
  2ebba0:	bd10      	pop	{r4, pc}
