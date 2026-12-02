/* _ZN4Data6CamSetD1Ev
 * Data::CamSet::~CamSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55792
 * Address: 0x002efe25  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::CamSet
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55792
 * Status: analysis listing
 */

002efe24 <_ZN4Data6CamSetD1Ev>:
  2efe24:	b510      	push	{r4, lr}
  2efe26:	4b09      	ldr	r3, [pc, #36]	(2efe4c <_ZN4Data6CamSetD1Ev+0x28>)
  2efe28:	4a09      	ldr	r2, [pc, #36]	(2efe50 <_ZN4Data6CamSetD1Ev+0x2c>)
  2efe2a:	1c04      	adds	r4, r0, #0
  2efe2c:	447b      	add	r3, pc
  2efe2e:	589a      	ldr	r2, [r3, r2]
  2efe30:	3208      	adds	r2, #8
  2efe32:	6002      	str	r2, [r0, #0]
  2efe34:	68c0      	ldr	r0, [r0, #12]
  2efe36:	2800      	cmp	r0, #0
  2efe38:	d001      	beq.n	2efe3e <_ZN4Data6CamSetD1Ev+0x1a>
  2efe3a:	f791 faed 	bl	281418 <_ZdaPv>
  2efe3e:	6960      	ldr	r0, [r4, #20]
  2efe40:	2800      	cmp	r0, #0
  2efe42:	d001      	beq.n	2efe48 <_ZN4Data6CamSetD1Ev+0x24>
  2efe44:	f791 fae8 	bl	281418 <_ZdaPv>
  2efe48:	1c20      	adds	r0, r4, #0
  2efe4a:	bd10      	pop	{r4, pc}
  2efe4c:	00383d58 	.word	0x00383d58
  2efe50:	00003328 	.word	0x00003328
