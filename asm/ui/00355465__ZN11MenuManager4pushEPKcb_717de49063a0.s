/* _ZN11MenuManager4pushEPKcb
 * MenuManager::push(char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55742
 * Address: 0x00355465  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55742
 * Status: analysis listing
 */

00355464 <_ZN11MenuManager4pushEPKcb>:
  355464:	b5f0      	push	{r4, r5, r6, r7, lr}
  355466:	4d1b      	ldr	r5, [pc, #108]	(3554d4 <_ZN11MenuManager4pushEPKcb+0x70>)
  355468:	b083      	sub	sp, #12
  35546a:	1c04      	adds	r4, r0, #0
  35546c:	447d      	add	r5, pc
  35546e:	1c0e      	adds	r6, r1, #0
  355470:	2a00      	cmp	r2, #0
  355472:	d01e      	beq.n	3554b2 <_ZN11MenuManager4pushEPKcb+0x4e>
  355474:	23b4      	movs	r3, #180
  355476:	58e0      	ldr	r0, [r4, r3]
  355478:	1c31      	adds	r1, r6, #0
  35547a:	6803      	ldr	r3, [r0, #0]
  35547c:	6a9b      	ldr	r3, [r3, #40]
  35547e:	4798      	blx	r3
  355480:	4915      	ldr	r1, [pc, #84]	(3554d8 <_ZN11MenuManager4pushEPKcb+0x74>)
  355482:	2300      	movs	r3, #0
  355484:	22bc      	movs	r2, #188
  355486:	54a3      	strb	r3, [r4, r2]
  355488:	22b8      	movs	r2, #184
  35548a:	50a3      	str	r3, [r4, r2]
  35548c:	1869      	adds	r1, r5, r1
  35548e:	1c30      	adds	r0, r6, #0
  355490:	f729 e9e4 	blx	27e85c <_stack+0x1fe85c>
  355494:	2800      	cmp	r0, #0
  355496:	d103      	bne.n	3554a0 <_ZN11MenuManager4pushEPKcb+0x3c>
  355498:	1c20      	adds	r0, r4, #0
  35549a:	f7ff fa6d 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  35549e:	6460      	str	r0, [r4, #68]
  3554a0:	23b4      	movs	r3, #180
  3554a2:	58e0      	ldr	r0, [r4, r3]
  3554a4:	f05b fb54 	bl	3b0b50 <_ZN6MenuFX15GetCurrentStateEv>
  3554a8:	6803      	ldr	r3, [r0, #0]
  3554aa:	6b9b      	ldr	r3, [r3, #56]
  3554ac:	4798      	blx	r3
  3554ae:	b003      	add	sp, #12
  3554b0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3554b2:	f72f fd73 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3554b6:	1c07      	adds	r7, r0, #0
  3554b8:	1c20      	adds	r0, r4, #0
  3554ba:	f7ff fa5d 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  3554be:	2161      	movs	r1, #97
  3554c0:	2800      	cmp	r0, #0
  3554c2:	dd00      	ble.n	3554c6 <_ZN11MenuManager4pushEPKcb+0x62>
  3554c4:	2163      	movs	r1, #99
  3554c6:	2300      	movs	r3, #0
  3554c8:	1c38      	adds	r0, r7, #0
  3554ca:	2200      	movs	r2, #0
  3554cc:	9300      	str	r3, [sp, #0]
  3554ce:	f019 fa2d 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  3554d2:	e7cf      	b.n	355474 <_ZN11MenuManager4pushEPKcb+0x10>
  3554d4:	0031e718 	.word	0x0031e718
  3554d8:	fff43c94 	.word	0xfff43c94
