/* _ZN11CHudManagerD1Ev
 * CHudManager::~CHudManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58216
 * Address: 0x002b68b9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58216
 * Status: analysis listing
 */

002b68b8 <_ZN11CHudManagerD1Ev>:
  2b68b8:	b570      	push	{r4, r5, r6, lr}
  2b68ba:	4c0a      	ldr	r4, [pc, #40]	(2b68e4 <_ZN11CHudManagerD1Ev+0x2c>)
  2b68bc:	4b0a      	ldr	r3, [pc, #40]	(2b68e8 <_ZN11CHudManagerD1Ev+0x30>)
  2b68be:	1c05      	adds	r5, r0, #0
  2b68c0:	447c      	add	r4, pc
  2b68c2:	58e3      	ldr	r3, [r4, r3]
  2b68c4:	3308      	adds	r3, #8
  2b68c6:	6003      	str	r3, [r0, #0]
  2b68c8:	23d4      	movs	r3, #212
  2b68ca:	58c0      	ldr	r0, [r0, r3]
  2b68cc:	2800      	cmp	r0, #0
  2b68ce:	d002      	beq.n	2b68d6 <_ZN11CHudManagerD1Ev+0x1e>
  2b68d0:	2100      	movs	r1, #0
  2b68d2:	f7ca fd71 	bl	2813b8 <_Z10CustomFreePvi>
  2b68d6:	4b05      	ldr	r3, [pc, #20]	(2b68ec <_ZN11CHudManagerD1Ev+0x34>)
  2b68d8:	1c28      	adds	r0, r5, #0
  2b68da:	58e3      	ldr	r3, [r4, r3]
  2b68dc:	3308      	adds	r3, #8
  2b68de:	602b      	str	r3, [r5, #0]
  2b68e0:	bd70      	pop	{r4, r5, r6, pc}
  2b68e2:	46c0      	nop			(mov r8, r8)
  2b68e4:	003bd2c4 	.word	0x003bd2c4
  2b68e8:	0000109c 	.word	0x0000109c
  2b68ec:	00001d04 	.word	0x00001d04
