/* _ZN4Data16ActorMeleeAttack8finalizeEv
 * Data::ActorMeleeAttack::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53769
 * Address: 0x002eba3d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMeleeAttack
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53769
 * Status: analysis listing
 */

002eba3c <_ZN4Data16ActorMeleeAttack8finalizeEv>:
  2eba3c:	b510      	push	{r4, lr}
  2eba3e:	1c04      	adds	r4, r0, #0
  2eba40:	68c0      	ldr	r0, [r0, #12]
  2eba42:	2800      	cmp	r0, #0
  2eba44:	d004      	beq.n	2eba50 <_ZN4Data16ActorMeleeAttack8finalizeEv+0x14>
  2eba46:	f795 fce7 	bl	281418 <_ZdaPv>
  2eba4a:	2300      	movs	r3, #0
  2eba4c:	60e3      	str	r3, [r4, #12]
  2eba4e:	60a3      	str	r3, [r4, #8]
  2eba50:	bd10      	pop	{r4, pc}
