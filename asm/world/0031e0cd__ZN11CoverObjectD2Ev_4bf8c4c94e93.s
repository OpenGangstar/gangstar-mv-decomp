/* _ZN11CoverObjectD2Ev
 * CoverObject::~CoverObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54068
 * Address: 0x0031e0cd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CoverObject
 * Source file candidate: CoverObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54068
 * Status: analysis listing
 */

0031e0cc <_ZN11CoverObjectD2Ev>:
  31e0cc:	b510      	push	{r4, lr}
  31e0ce:	4b0a      	ldr	r3, [pc, #40]	(31e0f8 <_ZN11CoverObjectD2Ev+0x2c>)
  31e0d0:	4a0a      	ldr	r2, [pc, #40]	(31e0fc <_ZN11CoverObjectD2Ev+0x30>)
  31e0d2:	1c04      	adds	r4, r0, #0
  31e0d4:	447b      	add	r3, pc
  31e0d6:	589a      	ldr	r2, [r3, r2]
  31e0d8:	6ae1      	ldr	r1, [r4, #44]
  31e0da:	3208      	adds	r2, #8
  31e0dc:	6002      	str	r2, [r0, #0]
  31e0de:	4a08      	ldr	r2, [pc, #32]	(31e100 <_ZN11CoverObjectD2Ev+0x34>)
  31e0e0:	589b      	ldr	r3, [r3, r2]
  31e0e2:	6818      	ldr	r0, [r3, #0]
  31e0e4:	f24e fd3c 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  31e0e8:	2300      	movs	r3, #0
  31e0ea:	62e3      	str	r3, [r4, #44]
  31e0ec:	1c20      	adds	r0, r4, #0
  31e0ee:	f784 f919 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  31e0f2:	1c20      	adds	r0, r4, #0
  31e0f4:	bd10      	pop	{r4, pc}
  31e0f6:	46c0      	nop			(mov r8, r8)
  31e0f8:	00355ab0 	.word	0x00355ab0
  31e0fc:	000023d4 	.word	0x000023d4
  31e100:	000012ac 	.word	0x000012ac
