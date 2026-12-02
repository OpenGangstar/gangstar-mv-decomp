/* _ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2
 * CollisionHelpers::intersect(CollisionHelpers::Capsule2D const&, CollisionHelpers::Capsule2D const&, float&, float&, b2Vec2&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68390
 * Address: 0x0029ccb1  Size: 0x210
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: CollisionHelpers.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68390
 * Status: analysis listing
 */

0029ccb0 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2>:
  29ccb0:	b5f0      	push	{r4, r5, r6, r7, lr}
  29ccb2:	465f      	mov	r7, fp
  29ccb4:	4656      	mov	r6, sl
  29ccb6:	464d      	mov	r5, r9
  29ccb8:	4644      	mov	r4, r8
  29ccba:	b4f0      	push	{r4, r5, r6, r7}
  29ccbc:	b095      	sub	sp, #84
  29ccbe:	1c0c      	adds	r4, r1, #0
  29ccc0:	497c      	ldr	r1, [pc, #496]	(29ceb4 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0x204>)
  29ccc2:	4698      	mov	r8, r3
  29ccc4:	9b1e      	ldr	r3, [sp, #120]
  29ccc6:	4691      	mov	r9, r2
  29ccc8:	4642      	mov	r2, r8
  29ccca:	6011      	str	r1, [r2, #0]
  29cccc:	468b      	mov	fp, r1
  29ccce:	2100      	movs	r1, #0
  29ccd0:	6059      	str	r1, [r3, #4]
  29ccd2:	6019      	str	r1, [r3, #0]
  29ccd4:	6942      	ldr	r2, [r0, #20]
  29ccd6:	4f78      	ldr	r7, [pc, #480]	(29ceb8 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0x208>)
  29ccd8:	468a      	mov	sl, r1
  29ccda:	9203      	str	r2, [sp, #12]
  29ccdc:	4a77      	ldr	r2, [pc, #476]	(29cebc <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0x20c>)
  29ccde:	447f      	add	r7, pc
  29cce0:	6961      	ldr	r1, [r4, #20]
  29cce2:	58ba      	ldr	r2, [r7, r2]
  29cce4:	ad0b      	add	r5, sp, #44
  29cce6:	9102      	str	r1, [sp, #8]
  29cce8:	3208      	adds	r2, #8
  29ccea:	920b      	str	r2, [sp, #44]
  29ccec:	6841      	ldr	r1, [r0, #4]
  29ccee:	af06      	add	r7, sp, #24
  29ccf0:	1c06      	adds	r6, r0, #0
  29ccf2:	6069      	str	r1, [r5, #4]
  29ccf4:	6881      	ldr	r1, [r0, #8]
  29ccf6:	60a9      	str	r1, [r5, #8]
  29ccf8:	68c1      	ldr	r1, [r0, #12]
  29ccfa:	60e9      	str	r1, [r5, #12]
  29ccfc:	6901      	ldr	r1, [r0, #16]
  29ccfe:	9206      	str	r2, [sp, #24]
  29cd00:	1c28      	adds	r0, r5, #0
  29cd02:	6129      	str	r1, [r5, #16]
  29cd04:	6862      	ldr	r2, [r4, #4]
  29cd06:	1c39      	adds	r1, r7, #0
  29cd08:	607a      	str	r2, [r7, #4]
  29cd0a:	68a2      	ldr	r2, [r4, #8]
  29cd0c:	60ba      	str	r2, [r7, #8]
  29cd0e:	68e2      	ldr	r2, [r4, #12]
  29cd10:	60fa      	str	r2, [r7, #12]
  29cd12:	6922      	ldr	r2, [r4, #16]
  29cd14:	613a      	str	r2, [r7, #16]
  29cd16:	9300      	str	r3, [sp, #0]
  29cd18:	464a      	mov	r2, r9
  29cd1a:	4643      	mov	r3, r8
  29cd1c:	f7ff fdfe 	bl	29c91c <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2>
  29cd20:	2301      	movs	r3, #1
  29cd22:	2800      	cmp	r0, #0
  29cd24:	d007      	beq.n	29cd36 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0x86>
  29cd26:	b015      	add	sp, #84
  29cd28:	1c18      	adds	r0, r3, #0
  29cd2a:	bc3c      	pop	{r2, r3, r4, r5}
  29cd2c:	4690      	mov	r8, r2
  29cd2e:	4699      	mov	r9, r3
  29cd30:	46a2      	mov	sl, r4
  29cd32:	46ab      	mov	fp, r5
  29cd34:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29cd36:	466a      	mov	r2, sp
  29cd38:	3248      	adds	r2, #72
  29cd3a:	9204      	str	r2, [sp, #16]
  29cd3c:	464b      	mov	r3, r9
  29cd3e:	1d22      	adds	r2, r4, #4
  29cd40:	9804      	ldr	r0, [sp, #16]
  29cd42:	1c29      	adds	r1, r5, #0
  29cd44:	f7ff fd26 	bl	29c794 <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf>
  29cd48:	9902      	ldr	r1, [sp, #8]
  29cd4a:	9803      	ldr	r0, [sp, #12]
  29cd4c:	f7e2 e946 	blx	27efdc <_stack+0x1fefdc>
  29cd50:	1c01      	adds	r1, r0, #0
  29cd52:	f7e2 ea1c 	blx	27f18c <_stack+0x1ff18c>
  29cd56:	9005      	str	r0, [sp, #20]
  29cd58:	6861      	ldr	r1, [r4, #4]
  29cd5a:	9812      	ldr	r0, [sp, #72]
  29cd5c:	f7e1 eda2 	blx	27e8a4 <_stack+0x1fe8a4>
  29cd60:	9b04      	ldr	r3, [sp, #16]
  29cd62:	9002      	str	r0, [sp, #8]
  29cd64:	68a1      	ldr	r1, [r4, #8]
  29cd66:	6858      	ldr	r0, [r3, #4]
  29cd68:	f7e1 ed9c 	blx	27e8a4 <_stack+0x1fe8a4>
  29cd6c:	9003      	str	r0, [sp, #12]
  29cd6e:	9802      	ldr	r0, [sp, #8]
  29cd70:	1c01      	adds	r1, r0, #0
  29cd72:	f7e2 ea0c 	blx	27f18c <_stack+0x1ff18c>
  29cd76:	9002      	str	r0, [sp, #8]
  29cd78:	9803      	ldr	r0, [sp, #12]
  29cd7a:	1c01      	adds	r1, r0, #0
  29cd7c:	f7e2 ea06 	blx	27f18c <_stack+0x1ff18c>
  29cd80:	1c01      	adds	r1, r0, #0
  29cd82:	9802      	ldr	r0, [sp, #8]
  29cd84:	f7e2 e92a 	blx	27efdc <_stack+0x1fefdc>
  29cd88:	1c01      	adds	r1, r0, #0
  29cd8a:	9805      	ldr	r0, [sp, #20]
  29cd8c:	f7e1 ed54 	blx	27e838 <_stack+0x1fe838>
  29cd90:	2800      	cmp	r0, #0
  29cd92:	d004      	beq.n	29cd9e <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0xee>
  29cd94:	4652      	mov	r2, sl
  29cd96:	4641      	mov	r1, r8
  29cd98:	600a      	str	r2, [r1, #0]
  29cd9a:	2301      	movs	r3, #1
  29cd9c:	e7c3      	b.n	29cd26 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0x76>
  29cd9e:	466b      	mov	r3, sp
  29cda0:	3340      	adds	r3, #64
  29cda2:	1c22      	adds	r2, r4, #0
  29cda4:	320c      	adds	r2, #12
  29cda6:	1c18      	adds	r0, r3, #0
  29cda8:	1c29      	adds	r1, r5, #0
  29cdaa:	9302      	str	r3, [sp, #8]
  29cdac:	464b      	mov	r3, r9
  29cdae:	f7ff fcf1 	bl	29c794 <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf>
  29cdb2:	68e1      	ldr	r1, [r4, #12]
  29cdb4:	9810      	ldr	r0, [sp, #64]
  29cdb6:	f7e1 ed76 	blx	27e8a4 <_stack+0x1fe8a4>
  29cdba:	9902      	ldr	r1, [sp, #8]
  29cdbc:	1c05      	adds	r5, r0, #0
  29cdbe:	6848      	ldr	r0, [r1, #4]
  29cdc0:	6921      	ldr	r1, [r4, #16]
  29cdc2:	f7e1 ed70 	blx	27e8a4 <_stack+0x1fe8a4>
  29cdc6:	1c29      	adds	r1, r5, #0
  29cdc8:	1c04      	adds	r4, r0, #0
  29cdca:	1c28      	adds	r0, r5, #0
  29cdcc:	f7e2 e9de 	blx	27f18c <_stack+0x1ff18c>
  29cdd0:	1c21      	adds	r1, r4, #0
  29cdd2:	1c05      	adds	r5, r0, #0
  29cdd4:	1c20      	adds	r0, r4, #0
  29cdd6:	f7e2 e9da 	blx	27f18c <_stack+0x1ff18c>
  29cdda:	1c01      	adds	r1, r0, #0
  29cddc:	1c28      	adds	r0, r5, #0
  29cdde:	f7e2 e8fe 	blx	27efdc <_stack+0x1fefdc>
  29cde2:	1c01      	adds	r1, r0, #0
  29cde4:	9805      	ldr	r0, [sp, #20]
  29cde6:	f7e1 ed28 	blx	27e838 <_stack+0x1fe838>
  29cdea:	2800      	cmp	r0, #0
  29cdec:	d005      	beq.n	29cdfa <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0x14a>
  29cdee:	23fe      	movs	r3, #254
  29cdf0:	059b      	lsls	r3, r3, #22
  29cdf2:	4642      	mov	r2, r8
  29cdf4:	6013      	str	r3, [r2, #0]
  29cdf6:	2301      	movs	r3, #1
  29cdf8:	e795      	b.n	29cd26 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0x76>
  29cdfa:	1d32      	adds	r2, r6, #4
  29cdfc:	9804      	ldr	r0, [sp, #16]
  29cdfe:	1c39      	adds	r1, r7, #0
  29ce00:	4643      	mov	r3, r8
  29ce02:	f7ff fcc7 	bl	29c794 <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf>
  29ce06:	9b04      	ldr	r3, [sp, #16]
  29ce08:	6871      	ldr	r1, [r6, #4]
  29ce0a:	6818      	ldr	r0, [r3, #0]
  29ce0c:	f7e1 ed4a 	blx	27e8a4 <_stack+0x1fe8a4>
  29ce10:	9904      	ldr	r1, [sp, #16]
  29ce12:	1c05      	adds	r5, r0, #0
  29ce14:	6848      	ldr	r0, [r1, #4]
  29ce16:	68b1      	ldr	r1, [r6, #8]
  29ce18:	f7e1 ed44 	blx	27e8a4 <_stack+0x1fe8a4>
  29ce1c:	1c29      	adds	r1, r5, #0
  29ce1e:	1c04      	adds	r4, r0, #0
  29ce20:	1c28      	adds	r0, r5, #0
  29ce22:	f7e2 e9b4 	blx	27f18c <_stack+0x1ff18c>
  29ce26:	1c21      	adds	r1, r4, #0
  29ce28:	1c05      	adds	r5, r0, #0
  29ce2a:	1c20      	adds	r0, r4, #0
  29ce2c:	f7e2 e9ae 	blx	27f18c <_stack+0x1ff18c>
  29ce30:	1c01      	adds	r1, r0, #0
  29ce32:	1c28      	adds	r0, r5, #0
  29ce34:	f7e2 e8d2 	blx	27efdc <_stack+0x1fefdc>
  29ce38:	1c01      	adds	r1, r0, #0
  29ce3a:	9805      	ldr	r0, [sp, #20]
  29ce3c:	f7e1 ecfc 	blx	27e838 <_stack+0x1fe838>
  29ce40:	2800      	cmp	r0, #0
  29ce42:	d004      	beq.n	29ce4e <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0x19e>
  29ce44:	4653      	mov	r3, sl
  29ce46:	464a      	mov	r2, r9
  29ce48:	6013      	str	r3, [r2, #0]
  29ce4a:	2301      	movs	r3, #1
  29ce4c:	e76b      	b.n	29cd26 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0x76>
  29ce4e:	1c32      	adds	r2, r6, #0
  29ce50:	4643      	mov	r3, r8
  29ce52:	320c      	adds	r2, #12
  29ce54:	9802      	ldr	r0, [sp, #8]
  29ce56:	1c39      	adds	r1, r7, #0
  29ce58:	f7ff fc9c 	bl	29c794 <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf>
  29ce5c:	9902      	ldr	r1, [sp, #8]
  29ce5e:	6808      	ldr	r0, [r1, #0]
  29ce60:	68f1      	ldr	r1, [r6, #12]
  29ce62:	f7e1 ed20 	blx	27e8a4 <_stack+0x1fe8a4>
  29ce66:	9a02      	ldr	r2, [sp, #8]
  29ce68:	1c05      	adds	r5, r0, #0
  29ce6a:	6931      	ldr	r1, [r6, #16]
  29ce6c:	6850      	ldr	r0, [r2, #4]
  29ce6e:	f7e1 ed1a 	blx	27e8a4 <_stack+0x1fe8a4>
  29ce72:	1c29      	adds	r1, r5, #0
  29ce74:	1c04      	adds	r4, r0, #0
  29ce76:	1c28      	adds	r0, r5, #0
  29ce78:	f7e2 e988 	blx	27f18c <_stack+0x1ff18c>
  29ce7c:	1c21      	adds	r1, r4, #0
  29ce7e:	1c05      	adds	r5, r0, #0
  29ce80:	1c20      	adds	r0, r4, #0
  29ce82:	f7e2 e984 	blx	27f18c <_stack+0x1ff18c>
  29ce86:	1c01      	adds	r1, r0, #0
  29ce88:	1c28      	adds	r0, r5, #0
  29ce8a:	f7e2 e8a8 	blx	27efdc <_stack+0x1fefdc>
  29ce8e:	1c01      	adds	r1, r0, #0
  29ce90:	9805      	ldr	r0, [sp, #20]
  29ce92:	f7e1 ecd2 	blx	27e838 <_stack+0x1fe838>
  29ce96:	2800      	cmp	r0, #0
  29ce98:	d106      	bne.n	29cea8 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0x1f8>
  29ce9a:	465b      	mov	r3, fp
  29ce9c:	4642      	mov	r2, r8
  29ce9e:	4649      	mov	r1, r9
  29cea0:	6013      	str	r3, [r2, #0]
  29cea2:	600b      	str	r3, [r1, #0]
  29cea4:	2300      	movs	r3, #0
  29cea6:	e73e      	b.n	29cd26 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0x76>
  29cea8:	23fe      	movs	r3, #254
  29ceaa:	059b      	lsls	r3, r3, #22
  29ceac:	4649      	mov	r1, r9
  29ceae:	600b      	str	r3, [r1, #0]
  29ceb0:	2301      	movs	r3, #1
  29ceb2:	e738      	b.n	29cd26 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0x76>
  29ceb4:	bf800000 	.word	0xbf800000
  29ceb8:	003d6ea6 	.word	0x003d6ea6
  29cebc:	00001010 	.word	0x00001010
