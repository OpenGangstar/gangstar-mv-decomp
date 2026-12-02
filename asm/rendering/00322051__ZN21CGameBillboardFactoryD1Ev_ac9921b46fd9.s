/* _ZN21CGameBillboardFactoryD1Ev
 * CGameBillboardFactory::~CGameBillboardFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46324
 * Address: 0x00322051  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CGameBillboardFactory; source-marker subsystem differs:meta
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46324
 * Status: analysis listing
 */

00322050 <_ZN21CGameBillboardFactoryD1Ev>:
  322050:	b510      	push	{r4, lr}
  322052:	4b05      	ldr	r3, [pc, #20]	(322068 <_ZN21CGameBillboardFactoryD1Ev+0x18>)
  322054:	4a05      	ldr	r2, [pc, #20]	(32206c <_ZN21CGameBillboardFactoryD1Ev+0x1c>)
  322056:	1c04      	adds	r4, r0, #0
  322058:	447b      	add	r3, pc
  32205a:	589a      	ldr	r2, [r3, r2]
  32205c:	3208      	adds	r2, #8
  32205e:	6002      	str	r2, [r0, #0]
  322060:	f160 f9d8 	bl	482414 <_ZN6glitch7collada15CColladaFactoryD2Ev>
  322064:	1c20      	adds	r0, r4, #0
  322066:	bd10      	pop	{r4, pc}
  322068:	00351b2c 	.word	0x00351b2c
  32206c:	000019c4 	.word	0x000019c4
