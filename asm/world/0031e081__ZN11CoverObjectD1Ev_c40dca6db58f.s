/* _ZN11CoverObjectD1Ev
 * CoverObject::~CoverObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49955
 * Address: 0x0031e081  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CoverObject
 * Source file candidate: CoverObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49955
 * Status: analysis listing
 */

0031e080 <_ZN11CoverObjectD1Ev>:
  31e080:	b510      	push	{r4, lr}
  31e082:	4b0a      	ldr	r3, [pc, #40]	(31e0ac <_ZN11CoverObjectD1Ev+0x2c>)
  31e084:	4a0a      	ldr	r2, [pc, #40]	(31e0b0 <_ZN11CoverObjectD1Ev+0x30>)
  31e086:	1c04      	adds	r4, r0, #0
  31e088:	447b      	add	r3, pc
  31e08a:	589a      	ldr	r2, [r3, r2]
  31e08c:	6ae1      	ldr	r1, [r4, #44]
  31e08e:	3208      	adds	r2, #8
  31e090:	6002      	str	r2, [r0, #0]
  31e092:	4a08      	ldr	r2, [pc, #32]	(31e0b4 <_ZN11CoverObjectD1Ev+0x34>)
  31e094:	589b      	ldr	r3, [r3, r2]
  31e096:	6818      	ldr	r0, [r3, #0]
  31e098:	f24e fd62 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  31e09c:	2300      	movs	r3, #0
  31e09e:	62e3      	str	r3, [r4, #44]
  31e0a0:	1c20      	adds	r0, r4, #0
  31e0a2:	f784 f93f 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  31e0a6:	1c20      	adds	r0, r4, #0
  31e0a8:	bd10      	pop	{r4, pc}
  31e0aa:	46c0      	nop			(mov r8, r8)
  31e0ac:	00355afc 	.word	0x00355afc
  31e0b0:	000023d4 	.word	0x000023d4
  31e0b4:	000012ac 	.word	0x000012ac
