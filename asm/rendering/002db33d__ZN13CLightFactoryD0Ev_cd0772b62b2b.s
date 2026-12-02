/* _ZN13CLightFactoryD0Ev
 * CLightFactory::~CLightFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69671
 * Address: 0x002db33d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69671
 * Status: analysis listing
 */

002db33c <_ZN13CLightFactoryD0Ev>:
  2db33c:	b510      	push	{r4, lr}
  2db33e:	4b07      	ldr	r3, [pc, #28]	(2db35c <_ZN13CLightFactoryD0Ev+0x20>)
  2db340:	4a07      	ldr	r2, [pc, #28]	(2db360 <_ZN13CLightFactoryD0Ev+0x24>)
  2db342:	1c04      	adds	r4, r0, #0
  2db344:	447b      	add	r3, pc
  2db346:	589a      	ldr	r2, [r3, r2]
  2db348:	3208      	adds	r2, #8
  2db34a:	6002      	str	r2, [r0, #0]
  2db34c:	f1a7 f862 	bl	482414 <_ZN6glitch7collada15CColladaFactoryD2Ev>
  2db350:	1c20      	adds	r0, r4, #0
  2db352:	f7a6 f867 	bl	281424 <_ZdlPv>
  2db356:	1c20      	adds	r0, r4, #0
  2db358:	bd10      	pop	{r4, pc}
  2db35a:	46c0      	nop			(mov r8, r8)
  2db35c:	00398840 	.word	0x00398840
  2db360:	00000b40 	.word	0x00000b40
