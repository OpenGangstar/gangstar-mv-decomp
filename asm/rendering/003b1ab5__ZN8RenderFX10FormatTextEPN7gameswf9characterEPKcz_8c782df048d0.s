/* _ZN8RenderFX10FormatTextEPN7gameswf9characterEPKcz
 * RenderFX::FormatText(gameswf::character*, char const*, ...)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53909
 * Address: 0x003b1ab5  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53909
 * Status: analysis listing
 */

003b1ab4 <_ZN8RenderFX10FormatTextEPN7gameswf9characterEPKcz>:
  3b1ab4:	b40c      	push	{r2, r3}
  3b1ab6:	b570      	push	{r4, r5, r6, lr}
  3b1ab8:	4b0c      	ldr	r3, [pc, #48]	(3b1aec <_ZN8RenderFX10FormatTextEPN7gameswf9characterEPKcz+0x38>)
  3b1aba:	4c0d      	ldr	r4, [pc, #52]	(3b1af0 <_ZN8RenderFX10FormatTextEPN7gameswf9characterEPKcz+0x3c>)
  3b1abc:	b082      	sub	sp, #8
  3b1abe:	aa06      	add	r2, sp, #24
  3b1ac0:	447b      	add	r3, pc
  3b1ac2:	1c0d      	adds	r5, r1, #0
  3b1ac4:	191c      	adds	r4, r3, r4
  3b1ac6:	ca02      	ldmia	r2!, {r1}
  3b1ac8:	340c      	adds	r4, #12
  3b1aca:	1c06      	adds	r6, r0, #0
  3b1acc:	1c20      	adds	r0, r4, #0
  3b1ace:	9201      	str	r2, [sp, #4]
  3b1ad0:	f6cc ee70 	blx	27e7b4 <_stack+0x1fe7b4>
  3b1ad4:	1c30      	adds	r0, r6, #0
  3b1ad6:	1c29      	adds	r1, r5, #0
  3b1ad8:	1c22      	adds	r2, r4, #0
  3b1ada:	2300      	movs	r3, #0
  3b1adc:	f7ff ff42 	bl	3b1964 <_ZN8RenderFX7SetTextEPN7gameswf9characterEPKcb>
  3b1ae0:	b002      	add	sp, #8
  3b1ae2:	bc70      	pop	{r4, r5, r6}
  3b1ae4:	bc08      	pop	{r3}
  3b1ae6:	b002      	add	sp, #8
  3b1ae8:	4718      	bx	r3
  3b1aea:	46c0      	nop			(mov r8, r8)
  3b1aec:	002c20c4 	.word	0x002c20c4
  3b1af0:	00468838 	.word	0x00468838
