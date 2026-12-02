/* _ZN8RenderFX10FormatHTMLEPN7gameswf9characterEPKcz
 * RenderFX::FormatHTML(gameswf::character*, char const*, ...)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48340
 * Address: 0x003b1a75  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48340
 * Status: analysis listing
 */

003b1a74 <_ZN8RenderFX10FormatHTMLEPN7gameswf9characterEPKcz>:
  3b1a74:	b40c      	push	{r2, r3}
  3b1a76:	b570      	push	{r4, r5, r6, lr}
  3b1a78:	4b0c      	ldr	r3, [pc, #48]	(3b1aac <_ZN8RenderFX10FormatHTMLEPN7gameswf9characterEPKcz+0x38>)
  3b1a7a:	4c0d      	ldr	r4, [pc, #52]	(3b1ab0 <_ZN8RenderFX10FormatHTMLEPN7gameswf9characterEPKcz+0x3c>)
  3b1a7c:	b082      	sub	sp, #8
  3b1a7e:	aa06      	add	r2, sp, #24
  3b1a80:	447b      	add	r3, pc
  3b1a82:	1c0d      	adds	r5, r1, #0
  3b1a84:	191c      	adds	r4, r3, r4
  3b1a86:	ca02      	ldmia	r2!, {r1}
  3b1a88:	340c      	adds	r4, #12
  3b1a8a:	1c06      	adds	r6, r0, #0
  3b1a8c:	1c20      	adds	r0, r4, #0
  3b1a8e:	9201      	str	r2, [sp, #4]
  3b1a90:	f6cc ee90 	blx	27e7b4 <_stack+0x1fe7b4>
  3b1a94:	1c30      	adds	r0, r6, #0
  3b1a96:	1c29      	adds	r1, r5, #0
  3b1a98:	1c22      	adds	r2, r4, #0
  3b1a9a:	2301      	movs	r3, #1
  3b1a9c:	f7ff ff62 	bl	3b1964 <_ZN8RenderFX7SetTextEPN7gameswf9characterEPKcb>
  3b1aa0:	b002      	add	sp, #8
  3b1aa2:	bc70      	pop	{r4, r5, r6}
  3b1aa4:	bc08      	pop	{r3}
  3b1aa6:	b002      	add	sp, #8
  3b1aa8:	4718      	bx	r3
  3b1aaa:	46c0      	nop			(mov r8, r8)
  3b1aac:	002c2104 	.word	0x002c2104
  3b1ab0:	00468838 	.word	0x00468838
