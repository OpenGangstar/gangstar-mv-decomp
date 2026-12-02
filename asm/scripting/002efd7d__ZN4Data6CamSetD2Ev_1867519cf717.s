/* _ZN4Data6CamSetD2Ev
 * Data::CamSet::~CamSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66781
 * Address: 0x002efd7d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::CamSet
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66781
 * Status: analysis listing
 */

002efd7c <_ZN4Data6CamSetD2Ev>:
  2efd7c:	b510      	push	{r4, lr}
  2efd7e:	4b09      	ldr	r3, [pc, #36]	(2efda4 <_ZN4Data6CamSetD2Ev+0x28>)
  2efd80:	4a09      	ldr	r2, [pc, #36]	(2efda8 <_ZN4Data6CamSetD2Ev+0x2c>)
  2efd82:	1c04      	adds	r4, r0, #0
  2efd84:	447b      	add	r3, pc
  2efd86:	589a      	ldr	r2, [r3, r2]
  2efd88:	3208      	adds	r2, #8
  2efd8a:	6002      	str	r2, [r0, #0]
  2efd8c:	68c0      	ldr	r0, [r0, #12]
  2efd8e:	2800      	cmp	r0, #0
  2efd90:	d001      	beq.n	2efd96 <_ZN4Data6CamSetD2Ev+0x1a>
  2efd92:	f791 fb41 	bl	281418 <_ZdaPv>
  2efd96:	6960      	ldr	r0, [r4, #20]
  2efd98:	2800      	cmp	r0, #0
  2efd9a:	d001      	beq.n	2efda0 <_ZN4Data6CamSetD2Ev+0x24>
  2efd9c:	f791 fb3c 	bl	281418 <_ZdaPv>
  2efda0:	1c20      	adds	r0, r4, #0
  2efda2:	bd10      	pop	{r4, pc}
  2efda4:	00383e00 	.word	0x00383e00
  2efda8:	00003328 	.word	0x00003328
