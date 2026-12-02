/* _ZN3NPCC1Ev
 * NPC::NPC()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59861
 * Address: 0x003269ad  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59861
 * Status: analysis listing
 */

003269ac <_ZN3NPCC1Ev>:
  3269ac:	b570      	push	{r4, r5, r6, lr}
  3269ae:	4d0f      	ldr	r5, [pc, #60]	(3269ec <_ZN3NPCC1Ev+0x40>)
  3269b0:	1c04      	adds	r4, r0, #0
  3269b2:	f7ec f8b9 	bl	312b28 <_ZN9CharacterC2Ev>
  3269b6:	4b0e      	ldr	r3, [pc, #56]	(3269f0 <_ZN3NPCC1Ev+0x44>)
  3269b8:	447d      	add	r5, pc
  3269ba:	1c20      	adds	r0, r4, #0
  3269bc:	58eb      	ldr	r3, [r5, r3]
  3269be:	1c1a      	adds	r2, r3, #0
  3269c0:	3208      	adds	r2, #8
  3269c2:	6022      	str	r2, [r4, #0]
  3269c4:	33a9      	adds	r3, #169
  3269c6:	22f4      	movs	r2, #244
  3269c8:	0092      	lsls	r2, r2, #2
  3269ca:	33ff      	adds	r3, #255
  3269cc:	50a3      	str	r3, [r4, r2]
  3269ce:	4b09      	ldr	r3, [pc, #36]	(3269f4 <_ZN3NPCC1Ev+0x48>)
  3269d0:	2200      	movs	r2, #0
  3269d2:	50e2      	str	r2, [r4, r3]
  3269d4:	23e1      	movs	r3, #225
  3269d6:	00db      	lsls	r3, r3, #3
  3269d8:	54e2      	strb	r2, [r4, r3]
  3269da:	4a07      	ldr	r2, [pc, #28]	(3269f8 <_ZN3NPCC1Ev+0x4c>)
  3269dc:	2301      	movs	r3, #1
  3269de:	425b      	negs	r3, r3
  3269e0:	50a3      	str	r3, [r4, r2]
  3269e2:	22e2      	movs	r2, #226
  3269e4:	00d2      	lsls	r2, r2, #3
  3269e6:	50a3      	str	r3, [r4, r2]
  3269e8:	bd70      	pop	{r4, r5, r6, pc}
  3269ea:	46c0      	nop			(mov r8, r8)
  3269ec:	0034d1cc 	.word	0x0034d1cc
  3269f0:	00002bcc 	.word	0x00002bcc
  3269f4:	000006fc 	.word	0x000006fc
  3269f8:	0000070c 	.word	0x0000070c
