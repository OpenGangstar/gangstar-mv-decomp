/* _ZN3NPC7disableEv
 * NPC::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70742
 * Address: 0x00325875  Size: 0xe0
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70742
 * Status: analysis listing
 */

00325874 <_ZN3NPC7disableEv>:
  325874:	b5f0      	push	{r4, r5, r6, r7, lr}
  325876:	4657      	mov	r7, sl
  325878:	464e      	mov	r6, r9
  32587a:	4645      	mov	r5, r8
  32587c:	b4e0      	push	{r5, r6, r7}
  32587e:	4e2f      	ldr	r6, [pc, #188]	(32593c <_ZN3NPC7disableEv+0xc8>)
  325880:	1c05      	adds	r5, r0, #0
  325882:	447e      	add	r6, pc
  325884:	f779 ff4c 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  325888:	2800      	cmp	r0, #0
  32588a:	d03d      	beq.n	325908 <_ZN3NPC7disableEv+0x94>
  32588c:	4b2c      	ldr	r3, [pc, #176]	(325940 <_ZN3NPC7disableEv+0xcc>)
  32588e:	58eb      	ldr	r3, [r5, r3]
  325890:	029a      	lsls	r2, r3, #10
  325892:	d443      	bmi.n	32591c <_ZN3NPC7disableEv+0xa8>
  325894:	1c28      	adds	r0, r5, #0
  325896:	f7ef fe9f 	bl	3155d8 <_ZN9Character7disableEv>
  32589a:	4b2a      	ldr	r3, [pc, #168]	(325944 <_ZN3NPC7disableEv+0xd0>)
  32589c:	2100      	movs	r1, #0
  32589e:	58f3      	ldr	r3, [r6, r3]
  3258a0:	6818      	ldr	r0, [r3, #0]
  3258a2:	f778 f8dd 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  3258a6:	1e04      	subs	r4, r0, #0
  3258a8:	d026      	beq.n	3258f8 <_ZN3NPC7disableEv+0x84>
  3258aa:	4b27      	ldr	r3, [pc, #156]	(325948 <_ZN3NPC7disableEv+0xd4>)
  3258ac:	22a0      	movs	r2, #160
  3258ae:	58f7      	ldr	r7, [r6, r3]
  3258b0:	2324      	movs	r3, #36
  3258b2:	4698      	mov	r8, r3
  3258b4:	0093      	lsls	r3, r2, #2
  3258b6:	4a25      	ldr	r2, [pc, #148]	(32594c <_ZN3NPC7disableEv+0xd8>)
  3258b8:	469a      	mov	sl, r3
  3258ba:	4691      	mov	r9, r2
  3258bc:	e00e      	b.n	3258dc <_ZN3NPC7disableEv+0x68>
  3258be:	69e3      	ldr	r3, [r4, #28]
  3258c0:	2b00      	cmp	r3, #0
  3258c2:	d008      	beq.n	3258d6 <_ZN3NPC7disableEv+0x62>
  3258c4:	1c20      	adds	r0, r4, #0
  3258c6:	f777 ff55 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  3258ca:	2800      	cmp	r0, #0
  3258cc:	d003      	beq.n	3258d6 <_ZN3NPC7disableEv+0x62>
  3258ce:	4652      	mov	r2, sl
  3258d0:	58a3      	ldr	r3, [r4, r2]
  3258d2:	429d      	cmp	r5, r3
  3258d4:	d01d      	beq.n	325912 <_ZN3NPC7disableEv+0x9e>
  3258d6:	68e4      	ldr	r4, [r4, #12]
  3258d8:	2c00      	cmp	r4, #0
  3258da:	d00d      	beq.n	3258f8 <_ZN3NPC7disableEv+0x84>
  3258dc:	4642      	mov	r2, r8
  3258de:	5ca3      	ldrb	r3, [r4, r2]
  3258e0:	56fb      	ldrsb	r3, [r7, r3]
  3258e2:	2b08      	cmp	r3, #8
  3258e4:	d1eb      	bne.n	3258be <_ZN3NPC7disableEv+0x4a>
  3258e6:	464a      	mov	r2, r9
  3258e8:	58a3      	ldr	r3, [r4, r2]
  3258ea:	429d      	cmp	r5, r3
  3258ec:	d1f3      	bne.n	3258d6 <_ZN3NPC7disableEv+0x62>
  3258ee:	2300      	movs	r3, #0
  3258f0:	50a3      	str	r3, [r4, r2]
  3258f2:	68e4      	ldr	r4, [r4, #12]
  3258f4:	2c00      	cmp	r4, #0
  3258f6:	d1f1      	bne.n	3258dc <_ZN3NPC7disableEv+0x68>
  3258f8:	4b15      	ldr	r3, [pc, #84]	(325950 <_ZN3NPC7disableEv+0xdc>)
  3258fa:	58f3      	ldr	r3, [r6, r3]
  3258fc:	6818      	ldr	r0, [r3, #0]
  3258fe:	23ca      	movs	r3, #202
  325900:	00db      	lsls	r3, r3, #3
  325902:	58c2      	ldr	r2, [r0, r3]
  325904:	4295      	cmp	r5, r2
  325906:	d012      	beq.n	32592e <_ZN3NPC7disableEv+0xba>
  325908:	bc1c      	pop	{r2, r3, r4}
  32590a:	4690      	mov	r8, r2
  32590c:	4699      	mov	r9, r3
  32590e:	46a2      	mov	sl, r4
  325910:	bdf0      	pop	{r4, r5, r6, r7, pc}
  325912:	1c20      	adds	r0, r4, #0
  325914:	2100      	movs	r1, #0
  325916:	f020 febf 	bl	346698 <_ZN7Vehicle9setDriverEP9Character>
  32591a:	e7dc      	b.n	3258d6 <_ZN3NPC7disableEv+0x62>
  32591c:	2100      	movs	r1, #0
  32591e:	1c28      	adds	r0, r5, #0
  325920:	f7ff ff5a 	bl	3257d8 <_ZN3NPC10tagForKillEb>
  325924:	f7e3 fa30 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  325928:	f7e1 f9dc 	bl	306ce4 <_ZN13ScriptManager12taggedKilledEv>
  32592c:	e7b2      	b.n	325894 <_ZN3NPC7disableEv+0x20>
  32592e:	2200      	movs	r2, #0
  325930:	50c2      	str	r2, [r0, r3]
  325932:	2100      	movs	r1, #0
  325934:	2201      	movs	r2, #1
  325936:	f004 f87b 	bl	329a30 <_ZN6Player10_SetTargetEP11LevelObjectb>
  32593a:	e7e5      	b.n	325908 <_ZN3NPC7disableEv+0x94>
  32593c:	0034e302 	.word	0x0034e302
  325940:	000006fc 	.word	0x000006fc
  325944:	000021ac 	.word	0x000021ac
  325948:	000005a4 	.word	0x000005a4
  32594c:	0000064c 	.word	0x0000064c
  325950:	00002844 	.word	0x00002844
