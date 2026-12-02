/* _ZN4Data14ActorTakeCover8finalizeEv
 * Data::ActorTakeCover::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52018
 * Address: 0x002ebc5d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorTakeCover
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52018
 * Status: analysis listing
 */

002ebc5c <_ZN4Data14ActorTakeCover8finalizeEv>:
  2ebc5c:	b510      	push	{r4, lr}
  2ebc5e:	1c04      	adds	r4, r0, #0
  2ebc60:	68c0      	ldr	r0, [r0, #12]
  2ebc62:	2800      	cmp	r0, #0
  2ebc64:	d004      	beq.n	2ebc70 <_ZN4Data14ActorTakeCover8finalizeEv+0x14>
  2ebc66:	f795 fbd7 	bl	281418 <_ZdaPv>
  2ebc6a:	2300      	movs	r3, #0
  2ebc6c:	60e3      	str	r3, [r4, #12]
  2ebc6e:	60a3      	str	r3, [r4, #8]
  2ebc70:	bd10      	pop	{r4, pc}
