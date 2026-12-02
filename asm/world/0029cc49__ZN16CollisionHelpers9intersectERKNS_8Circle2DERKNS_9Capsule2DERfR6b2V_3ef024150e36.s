/* _ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2
 * CollisionHelpers::intersect(CollisionHelpers::Circle2D const&, CollisionHelpers::Capsule2D const&, float&, b2Vec2&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62862
 * Address: 0x0029cc49  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: CollisionHelpers.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62862
 * Status: analysis listing
 */

0029cc48 <_ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2>:
  29cc48:	b5f0      	push	{r4, r5, r6, r7, lr}
  29cc4a:	4647      	mov	r7, r8
  29cc4c:	b480      	push	{r7}
  29cc4e:	1c06      	adds	r6, r0, #0
  29cc50:	b08a      	sub	sp, #40
  29cc52:	6948      	ldr	r0, [r1, #20]
  29cc54:	1c0c      	adds	r4, r1, #0
  29cc56:	68f1      	ldr	r1, [r6, #12]
  29cc58:	1c17      	adds	r7, r2, #0
  29cc5a:	4698      	mov	r8, r3
  29cc5c:	f7e2 e9be 	blx	27efdc <_stack+0x1fefdc>
  29cc60:	4d10      	ldr	r5, [pc, #64]	(29cca4 <_ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2+0x5c>)
  29cc62:	4a11      	ldr	r2, [pc, #68]	(29cca8 <_ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2+0x60>)
  29cc64:	ab06      	add	r3, sp, #24
  29cc66:	447d      	add	r5, pc
  29cc68:	58aa      	ldr	r2, [r5, r2]
  29cc6a:	60d8      	str	r0, [r3, #12]
  29cc6c:	a901      	add	r1, sp, #4
  29cc6e:	3208      	adds	r2, #8
  29cc70:	9206      	str	r2, [sp, #24]
  29cc72:	6872      	ldr	r2, [r6, #4]
  29cc74:	1c18      	adds	r0, r3, #0
  29cc76:	605a      	str	r2, [r3, #4]
  29cc78:	68b2      	ldr	r2, [r6, #8]
  29cc7a:	609a      	str	r2, [r3, #8]
  29cc7c:	4a0b      	ldr	r2, [pc, #44]	(29ccac <_ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2+0x64>)
  29cc7e:	4643      	mov	r3, r8
  29cc80:	58aa      	ldr	r2, [r5, r2]
  29cc82:	3208      	adds	r2, #8
  29cc84:	9201      	str	r2, [sp, #4]
  29cc86:	6862      	ldr	r2, [r4, #4]
  29cc88:	604a      	str	r2, [r1, #4]
  29cc8a:	68a2      	ldr	r2, [r4, #8]
  29cc8c:	608a      	str	r2, [r1, #8]
  29cc8e:	68e2      	ldr	r2, [r4, #12]
  29cc90:	60ca      	str	r2, [r1, #12]
  29cc92:	6922      	ldr	r2, [r4, #16]
  29cc94:	610a      	str	r2, [r1, #16]
  29cc96:	1c3a      	adds	r2, r7, #0
  29cc98:	f7ff ffa0 	bl	29cbdc <_ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Segment2DERfR6b2Vec2>
  29cc9c:	b00a      	add	sp, #40
  29cc9e:	bc04      	pop	{r2}
  29cca0:	4690      	mov	r8, r2
  29cca2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29cca4:	003d6f1e 	.word	0x003d6f1e
  29cca8:	00001a58 	.word	0x00001a58
  29ccac:	00001010 	.word	0x00001010
