/* _ZN18WantedLevelManagerD1Ev
 * WantedLevelManager::~WantedLevelManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61359
 * Address: 0x002ca1c1  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61359
 * Status: analysis listing
 */

002ca1c0 <_ZN18WantedLevelManagerD1Ev>:
  2ca1c0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2ca1c2:	4657      	mov	r7, sl
  2ca1c4:	4646      	mov	r6, r8
  2ca1c6:	b4c0      	push	{r6, r7}
  2ca1c8:	4a18      	ldr	r2, [pc, #96]	(2ca22c <_ZN18WantedLevelManagerD1Ev+0x6c>)
  2ca1ca:	4b19      	ldr	r3, [pc, #100]	(2ca230 <_ZN18WantedLevelManagerD1Ev+0x70>)
  2ca1cc:	1c05      	adds	r5, r0, #0
  2ca1ce:	4692      	mov	sl, r2
  2ca1d0:	44fa      	add	sl, pc
  2ca1d2:	4652      	mov	r2, sl
  2ca1d4:	58d3      	ldr	r3, [r2, r3]
  2ca1d6:	3308      	adds	r3, #8
  2ca1d8:	6003      	str	r3, [r0, #0]
  2ca1da:	6903      	ldr	r3, [r0, #16]
  2ca1dc:	2b00      	cmp	r3, #0
  2ca1de:	dd13      	ble.n	2ca208 <_ZN18WantedLevelManagerD1Ev+0x48>
  2ca1e0:	2400      	movs	r4, #0
  2ca1e2:	46a0      	mov	r8, r4
  2ca1e4:	696b      	ldr	r3, [r5, #20]
  2ca1e6:	00a7      	lsls	r7, r4, #2
  2ca1e8:	59de      	ldr	r6, [r3, r7]
  2ca1ea:	6870      	ldr	r0, [r6, #4]
  2ca1ec:	2800      	cmp	r0, #0
  2ca1ee:	d001      	beq.n	2ca1f4 <_ZN18WantedLevelManagerD1Ev+0x34>
  2ca1f0:	f7b7 f912 	bl	281418 <_ZdaPv>
  2ca1f4:	4643      	mov	r3, r8
  2ca1f6:	6073      	str	r3, [r6, #4]
  2ca1f8:	696b      	ldr	r3, [r5, #20]
  2ca1fa:	3401      	adds	r4, #1
  2ca1fc:	59d8      	ldr	r0, [r3, r7]
  2ca1fe:	f7b7 f911 	bl	281424 <_ZdlPv>
  2ca202:	692b      	ldr	r3, [r5, #16]
  2ca204:	42a3      	cmp	r3, r4
  2ca206:	dced      	bgt.n	2ca1e4 <_ZN18WantedLevelManagerD1Ev+0x24>
  2ca208:	6968      	ldr	r0, [r5, #20]
  2ca20a:	2800      	cmp	r0, #0
  2ca20c:	d001      	beq.n	2ca212 <_ZN18WantedLevelManagerD1Ev+0x52>
  2ca20e:	f7b7 f903 	bl	281418 <_ZdaPv>
  2ca212:	2300      	movs	r3, #0
  2ca214:	616b      	str	r3, [r5, #20]
  2ca216:	4b07      	ldr	r3, [pc, #28]	(2ca234 <_ZN18WantedLevelManagerD1Ev+0x74>)
  2ca218:	4652      	mov	r2, sl
  2ca21a:	1c28      	adds	r0, r5, #0
  2ca21c:	58d3      	ldr	r3, [r2, r3]
  2ca21e:	3308      	adds	r3, #8
  2ca220:	602b      	str	r3, [r5, #0]
  2ca222:	bc0c      	pop	{r2, r3}
  2ca224:	4690      	mov	r8, r2
  2ca226:	469a      	mov	sl, r3
  2ca228:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2ca22a:	46c0      	nop			(mov r8, r8)
  2ca22c:	003a99b4 	.word	0x003a99b4
  2ca230:	000014c4 	.word	0x000014c4
  2ca234:	00001d04 	.word	0x00001d04
