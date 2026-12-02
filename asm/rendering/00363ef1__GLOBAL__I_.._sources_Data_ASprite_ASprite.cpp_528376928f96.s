/* _GLOBAL__I_.._sources_Data_ASprite_ASprite.cpp
 * global constructors keyed to .._sources_Data_ASprite_ASprite.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15891
 * Address: 0x00363ef1  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:ASprite.cpp
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: (15833, 'ASprite.cpp')
 * Alias local source evidence: [(15833, 'ASprite.cpp')]
 * Alias symbol indices: 15891
 * Status: analysis listing
 */

00363ef0 <_GLOBAL__I_.._sources_Data_ASprite_ASprite.cpp>:
  363ef0:	b510      	push	{r4, lr}
  363ef2:	4b0d      	ldr	r3, [pc, #52]	(363f28 <_GLOBAL__I_.._sources_Data_ASprite_ASprite.cpp+0x38>)
  363ef4:	4a0d      	ldr	r2, [pc, #52]	(363f2c <_GLOBAL__I_.._sources_Data_ASprite_ASprite.cpp+0x3c>)
  363ef6:	21fc      	movs	r1, #252
  363ef8:	447b      	add	r3, pc
  363efa:	189a      	adds	r2, r3, r2
  363efc:	0589      	lsls	r1, r1, #22
  363efe:	6011      	str	r1, [r2, #0]
  363f00:	6051      	str	r1, [r2, #4]
  363f02:	6091      	str	r1, [r2, #8]
  363f04:	4a0a      	ldr	r2, [pc, #40]	(363f30 <_GLOBAL__I_.._sources_Data_ASprite_ASprite.cpp+0x40>)
  363f06:	2100      	movs	r1, #0
  363f08:	589c      	ldr	r4, [r3, r2]
  363f0a:	2240      	movs	r2, #64
  363f0c:	1c20      	adds	r0, r4, #0
  363f0e:	f71a ed24 	blx	27e958 <_stack+0x1fe958>
  363f12:	23fe      	movs	r3, #254
  363f14:	059b      	lsls	r3, r3, #22
  363f16:	6023      	str	r3, [r4, #0]
  363f18:	6163      	str	r3, [r4, #20]
  363f1a:	62a3      	str	r3, [r4, #40]
  363f1c:	63e3      	str	r3, [r4, #60]
  363f1e:	2201      	movs	r2, #1
  363f20:	2340      	movs	r3, #64
  363f22:	54e2      	strb	r2, [r4, r3]
  363f24:	bd10      	pop	{r4, pc}
  363f26:	46c0      	nop			(mov r8, r8)
  363f28:	0030fc8c 	.word	0x0030fc8c
  363f2c:	00434eec 	.word	0x00434eec
  363f30:	00001020 	.word	0x00001020
