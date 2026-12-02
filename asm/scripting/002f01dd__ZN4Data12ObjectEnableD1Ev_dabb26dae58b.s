/* _ZN4Data12ObjectEnableD1Ev
 * Data::ObjectEnable::~ObjectEnable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58109
 * Address: 0x002f01dd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectEnable
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58109
 * Status: analysis listing
 */

002f01dc <_ZN4Data12ObjectEnableD1Ev>:
  2f01dc:	b510      	push	{r4, lr}
  2f01de:	4b09      	ldr	r3, [pc, #36]	(2f0204 <_ZN4Data12ObjectEnableD1Ev+0x28>)
  2f01e0:	4a09      	ldr	r2, [pc, #36]	(2f0208 <_ZN4Data12ObjectEnableD1Ev+0x2c>)
  2f01e2:	1c04      	adds	r4, r0, #0
  2f01e4:	447b      	add	r3, pc
  2f01e6:	589a      	ldr	r2, [r3, r2]
  2f01e8:	3208      	adds	r2, #8
  2f01ea:	6002      	str	r2, [r0, #0]
  2f01ec:	68c0      	ldr	r0, [r0, #12]
  2f01ee:	2800      	cmp	r0, #0
  2f01f0:	d001      	beq.n	2f01f6 <_ZN4Data12ObjectEnableD1Ev+0x1a>
  2f01f2:	f791 f911 	bl	281418 <_ZdaPv>
  2f01f6:	6960      	ldr	r0, [r4, #20]
  2f01f8:	2800      	cmp	r0, #0
  2f01fa:	d001      	beq.n	2f0200 <_ZN4Data12ObjectEnableD1Ev+0x24>
  2f01fc:	f791 f90c 	bl	281418 <_ZdaPv>
  2f0200:	1c20      	adds	r0, r4, #0
  2f0202:	bd10      	pop	{r4, pc}
  2f0204:	003839a0 	.word	0x003839a0
  2f0208:	00002ee4 	.word	0x00002ee4
