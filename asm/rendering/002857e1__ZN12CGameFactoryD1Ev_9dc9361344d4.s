/* _ZN12CGameFactoryD1Ev
 * CGameFactory::~CGameFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62895
 * Address: 0x002857e1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CGameFactory; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62895
 * Status: analysis listing
 */

002857e0 <_ZN12CGameFactoryD1Ev>:
  2857e0:	b510      	push	{r4, lr}
  2857e2:	4b05      	ldr	r3, [pc, #20]	(2857f8 <_ZN12CGameFactoryD1Ev+0x18>)
  2857e4:	4a05      	ldr	r2, [pc, #20]	(2857fc <_ZN12CGameFactoryD1Ev+0x1c>)
  2857e6:	1c04      	adds	r4, r0, #0
  2857e8:	447b      	add	r3, pc
  2857ea:	589a      	ldr	r2, [r3, r2]
  2857ec:	3208      	adds	r2, #8
  2857ee:	6002      	str	r2, [r0, #0]
  2857f0:	f1fc fe10 	bl	482414 <_ZN6glitch7collada15CColladaFactoryD2Ev>
  2857f4:	1c20      	adds	r0, r4, #0
  2857f6:	bd10      	pop	{r4, pc}
  2857f8:	003ee39c 	.word	0x003ee39c
  2857fc:	00001954 	.word	0x00001954
