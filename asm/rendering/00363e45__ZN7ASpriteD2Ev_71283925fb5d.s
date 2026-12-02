/* _ZN7ASpriteD2Ev
 * ASprite::~ASprite()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59952
 * Address: 0x00363e45  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59952
 * Status: analysis listing
 */

00363e44 <_ZN7ASpriteD2Ev>:
  363e44:	b510      	push	{r4, lr}
  363e46:	4b10      	ldr	r3, [pc, #64]	(363e88 <_ZN7ASpriteD2Ev+0x44>)
  363e48:	4a10      	ldr	r2, [pc, #64]	(363e8c <_ZN7ASpriteD2Ev+0x48>)
  363e4a:	1c04      	adds	r4, r0, #0
  363e4c:	447b      	add	r3, pc
  363e4e:	589a      	ldr	r2, [r3, r2]
  363e50:	68c3      	ldr	r3, [r0, #12]
  363e52:	3208      	adds	r2, #8
  363e54:	6002      	str	r2, [r0, #0]
  363e56:	2b00      	cmp	r3, #0
  363e58:	d00c      	beq.n	363e74 <_ZN7ASpriteD2Ev+0x30>
  363e5a:	f71e fae9 	bl	282430 <_Z17GetTextureManagerv>
  363e5e:	1c21      	adds	r1, r4, #0
  363e60:	310c      	adds	r1, #12
  363e62:	f756 ff43 	bl	2bacec <_ZN6glitch5video15CTextureManager13removeTextureERN5boost13intrusive_ptrINS0_8ITextureEEE>
  363e66:	68e0      	ldr	r0, [r4, #12]
  363e68:	2300      	movs	r3, #0
  363e6a:	60e3      	str	r3, [r4, #12]
  363e6c:	2800      	cmp	r0, #0
  363e6e:	d001      	beq.n	363e74 <_ZN7ASpriteD2Ev+0x30>
  363e70:	f71e f93c 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  363e74:	1c20      	adds	r0, r4, #0
  363e76:	f7ff fe37 	bl	363ae8 <_ZN7ASprite9_erasePtrEv>
  363e7a:	68e0      	ldr	r0, [r4, #12]
  363e7c:	2800      	cmp	r0, #0
  363e7e:	d001      	beq.n	363e84 <_ZN7ASpriteD2Ev+0x40>
  363e80:	f71e f934 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  363e84:	1c20      	adds	r0, r4, #0
  363e86:	bd10      	pop	{r4, pc}
  363e88:	0030fd38 	.word	0x0030fd38
  363e8c:	00000b08 	.word	0x00000b08
