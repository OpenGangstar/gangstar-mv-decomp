/* _ZlsI16CollisionBodyDefER15WriteFileStreamS2_RKT_
 * WriteFileStream& operator<< <CollisionBodyDef>(WriteFileStream&, CollisionBodyDef const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47677
 * Address: 0x0028f075  Size: 0x104
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47677
 * Status: analysis listing
 */

0028f074 <_ZlsI16CollisionBodyDefER15WriteFileStreamS2_RKT_>:
  28f074:	b5f0      	push	{r4, r5, r6, r7, lr}
  28f076:	4647      	mov	r7, r8
  28f078:	b480      	push	{r7}
  28f07a:	b082      	sub	sp, #8
  28f07c:	1c0c      	adds	r4, r1, #0
  28f07e:	3128      	adds	r1, #40
  28f080:	1c05      	adds	r5, r0, #0
  28f082:	f7ff fee1 	bl	28ee48 <_ZlsIfER15WriteFileStreamS1_RKT_>
  28f086:	1c21      	adds	r1, r4, #0
  28f088:	3120      	adds	r1, #32
  28f08a:	f7ff fedd 	bl	28ee48 <_ZlsIfER15WriteFileStreamS1_RKT_>
  28f08e:	1c21      	adds	r1, r4, #0
  28f090:	3124      	adds	r1, #36
  28f092:	f7ff fed9 	bl	28ee48 <_ZlsIfER15WriteFileStreamS1_RKT_>
  28f096:	69e3      	ldr	r3, [r4, #28]
  28f098:	466e      	mov	r6, sp
  28f09a:	3607      	adds	r6, #7
  28f09c:	1e5a      	subs	r2, r3, #1
  28f09e:	4193      	sbcs	r3, r2
  28f0a0:	7033      	strb	r3, [r6, #0]
  28f0a2:	1c28      	adds	r0, r5, #0
  28f0a4:	1c31      	adds	r1, r6, #0
  28f0a6:	f7ff fdf7 	bl	28ec98 <_ZlsIbER15WriteFileStreamS1_RKT_>
  28f0aa:	7833      	ldrb	r3, [r6, #0]
  28f0ac:	2b00      	cmp	r3, #0
  28f0ae:	d12c      	bne.n	28f10a <_ZlsI16CollisionBodyDefER15WriteFileStreamS2_RKT_+0x96>
  28f0b0:	6ba3      	ldr	r3, [r4, #56]
  28f0b2:	466e      	mov	r6, sp
  28f0b4:	3606      	adds	r6, #6
  28f0b6:	1e5a      	subs	r2, r3, #1
  28f0b8:	4193      	sbcs	r3, r2
  28f0ba:	7033      	strb	r3, [r6, #0]
  28f0bc:	1c28      	adds	r0, r5, #0
  28f0be:	1c31      	adds	r1, r6, #0
  28f0c0:	f7ff fdea 	bl	28ec98 <_ZlsIbER15WriteFileStreamS1_RKT_>
  28f0c4:	7833      	ldrb	r3, [r6, #0]
  28f0c6:	2b00      	cmp	r3, #0
  28f0c8:	d01a      	beq.n	28f100 <_ZlsI16CollisionBodyDefER15WriteFileStreamS2_RKT_+0x8c>
  28f0ca:	4669      	mov	r1, sp
  28f0cc:	2300      	movs	r3, #0
  28f0ce:	3105      	adds	r1, #5
  28f0d0:	700b      	strb	r3, [r1, #0]
  28f0d2:	6ba6      	ldr	r6, [r4, #56]
  28f0d4:	6873      	ldr	r3, [r6, #4]
  28f0d6:	2b00      	cmp	r3, #0
  28f0d8:	d01c      	beq.n	28f114 <_ZlsI16CollisionBodyDefER15WriteFileStreamS2_RKT_+0xa0>
  28f0da:	2b01      	cmp	r3, #1
  28f0dc:	d02d      	beq.n	28f13a <_ZlsI16CollisionBodyDefER15WriteFileStreamS2_RKT_+0xc6>
  28f0de:	1c31      	adds	r1, r6, #0
  28f0e0:	3114      	adds	r1, #20
  28f0e2:	1c28      	adds	r0, r5, #0
  28f0e4:	f7ff feb0 	bl	28ee48 <_ZlsIfER15WriteFileStreamS1_RKT_>
  28f0e8:	6ba1      	ldr	r1, [r4, #56]
  28f0ea:	3110      	adds	r1, #16
  28f0ec:	f7ff feac 	bl	28ee48 <_ZlsIfER15WriteFileStreamS1_RKT_>
  28f0f0:	6ba1      	ldr	r1, [r4, #56]
  28f0f2:	311a      	adds	r1, #26
  28f0f4:	f7ff ff90 	bl	28f018 <_ZlsItER15WriteFileStreamS1_RKT_>
  28f0f8:	6ba1      	ldr	r1, [r4, #56]
  28f0fa:	311c      	adds	r1, #28
  28f0fc:	f7ff ff8c 	bl	28f018 <_ZlsItER15WriteFileStreamS1_RKT_>
  28f100:	b002      	add	sp, #8
  28f102:	1c28      	adds	r0, r5, #0
  28f104:	bc04      	pop	{r2}
  28f106:	4690      	mov	r8, r2
  28f108:	bdf0      	pop	{r4, r5, r6, r7, pc}
  28f10a:	69e1      	ldr	r1, [r4, #28]
  28f10c:	1c28      	adds	r0, r5, #0
  28f10e:	f7ff fed3 	bl	28eeb8 <_ZlsI13Box2DUserInfoER15WriteFileStreamS2_RKT_>
  28f112:	e7cd      	b.n	28f0b0 <_ZlsI16CollisionBodyDefER15WriteFileStreamS2_RKT_+0x3c>
  28f114:	2301      	movs	r3, #1
  28f116:	700b      	strb	r3, [r1, #0]
  28f118:	1c28      	adds	r0, r5, #0
  28f11a:	f7ff ff51 	bl	28efc0 <_ZlsIhER15WriteFileStreamS1_RKT_>
  28f11e:	1c31      	adds	r1, r6, #0
  28f120:	3128      	adds	r1, #40
  28f122:	f7ff fe91 	bl	28ee48 <_ZlsIfER15WriteFileStreamS1_RKT_>
  28f126:	1c31      	adds	r1, r6, #0
  28f128:	3120      	adds	r1, #32
  28f12a:	f7ff fe8d 	bl	28ee48 <_ZlsIfER15WriteFileStreamS1_RKT_>
  28f12e:	1c31      	adds	r1, r6, #0
  28f130:	3124      	adds	r1, #36
  28f132:	f7ff fe89 	bl	28ee48 <_ZlsIfER15WriteFileStreamS1_RKT_>
  28f136:	6ba6      	ldr	r6, [r4, #56]
  28f138:	e7d1      	b.n	28f0de <_ZlsI16CollisionBodyDefER15WriteFileStreamS2_RKT_+0x6a>
  28f13a:	2302      	movs	r3, #2
  28f13c:	700b      	strb	r3, [r1, #0]
  28f13e:	1c28      	adds	r0, r5, #0
  28f140:	f7ff ff3e 	bl	28efc0 <_ZlsIhER15WriteFileStreamS1_RKT_>
  28f144:	1c31      	adds	r1, r6, #0
  28f146:	3140      	adds	r1, #64
  28f148:	f7ff ff4a 	bl	28efe0 <_ZlsIiER15WriteFileStreamS1_RKT_>
  28f14c:	6c33      	ldr	r3, [r6, #64]
  28f14e:	2700      	movs	r7, #0
  28f150:	2b00      	cmp	r3, #0
  28f152:	dd0f      	ble.n	28f174 <_ZlsI16CollisionBodyDefER15WriteFileStreamS2_RKT_+0x100>
  28f154:	1d3b      	adds	r3, r7, #4
  28f156:	00db      	lsls	r3, r3, #3
  28f158:	199b      	adds	r3, r3, r6
  28f15a:	4698      	mov	r8, r3
  28f15c:	1c19      	adds	r1, r3, #0
  28f15e:	1c28      	adds	r0, r5, #0
  28f160:	f7ff fe72 	bl	28ee48 <_ZlsIfER15WriteFileStreamS1_RKT_>
  28f164:	4641      	mov	r1, r8
  28f166:	3104      	adds	r1, #4
  28f168:	f7ff fe6e 	bl	28ee48 <_ZlsIfER15WriteFileStreamS1_RKT_>
  28f16c:	6c33      	ldr	r3, [r6, #64]
  28f16e:	3701      	adds	r7, #1
  28f170:	42bb      	cmp	r3, r7
  28f172:	dcef      	bgt.n	28f154 <_ZlsI16CollisionBodyDefER15WriteFileStreamS2_RKT_+0xe0>
  28f174:	6ba6      	ldr	r6, [r4, #56]
  28f176:	e7b2      	b.n	28f0de <_ZlsI16CollisionBodyDefER15WriteFileStreamS2_RKT_+0x6a>
