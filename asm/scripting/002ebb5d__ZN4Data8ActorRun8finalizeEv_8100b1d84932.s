/* _ZN4Data8ActorRun8finalizeEv
 * Data::ActorRun::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47908
 * Address: 0x002ebb5d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorRun
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47908
 * Status: analysis listing
 */

002ebb5c <_ZN4Data8ActorRun8finalizeEv>:
  2ebb5c:	b510      	push	{r4, lr}
  2ebb5e:	1c04      	adds	r4, r0, #0
  2ebb60:	6900      	ldr	r0, [r0, #16]
  2ebb62:	2800      	cmp	r0, #0
  2ebb64:	d004      	beq.n	2ebb70 <_ZN4Data8ActorRun8finalizeEv+0x14>
  2ebb66:	f795 fc57 	bl	281418 <_ZdaPv>
  2ebb6a:	2300      	movs	r3, #0
  2ebb6c:	6123      	str	r3, [r4, #16]
  2ebb6e:	60e3      	str	r3, [r4, #12]
  2ebb70:	bd10      	pop	{r4, pc}
