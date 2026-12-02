/* _ZN7MessageD1Ev
 * Message::~Message()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58600
 * Address: 0x002bb951  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Message
 * Source file candidate: Message.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58600
 * Status: analysis listing
 */

002bb950 <_ZN7MessageD1Ev>:
  2bb950:	b570      	push	{r4, r5, r6, lr}
  2bb952:	4b0e      	ldr	r3, [pc, #56]	(2bb98c <_ZN7MessageD1Ev+0x3c>)
  2bb954:	4a0e      	ldr	r2, [pc, #56]	(2bb990 <_ZN7MessageD1Ev+0x40>)
  2bb956:	6d85      	ldr	r5, [r0, #88]
  2bb958:	447b      	add	r3, pc
  2bb95a:	589a      	ldr	r2, [r3, r2]
  2bb95c:	1c04      	adds	r4, r0, #0
  2bb95e:	1c13      	adds	r3, r2, #0
  2bb960:	3308      	adds	r3, #8
  2bb962:	6003      	str	r3, [r0, #0]
  2bb964:	3270      	adds	r2, #112
  2bb966:	334c      	adds	r3, #76
  2bb968:	6043      	str	r3, [r0, #4]
  2bb96a:	6082      	str	r2, [r0, #8]
  2bb96c:	2d00      	cmp	r5, #0
  2bb96e:	d005      	beq.n	2bb97c <_ZN7MessageD1Ev+0x2c>
  2bb970:	1c28      	adds	r0, r5, #0
  2bb972:	f0a7 fba1 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  2bb976:	1c28      	adds	r0, r5, #0
  2bb978:	f7c5 fd54 	bl	281424 <_ZdlPv>
  2bb97c:	2300      	movs	r3, #0
  2bb97e:	65a3      	str	r3, [r4, #88]
  2bb980:	1c20      	adds	r0, r4, #0
  2bb982:	f7fe ff5f 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bb986:	1c20      	adds	r0, r4, #0
  2bb988:	bd70      	pop	{r4, r5, r6, pc}
  2bb98a:	46c0      	nop			(mov r8, r8)
  2bb98c:	003b822c 	.word	0x003b822c
  2bb990:	0000255c 	.word	0x0000255c
