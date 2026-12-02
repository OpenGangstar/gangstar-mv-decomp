/* _ZN16AnimationManagerD1Ev
 * AnimationManager::~AnimationManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70933
 * Address: 0x003301e9  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70933
 * Status: analysis listing
 */

003301e8 <_ZN16AnimationManagerD1Ev>:
  3301e8:	b570      	push	{r4, r5, r6, lr}
  3301ea:	4c0c      	ldr	r4, [pc, #48]	(33021c <_ZN16AnimationManagerD1Ev+0x34>)
  3301ec:	4d0c      	ldr	r5, [pc, #48]	(330220 <_ZN16AnimationManagerD1Ev+0x38>)
  3301ee:	1c06      	adds	r6, r0, #0
  3301f0:	447c      	add	r4, pc
  3301f2:	5963      	ldr	r3, [r4, r5]
  3301f4:	6818      	ldr	r0, [r3, #0]
  3301f6:	2800      	cmp	r0, #0
  3301f8:	d001      	beq.n	3301fe <_ZN16AnimationManagerD1Ev+0x16>
  3301fa:	f751 f90d 	bl	281418 <_ZdaPv>
  3301fe:	5963      	ldr	r3, [r4, r5]
  330200:	4d08      	ldr	r5, [pc, #32]	(330224 <_ZN16AnimationManagerD1Ev+0x3c>)
  330202:	2200      	movs	r2, #0
  330204:	601a      	str	r2, [r3, #0]
  330206:	5963      	ldr	r3, [r4, r5]
  330208:	6818      	ldr	r0, [r3, #0]
  33020a:	2800      	cmp	r0, #0
  33020c:	d001      	beq.n	330212 <_ZN16AnimationManagerD1Ev+0x2a>
  33020e:	f751 f903 	bl	281418 <_ZdaPv>
  330212:	5963      	ldr	r3, [r4, r5]
  330214:	2200      	movs	r2, #0
  330216:	1c30      	adds	r0, r6, #0
  330218:	601a      	str	r2, [r3, #0]
  33021a:	bd70      	pop	{r4, r5, r6, pc}
  33021c:	00343994 	.word	0x00343994
  330220:	00003040 	.word	0x00003040
  330224:	00003358 	.word	0x00003358
