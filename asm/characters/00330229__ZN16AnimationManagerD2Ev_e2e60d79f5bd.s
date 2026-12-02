/* _ZN16AnimationManagerD2Ev
 * AnimationManager::~AnimationManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66054
 * Address: 0x00330229  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66054
 * Status: analysis listing
 */

00330228 <_ZN16AnimationManagerD2Ev>:
  330228:	b570      	push	{r4, r5, r6, lr}
  33022a:	4c0c      	ldr	r4, [pc, #48]	(33025c <_ZN16AnimationManagerD2Ev+0x34>)
  33022c:	4d0c      	ldr	r5, [pc, #48]	(330260 <_ZN16AnimationManagerD2Ev+0x38>)
  33022e:	1c06      	adds	r6, r0, #0
  330230:	447c      	add	r4, pc
  330232:	5963      	ldr	r3, [r4, r5]
  330234:	6818      	ldr	r0, [r3, #0]
  330236:	2800      	cmp	r0, #0
  330238:	d001      	beq.n	33023e <_ZN16AnimationManagerD2Ev+0x16>
  33023a:	f751 f8ed 	bl	281418 <_ZdaPv>
  33023e:	5963      	ldr	r3, [r4, r5]
  330240:	4d08      	ldr	r5, [pc, #32]	(330264 <_ZN16AnimationManagerD2Ev+0x3c>)
  330242:	2200      	movs	r2, #0
  330244:	601a      	str	r2, [r3, #0]
  330246:	5963      	ldr	r3, [r4, r5]
  330248:	6818      	ldr	r0, [r3, #0]
  33024a:	2800      	cmp	r0, #0
  33024c:	d001      	beq.n	330252 <_ZN16AnimationManagerD2Ev+0x2a>
  33024e:	f751 f8e3 	bl	281418 <_ZdaPv>
  330252:	5963      	ldr	r3, [r4, r5]
  330254:	2200      	movs	r2, #0
  330256:	1c30      	adds	r0, r6, #0
  330258:	601a      	str	r2, [r3, #0]
  33025a:	bd70      	pop	{r4, r5, r6, pc}
  33025c:	00343954 	.word	0x00343954
  330260:	00003040 	.word	0x00003040
  330264:	00003358 	.word	0x00003358
