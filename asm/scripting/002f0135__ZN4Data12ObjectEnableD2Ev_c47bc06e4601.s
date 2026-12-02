/* _ZN4Data12ObjectEnableD2Ev
 * Data::ObjectEnable::~ObjectEnable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54363
 * Address: 0x002f0135  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectEnable
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54363
 * Status: analysis listing
 */

002f0134 <_ZN4Data12ObjectEnableD2Ev>:
  2f0134:	b510      	push	{r4, lr}
  2f0136:	4b09      	ldr	r3, [pc, #36]	(2f015c <_ZN4Data12ObjectEnableD2Ev+0x28>)
  2f0138:	4a09      	ldr	r2, [pc, #36]	(2f0160 <_ZN4Data12ObjectEnableD2Ev+0x2c>)
  2f013a:	1c04      	adds	r4, r0, #0
  2f013c:	447b      	add	r3, pc
  2f013e:	589a      	ldr	r2, [r3, r2]
  2f0140:	3208      	adds	r2, #8
  2f0142:	6002      	str	r2, [r0, #0]
  2f0144:	68c0      	ldr	r0, [r0, #12]
  2f0146:	2800      	cmp	r0, #0
  2f0148:	d001      	beq.n	2f014e <_ZN4Data12ObjectEnableD2Ev+0x1a>
  2f014a:	f791 f965 	bl	281418 <_ZdaPv>
  2f014e:	6960      	ldr	r0, [r4, #20]
  2f0150:	2800      	cmp	r0, #0
  2f0152:	d001      	beq.n	2f0158 <_ZN4Data12ObjectEnableD2Ev+0x24>
  2f0154:	f791 f960 	bl	281418 <_ZdaPv>
  2f0158:	1c20      	adds	r0, r4, #0
  2f015a:	bd10      	pop	{r4, pc}
  2f015c:	00383a48 	.word	0x00383a48
  2f0160:	00002ee4 	.word	0x00002ee4
