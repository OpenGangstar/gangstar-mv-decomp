/* _ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Segment2DERfR6b2Vec2
 * CollisionHelpers::intersect(CollisionHelpers::Circle2D const&, CollisionHelpers::Segment2D const&, float&, b2Vec2&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60171
 * Address: 0x0029cbdd  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: CollisionHelpers.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60171
 * Status: analysis listing
 */

0029cbdc <_ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Segment2DERfR6b2Vec2>:
  29cbdc:	b5f0      	push	{r4, r5, r6, r7, lr}
  29cbde:	b083      	sub	sp, #12
  29cbe0:	1c17      	adds	r7, r2, #0
  29cbe2:	1c1d      	adds	r5, r3, #0
  29cbe4:	1d02      	adds	r2, r0, #4
  29cbe6:	1c04      	adds	r4, r0, #0
  29cbe8:	1c3b      	adds	r3, r7, #0
  29cbea:	4668      	mov	r0, sp
  29cbec:	f7ff fdd2 	bl	29c794 <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf>
  29cbf0:	9b00      	ldr	r3, [sp, #0]
  29cbf2:	602b      	str	r3, [r5, #0]
  29cbf4:	9b01      	ldr	r3, [sp, #4]
  29cbf6:	606b      	str	r3, [r5, #4]
  29cbf8:	68e1      	ldr	r1, [r4, #12]
  29cbfa:	1c08      	adds	r0, r1, #0
  29cbfc:	f7e2 eac6 	blx	27f18c <_stack+0x1ff18c>
  29cc00:	6861      	ldr	r1, [r4, #4]
  29cc02:	1c07      	adds	r7, r0, #0
  29cc04:	6828      	ldr	r0, [r5, #0]
  29cc06:	f7e1 ee4e 	blx	27e8a4 <_stack+0x1fe8a4>
  29cc0a:	68a1      	ldr	r1, [r4, #8]
  29cc0c:	1c06      	adds	r6, r0, #0
  29cc0e:	6868      	ldr	r0, [r5, #4]
  29cc10:	f7e1 ee48 	blx	27e8a4 <_stack+0x1fe8a4>
  29cc14:	1c31      	adds	r1, r6, #0
  29cc16:	1c04      	adds	r4, r0, #0
  29cc18:	1c30      	adds	r0, r6, #0
  29cc1a:	f7e2 eab8 	blx	27f18c <_stack+0x1ff18c>
  29cc1e:	1c21      	adds	r1, r4, #0
  29cc20:	1c06      	adds	r6, r0, #0
  29cc22:	1c20      	adds	r0, r4, #0
  29cc24:	f7e2 eab2 	blx	27f18c <_stack+0x1ff18c>
  29cc28:	1c01      	adds	r1, r0, #0
  29cc2a:	1c30      	adds	r0, r6, #0
  29cc2c:	f7e2 e9d6 	blx	27efdc <_stack+0x1fefdc>
  29cc30:	1c01      	adds	r1, r0, #0
  29cc32:	1c38      	adds	r0, r7, #0
  29cc34:	2500      	movs	r5, #0
  29cc36:	f7e1 ee00 	blx	27e838 <_stack+0x1fe838>
  29cc3a:	2800      	cmp	r0, #0
  29cc3c:	d000      	beq.n	29cc40 <_ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Segment2DERfR6b2Vec2+0x64>
  29cc3e:	2501      	movs	r5, #1
  29cc40:	062d      	lsls	r5, r5, #24
  29cc42:	b003      	add	sp, #12
  29cc44:	0e28      	lsrs	r0, r5, #24
  29cc46:	bdf0      	pop	{r4, r5, r6, r7, pc}
