/* _ZN7ASpriteD1Ev
 * ASprite::~ASprite()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51356
 * Address: 0x00363e91  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51356
 * Status: analysis listing
 */

00363e90 <_ZN7ASpriteD1Ev>:
  363e90:	b510      	push	{r4, lr}
  363e92:	4b10      	ldr	r3, [pc, #64]	(363ed4 <_ZN7ASpriteD1Ev+0x44>)
  363e94:	4a10      	ldr	r2, [pc, #64]	(363ed8 <_ZN7ASpriteD1Ev+0x48>)
  363e96:	1c04      	adds	r4, r0, #0
  363e98:	447b      	add	r3, pc
  363e9a:	589a      	ldr	r2, [r3, r2]
  363e9c:	68c3      	ldr	r3, [r0, #12]
  363e9e:	3208      	adds	r2, #8
  363ea0:	6002      	str	r2, [r0, #0]
  363ea2:	2b00      	cmp	r3, #0
  363ea4:	d00c      	beq.n	363ec0 <_ZN7ASpriteD1Ev+0x30>
  363ea6:	f71e fac3 	bl	282430 <_Z17GetTextureManagerv>
  363eaa:	1c21      	adds	r1, r4, #0
  363eac:	310c      	adds	r1, #12
  363eae:	f756 ff1d 	bl	2bacec <_ZN6glitch5video15CTextureManager13removeTextureERN5boost13intrusive_ptrINS0_8ITextureEEE>
  363eb2:	68e0      	ldr	r0, [r4, #12]
  363eb4:	2300      	movs	r3, #0
  363eb6:	60e3      	str	r3, [r4, #12]
  363eb8:	2800      	cmp	r0, #0
  363eba:	d001      	beq.n	363ec0 <_ZN7ASpriteD1Ev+0x30>
  363ebc:	f71e f916 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  363ec0:	1c20      	adds	r0, r4, #0
  363ec2:	f7ff fe11 	bl	363ae8 <_ZN7ASprite9_erasePtrEv>
  363ec6:	68e0      	ldr	r0, [r4, #12]
  363ec8:	2800      	cmp	r0, #0
  363eca:	d001      	beq.n	363ed0 <_ZN7ASpriteD1Ev+0x40>
  363ecc:	f71e f90e 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  363ed0:	1c20      	adds	r0, r4, #0
  363ed2:	bd10      	pop	{r4, pc}
  363ed4:	0030fcec 	.word	0x0030fcec
  363ed8:	00000b08 	.word	0x00000b08
