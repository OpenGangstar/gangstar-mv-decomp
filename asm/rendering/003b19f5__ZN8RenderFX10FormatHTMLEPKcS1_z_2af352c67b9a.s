/* _ZN8RenderFX10FormatHTMLEPKcS1_z
 * RenderFX::FormatHTML(char const*, char const*, ...)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55493
 * Address: 0x003b19f5  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55493
 * Status: analysis listing
 */

003b19f4 <_ZN8RenderFX10FormatHTMLEPKcS1_z>:
  3b19f4:	b40c      	push	{r2, r3}
  3b19f6:	b570      	push	{r4, r5, r6, lr}
  3b19f8:	4b0c      	ldr	r3, [pc, #48]	(3b1a2c <_ZN8RenderFX10FormatHTMLEPKcS1_z+0x38>)
  3b19fa:	4c0d      	ldr	r4, [pc, #52]	(3b1a30 <_ZN8RenderFX10FormatHTMLEPKcS1_z+0x3c>)
  3b19fc:	b082      	sub	sp, #8
  3b19fe:	aa06      	add	r2, sp, #24
  3b1a00:	447b      	add	r3, pc
  3b1a02:	1c0d      	adds	r5, r1, #0
  3b1a04:	191c      	adds	r4, r3, r4
  3b1a06:	ca02      	ldmia	r2!, {r1}
  3b1a08:	340c      	adds	r4, #12
  3b1a0a:	1c06      	adds	r6, r0, #0
  3b1a0c:	1c20      	adds	r0, r4, #0
  3b1a0e:	9201      	str	r2, [sp, #4]
  3b1a10:	f6cc eed0 	blx	27e7b4 <_stack+0x1fe7b4>
  3b1a14:	1c30      	adds	r0, r6, #0
  3b1a16:	1c29      	adds	r1, r5, #0
  3b1a18:	1c22      	adds	r2, r4, #0
  3b1a1a:	2301      	movs	r3, #1
  3b1a1c:	f7ff ffdc 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  3b1a20:	b002      	add	sp, #8
  3b1a22:	bc70      	pop	{r4, r5, r6}
  3b1a24:	bc08      	pop	{r3}
  3b1a26:	b002      	add	sp, #8
  3b1a28:	4718      	bx	r3
  3b1a2a:	46c0      	nop			(mov r8, r8)
  3b1a2c:	002c2184 	.word	0x002c2184
  3b1a30:	00468838 	.word	0x00468838
