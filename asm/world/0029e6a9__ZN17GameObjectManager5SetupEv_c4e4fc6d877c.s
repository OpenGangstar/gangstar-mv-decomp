/* _ZN17GameObjectManager5SetupEv
 * GameObjectManager::Setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63158
 * Address: 0x0029e6a9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63158
 * Status: analysis listing
 */

0029e6a8 <_ZN17GameObjectManager5SetupEv>:
  29e6a8:	b570      	push	{r4, r5, r6, lr}
  29e6aa:	4c08      	ldr	r4, [pc, #32]	(29e6cc <_ZN17GameObjectManager5SetupEv+0x24>)
  29e6ac:	4908      	ldr	r1, [pc, #32]	(29e6d0 <_ZN17GameObjectManager5SetupEv+0x28>)
  29e6ae:	2269      	movs	r2, #105
  29e6b0:	447c      	add	r4, pc
  29e6b2:	1861      	adds	r1, r4, r1
  29e6b4:	2301      	movs	r3, #1
  29e6b6:	4807      	ldr	r0, [pc, #28]	(29e6d4 <_ZN17GameObjectManager5SetupEv+0x2c>)
  29e6b8:	f7e2 ff32 	bl	281520 <_Z11CustomAllocjPKcii>
  29e6bc:	1c05      	adds	r5, r0, #0
  29e6be:	f7ff ff77 	bl	29e5b0 <_ZN17GameObjectManagerC1Ev>
  29e6c2:	4b05      	ldr	r3, [pc, #20]	(29e6d8 <_ZN17GameObjectManager5SetupEv+0x30>)
  29e6c4:	58e3      	ldr	r3, [r4, r3]
  29e6c6:	601d      	str	r5, [r3, #0]
  29e6c8:	bd70      	pop	{r4, r5, r6, pc}
  29e6ca:	46c0      	nop			(mov r8, r8)
  29e6cc:	003d54d4 	.word	0x003d54d4
  29e6d0:	fff456e8 	.word	0xfff456e8
  29e6d4:	0000043c 	.word	0x0000043c
  29e6d8:	000021ac 	.word	0x000021ac
