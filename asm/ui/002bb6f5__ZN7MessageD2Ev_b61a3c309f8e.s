/* _ZN7MessageD2Ev
 * Message::~Message()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60828
 * Address: 0x002bb6f5  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Message
 * Source file candidate: Message.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60828
 * Status: analysis listing
 */

002bb6f4 <_ZN7MessageD2Ev>:
  2bb6f4:	b570      	push	{r4, r5, r6, lr}
  2bb6f6:	4b0e      	ldr	r3, [pc, #56]	(2bb730 <_ZN7MessageD2Ev+0x3c>)
  2bb6f8:	4a0e      	ldr	r2, [pc, #56]	(2bb734 <_ZN7MessageD2Ev+0x40>)
  2bb6fa:	6d85      	ldr	r5, [r0, #88]
  2bb6fc:	447b      	add	r3, pc
  2bb6fe:	589a      	ldr	r2, [r3, r2]
  2bb700:	1c04      	adds	r4, r0, #0
  2bb702:	1c13      	adds	r3, r2, #0
  2bb704:	3308      	adds	r3, #8
  2bb706:	6003      	str	r3, [r0, #0]
  2bb708:	3270      	adds	r2, #112
  2bb70a:	334c      	adds	r3, #76
  2bb70c:	6043      	str	r3, [r0, #4]
  2bb70e:	6082      	str	r2, [r0, #8]
  2bb710:	2d00      	cmp	r5, #0
  2bb712:	d005      	beq.n	2bb720 <_ZN7MessageD2Ev+0x2c>
  2bb714:	1c28      	adds	r0, r5, #0
  2bb716:	f0a7 fccf 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  2bb71a:	1c28      	adds	r0, r5, #0
  2bb71c:	f7c5 fe82 	bl	281424 <_ZdlPv>
  2bb720:	2300      	movs	r3, #0
  2bb722:	65a3      	str	r3, [r4, #88]
  2bb724:	1c20      	adds	r0, r4, #0
  2bb726:	f7ff f88d 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bb72a:	1c20      	adds	r0, r4, #0
  2bb72c:	bd70      	pop	{r4, r5, r6, pc}
  2bb72e:	46c0      	nop			(mov r8, r8)
  2bb730:	003b8488 	.word	0x003b8488
  2bb734:	0000255c 	.word	0x0000255c
