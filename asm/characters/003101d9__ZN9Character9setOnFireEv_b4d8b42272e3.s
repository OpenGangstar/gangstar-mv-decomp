/* _ZN9Character9setOnFireEv
 * Character::setOnFire()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46844
 * Address: 0x003101d9  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46844
 * Status: analysis listing
 */

003101d8 <_ZN9Character9setOnFireEv>:
  3101d8:	b570      	push	{r4, r5, r6, lr}
  3101da:	6902      	ldr	r2, [r0, #16]
  3101dc:	1c04      	adds	r4, r0, #0
  3101de:	2a00      	cmp	r2, #0
  3101e0:	d026      	beq.n	310230 <_ZN9Character9setOnFireEv+0x58>
  3101e2:	238e      	movs	r3, #142
  3101e4:	005b      	lsls	r3, r3, #1
  3101e6:	58d3      	ldr	r3, [r2, r3]
  3101e8:	2501      	movs	r5, #1
  3101ea:	422b      	tst	r3, r5
  3101ec:	d020      	beq.n	310230 <_ZN9Character9setOnFireEv+0x58>
  3101ee:	4b13      	ldr	r3, [pc, #76]	(31023c <_ZN9Character9setOnFireEv+0x64>)
  3101f0:	4e13      	ldr	r6, [pc, #76]	(310240 <_ZN9Character9setOnFireEv+0x68>)
  3101f2:	54c5      	strb	r5, [r0, r3]
  3101f4:	f7ff ff74 	bl	3100e0 <_ZN9Character14showFireSplashEv>
  3101f8:	f772 f906 	bl	282408 <_ZN11Application11GetInstanceEv>
  3101fc:	5983      	ldr	r3, [r0, r6]
  3101fe:	6a18      	ldr	r0, [r3, #32]
  310200:	6803      	ldr	r3, [r0, #0]
  310202:	691b      	ldr	r3, [r3, #16]
  310204:	4798      	blx	r3
  310206:	23dd      	movs	r3, #221
  310208:	00db      	lsls	r3, r3, #3
  31020a:	50e0      	str	r0, [r4, r3]
  31020c:	f772 f8fc 	bl	282408 <_ZN11Application11GetInstanceEv>
  310210:	5983      	ldr	r3, [r0, r6]
  310212:	6a18      	ldr	r0, [r3, #32]
  310214:	6803      	ldr	r3, [r0, #0]
  310216:	691b      	ldr	r3, [r3, #16]
  310218:	4798      	blx	r3
  31021a:	4b0a      	ldr	r3, [pc, #40]	(310244 <_ZN9Character9setOnFireEv+0x6c>)
  31021c:	6822      	ldr	r2, [r4, #0]
  31021e:	50e0      	str	r0, [r4, r3]
  310220:	3b07      	subs	r3, #7
  310222:	54e5      	strb	r5, [r4, r3]
  310224:	2388      	movs	r3, #136
  310226:	58d3      	ldr	r3, [r2, r3]
  310228:	1c20      	adds	r0, r4, #0
  31022a:	4798      	blx	r3
  31022c:	2800      	cmp	r0, #0
  31022e:	d000      	beq.n	310232 <_ZN9Character9setOnFireEv+0x5a>
  310230:	bd70      	pop	{r4, r5, r6, pc}
  310232:	1c20      	adds	r0, r4, #0
  310234:	210f      	movs	r1, #15
  310236:	f7fd f9bb 	bl	30d5b0 <_ZN9Character5shoutEi>
  31023a:	e7f9      	b.n	310230 <_ZN9Character9setOnFireEv+0x58>
  31023c:	000006e4 	.word	0x000006e4
  310240:	000179bc 	.word	0x000179bc
  310244:	000006ec 	.word	0x000006ec
