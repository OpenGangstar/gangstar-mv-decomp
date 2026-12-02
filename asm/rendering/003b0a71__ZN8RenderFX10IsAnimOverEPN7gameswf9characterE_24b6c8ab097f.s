/* _ZN8RenderFX10IsAnimOverEPN7gameswf9characterE
 * RenderFX::IsAnimOver(gameswf::character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65651
 * Address: 0x003b0a71  Size: 0x52
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65651
 * Status: analysis listing
 */

003b0a70 <_ZN8RenderFX10IsAnimOverEPN7gameswf9characterE>:
  3b0a70:	b570      	push	{r4, r5, r6, lr}
  3b0a72:	1e0c      	subs	r4, r1, #0
  3b0a74:	d006      	beq.n	3b0a84 <_ZN8RenderFX10IsAnimOverEPN7gameswf9characterE+0x14>
  3b0a76:	6823      	ldr	r3, [r4, #0]
  3b0a78:	1c20      	adds	r0, r4, #0
  3b0a7a:	2102      	movs	r1, #2
  3b0a7c:	689b      	ldr	r3, [r3, #8]
  3b0a7e:	4798      	blx	r3
  3b0a80:	2800      	cmp	r0, #0
  3b0a82:	d101      	bne.n	3b0a88 <_ZN8RenderFX10IsAnimOverEPN7gameswf9characterE+0x18>
  3b0a84:	2000      	movs	r0, #0
  3b0a86:	bd70      	pop	{r4, r5, r6, pc}
  3b0a88:	6823      	ldr	r3, [r4, #0]
  3b0a8a:	269c      	movs	r6, #156
  3b0a8c:	0076      	lsls	r6, r6, #1
  3b0a8e:	599b      	ldr	r3, [r3, r6]
  3b0a90:	1c20      	adds	r0, r4, #0
  3b0a92:	4798      	blx	r3
  3b0a94:	6823      	ldr	r3, [r4, #0]
  3b0a96:	259e      	movs	r5, #158
  3b0a98:	006d      	lsls	r5, r5, #1
  3b0a9a:	595b      	ldr	r3, [r3, r5]
  3b0a9c:	1c20      	adds	r0, r4, #0
  3b0a9e:	4798      	blx	r3
  3b0aa0:	6823      	ldr	r3, [r4, #0]
  3b0aa2:	1c20      	adds	r0, r4, #0
  3b0aa4:	599b      	ldr	r3, [r3, r6]
  3b0aa6:	4798      	blx	r3
  3b0aa8:	6823      	ldr	r3, [r4, #0]
  3b0aaa:	1c06      	adds	r6, r0, #0
  3b0aac:	1c20      	adds	r0, r4, #0
  3b0aae:	595b      	ldr	r3, [r3, r5]
  3b0ab0:	4798      	blx	r3
  3b0ab2:	1e43      	subs	r3, r0, #1
  3b0ab4:	0fda      	lsrs	r2, r3, #31
  3b0ab6:	17f0      	asrs	r0, r6, #31
  3b0ab8:	429e      	cmp	r6, r3
  3b0aba:	4150      	adcs	r0, r2
  3b0abc:	0600      	lsls	r0, r0, #24
  3b0abe:	0e00      	lsrs	r0, r0, #24
  3b0ac0:	e7e1      	b.n	3b0a86 <_ZN8RenderFX10IsAnimOverEPN7gameswf9characterE+0x16>
