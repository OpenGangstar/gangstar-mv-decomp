/* _ZN3NPCC2Ev
 * NPC::NPC()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62327
 * Address: 0x003269fd  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62327
 * Status: analysis listing
 */

003269fc <_ZN3NPCC2Ev>:
  3269fc:	b570      	push	{r4, r5, r6, lr}
  3269fe:	4d0f      	ldr	r5, [pc, #60]	(326a3c <_ZN3NPCC2Ev+0x40>)
  326a00:	1c04      	adds	r4, r0, #0
  326a02:	f7ec f891 	bl	312b28 <_ZN9CharacterC2Ev>
  326a06:	4b0e      	ldr	r3, [pc, #56]	(326a40 <_ZN3NPCC2Ev+0x44>)
  326a08:	447d      	add	r5, pc
  326a0a:	1c20      	adds	r0, r4, #0
  326a0c:	58eb      	ldr	r3, [r5, r3]
  326a0e:	1c1a      	adds	r2, r3, #0
  326a10:	3208      	adds	r2, #8
  326a12:	6022      	str	r2, [r4, #0]
  326a14:	33a9      	adds	r3, #169
  326a16:	22f4      	movs	r2, #244
  326a18:	0092      	lsls	r2, r2, #2
  326a1a:	33ff      	adds	r3, #255
  326a1c:	50a3      	str	r3, [r4, r2]
  326a1e:	4b09      	ldr	r3, [pc, #36]	(326a44 <_ZN3NPCC2Ev+0x48>)
  326a20:	2200      	movs	r2, #0
  326a22:	50e2      	str	r2, [r4, r3]
  326a24:	23e1      	movs	r3, #225
  326a26:	00db      	lsls	r3, r3, #3
  326a28:	54e2      	strb	r2, [r4, r3]
  326a2a:	4a07      	ldr	r2, [pc, #28]	(326a48 <_ZN3NPCC2Ev+0x4c>)
  326a2c:	2301      	movs	r3, #1
  326a2e:	425b      	negs	r3, r3
  326a30:	50a3      	str	r3, [r4, r2]
  326a32:	22e2      	movs	r2, #226
  326a34:	00d2      	lsls	r2, r2, #3
  326a36:	50a3      	str	r3, [r4, r2]
  326a38:	bd70      	pop	{r4, r5, r6, pc}
  326a3a:	46c0      	nop			(mov r8, r8)
  326a3c:	0034d17c 	.word	0x0034d17c
  326a40:	00002bcc 	.word	0x00002bcc
  326a44:	000006fc 	.word	0x000006fc
  326a48:	0000070c 	.word	0x0000070c
