/* _ZN3NPCD1Ev
 * NPC::~NPC()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69991
 * Address: 0x003268d5  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69991
 * Status: analysis listing
 */

003268d4 <_ZN3NPCD1Ev>:
  3268d4:	b510      	push	{r4, lr}
  3268d6:	4b12      	ldr	r3, [pc, #72]	(326920 <_ZN3NPCD1Ev+0x4c>)
  3268d8:	4a12      	ldr	r2, [pc, #72]	(326924 <_ZN3NPCD1Ev+0x50>)
  3268da:	1c04      	adds	r4, r0, #0
  3268dc:	447b      	add	r3, pc
  3268de:	589a      	ldr	r2, [r3, r2]
  3268e0:	1c11      	adds	r1, r2, #0
  3268e2:	3108      	adds	r1, #8
  3268e4:	6001      	str	r1, [r0, #0]
  3268e6:	32a9      	adds	r2, #169
  3268e8:	21f4      	movs	r1, #244
  3268ea:	0089      	lsls	r1, r1, #2
  3268ec:	32ff      	adds	r2, #255
  3268ee:	5042      	str	r2, [r0, r1]
  3268f0:	22d6      	movs	r2, #214
  3268f2:	00d2      	lsls	r2, r2, #3
  3268f4:	5881      	ldr	r1, [r0, r2]
  3268f6:	2900      	cmp	r1, #0
  3268f8:	d005      	beq.n	326906 <_ZN3NPCD1Ev+0x32>
  3268fa:	4a0b      	ldr	r2, [pc, #44]	(326928 <_ZN3NPCD1Ev+0x54>)
  3268fc:	589b      	ldr	r3, [r3, r2]
  3268fe:	6818      	ldr	r0, [r3, #0]
  326900:	6803      	ldr	r3, [r0, #0]
  326902:	68db      	ldr	r3, [r3, #12]
  326904:	4798      	blx	r3
  326906:	23d6      	movs	r3, #214
  326908:	00db      	lsls	r3, r3, #3
  32690a:	2200      	movs	r2, #0
  32690c:	50e2      	str	r2, [r4, r3]
  32690e:	1c20      	adds	r0, r4, #0
  326910:	f7ff fd40 	bl	326394 <_ZN3NPC5cleanEv>
  326914:	1c20      	adds	r0, r4, #0
  326916:	f7eb fdc5 	bl	3124a4 <_ZN9CharacterD2Ev>
  32691a:	1c20      	adds	r0, r4, #0
  32691c:	bd10      	pop	{r4, pc}
  32691e:	46c0      	nop			(mov r8, r8)
  326920:	0034d2a8 	.word	0x0034d2a8
  326924:	00002bcc 	.word	0x00002bcc
  326928:	000021ac 	.word	0x000021ac
