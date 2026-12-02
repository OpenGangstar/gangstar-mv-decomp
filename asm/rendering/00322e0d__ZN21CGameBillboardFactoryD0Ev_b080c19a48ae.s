/* _ZN21CGameBillboardFactoryD0Ev
 * CGameBillboardFactory::~CGameBillboardFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67705
 * Address: 0x00322e0d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CGameBillboardFactory; source-marker subsystem differs:meta
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67705
 * Status: analysis listing
 */

00322e0c <_ZN21CGameBillboardFactoryD0Ev>:
  322e0c:	b510      	push	{r4, lr}
  322e0e:	4b07      	ldr	r3, [pc, #28]	(322e2c <_ZN21CGameBillboardFactoryD0Ev+0x20>)
  322e10:	4a07      	ldr	r2, [pc, #28]	(322e30 <_ZN21CGameBillboardFactoryD0Ev+0x24>)
  322e12:	1c04      	adds	r4, r0, #0
  322e14:	447b      	add	r3, pc
  322e16:	589a      	ldr	r2, [r3, r2]
  322e18:	3208      	adds	r2, #8
  322e1a:	6002      	str	r2, [r0, #0]
  322e1c:	f15f fafa 	bl	482414 <_ZN6glitch7collada15CColladaFactoryD2Ev>
  322e20:	1c20      	adds	r0, r4, #0
  322e22:	f75e faff 	bl	281424 <_ZdlPv>
  322e26:	1c20      	adds	r0, r4, #0
  322e28:	bd10      	pop	{r4, pc}
  322e2a:	46c0      	nop			(mov r8, r8)
  322e2c:	00350d70 	.word	0x00350d70
  322e30:	000019c4 	.word	0x000019c4
