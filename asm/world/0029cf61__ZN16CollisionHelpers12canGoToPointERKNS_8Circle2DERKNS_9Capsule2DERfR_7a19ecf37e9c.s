/* _ZN16CollisionHelpers12canGoToPointERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2
 * CollisionHelpers::canGoToPoint(CollisionHelpers::Circle2D const&, CollisionHelpers::Capsule2D const&, float&, b2Vec2&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 45919
 * Address: 0x0029cf61  Size: 0x11c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: CollisionHelpers.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 45919
 * Status: analysis listing
 */

0029cf60 <_ZN16CollisionHelpers12canGoToPointERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2>:
  29cf60:	b5f0      	push	{r4, r5, r6, r7, lr}
  29cf62:	465f      	mov	r7, fp
  29cf64:	4656      	mov	r6, sl
  29cf66:	464d      	mov	r5, r9
  29cf68:	4644      	mov	r4, r8
  29cf6a:	b4f0      	push	{r4, r5, r6, r7}
  29cf6c:	4c3f      	ldr	r4, [pc, #252]	(29d06c <_ZN16CollisionHelpers12canGoToPointERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2+0x10c>)
  29cf6e:	469a      	mov	sl, r3
  29cf70:	4b3f      	ldr	r3, [pc, #252]	(29d070 <_ZN16CollisionHelpers12canGoToPointERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2+0x110>)
  29cf72:	46a0      	mov	r8, r4
  29cf74:	44f8      	add	r8, pc
  29cf76:	4693      	mov	fp, r2
  29cf78:	4642      	mov	r2, r8
  29cf7a:	58d3      	ldr	r3, [r2, r3]
  29cf7c:	b091      	sub	sp, #68
  29cf7e:	af03      	add	r7, sp, #12
  29cf80:	3308      	adds	r3, #8
  29cf82:	9303      	str	r3, [sp, #12]
  29cf84:	684b      	ldr	r3, [r1, #4]
  29cf86:	1c06      	adds	r6, r0, #0
  29cf88:	1c0c      	adds	r4, r1, #0
  29cf8a:	607b      	str	r3, [r7, #4]
  29cf8c:	688b      	ldr	r3, [r1, #8]
  29cf8e:	ad08      	add	r5, sp, #32
  29cf90:	60bb      	str	r3, [r7, #8]
  29cf92:	68cb      	ldr	r3, [r1, #12]
  29cf94:	60fb      	str	r3, [r7, #12]
  29cf96:	690b      	ldr	r3, [r1, #16]
  29cf98:	613b      	str	r3, [r7, #16]
  29cf9a:	6948      	ldr	r0, [r1, #20]
  29cf9c:	68f1      	ldr	r1, [r6, #12]
  29cf9e:	f7e2 e81e 	blx	27efdc <_stack+0x1fefdc>
  29cfa2:	4934      	ldr	r1, [pc, #208]	(29d074 <_ZN16CollisionHelpers12canGoToPointERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2+0x114>)
  29cfa4:	f7e2 e81a 	blx	27efdc <_stack+0x1fefdc>
  29cfa8:	4b33      	ldr	r3, [pc, #204]	(29d078 <_ZN16CollisionHelpers12canGoToPointERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2+0x118>)
  29cfaa:	4642      	mov	r2, r8
  29cfac:	4681      	mov	r9, r0
  29cfae:	58d3      	ldr	r3, [r2, r3]
  29cfb0:	60e8      	str	r0, [r5, #12]
  29cfb2:	1c39      	adds	r1, r7, #0
  29cfb4:	3308      	adds	r3, #8
  29cfb6:	9308      	str	r3, [sp, #32]
  29cfb8:	6873      	ldr	r3, [r6, #4]
  29cfba:	1c28      	adds	r0, r5, #0
  29cfbc:	465a      	mov	r2, fp
  29cfbe:	606b      	str	r3, [r5, #4]
  29cfc0:	68b3      	ldr	r3, [r6, #8]
  29cfc2:	ae0e      	add	r6, sp, #56
  29cfc4:	60ab      	str	r3, [r5, #8]
  29cfc6:	1c33      	adds	r3, r6, #0
  29cfc8:	f7ff fe08 	bl	29cbdc <_ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Segment2DERfR6b2Vec2>
  29cfcc:	2800      	cmp	r0, #0
  29cfce:	d042      	beq.n	29d056 <_ZN16CollisionHelpers12canGoToPointERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2+0xf6>
  29cfd0:	686f      	ldr	r7, [r5, #4]
  29cfd2:	980e      	ldr	r0, [sp, #56]
  29cfd4:	1c39      	adds	r1, r7, #0
  29cfd6:	f7e1 ec66 	blx	27e8a4 <_stack+0x1fe8a4>
  29cfda:	68ab      	ldr	r3, [r5, #8]
  29cfdc:	9001      	str	r0, [sp, #4]
  29cfde:	6870      	ldr	r0, [r6, #4]
  29cfe0:	1c19      	adds	r1, r3, #0
  29cfe2:	4698      	mov	r8, r3
  29cfe4:	f7e1 ec5e 	blx	27e8a4 <_stack+0x1fe8a4>
  29cfe8:	1c39      	adds	r1, r7, #0
  29cfea:	4683      	mov	fp, r0
  29cfec:	6860      	ldr	r0, [r4, #4]
  29cfee:	f7e1 ec5a 	blx	27e8a4 <_stack+0x1fe8a4>
  29cff2:	4641      	mov	r1, r8
  29cff4:	1c07      	adds	r7, r0, #0
  29cff6:	68a0      	ldr	r0, [r4, #8]
  29cff8:	f7e1 ec54 	blx	27e8a4 <_stack+0x1fe8a4>
  29cffc:	1c39      	adds	r1, r7, #0
  29cffe:	1c06      	adds	r6, r0, #0
  29d000:	9801      	ldr	r0, [sp, #4]
  29d002:	f7e1 efec 	blx	27efdc <_stack+0x1fefdc>
  29d006:	1c31      	adds	r1, r6, #0
  29d008:	900c      	str	r0, [sp, #48]
  29d00a:	4658      	mov	r0, fp
  29d00c:	f7e1 efe6 	blx	27efdc <_stack+0x1fefdc>
  29d010:	ac0c      	add	r4, sp, #48
  29d012:	6060      	str	r0, [r4, #4]
  29d014:	1c20      	adds	r0, r4, #0
  29d016:	f7ff ff75 	bl	29cf04 <_ZN6b2Vec29NormalizeEv>
  29d01a:	990c      	ldr	r1, [sp, #48]
  29d01c:	4648      	mov	r0, r9
  29d01e:	f7e2 e8b6 	blx	27f18c <_stack+0x1ff18c>
  29d022:	6861      	ldr	r1, [r4, #4]
  29d024:	1c06      	adds	r6, r0, #0
  29d026:	4648      	mov	r0, r9
  29d028:	f7e2 e8b0 	blx	27f18c <_stack+0x1ff18c>
  29d02c:	6869      	ldr	r1, [r5, #4]
  29d02e:	1c04      	adds	r4, r0, #0
  29d030:	1c30      	adds	r0, r6, #0
  29d032:	f7e1 efd4 	blx	27efdc <_stack+0x1fefdc>
  29d036:	68a9      	ldr	r1, [r5, #8]
  29d038:	1c06      	adds	r6, r0, #0
  29d03a:	1c20      	adds	r0, r4, #0
  29d03c:	f7e1 efce 	blx	27efdc <_stack+0x1fefdc>
  29d040:	4654      	mov	r4, sl
  29d042:	6060      	str	r0, [r4, #4]
  29d044:	6026      	str	r6, [r4, #0]
  29d046:	2000      	movs	r0, #0
  29d048:	b011      	add	sp, #68
  29d04a:	bc3c      	pop	{r2, r3, r4, r5}
  29d04c:	4690      	mov	r8, r2
  29d04e:	4699      	mov	r9, r3
  29d050:	46a2      	mov	sl, r4
  29d052:	46ab      	mov	fp, r5
  29d054:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29d056:	23fe      	movs	r3, #254
  29d058:	059b      	lsls	r3, r3, #22
  29d05a:	465a      	mov	r2, fp
  29d05c:	6013      	str	r3, [r2, #0]
  29d05e:	68e3      	ldr	r3, [r4, #12]
  29d060:	4652      	mov	r2, sl
  29d062:	2001      	movs	r0, #1
  29d064:	6013      	str	r3, [r2, #0]
  29d066:	6923      	ldr	r3, [r4, #16]
  29d068:	6053      	str	r3, [r2, #4]
  29d06a:	e7ed      	b.n	29d048 <_ZN16CollisionHelpers12canGoToPointERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2+0xe8>
  29d06c:	003d6c10 	.word	0x003d6c10
  29d070:	00001010 	.word	0x00001010
  29d074:	3dcccccd 	.word	0x3dcccccd
  29d078:	00001a58 	.word	0x00001a58
