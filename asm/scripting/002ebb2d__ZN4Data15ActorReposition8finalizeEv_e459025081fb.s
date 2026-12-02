/* _ZN4Data15ActorReposition8finalizeEv
 * Data::ActorReposition::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66576
 * Address: 0x002ebb2d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorReposition
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66576
 * Status: analysis listing
 */

002ebb2c <_ZN4Data15ActorReposition8finalizeEv>:
  2ebb2c:	b510      	push	{r4, lr}
  2ebb2e:	1c04      	adds	r4, r0, #0
  2ebb30:	68c0      	ldr	r0, [r0, #12]
  2ebb32:	2800      	cmp	r0, #0
  2ebb34:	d004      	beq.n	2ebb40 <_ZN4Data15ActorReposition8finalizeEv+0x14>
  2ebb36:	f795 fc6f 	bl	281418 <_ZdaPv>
  2ebb3a:	2300      	movs	r3, #0
  2ebb3c:	60e3      	str	r3, [r4, #12]
  2ebb3e:	60a3      	str	r3, [r4, #8]
  2ebb40:	bd10      	pop	{r4, pc}
