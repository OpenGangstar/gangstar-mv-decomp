/* _ZN8RenderFX9SendEventERNS_5EventE
 * RenderFX::SendEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65015
 * Address: 0x003b3a71  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65015
 * Status: analysis listing
 */

003b3a70 <_ZN8RenderFX9SendEventERNS_5EventE>:
  3b3a70:	b570      	push	{r4, r5, r6, lr}
  3b3a72:	23fc      	movs	r3, #252
  3b3a74:	1c06      	adds	r6, r0, #0
  3b3a76:	58c0      	ldr	r0, [r0, r3]
  3b3a78:	b082      	sub	sp, #8
  3b3a7a:	1c0d      	adds	r5, r1, #0
  3b3a7c:	6803      	ldr	r3, [r0, #0]
  3b3a7e:	4c1b      	ldr	r4, [pc, #108]	(3b3aec <_ZN8RenderFX9SendEventERNS_5EventE+0x7c>)
  3b3a80:	681b      	ldr	r3, [r3, #0]
  3b3a82:	4798      	blx	r3
  3b3a84:	2324      	movs	r3, #36
  3b3a86:	5ceb      	ldrb	r3, [r5, r3]
  3b3a88:	447c      	add	r4, pc
  3b3a8a:	2b00      	cmp	r3, #0
  3b3a8c:	d102      	bne.n	3b3a94 <_ZN8RenderFX9SendEventERNS_5EventE+0x24>
  3b3a8e:	68ab      	ldr	r3, [r5, #8]
  3b3a90:	2b0b      	cmp	r3, #11
  3b3a92:	d901      	bls.n	3b3a98 <_ZN8RenderFX9SendEventERNS_5EventE+0x28>
  3b3a94:	b002      	add	sp, #8
  3b3a96:	bd70      	pop	{r4, r5, r6, pc}
  3b3a98:	4a15      	ldr	r2, [pc, #84]	(3b3af0 <_ZN8RenderFX9SendEventERNS_5EventE+0x80>)
  3b3a9a:	009b      	lsls	r3, r3, #2
  3b3a9c:	18a2      	adds	r2, r4, r2
  3b3a9e:	58d3      	ldr	r3, [r2, r3]
  3b3aa0:	189a      	adds	r2, r3, r2
  3b3aa2:	4697      	mov	pc, r2
  3b3aa4:	6829      	ldr	r1, [r5, #0]
  3b3aa6:	4a13      	ldr	r2, [pc, #76]	(3b3af4 <_ZN8RenderFX9SendEventERNS_5EventE+0x84>)
  3b3aa8:	2300      	movs	r3, #0
  3b3aaa:	18a2      	adds	r2, r4, r2
  3b3aac:	1c30      	adds	r0, r6, #0
  3b3aae:	9300      	str	r3, [sp, #0]
  3b3ab0:	f7ff ff7e 	bl	3b39b0 <_ZN8RenderFX16InvokeASCallbackEPN7gameswf9characterEPKcPKNS0_8as_valueEi>
  3b3ab4:	e7ee      	b.n	3b3a94 <_ZN8RenderFX9SendEventERNS_5EventE+0x24>
  3b3ab6:	6829      	ldr	r1, [r5, #0]
  3b3ab8:	4a0f      	ldr	r2, [pc, #60]	(3b3af8 <_ZN8RenderFX9SendEventERNS_5EventE+0x88>)
  3b3aba:	e7f5      	b.n	3b3aa8 <_ZN8RenderFX9SendEventERNS_5EventE+0x38>
  3b3abc:	6829      	ldr	r1, [r5, #0]
  3b3abe:	4a0f      	ldr	r2, [pc, #60]	(3b3afc <_ZN8RenderFX9SendEventERNS_5EventE+0x8c>)
  3b3ac0:	e7f2      	b.n	3b3aa8 <_ZN8RenderFX9SendEventERNS_5EventE+0x38>
  3b3ac2:	6829      	ldr	r1, [r5, #0]
  3b3ac4:	4a0e      	ldr	r2, [pc, #56]	(3b3b00 <_ZN8RenderFX9SendEventERNS_5EventE+0x90>)
  3b3ac6:	e7ef      	b.n	3b3aa8 <_ZN8RenderFX9SendEventERNS_5EventE+0x38>
  3b3ac8:	6829      	ldr	r1, [r5, #0]
  3b3aca:	4a0e      	ldr	r2, [pc, #56]	(3b3b04 <_ZN8RenderFX9SendEventERNS_5EventE+0x94>)
  3b3acc:	e7ec      	b.n	3b3aa8 <_ZN8RenderFX9SendEventERNS_5EventE+0x38>
  3b3ace:	6829      	ldr	r1, [r5, #0]
  3b3ad0:	4a0d      	ldr	r2, [pc, #52]	(3b3b08 <_ZN8RenderFX9SendEventERNS_5EventE+0x98>)
  3b3ad2:	e7e9      	b.n	3b3aa8 <_ZN8RenderFX9SendEventERNS_5EventE+0x38>
  3b3ad4:	6829      	ldr	r1, [r5, #0]
  3b3ad6:	4a0d      	ldr	r2, [pc, #52]	(3b3b0c <_ZN8RenderFX9SendEventERNS_5EventE+0x9c>)
  3b3ad8:	e7e6      	b.n	3b3aa8 <_ZN8RenderFX9SendEventERNS_5EventE+0x38>
  3b3ada:	6829      	ldr	r1, [r5, #0]
  3b3adc:	4a0c      	ldr	r2, [pc, #48]	(3b3b10 <_ZN8RenderFX9SendEventERNS_5EventE+0xa0>)
  3b3ade:	e7e3      	b.n	3b3aa8 <_ZN8RenderFX9SendEventERNS_5EventE+0x38>
  3b3ae0:	6829      	ldr	r1, [r5, #0]
  3b3ae2:	4a0c      	ldr	r2, [pc, #48]	(3b3b14 <_ZN8RenderFX9SendEventERNS_5EventE+0xa4>)
  3b3ae4:	e7e0      	b.n	3b3aa8 <_ZN8RenderFX9SendEventERNS_5EventE+0x38>
  3b3ae6:	6829      	ldr	r1, [r5, #0]
  3b3ae8:	4a0b      	ldr	r2, [pc, #44]	(3b3b18 <_ZN8RenderFX9SendEventERNS_5EventE+0xa8>)
  3b3aea:	e7dd      	b.n	3b3aa8 <_ZN8RenderFX9SendEventERNS_5EventE+0x38>
  3b3aec:	002c00fc 	.word	0x002c00fc
  3b3af0:	fff543d8 	.word	0xfff543d8
  3b3af4:	fff538bc 	.word	0xfff538bc
  3b3af8:	fff538b0 	.word	0xfff538b0
  3b3afc:	fff54610 	.word	0xfff54610
  3b3b00:	fff54604 	.word	0xfff54604
  3b3b04:	fff538d0 	.word	0xfff538d0
  3b3b08:	fff538a4 	.word	0xfff538a4
  3b3b0c:	fff538c8 	.word	0xfff538c8
  3b3b10:	fff545f8 	.word	0xfff545f8
  3b3b14:	fff545e8 	.word	0xfff545e8
  3b3b18:	fff545dc 	.word	0xfff545dc
