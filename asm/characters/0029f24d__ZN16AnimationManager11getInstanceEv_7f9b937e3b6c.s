/* _ZN16AnimationManager11getInstanceEv
 * AnimationManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59510
 * Address: 0x0029f24d  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59510
 * Status: analysis listing
 */

0029f24c <_ZN16AnimationManager11getInstanceEv>:
  29f24c:	b570      	push	{r4, r5, r6, lr}
  29f24e:	4b0c      	ldr	r3, [pc, #48]	(29f280 <_ZN16AnimationManager11getInstanceEv+0x34>)
  29f250:	4a0c      	ldr	r2, [pc, #48]	(29f284 <_ZN16AnimationManager11getInstanceEv+0x38>)
  29f252:	447b      	add	r3, pc
  29f254:	589c      	ldr	r4, [r3, r2]
  29f256:	6820      	ldr	r0, [r4, #0]
  29f258:	2800      	cmp	r0, #0
  29f25a:	d000      	beq.n	29f25e <_ZN16AnimationManager11getInstanceEv+0x12>
  29f25c:	bd70      	pop	{r4, r5, r6, pc}
  29f25e:	490a      	ldr	r1, [pc, #40]	(29f288 <_ZN16AnimationManager11getInstanceEv+0x3c>)
  29f260:	22b4      	movs	r2, #180
  29f262:	2048      	movs	r0, #72
  29f264:	1859      	adds	r1, r3, r1
  29f266:	2301      	movs	r3, #1
  29f268:	f7e2 f95a 	bl	281520 <_Z11CustomAllocjPKcii>
  29f26c:	1c05      	adds	r5, r0, #0
  29f26e:	f090 fd55 	bl	32fd1c <_ZN16AnimationManagerC1Ev>
  29f272:	1c28      	adds	r0, r5, #0
  29f274:	6025      	str	r5, [r4, #0]
  29f276:	f090 ff73 	bl	330160 <_ZN16AnimationManager4initEv>
  29f27a:	6820      	ldr	r0, [r4, #0]
  29f27c:	e7ee      	b.n	29f25c <_ZN16AnimationManager11getInstanceEv+0x10>
  29f27e:	46c0      	nop			(mov r8, r8)
  29f280:	003d4932 	.word	0x003d4932
  29f284:	000032ec 	.word	0x000032ec
  29f288:	fff4572c 	.word	0xfff4572c
