/* _ZN18WantedLevelManagerD2Ev
 * WantedLevelManager::~WantedLevelManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66010
 * Address: 0x002ca24d  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66010
 * Status: analysis listing
 */

002ca24c <_ZN18WantedLevelManagerD2Ev>:
  2ca24c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2ca24e:	4657      	mov	r7, sl
  2ca250:	4646      	mov	r6, r8
  2ca252:	b4c0      	push	{r6, r7}
  2ca254:	4a18      	ldr	r2, [pc, #96]	(2ca2b8 <_ZN18WantedLevelManagerD2Ev+0x6c>)
  2ca256:	4b19      	ldr	r3, [pc, #100]	(2ca2bc <_ZN18WantedLevelManagerD2Ev+0x70>)
  2ca258:	1c05      	adds	r5, r0, #0
  2ca25a:	4692      	mov	sl, r2
  2ca25c:	44fa      	add	sl, pc
  2ca25e:	4652      	mov	r2, sl
  2ca260:	58d3      	ldr	r3, [r2, r3]
  2ca262:	3308      	adds	r3, #8
  2ca264:	6003      	str	r3, [r0, #0]
  2ca266:	6903      	ldr	r3, [r0, #16]
  2ca268:	2b00      	cmp	r3, #0
  2ca26a:	dd13      	ble.n	2ca294 <_ZN18WantedLevelManagerD2Ev+0x48>
  2ca26c:	2400      	movs	r4, #0
  2ca26e:	46a0      	mov	r8, r4
  2ca270:	696b      	ldr	r3, [r5, #20]
  2ca272:	00a7      	lsls	r7, r4, #2
  2ca274:	59de      	ldr	r6, [r3, r7]
  2ca276:	6870      	ldr	r0, [r6, #4]
  2ca278:	2800      	cmp	r0, #0
  2ca27a:	d001      	beq.n	2ca280 <_ZN18WantedLevelManagerD2Ev+0x34>
  2ca27c:	f7b7 f8cc 	bl	281418 <_ZdaPv>
  2ca280:	4643      	mov	r3, r8
  2ca282:	6073      	str	r3, [r6, #4]
  2ca284:	696b      	ldr	r3, [r5, #20]
  2ca286:	3401      	adds	r4, #1
  2ca288:	59d8      	ldr	r0, [r3, r7]
  2ca28a:	f7b7 f8cb 	bl	281424 <_ZdlPv>
  2ca28e:	692b      	ldr	r3, [r5, #16]
  2ca290:	42a3      	cmp	r3, r4
  2ca292:	dced      	bgt.n	2ca270 <_ZN18WantedLevelManagerD2Ev+0x24>
  2ca294:	6968      	ldr	r0, [r5, #20]
  2ca296:	2800      	cmp	r0, #0
  2ca298:	d001      	beq.n	2ca29e <_ZN18WantedLevelManagerD2Ev+0x52>
  2ca29a:	f7b7 f8bd 	bl	281418 <_ZdaPv>
  2ca29e:	2300      	movs	r3, #0
  2ca2a0:	616b      	str	r3, [r5, #20]
  2ca2a2:	4b07      	ldr	r3, [pc, #28]	(2ca2c0 <_ZN18WantedLevelManagerD2Ev+0x74>)
  2ca2a4:	4652      	mov	r2, sl
  2ca2a6:	1c28      	adds	r0, r5, #0
  2ca2a8:	58d3      	ldr	r3, [r2, r3]
  2ca2aa:	3308      	adds	r3, #8
  2ca2ac:	602b      	str	r3, [r5, #0]
  2ca2ae:	bc0c      	pop	{r2, r3}
  2ca2b0:	4690      	mov	r8, r2
  2ca2b2:	469a      	mov	sl, r3
  2ca2b4:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2ca2b6:	46c0      	nop			(mov r8, r8)
  2ca2b8:	003a9928 	.word	0x003a9928
  2ca2bc:	000014c4 	.word	0x000014c4
  2ca2c0:	00001d04 	.word	0x00001d04
