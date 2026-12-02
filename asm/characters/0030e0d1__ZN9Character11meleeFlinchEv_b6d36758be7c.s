/* _ZN9Character11meleeFlinchEv
 * Character::meleeFlinch()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55832
 * Address: 0x0030e0d1  Size: 0xb0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55832
 * Status: analysis listing
 */

0030e0d0 <_ZN9Character11meleeFlinchEv>:
  30e0d0:	b5f0      	push	{r4, r5, r6, r7, lr}
  30e0d2:	23b5      	movs	r3, #181
  30e0d4:	00db      	lsls	r3, r3, #3
  30e0d6:	4c27      	ldr	r4, [pc, #156]	(30e174 <_ZN9Character11meleeFlinchEv+0xa4>)
  30e0d8:	5cc3      	ldrb	r3, [r0, r3]
  30e0da:	b085      	sub	sp, #20
  30e0dc:	447c      	add	r4, pc
  30e0de:	1c05      	adds	r5, r0, #0
  30e0e0:	2b00      	cmp	r3, #0
  30e0e2:	d001      	beq.n	30e0e8 <_ZN9Character11meleeFlinchEv+0x18>
  30e0e4:	b005      	add	sp, #20
  30e0e6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30e0e8:	1c06      	adds	r6, r0, #0
  30e0ea:	362c      	adds	r6, #44
  30e0ec:	1c30      	adds	r0, r6, #0
  30e0ee:	2167      	movs	r1, #103
  30e0f0:	f027 fa92 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30e0f4:	2800      	cmp	r0, #0
  30e0f6:	d12f      	bne.n	30e158 <_ZN9Character11meleeFlinchEv+0x88>
  30e0f8:	4b1f      	ldr	r3, [pc, #124]	(30e178 <_ZN9Character11meleeFlinchEv+0xa8>)
  30e0fa:	58eb      	ldr	r3, [r5, r3]
  30e0fc:	2288      	movs	r2, #136
  30e0fe:	4f1e      	ldr	r7, [pc, #120]	(30e178 <_ZN9Character11meleeFlinchEv+0xa8>)
  30e100:	00d2      	lsls	r2, r2, #3
  30e102:	50ab      	str	r3, [r5, r2]
  30e104:	f791 f8a2 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30e108:	59eb      	ldr	r3, [r5, r7]
  30e10a:	1c31      	adds	r1, r6, #0
  30e10c:	2267      	movs	r2, #103
  30e10e:	3368      	adds	r3, #104
  30e110:	9300      	str	r3, [sp, #0]
  30e112:	1c33      	adds	r3, r6, #0
  30e114:	f021 fe90 	bl	32fe38 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  30e118:	f791 f898 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30e11c:	1c31      	adds	r1, r6, #0
  30e11e:	2267      	movs	r2, #103
  30e120:	f021 fe6e 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  30e124:	2800      	cmp	r0, #0
  30e126:	dddd      	ble.n	30e0e4 <_ZN9Character11meleeFlinchEv+0x14>
  30e128:	2101      	movs	r1, #1
  30e12a:	9100      	str	r1, [sp, #0]
  30e12c:	217d      	movs	r1, #125
  30e12e:	9101      	str	r1, [sp, #4]
  30e130:	4912      	ldr	r1, [pc, #72]	(30e17c <_ZN9Character11meleeFlinchEv+0xac>)
  30e132:	682a      	ldr	r2, [r5, #0]
  30e134:	23c4      	movs	r3, #196
  30e136:	5861      	ldr	r1, [r4, r1]
  30e138:	005b      	lsls	r3, r3, #1
  30e13a:	1c28      	adds	r0, r5, #0
  30e13c:	9102      	str	r1, [sp, #8]
  30e13e:	58d4      	ldr	r4, [r2, r3]
  30e140:	22fe      	movs	r2, #254
  30e142:	2300      	movs	r3, #0
  30e144:	2167      	movs	r1, #103
  30e146:	0592      	lsls	r2, r2, #22
  30e148:	47a0      	blx	r4
  30e14a:	59eb      	ldr	r3, [r5, r7]
  30e14c:	2b02      	cmp	r3, #2
  30e14e:	d1c9      	bne.n	30e0e4 <_ZN9Character11meleeFlinchEv+0x14>
  30e150:	1c28      	adds	r0, r5, #0
  30e152:	f7ff fa97 	bl	30d684 <_ZN9Character8fallDownEv>
  30e156:	e7c5      	b.n	30e0e4 <_ZN9Character11meleeFlinchEv+0x14>
  30e158:	1c30      	adds	r0, r6, #0
  30e15a:	f026 fd35 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  30e15e:	2800      	cmp	r0, #0
  30e160:	d1ca      	bne.n	30e0f8 <_ZN9Character11meleeFlinchEv+0x28>
  30e162:	4b05      	ldr	r3, [pc, #20]	(30e178 <_ZN9Character11meleeFlinchEv+0xa8>)
  30e164:	2288      	movs	r2, #136
  30e166:	00d2      	lsls	r2, r2, #3
  30e168:	58eb      	ldr	r3, [r5, r3]
  30e16a:	58aa      	ldr	r2, [r5, r2]
  30e16c:	4293      	cmp	r3, r2
  30e16e:	d1c5      	bne.n	30e0fc <_ZN9Character11meleeFlinchEv+0x2c>
  30e170:	e7b8      	b.n	30e0e4 <_ZN9Character11meleeFlinchEv+0x14>
  30e172:	46c0      	nop			(mov r8, r8)
  30e174:	00365aa8 	.word	0x00365aa8
  30e178:	0000043c 	.word	0x0000043c
  30e17c:	000022e0 	.word	0x000022e0
