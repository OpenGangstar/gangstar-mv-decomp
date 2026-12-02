/* _ZN8RenderFX10FormatTextEPKcS1_z
 * RenderFX::FormatText(char const*, char const*, ...)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 45960
 * Address: 0x003b1a35  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 45960
 * Status: analysis listing
 */

003b1a34 <_ZN8RenderFX10FormatTextEPKcS1_z>:
  3b1a34:	b40c      	push	{r2, r3}
  3b1a36:	b570      	push	{r4, r5, r6, lr}
  3b1a38:	4b0c      	ldr	r3, [pc, #48]	(3b1a6c <_ZN8RenderFX10FormatTextEPKcS1_z+0x38>)
  3b1a3a:	4c0d      	ldr	r4, [pc, #52]	(3b1a70 <_ZN8RenderFX10FormatTextEPKcS1_z+0x3c>)
  3b1a3c:	b082      	sub	sp, #8
  3b1a3e:	aa06      	add	r2, sp, #24
  3b1a40:	447b      	add	r3, pc
  3b1a42:	1c0d      	adds	r5, r1, #0
  3b1a44:	191c      	adds	r4, r3, r4
  3b1a46:	ca02      	ldmia	r2!, {r1}
  3b1a48:	340c      	adds	r4, #12
  3b1a4a:	1c06      	adds	r6, r0, #0
  3b1a4c:	1c20      	adds	r0, r4, #0
  3b1a4e:	9201      	str	r2, [sp, #4]
  3b1a50:	f6cc eeb0 	blx	27e7b4 <_stack+0x1fe7b4>
  3b1a54:	1c30      	adds	r0, r6, #0
  3b1a56:	1c29      	adds	r1, r5, #0
  3b1a58:	1c22      	adds	r2, r4, #0
  3b1a5a:	2300      	movs	r3, #0
  3b1a5c:	f7ff ffbc 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  3b1a60:	b002      	add	sp, #8
  3b1a62:	bc70      	pop	{r4, r5, r6}
  3b1a64:	bc08      	pop	{r3}
  3b1a66:	b002      	add	sp, #8
  3b1a68:	4718      	bx	r3
  3b1a6a:	46c0      	nop			(mov r8, r8)
  3b1a6c:	002c2144 	.word	0x002c2144
  3b1a70:	00468838 	.word	0x00468838
