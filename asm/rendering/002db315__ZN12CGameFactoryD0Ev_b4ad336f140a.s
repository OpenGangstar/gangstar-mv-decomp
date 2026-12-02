/* _ZN12CGameFactoryD0Ev
 * CGameFactory::~CGameFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54513
 * Address: 0x002db315  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CGameFactory
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54513
 * Status: analysis listing
 */

002db314 <_ZN12CGameFactoryD0Ev>:
  2db314:	b510      	push	{r4, lr}
  2db316:	4b07      	ldr	r3, [pc, #28]	(2db334 <_ZN12CGameFactoryD0Ev+0x20>)
  2db318:	4a07      	ldr	r2, [pc, #28]	(2db338 <_ZN12CGameFactoryD0Ev+0x24>)
  2db31a:	1c04      	adds	r4, r0, #0
  2db31c:	447b      	add	r3, pc
  2db31e:	589a      	ldr	r2, [r3, r2]
  2db320:	3208      	adds	r2, #8
  2db322:	6002      	str	r2, [r0, #0]
  2db324:	f1a7 f876 	bl	482414 <_ZN6glitch7collada15CColladaFactoryD2Ev>
  2db328:	1c20      	adds	r0, r4, #0
  2db32a:	f7a6 f87b 	bl	281424 <_ZdlPv>
  2db32e:	1c20      	adds	r0, r4, #0
  2db330:	bd10      	pop	{r4, pc}
  2db332:	46c0      	nop			(mov r8, r8)
  2db334:	00398868 	.word	0x00398868
  2db338:	00001954 	.word	0x00001954
