/* _ZN16AnimationManager14deleteInstanceEv
 * AnimationManager::deleteInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58583
 * Address: 0x00330269  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58583
 * Status: analysis listing
 */

00330268 <_ZN16AnimationManager14deleteInstanceEv>:
  330268:	b570      	push	{r4, r5, r6, lr}
  33026a:	4b08      	ldr	r3, [pc, #32]	(33028c <_ZN16AnimationManager14deleteInstanceEv+0x24>)
  33026c:	4a08      	ldr	r2, [pc, #32]	(330290 <_ZN16AnimationManager14deleteInstanceEv+0x28>)
  33026e:	447b      	add	r3, pc
  330270:	589d      	ldr	r5, [r3, r2]
  330272:	682c      	ldr	r4, [r5, #0]
  330274:	2c00      	cmp	r4, #0
  330276:	d007      	beq.n	330288 <_ZN16AnimationManager14deleteInstanceEv+0x20>
  330278:	1c20      	adds	r0, r4, #0
  33027a:	f7ff ffb5 	bl	3301e8 <_ZN16AnimationManagerD1Ev>
  33027e:	1c20      	adds	r0, r4, #0
  330280:	f751 f8d0 	bl	281424 <_ZdlPv>
  330284:	2300      	movs	r3, #0
  330286:	602b      	str	r3, [r5, #0]
  330288:	bd70      	pop	{r4, r5, r6, pc}
  33028a:	46c0      	nop			(mov r8, r8)
  33028c:	00343916 	.word	0x00343916
  330290:	000032ec 	.word	0x000032ec
