/* _ZN3NPCD2Ev
 * NPC::~NPC()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71421
 * Address: 0x00326955  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71421
 * Status: analysis listing
 */

00326954 <_ZN3NPCD2Ev>:
  326954:	b510      	push	{r4, lr}
  326956:	4b12      	ldr	r3, [pc, #72]	(3269a0 <_ZN3NPCD2Ev+0x4c>)
  326958:	4a12      	ldr	r2, [pc, #72]	(3269a4 <_ZN3NPCD2Ev+0x50>)
  32695a:	1c04      	adds	r4, r0, #0
  32695c:	447b      	add	r3, pc
  32695e:	589a      	ldr	r2, [r3, r2]
  326960:	1c11      	adds	r1, r2, #0
  326962:	3108      	adds	r1, #8
  326964:	6001      	str	r1, [r0, #0]
  326966:	32a9      	adds	r2, #169
  326968:	21f4      	movs	r1, #244
  32696a:	0089      	lsls	r1, r1, #2
  32696c:	32ff      	adds	r2, #255
  32696e:	5042      	str	r2, [r0, r1]
  326970:	22d6      	movs	r2, #214
  326972:	00d2      	lsls	r2, r2, #3
  326974:	5881      	ldr	r1, [r0, r2]
  326976:	2900      	cmp	r1, #0
  326978:	d005      	beq.n	326986 <_ZN3NPCD2Ev+0x32>
  32697a:	4a0b      	ldr	r2, [pc, #44]	(3269a8 <_ZN3NPCD2Ev+0x54>)
  32697c:	589b      	ldr	r3, [r3, r2]
  32697e:	6818      	ldr	r0, [r3, #0]
  326980:	6803      	ldr	r3, [r0, #0]
  326982:	68db      	ldr	r3, [r3, #12]
  326984:	4798      	blx	r3
  326986:	23d6      	movs	r3, #214
  326988:	00db      	lsls	r3, r3, #3
  32698a:	2200      	movs	r2, #0
  32698c:	50e2      	str	r2, [r4, r3]
  32698e:	1c20      	adds	r0, r4, #0
  326990:	f7ff fd00 	bl	326394 <_ZN3NPC5cleanEv>
  326994:	1c20      	adds	r0, r4, #0
  326996:	f7eb fd85 	bl	3124a4 <_ZN9CharacterD2Ev>
  32699a:	1c20      	adds	r0, r4, #0
  32699c:	bd10      	pop	{r4, pc}
  32699e:	46c0      	nop			(mov r8, r8)
  3269a0:	0034d228 	.word	0x0034d228
  3269a4:	00002bcc 	.word	0x00002bcc
  3269a8:	000021ac 	.word	0x000021ac
