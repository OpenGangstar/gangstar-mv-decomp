/* _ZN8DP_Melee15onKeyboardInputEN6glitch6SEvent9SKeyInputE
 * DP_Melee::onKeyboardInput(glitch::SEvent::SKeyInput)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67704
 * Address: 0x003726c5  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:DP_Melee; source-marker subsystem differs:core
 * Source file candidate: DebugConsole.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67704
 * Status: analysis listing
 */

003726c4 <_ZN8DP_Melee15onKeyboardInputEN6glitch6SEvent9SKeyInputE>:
  3726c4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3726c6:	4647      	mov	r7, r8
  3726c8:	b480      	push	{r7}
  3726ca:	b088      	sub	sp, #32
  3726cc:	af01      	add	r7, sp, #4
  3726ce:	60bb      	str	r3, [r7, #8]
  3726d0:	9101      	str	r1, [sp, #4]
  3726d2:	1c14      	adds	r4, r2, #0
  3726d4:	607a      	str	r2, [r7, #4]
  3726d6:	7a3a      	ldrb	r2, [r7, #8]
  3726d8:	4d1b      	ldr	r5, [pc, #108]	(372748 <_ZN8DP_Melee15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x84>)
  3726da:	1c06      	adds	r6, r0, #0
  3726dc:	4690      	mov	r8, r2
  3726de:	1c22      	adds	r2, r4, #0
  3726e0:	f000 fa64 	bl	372bac <_ZN12DebugProfile15onKeyboardInputEN6glitch6SEvent9SKeyInputE>
  3726e4:	2301      	movs	r3, #1
  3726e6:	4642      	mov	r2, r8
  3726e8:	4053      	eors	r3, r2
  3726ea:	061b      	lsls	r3, r3, #24
  3726ec:	447d      	add	r5, pc
  3726ee:	0e1b      	lsrs	r3, r3, #24
  3726f0:	2c32      	cmp	r4, #50
  3726f2:	d022      	beq.n	37273a <_ZN8DP_Melee15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x76>
  3726f4:	2c33      	cmp	r4, #51
  3726f6:	d00c      	beq.n	372712 <_ZN8DP_Melee15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x4e>
  3726f8:	2c31      	cmp	r4, #49
  3726fa:	d003      	beq.n	372704 <_ZN8DP_Melee15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x40>
  3726fc:	b008      	add	sp, #32
  3726fe:	bc04      	pop	{r2}
  372700:	4690      	mov	r8, r2
  372702:	bdf0      	pop	{r4, r5, r6, r7, pc}
  372704:	2b00      	cmp	r3, #0
  372706:	d0f9      	beq.n	3726fc <_ZN8DP_Melee15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x38>
  372708:	2002      	movs	r0, #2
  37270a:	f7bb f837 	bl	32d77c <_ZN10SpawnPoint5spawnEi>
  37270e:	60f0      	str	r0, [r6, #12]
  372710:	e7f4      	b.n	3726fc <_ZN8DP_Melee15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x38>
  372712:	68f4      	ldr	r4, [r6, #12]
  372714:	2c00      	cmp	r4, #0
  372716:	d0f1      	beq.n	3726fc <_ZN8DP_Melee15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x38>
  372718:	2b00      	cmp	r3, #0
  37271a:	d0ef      	beq.n	3726fc <_ZN8DP_Melee15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x38>
  37271c:	4b0b      	ldr	r3, [pc, #44]	(37274c <_ZN8DP_Melee15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x88>)
  37271e:	58eb      	ldr	r3, [r5, r3]
  372720:	ad05      	add	r5, sp, #20
  372722:	1c28      	adds	r0, r5, #0
  372724:	681b      	ldr	r3, [r3, #0]
  372726:	1d19      	adds	r1, r3, #4
  372728:	685b      	ldr	r3, [r3, #4]
  37272a:	6ddb      	ldr	r3, [r3, #92]
  37272c:	4798      	blx	r3
  37272e:	1c20      	adds	r0, r4, #0
  372730:	1c29      	adds	r1, r5, #0
  372732:	2264      	movs	r2, #100
  372734:	f799 ff9c 	bl	30c670 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi>
  372738:	e7e0      	b.n	3726fc <_ZN8DP_Melee15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x38>
  37273a:	2b00      	cmp	r3, #0
  37273c:	d0de      	beq.n	3726fc <_ZN8DP_Melee15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x38>
  37273e:	20ac      	movs	r0, #172
  372740:	f7bb f81c 	bl	32d77c <_ZN10SpawnPoint5spawnEi>
  372744:	e7da      	b.n	3726fc <_ZN8DP_Melee15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x38>
  372746:	46c0      	nop			(mov r8, r8)
  372748:	00301498 	.word	0x00301498
  37274c:	00002844 	.word	0x00002844
