/* _ZN11MenuManager13setMenuFXTextEPN7gameswf9characterEPKcbb
 * MenuManager::setMenuFXText(gameswf::character*, char const*, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54219
 * Address: 0x00354c21  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54219
 * Status: analysis listing
 */

00354c20 <_ZN11MenuManager13setMenuFXTextEPN7gameswf9characterEPKcbb>:
  354c20:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  354c22:	1c1d      	adds	r5, r3, #0
  354c24:	ab06      	add	r3, sp, #24
  354c26:	1c0e      	adds	r6, r1, #0
  354c28:	7819      	ldrb	r1, [r3, #0]
  354c2a:	23ec      	movs	r3, #236
  354c2c:	4c10      	ldr	r4, [pc, #64]	(354c70 <_ZN11MenuManager13setMenuFXTextEPN7gameswf9characterEPKcbb+0x50>)
  354c2e:	005b      	lsls	r3, r3, #1
  354c30:	5cc3      	ldrb	r3, [r0, r3]
  354c32:	46a4      	mov	ip, r4
  354c34:	44fc      	add	ip, pc
  354c36:	1c04      	adds	r4, r0, #0
  354c38:	2b00      	cmp	r3, #0
  354c3a:	d001      	beq.n	354c40 <_ZN11MenuManager13setMenuFXTextEPN7gameswf9characterEPKcbb+0x20>
  354c3c:	2900      	cmp	r1, #0
  354c3e:	d106      	bne.n	354c4e <_ZN11MenuManager13setMenuFXTextEPN7gameswf9characterEPKcbb+0x2e>
  354c40:	23b4      	movs	r3, #180
  354c42:	58e0      	ldr	r0, [r4, r3]
  354c44:	1c31      	adds	r1, r6, #0
  354c46:	1c2b      	adds	r3, r5, #0
  354c48:	f05c fe8c 	bl	3b1964 <_ZN8RenderFX7SetTextEPN7gameswf9characterEPKcb>
  354c4c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  354c4e:	4f09      	ldr	r7, [pc, #36]	(354c74 <_ZN11MenuManager13setMenuFXTextEPN7gameswf9characterEPKcbb+0x54>)
  354c50:	4909      	ldr	r1, [pc, #36]	(354c78 <_ZN11MenuManager13setMenuFXTextEPN7gameswf9characterEPKcbb+0x58>)
  354c52:	4467      	add	r7, ip
  354c54:	3708      	adds	r7, #8
  354c56:	4461      	add	r1, ip
  354c58:	1c38      	adds	r0, r7, #0
  354c5a:	f72a e942 	blx	27eee0 <_stack+0x1feee0>
  354c5e:	23b4      	movs	r3, #180
  354c60:	58e0      	ldr	r0, [r4, r3]
  354c62:	1c31      	adds	r1, r6, #0
  354c64:	1c3a      	adds	r2, r7, #0
  354c66:	1c2b      	adds	r3, r5, #0
  354c68:	f05c fe7c 	bl	3b1964 <_ZN8RenderFX7SetTextEPN7gameswf9characterEPKcb>
  354c6c:	e7ee      	b.n	354c4c <_ZN11MenuManager13setMenuFXTextEPN7gameswf9characterEPKcbb+0x2c>
  354c6e:	46c0      	nop			(mov r8, r8)
  354c70:	0031ef50 	.word	0x0031ef50
  354c74:	004347b4 	.word	0x004347b4
  354c78:	fff4f4d8 	.word	0xfff4f4d8
