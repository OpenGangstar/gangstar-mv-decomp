/* _ZN11MenuManager16formatMenuFXTextEPN7gameswf9characterEPKcz
 * MenuManager::formatMenuFXText(gameswf::character*, char const*, ...)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48023
 * Address: 0x00354b69  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48023
 * Status: analysis listing
 */

00354b68 <_ZN11MenuManager16formatMenuFXTextEPN7gameswf9characterEPKcz>:
  354b68:	b40c      	push	{r2, r3}
  354b6a:	b5f0      	push	{r4, r5, r6, r7, lr}
  354b6c:	b083      	sub	sp, #12
  354b6e:	ab08      	add	r3, sp, #32
  354b70:	cb04      	ldmia	r3!, {r2}
  354b72:	4c1c      	ldr	r4, [pc, #112]	(354be4 <_ZN11MenuManager16formatMenuFXTextEPN7gameswf9characterEPKcz+0x7c>)
  354b74:	1c05      	adds	r5, r0, #0
  354b76:	9208      	str	r2, [sp, #32]
  354b78:	22ec      	movs	r2, #236
  354b7a:	9301      	str	r3, [sp, #4]
  354b7c:	0052      	lsls	r2, r2, #1
  354b7e:	5c82      	ldrb	r2, [r0, r2]
  354b80:	447c      	add	r4, pc
  354b82:	1c0e      	adds	r6, r1, #0
  354b84:	2a00      	cmp	r2, #0
  354b86:	d109      	bne.n	354b9c <_ZN11MenuManager16formatMenuFXTextEPN7gameswf9characterEPKcz+0x34>
  354b88:	22b4      	movs	r2, #180
  354b8a:	5880      	ldr	r0, [r0, r2]
  354b8c:	9a08      	ldr	r2, [sp, #32]
  354b8e:	f05c ff91 	bl	3b1ab4 <_ZN8RenderFX10FormatTextEPN7gameswf9characterEPKcz>
  354b92:	b003      	add	sp, #12
  354b94:	bcf0      	pop	{r4, r5, r6, r7}
  354b96:	bc08      	pop	{r3}
  354b98:	b002      	add	sp, #8
  354b9a:	4718      	bx	r3
  354b9c:	4f12      	ldr	r7, [pc, #72]	(354be8 <_ZN11MenuManager16formatMenuFXTextEPN7gameswf9characterEPKcz+0x80>)
  354b9e:	2300      	movs	r3, #0
  354ba0:	19e7      	adds	r7, r4, r7
  354ba2:	723b      	strb	r3, [r7, #8]
  354ba4:	3708      	adds	r7, #8
  354ba6:	1c38      	adds	r0, r7, #0
  354ba8:	f729 ec72 	blx	27e490 <_stack+0x1fe490>
  354bac:	490f      	ldr	r1, [pc, #60]	(354bec <_ZN11MenuManager16formatMenuFXTextEPN7gameswf9characterEPKcz+0x84>)
  354bae:	2213      	movs	r2, #19
  354bb0:	1838      	adds	r0, r7, r0
  354bb2:	1861      	adds	r1, r4, r1
  354bb4:	f72a e87a 	blx	27ecac <_stack+0x1fecac>
  354bb8:	9908      	ldr	r1, [sp, #32]
  354bba:	1c38      	adds	r0, r7, #0
  354bbc:	f72a eaec 	blx	27f198 <_stack+0x1ff198>
  354bc0:	1c38      	adds	r0, r7, #0
  354bc2:	f729 ec66 	blx	27e490 <_stack+0x1fe490>
  354bc6:	490a      	ldr	r1, [pc, #40]	(354bf0 <_ZN11MenuManager16formatMenuFXTextEPN7gameswf9characterEPKcz+0x88>)
  354bc8:	1838      	adds	r0, r7, r0
  354bca:	2208      	movs	r2, #8
  354bcc:	1861      	adds	r1, r4, r1
  354bce:	f72a e86e 	blx	27ecac <_stack+0x1fecac>
  354bd2:	23b4      	movs	r3, #180
  354bd4:	58e8      	ldr	r0, [r5, r3]
  354bd6:	1c31      	adds	r1, r6, #0
  354bd8:	1c3a      	adds	r2, r7, #0
  354bda:	9b01      	ldr	r3, [sp, #4]
  354bdc:	f05c ff4a 	bl	3b1a74 <_ZN8RenderFX10FormatHTMLEPN7gameswf9characterEPKcz>
  354be0:	e7d7      	b.n	354b92 <_ZN11MenuManager16formatMenuFXTextEPN7gameswf9characterEPKcz+0x2a>
  354be2:	46c0      	nop			(mov r8, r8)
  354be4:	0031f004 	.word	0x0031f004
  354be8:	004343b4 	.word	0x004343b4
  354bec:	fff4f4c4 	.word	0xfff4f4c4
  354bf0:	fff4f4ec 	.word	0xfff4f4ec
