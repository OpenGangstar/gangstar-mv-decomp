/* _ZNK5Radio6draw2dEv
 * Radio::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55368
 * Address: 0x002bcdfd  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: Radio.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55368
 * Status: analysis listing
 */

002bcdfc <_ZNK5Radio6draw2dEv>:
  2bcdfc:	b510      	push	{r4, lr}
  2bcdfe:	68c2      	ldr	r2, [r0, #12]
  2bce00:	2301      	movs	r3, #1
  2bce02:	b082      	sub	sp, #8
  2bce04:	1c04      	adds	r4, r0, #0
  2bce06:	421a      	tst	r2, r3
  2bce08:	d007      	beq.n	2bce1a <_ZNK5Radio6draw2dEv+0x1e>
  2bce0a:	6f42      	ldr	r2, [r0, #116]
  2bce0c:	421a      	tst	r2, r3
  2bce0e:	d106      	bne.n	2bce1e <_ZNK5Radio6draw2dEv+0x22>
  2bce10:	f001 ff9a 	bl	2bed48 <_ZNK11SwipeButton6draw2dEv>
  2bce14:	6de0      	ldr	r0, [r4, #92]
  2bce16:	f0a6 f9f3 	bl	363200 <_ZN10AnimObject4DrawEv>
  2bce1a:	b002      	add	sp, #8
  2bce1c:	bd10      	pop	{r4, pc}
  2bce1e:	6ac0      	ldr	r0, [r0, #44]
  2bce20:	2300      	movs	r3, #0
  2bce22:	6ee1      	ldr	r1, [r4, #108]
  2bce24:	2200      	movs	r2, #0
  2bce26:	9300      	str	r3, [sp, #0]
  2bce28:	f0a7 fccc 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2bce2c:	e7f5      	b.n	2bce1a <_ZNK5Radio6draw2dEv+0x1e>
