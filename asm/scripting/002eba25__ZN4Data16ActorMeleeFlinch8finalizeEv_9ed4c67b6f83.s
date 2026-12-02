/* _ZN4Data16ActorMeleeFlinch8finalizeEv
 * Data::ActorMeleeFlinch::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68299
 * Address: 0x002eba25  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMeleeFlinch
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68299
 * Status: analysis listing
 */

002eba24 <_ZN4Data16ActorMeleeFlinch8finalizeEv>:
  2eba24:	b510      	push	{r4, lr}
  2eba26:	1c04      	adds	r4, r0, #0
  2eba28:	68c0      	ldr	r0, [r0, #12]
  2eba2a:	2800      	cmp	r0, #0
  2eba2c:	d004      	beq.n	2eba38 <_ZN4Data16ActorMeleeFlinch8finalizeEv+0x14>
  2eba2e:	f795 fcf3 	bl	281418 <_ZdaPv>
  2eba32:	2300      	movs	r3, #0
  2eba34:	60e3      	str	r3, [r4, #12]
  2eba36:	60a3      	str	r3, [r4, #8]
  2eba38:	bd10      	pop	{r4, pc}
