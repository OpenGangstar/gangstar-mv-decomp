/* _ZN4Data6CamSet8finalizeEv
 * Data::CamSet::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57244
 * Address: 0x002ebdad  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::CamSet
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57244
 * Status: analysis listing
 */

002ebdac <_ZN4Data6CamSet8finalizeEv>:
  2ebdac:	b510      	push	{r4, lr}
  2ebdae:	1c04      	adds	r4, r0, #0
  2ebdb0:	68c0      	ldr	r0, [r0, #12]
  2ebdb2:	2800      	cmp	r0, #0
  2ebdb4:	d004      	beq.n	2ebdc0 <_ZN4Data6CamSet8finalizeEv+0x14>
  2ebdb6:	f795 fb2f 	bl	281418 <_ZdaPv>
  2ebdba:	2300      	movs	r3, #0
  2ebdbc:	60e3      	str	r3, [r4, #12]
  2ebdbe:	60a3      	str	r3, [r4, #8]
  2ebdc0:	6960      	ldr	r0, [r4, #20]
  2ebdc2:	2800      	cmp	r0, #0
  2ebdc4:	d004      	beq.n	2ebdd0 <_ZN4Data6CamSet8finalizeEv+0x24>
  2ebdc6:	f795 fb27 	bl	281418 <_ZdaPv>
  2ebdca:	2300      	movs	r3, #0
  2ebdcc:	6163      	str	r3, [r4, #20]
  2ebdce:	6123      	str	r3, [r4, #16]
  2ebdd0:	bd10      	pop	{r4, pc}
