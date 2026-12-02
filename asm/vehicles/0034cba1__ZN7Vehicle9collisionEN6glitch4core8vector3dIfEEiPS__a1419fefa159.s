/* _ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_
 * Vehicle::collision(glitch::core::vector3d<float>, int, Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62335
 * Address: 0x0034cba1  Size: 0x4c6
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62335
 * Status: analysis listing
 */

0034cba0 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_>:
  34cba0:	b5f0      	push	{r4, r5, r6, r7, lr}
  34cba2:	465f      	mov	r7, fp
  34cba4:	4656      	mov	r6, sl
  34cba6:	464d      	mov	r5, r9
  34cba8:	4644      	mov	r4, r8
  34cbaa:	b4f0      	push	{r4, r5, r6, r7}
  34cbac:	27c0      	movs	r7, #192
  34cbae:	007f      	lsls	r7, r7, #1
  34cbb0:	4690      	mov	r8, r2
  34cbb2:	59c2      	ldr	r2, [r0, r7]
  34cbb4:	469b      	mov	fp, r3
  34cbb6:	2380      	movs	r3, #128
  34cbb8:	029b      	lsls	r3, r3, #10
  34cbba:	4313      	orrs	r3, r2
  34cbbc:	4ad7      	ldr	r2, [pc, #860]	(34cf1c <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x37c>)
  34cbbe:	4dd8      	ldr	r5, [pc, #864]	(34cf20 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x380>)
  34cbc0:	1c0e      	adds	r6, r1, #0
  34cbc2:	2100      	movs	r1, #0
  34cbc4:	1c04      	adds	r4, r0, #0
  34cbc6:	51c3      	str	r3, [r0, r7]
  34cbc8:	5481      	strb	r1, [r0, r2]
  34cbca:	4640      	mov	r0, r8
  34cbcc:	447d      	add	r5, pc
  34cbce:	b097      	sub	sp, #92
  34cbd0:	3001      	adds	r0, #1
  34cbd2:	d100      	bne.n	34cbd6 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x36>
  34cbd4:	e14d      	b.n	34ce72 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x2d2>
  34cbd6:	6831      	ldr	r1, [r6, #0]
  34cbd8:	68b2      	ldr	r2, [r6, #8]
  34cbda:	6877      	ldr	r7, [r6, #4]
  34cbdc:	1c08      	adds	r0, r1, #0
  34cbde:	4691      	mov	r9, r2
  34cbe0:	f732 ead4 	blx	27f18c <_stack+0x1ff18c>
  34cbe4:	1c39      	adds	r1, r7, #0
  34cbe6:	4682      	mov	sl, r0
  34cbe8:	1c38      	adds	r0, r7, #0
  34cbea:	f732 ead0 	blx	27f18c <_stack+0x1ff18c>
  34cbee:	1c01      	adds	r1, r0, #0
  34cbf0:	4650      	mov	r0, sl
  34cbf2:	f732 e9f4 	blx	27efdc <_stack+0x1fefdc>
  34cbf6:	4649      	mov	r1, r9
  34cbf8:	1c07      	adds	r7, r0, #0
  34cbfa:	4648      	mov	r0, r9
  34cbfc:	f732 eac6 	blx	27f18c <_stack+0x1ff18c>
  34cc00:	1c01      	adds	r1, r0, #0
  34cc02:	1c38      	adds	r0, r7, #0
  34cc04:	f732 e9ea 	blx	27efdc <_stack+0x1fefdc>
  34cc08:	f732 e868 	blx	27ecdc <_stack+0x1fecdc>
  34cc0c:	f731 ed90 	blx	27e730 <_stack+0x1fe730>
  34cc10:	f731 efc8 	blx	27eba4 <_stack+0x1feba4>
  34cc14:	49c3      	ldr	r1, [pc, #780]	(34cf24 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x384>)
  34cc16:	f732 ea4e 	blx	27f0b4 <_stack+0x1ff0b4>
  34cc1a:	49c3      	ldr	r1, [pc, #780]	(34cf28 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x388>)
  34cc1c:	f732 eab6 	blx	27f18c <_stack+0x1ff18c>
  34cc20:	49c2      	ldr	r1, [pc, #776]	(34cf2c <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x38c>)
  34cc22:	6620      	str	r0, [r4, #96]
  34cc24:	1c07      	adds	r7, r0, #0
  34cc26:	f731 ee08 	blx	27e838 <_stack+0x1fe838>
  34cc2a:	2800      	cmp	r0, #0
  34cc2c:	d106      	bne.n	34cc3c <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x9c>
  34cc2e:	b017      	add	sp, #92
  34cc30:	bc3c      	pop	{r2, r3, r4, r5}
  34cc32:	4690      	mov	r8, r2
  34cc34:	4699      	mov	r9, r3
  34cc36:	46a2      	mov	sl, r4
  34cc38:	46ab      	mov	fp, r5
  34cc3a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34cc3c:	23e5      	movs	r3, #229
  34cc3e:	0098      	lsls	r0, r3, #2
  34cc40:	4682      	mov	sl, r0
  34cc42:	49bb      	ldr	r1, [pc, #748]	(34cf30 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x390>)
  34cc44:	1c38      	adds	r0, r7, #0
  34cc46:	f732 ea36 	blx	27f0b4 <_stack+0x1ff0b4>
  34cc4a:	4652      	mov	r2, sl
  34cc4c:	58a1      	ldr	r1, [r4, r2]
  34cc4e:	f732 ea9e 	blx	27f18c <_stack+0x1ff18c>
  34cc52:	ab10      	add	r3, sp, #64
  34cc54:	469a      	mov	sl, r3
  34cc56:	6823      	ldr	r3, [r4, #0]
  34cc58:	1c21      	adds	r1, r4, #0
  34cc5a:	4681      	mov	r9, r0
  34cc5c:	6e9b      	ldr	r3, [r3, #104]
  34cc5e:	4650      	mov	r0, sl
  34cc60:	4798      	blx	r3
  34cc62:	6830      	ldr	r0, [r6, #0]
  34cc64:	9b10      	ldr	r3, [sp, #64]
  34cc66:	9008      	str	r0, [sp, #32]
  34cc68:	6871      	ldr	r1, [r6, #4]
  34cc6a:	4650      	mov	r0, sl
  34cc6c:	9109      	str	r1, [sp, #36]
  34cc6e:	68b2      	ldr	r2, [r6, #8]
  34cc70:	9304      	str	r3, [sp, #16]
  34cc72:	4643      	mov	r3, r8
  34cc74:	920b      	str	r2, [sp, #44]
  34cc76:	6840      	ldr	r0, [r0, #4]
  34cc78:	3b0b      	subs	r3, #11
  34cc7a:	425a      	negs	r2, r3
  34cc7c:	415a      	adcs	r2, r3
  34cc7e:	9006      	str	r0, [sp, #24]
  34cc80:	4651      	mov	r1, sl
  34cc82:	6889      	ldr	r1, [r1, #8]
  34cc84:	9205      	str	r2, [sp, #20]
  34cc86:	4643      	mov	r3, r8
  34cc88:	9805      	ldr	r0, [sp, #20]
  34cc8a:	3b08      	subs	r3, #8
  34cc8c:	425a      	negs	r2, r3
  34cc8e:	4153      	adcs	r3, r2
  34cc90:	9107      	str	r1, [sp, #28]
  34cc92:	4318      	orrs	r0, r3
  34cc94:	900a      	str	r0, [sp, #40]
  34cc96:	d000      	beq.n	34cc9a <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0xfa>
  34cc98:	e0f4      	b.n	34ce84 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x2e4>
  34cc9a:	23e3      	movs	r3, #227
  34cc9c:	009b      	lsls	r3, r3, #2
  34cc9e:	58e3      	ldr	r3, [r4, r3]
  34cca0:	469a      	mov	sl, r3
  34cca2:	2b00      	cmp	r3, #0
  34cca4:	d034      	beq.n	34cd10 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x170>
  34cca6:	6a9a      	ldr	r2, [r3, #40]
  34cca8:	6a5b      	ldr	r3, [r3, #36]
  34ccaa:	1ad3      	subs	r3, r2, r3
  34ccac:	10db      	asrs	r3, r3, #3
  34ccae:	2b02      	cmp	r3, #2
  34ccb0:	d100      	bne.n	34ccb4 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x114>
  34ccb2:	e1a7      	b.n	34d004 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x464>
  34ccb4:	20fe      	movs	r0, #254
  34ccb6:	1c39      	adds	r1, r7, #0
  34ccb8:	0580      	lsls	r0, r0, #22
  34ccba:	f732 e9fc 	blx	27f0b4 <_stack+0x1ff0b4>
  34ccbe:	9908      	ldr	r1, [sp, #32]
  34ccc0:	9003      	str	r0, [sp, #12]
  34ccc2:	f732 ea64 	blx	27f18c <_stack+0x1ff18c>
  34ccc6:	9904      	ldr	r1, [sp, #16]
  34ccc8:	f732 ea60 	blx	27f18c <_stack+0x1ff18c>
  34cccc:	9909      	ldr	r1, [sp, #36]
  34ccce:	9004      	str	r0, [sp, #16]
  34ccd0:	9803      	ldr	r0, [sp, #12]
  34ccd2:	f732 ea5c 	blx	27f18c <_stack+0x1ff18c>
  34ccd6:	9906      	ldr	r1, [sp, #24]
  34ccd8:	f732 ea58 	blx	27f18c <_stack+0x1ff18c>
  34ccdc:	1c01      	adds	r1, r0, #0
  34ccde:	9804      	ldr	r0, [sp, #16]
  34cce0:	f732 e97c 	blx	27efdc <_stack+0x1fefdc>
  34cce4:	990b      	ldr	r1, [sp, #44]
  34cce6:	9004      	str	r0, [sp, #16]
  34cce8:	9803      	ldr	r0, [sp, #12]
  34ccea:	f732 ea50 	blx	27f18c <_stack+0x1ff18c>
  34ccee:	9907      	ldr	r1, [sp, #28]
  34ccf0:	f732 ea4c 	blx	27f18c <_stack+0x1ff18c>
  34ccf4:	1c01      	adds	r1, r0, #0
  34ccf6:	9804      	ldr	r0, [sp, #16]
  34ccf8:	f732 e970 	blx	27efdc <_stack+0x1fefdc>
  34ccfc:	2100      	movs	r1, #0
  34ccfe:	f731 ee3e 	blx	27e97c <_stack+0x1fe97c>
  34cd02:	2800      	cmp	r0, #0
  34cd04:	d100      	bne.n	34cd08 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x168>
  34cd06:	e0f8      	b.n	34cefa <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x35a>
  34cd08:	4650      	mov	r0, sl
  34cd0a:	4649      	mov	r1, r9
  34cd0c:	f78d fb22 	bl	2da354 <_ZN16CCarMorphingMesh14addFrontWeightEf>
  34cd10:	4648      	mov	r0, r9
  34cd12:	4988      	ldr	r1, [pc, #544]	(34cf34 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x394>)
  34cd14:	f732 ea3a 	blx	27f18c <_stack+0x1ff18c>
  34cd18:	f731 ee3c 	blx	27e994 <_stack+0x1fe994>
  34cd1c:	4681      	mov	r9, r0
  34cd1e:	23e7      	movs	r3, #231
  34cd20:	009b      	lsls	r3, r3, #2
  34cd22:	58e2      	ldr	r2, [r4, r3]
  34cd24:	4649      	mov	r1, r9
  34cd26:	1a52      	subs	r2, r2, r1
  34cd28:	50e2      	str	r2, [r4, r3]
  34cd2a:	23a0      	movs	r3, #160
  34cd2c:	009b      	lsls	r3, r3, #2
  34cd2e:	58e2      	ldr	r2, [r4, r3]
  34cd30:	4692      	mov	sl, r2
  34cd32:	2a00      	cmp	r2, #0
  34cd34:	d100      	bne.n	34cd38 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x198>
  34cd36:	e0e5      	b.n	34cf04 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x364>
  34cd38:	465a      	mov	r2, fp
  34cd3a:	2a00      	cmp	r2, #0
  34cd3c:	d100      	bne.n	34cd40 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x1a0>
  34cd3e:	e0e8      	b.n	34cf12 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x372>
  34cd40:	497d      	ldr	r1, [pc, #500]	(34cf38 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x398>)
  34cd42:	4658      	mov	r0, fp
  34cd44:	58c2      	ldr	r2, [r0, r3]
  34cd46:	586b      	ldr	r3, [r5, r1]
  34cd48:	9103      	str	r1, [sp, #12]
  34cd4a:	6819      	ldr	r1, [r3, #0]
  34cd4c:	1d0b      	adds	r3, r1, #4
  34cd4e:	1e48      	subs	r0, r1, #1
  34cd50:	4181      	sbcs	r1, r0
  34cd52:	4249      	negs	r1, r1
  34cd54:	400b      	ands	r3, r1
  34cd56:	4293      	cmp	r3, r2
  34cd58:	d100      	bne.n	34cd5c <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x1bc>
  34cd5a:	e0f7      	b.n	34cf4c <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x3ac>
  34cd5c:	4649      	mov	r1, r9
  34cd5e:	290f      	cmp	r1, #15
  34cd60:	dc00      	bgt.n	34cd64 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x1c4>
  34cd62:	e0c3      	b.n	34ceec <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x34c>
  34cd64:	4650      	mov	r0, sl
  34cd66:	69c3      	ldr	r3, [r0, #28]
  34cd68:	2b00      	cmp	r3, #0
  34cd6a:	d100      	bne.n	34cd6e <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x1ce>
  34cd6c:	e154      	b.n	34d018 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x478>
  34cd6e:	23a0      	movs	r3, #160
  34cd70:	4659      	mov	r1, fp
  34cd72:	009b      	lsls	r3, r3, #2
  34cd74:	58cb      	ldr	r3, [r1, r3]
  34cd76:	9a03      	ldr	r2, [sp, #12]
  34cd78:	469c      	mov	ip, r3
  34cd7a:	58ab      	ldr	r3, [r5, r2]
  34cd7c:	6818      	ldr	r0, [r3, #0]
  34cd7e:	1c02      	adds	r2, r0, #0
  34cd80:	1e51      	subs	r1, r2, #1
  34cd82:	418a      	sbcs	r2, r1
  34cd84:	1d03      	adds	r3, r0, #4
  34cd86:	4252      	negs	r2, r2
  34cd88:	4013      	ands	r3, r2
  34cd8a:	4563      	cmp	r3, ip
  34cd8c:	d100      	bne.n	34cd90 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x1f0>
  34cd8e:	e143      	b.n	34d018 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x478>
  34cd90:	4b6a      	ldr	r3, [pc, #424]	(34cf3c <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x39c>)
  34cd92:	4652      	mov	r2, sl
  34cd94:	58d3      	ldr	r3, [r2, r3]
  34cd96:	075b      	lsls	r3, r3, #29
  34cd98:	0fdb      	lsrs	r3, r3, #31
  34cd9a:	469a      	mov	sl, r3
  34cd9c:	6803      	ldr	r3, [r0, #0]
  34cd9e:	6c5b      	ldr	r3, [r3, #68]
  34cda0:	4798      	blx	r3
  34cda2:	42a0      	cmp	r0, r4
  34cda4:	d100      	bne.n	34cda8 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x208>
  34cda6:	e094      	b.n	34ced2 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x332>
  34cda8:	23c0      	movs	r3, #192
  34cdaa:	005b      	lsls	r3, r3, #1
  34cdac:	58e3      	ldr	r3, [r4, r3]
  34cdae:	04d8      	lsls	r0, r3, #19
  34cdb0:	d500      	bpl.n	34cdb4 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x214>
  34cdb2:	e08e      	b.n	34ced2 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x332>
  34cdb4:	2388      	movs	r3, #136
  34cdb6:	005b      	lsls	r3, r3, #1
  34cdb8:	58e3      	ldr	r3, [r4, r3]
  34cdba:	2b06      	cmp	r3, #6
  34cdbc:	d100      	bne.n	34cdc0 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x220>
  34cdbe:	e088      	b.n	34ced2 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x332>
  34cdc0:	4651      	mov	r1, sl
  34cdc2:	2900      	cmp	r1, #0
  34cdc4:	d000      	beq.n	34cdc8 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x228>
  34cdc6:	e084      	b.n	34ced2 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x332>
  34cdc8:	9a0a      	ldr	r2, [sp, #40]
  34cdca:	2a00      	cmp	r2, #0
  34cdcc:	d17b      	bne.n	34cec6 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x326>
  34cdce:	4b53      	ldr	r3, [pc, #332]	(34cf1c <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x37c>)
  34cdd0:	2201      	movs	r2, #1
  34cdd2:	5ce1      	ldrb	r1, [r4, r3]
  34cdd4:	430a      	orrs	r2, r1
  34cdd6:	54e2      	strb	r2, [r4, r3]
  34cdd8:	4643      	mov	r3, r8
  34cdda:	2b0b      	cmp	r3, #11
  34cddc:	d007      	beq.n	34cdee <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x24e>
  34cdde:	2b08      	cmp	r3, #8
  34cde0:	d005      	beq.n	34cdee <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x24e>
  34cde2:	1c20      	adds	r0, r4, #0
  34cde4:	f7f9 fbb0 	bl	346548 <_ZNK7Vehicle20isCompletelyGroundedEv>
  34cde8:	2800      	cmp	r0, #0
  34cdea:	d000      	beq.n	34cdee <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x24e>
  34cdec:	e101      	b.n	34cff2 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x452>
  34cdee:	6822      	ldr	r2, [r4, #0]
  34cdf0:	238c      	movs	r3, #140
  34cdf2:	1c20      	adds	r0, r4, #0
  34cdf4:	58d3      	ldr	r3, [r2, r3]
  34cdf6:	4798      	blx	r3
  34cdf8:	494c      	ldr	r1, [pc, #304]	(34cf2c <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x38c>)
  34cdfa:	f731 ed1e 	blx	27e838 <_stack+0x1fe838>
  34cdfe:	2800      	cmp	r0, #0
  34ce00:	d100      	bne.n	34ce04 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x264>
  34ce02:	e714      	b.n	34cc2e <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x8e>
  34ce04:	980a      	ldr	r0, [sp, #40]
  34ce06:	2800      	cmp	r0, #0
  34ce08:	d004      	beq.n	34ce14 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x274>
  34ce0a:	4b44      	ldr	r3, [pc, #272]	(34cf1c <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x37c>)
  34ce0c:	2202      	movs	r2, #2
  34ce0e:	5ce1      	ldrb	r1, [r4, r3]
  34ce10:	430a      	orrs	r2, r1
  34ce12:	54e2      	strb	r2, [r4, r3]
  34ce14:	6822      	ldr	r2, [r4, #0]
  34ce16:	23c4      	movs	r3, #196
  34ce18:	005b      	lsls	r3, r3, #1
  34ce1a:	58d6      	ldr	r6, [r2, r3]
  34ce1c:	1c20      	adds	r0, r4, #0
  34ce1e:	1c39      	adds	r1, r7, #0
  34ce20:	4642      	mov	r2, r8
  34ce22:	465b      	mov	r3, fp
  34ce24:	47b0      	blx	r6
  34ce26:	1e06      	subs	r6, r0, #0
  34ce28:	da00      	bge.n	34ce2c <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x28c>
  34ce2a:	e700      	b.n	34cc2e <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x8e>
  34ce2c:	9903      	ldr	r1, [sp, #12]
  34ce2e:	586b      	ldr	r3, [r5, r1]
  34ce30:	6818      	ldr	r0, [r3, #0]
  34ce32:	23b1      	movs	r3, #177
  34ce34:	00db      	lsls	r3, r3, #3
  34ce36:	58c3      	ldr	r3, [r0, r3]
  34ce38:	069a      	lsls	r2, r3, #26
  34ce3a:	d500      	bpl.n	34ce3e <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x29e>
  34ce3c:	e6f7      	b.n	34cc2e <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x8e>
  34ce3e:	6803      	ldr	r3, [r0, #0]
  34ce40:	6c5b      	ldr	r3, [r3, #68]
  34ce42:	4798      	blx	r3
  34ce44:	42a0      	cmp	r0, r4
  34ce46:	d003      	beq.n	34ce50 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x2b0>
  34ce48:	9b05      	ldr	r3, [sp, #20]
  34ce4a:	2b00      	cmp	r3, #0
  34ce4c:	d100      	bne.n	34ce50 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x2b0>
  34ce4e:	e6ee      	b.n	34cc2e <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x8e>
  34ce50:	f738 f8a4 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34ce54:	6823      	ldr	r3, [r4, #0]
  34ce56:	ad0d      	add	r5, sp, #52
  34ce58:	1c07      	adds	r7, r0, #0
  34ce5a:	1c21      	adds	r1, r4, #0
  34ce5c:	1c28      	adds	r0, r5, #0
  34ce5e:	6ddb      	ldr	r3, [r3, #92]
  34ce60:	4798      	blx	r3
  34ce62:	2300      	movs	r3, #0
  34ce64:	1c38      	adds	r0, r7, #0
  34ce66:	1c31      	adds	r1, r6, #0
  34ce68:	1c2a      	adds	r2, r5, #0
  34ce6a:	9300      	str	r3, [sp, #0]
  34ce6c:	f021 fd5e 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  34ce70:	e6dd      	b.n	34cc2e <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x8e>
  34ce72:	2180      	movs	r1, #128
  34ce74:	030a      	lsls	r2, r1, #12
  34ce76:	4692      	mov	sl, r2
  34ce78:	4213      	tst	r3, r2
  34ce7a:	d00b      	beq.n	34ce94 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x2f4>
  34ce7c:	4a30      	ldr	r2, [pc, #192]	(34cf40 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x3a0>)
  34ce7e:	4013      	ands	r3, r2
  34ce80:	51e3      	str	r3, [r4, r7]
  34ce82:	e6a8      	b.n	34cbd6 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x36>
  34ce84:	4648      	mov	r0, r9
  34ce86:	2100      	movs	r1, #0
  34ce88:	f732 e980 	blx	27f18c <_stack+0x1ff18c>
  34ce8c:	f731 ed82 	blx	27e994 <_stack+0x1fe994>
  34ce90:	4681      	mov	r9, r0
  34ce92:	e744      	b.n	34cd1e <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x17e>
  34ce94:	ab13      	add	r3, sp, #76
  34ce96:	4699      	mov	r9, r3
  34ce98:	6823      	ldr	r3, [r4, #0]
  34ce9a:	4648      	mov	r0, r9
  34ce9c:	1c21      	adds	r1, r4, #0
  34ce9e:	6e9b      	ldr	r3, [r3, #104]
  34cea0:	4798      	blx	r3
  34cea2:	9a13      	ldr	r2, [sp, #76]
  34cea4:	23cc      	movs	r3, #204
  34cea6:	005b      	lsls	r3, r3, #1
  34cea8:	4648      	mov	r0, r9
  34ceaa:	50e2      	str	r2, [r4, r3]
  34ceac:	6842      	ldr	r2, [r0, #4]
  34ceae:	23ce      	movs	r3, #206
  34ceb0:	005b      	lsls	r3, r3, #1
  34ceb2:	50e2      	str	r2, [r4, r3]
  34ceb4:	6882      	ldr	r2, [r0, #8]
  34ceb6:	23d0      	movs	r3, #208
  34ceb8:	005b      	lsls	r3, r3, #1
  34ceba:	50e2      	str	r2, [r4, r3]
  34cebc:	59e3      	ldr	r3, [r4, r7]
  34cebe:	4651      	mov	r1, sl
  34cec0:	430b      	orrs	r3, r1
  34cec2:	51e3      	str	r3, [r4, r7]
  34cec4:	e687      	b.n	34cbd6 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x36>
  34cec6:	4b15      	ldr	r3, [pc, #84]	(34cf1c <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x37c>)
  34cec8:	2202      	movs	r2, #2
  34ceca:	5ce1      	ldrb	r1, [r4, r3]
  34cecc:	430a      	orrs	r2, r1
  34cece:	54e2      	strb	r2, [r4, r3]
  34ced0:	e782      	b.n	34cdd8 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x238>
  34ced2:	4b1c      	ldr	r3, [pc, #112]	(34cf44 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x3a4>)
  34ced4:	2100      	movs	r1, #0
  34ced6:	58eb      	ldr	r3, [r5, r3]
  34ced8:	6818      	ldr	r0, [r3, #0]
  34ceda:	f768 fe49 	bl	2b5b70 <_ZN11CHudManager10pokeCarBarEb>
  34cede:	4b1a      	ldr	r3, [pc, #104]	(34cf48 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x3a8>)
  34cee0:	4649      	mov	r1, r9
  34cee2:	58eb      	ldr	r3, [r5, r3]
  34cee4:	6818      	ldr	r0, [r3, #0]
  34cee6:	f780 f9b5 	bl	2cd254 <_ZN18AchievementManager12recordDamageEi>
  34ceea:	e775      	b.n	34cdd8 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x238>
  34ceec:	4650      	mov	r0, sl
  34ceee:	f7c0 fb85 	bl	30d5fc <_ZN9Character15onVehicleBumpedEv>
  34cef2:	9a03      	ldr	r2, [sp, #12]
  34cef4:	58ab      	ldr	r3, [r5, r2]
  34cef6:	6818      	ldr	r0, [r3, #0]
  34cef8:	e74a      	b.n	34cd90 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x1f0>
  34cefa:	4650      	mov	r0, sl
  34cefc:	4649      	mov	r1, r9
  34cefe:	f78d fa37 	bl	2da370 <_ZN16CCarMorphingMesh13addBackWeightEf>
  34cf02:	e705      	b.n	34cd10 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x170>
  34cf04:	4b0c      	ldr	r3, [pc, #48]	(34cf38 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x398>)
  34cf06:	2100      	movs	r1, #0
  34cf08:	468a      	mov	sl, r1
  34cf0a:	9303      	str	r3, [sp, #12]
  34cf0c:	58eb      	ldr	r3, [r5, r3]
  34cf0e:	6818      	ldr	r0, [r3, #0]
  34cf10:	e744      	b.n	34cd9c <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x1fc>
  34cf12:	4b09      	ldr	r3, [pc, #36]	(34cf38 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x398>)
  34cf14:	9303      	str	r3, [sp, #12]
  34cf16:	58eb      	ldr	r3, [r5, r3]
  34cf18:	6818      	ldr	r0, [r3, #0]
  34cf1a:	e739      	b.n	34cd90 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x1f0>
  34cf1c:	00000225 	.word	0x00000225
  34cf20:	00326fb8 	.word	0x00326fb8
  34cf24:	447a0000 	.word	0x447a0000
  34cf28:	45610000 	.word	0x45610000
  34cf2c:	41200000 	.word	0x41200000
  34cf30:	42c80000 	.word	0x42c80000
  34cf34:	42a00000 	.word	0x42a00000
  34cf38:	00002844 	.word	0x00002844
  34cf3c:	00000584 	.word	0x00000584
  34cf40:	fff7ffff 	.word	0xfff7ffff
  34cf44:	000034a4 	.word	0x000034a4
  34cf48:	00000950 	.word	0x00000950
  34cf4c:	219a      	movs	r1, #154
  34cf4e:	0049      	lsls	r1, r1, #1
  34cf50:	5862      	ldr	r2, [r4, r1]
  34cf52:	4694      	mov	ip, r2
  34cf54:	229c      	movs	r2, #156
  34cf56:	0052      	lsls	r2, r2, #1
  34cf58:	58a3      	ldr	r3, [r4, r2]
  34cf5a:	9309      	str	r3, [sp, #36]
  34cf5c:	239e      	movs	r3, #158
  34cf5e:	005b      	lsls	r3, r3, #1
  34cf60:	58e0      	ldr	r0, [r4, r3]
  34cf62:	9008      	str	r0, [sp, #32]
  34cf64:	4658      	mov	r0, fp
  34cf66:	5841      	ldr	r1, [r0, r1]
  34cf68:	9107      	str	r1, [sp, #28]
  34cf6a:	5882      	ldr	r2, [r0, r2]
  34cf6c:	4661      	mov	r1, ip
  34cf6e:	9206      	str	r2, [sp, #24]
  34cf70:	58c3      	ldr	r3, [r0, r3]
  34cf72:	4660      	mov	r0, ip
  34cf74:	9304      	str	r3, [sp, #16]
  34cf76:	f732 e90a 	blx	27f18c <_stack+0x1ff18c>
  34cf7a:	900b      	str	r0, [sp, #44]
  34cf7c:	9809      	ldr	r0, [sp, #36]
  34cf7e:	1c01      	adds	r1, r0, #0
  34cf80:	f732 e904 	blx	27f18c <_stack+0x1ff18c>
  34cf84:	1c01      	adds	r1, r0, #0
  34cf86:	980b      	ldr	r0, [sp, #44]
  34cf88:	f732 e828 	blx	27efdc <_stack+0x1fefdc>
  34cf8c:	9009      	str	r0, [sp, #36]
  34cf8e:	9808      	ldr	r0, [sp, #32]
  34cf90:	1c01      	adds	r1, r0, #0
  34cf92:	f732 e8fc 	blx	27f18c <_stack+0x1ff18c>
  34cf96:	1c01      	adds	r1, r0, #0
  34cf98:	9809      	ldr	r0, [sp, #36]
  34cf9a:	f732 e820 	blx	27efdc <_stack+0x1fefdc>
  34cf9e:	9008      	str	r0, [sp, #32]
  34cfa0:	9807      	ldr	r0, [sp, #28]
  34cfa2:	1c01      	adds	r1, r0, #0
  34cfa4:	f732 e8f2 	blx	27f18c <_stack+0x1ff18c>
  34cfa8:	9007      	str	r0, [sp, #28]
  34cfaa:	9806      	ldr	r0, [sp, #24]
  34cfac:	1c01      	adds	r1, r0, #0
  34cfae:	f732 e8ee 	blx	27f18c <_stack+0x1ff18c>
  34cfb2:	1c01      	adds	r1, r0, #0
  34cfb4:	9807      	ldr	r0, [sp, #28]
  34cfb6:	f732 e812 	blx	27efdc <_stack+0x1fefdc>
  34cfba:	9006      	str	r0, [sp, #24]
  34cfbc:	9804      	ldr	r0, [sp, #16]
  34cfbe:	1c01      	adds	r1, r0, #0
  34cfc0:	f732 e8e4 	blx	27f18c <_stack+0x1ff18c>
  34cfc4:	1c01      	adds	r1, r0, #0
  34cfc6:	9806      	ldr	r0, [sp, #24]
  34cfc8:	f732 e808 	blx	27efdc <_stack+0x1fefdc>
  34cfcc:	1c01      	adds	r1, r0, #0
  34cfce:	9808      	ldr	r0, [sp, #32]
  34cfd0:	f731 ee06 	blx	27ebe0 <_stack+0x1febe0>
  34cfd4:	2800      	cmp	r0, #0
  34cfd6:	d100      	bne.n	34cfda <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x43a>
  34cfd8:	e6c0      	b.n	34cd5c <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x1bc>
  34cfda:	1c20      	adds	r0, r4, #0
  34cfdc:	f751 fad0 	bl	29e580 <_ZN17GameObjectManager5isCopEP11LevelObject>
  34cfe0:	2800      	cmp	r0, #0
  34cfe2:	d100      	bne.n	34cfe6 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x446>
  34cfe4:	e6ba      	b.n	34cd5c <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x1bc>
  34cfe6:	f73b fb19 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  34cfea:	2105      	movs	r1, #5
  34cfec:	f77c ffd8 	bl	2c9fa0 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  34cff0:	e6b4      	b.n	34cd5c <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x1bc>
  34cff2:	6822      	ldr	r2, [r4, #0]
  34cff4:	23c6      	movs	r3, #198
  34cff6:	005b      	lsls	r3, r3, #1
  34cff8:	58d3      	ldr	r3, [r2, r3]
  34cffa:	1c20      	adds	r0, r4, #0
  34cffc:	1c31      	adds	r1, r6, #0
  34cffe:	1c3a      	adds	r2, r7, #0
  34d000:	4798      	blx	r3
  34d002:	e6f4      	b.n	34cdee <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x24e>
  34d004:	21fc      	movs	r1, #252
  34d006:	4648      	mov	r0, r9
  34d008:	0589      	lsls	r1, r1, #22
  34d00a:	f732 e8c0 	blx	27f18c <_stack+0x1ff18c>
  34d00e:	1c01      	adds	r1, r0, #0
  34d010:	4650      	mov	r0, sl
  34d012:	f78d f99f 	bl	2da354 <_ZN16CCarMorphingMesh14addFrontWeightEf>
  34d016:	e67b      	b.n	34cd10 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x170>
  34d018:	6823      	ldr	r3, [r4, #0]
  34d01a:	208c      	movs	r0, #140
  34d01c:	581b      	ldr	r3, [r3, r0]
  34d01e:	1c20      	adds	r0, r4, #0
  34d020:	4798      	blx	r3
  34d022:	4659      	mov	r1, fp
  34d024:	9004      	str	r0, [sp, #16]
  34d026:	680b      	ldr	r3, [r1, #0]
  34d028:	228c      	movs	r2, #140
  34d02a:	4658      	mov	r0, fp
  34d02c:	589b      	ldr	r3, [r3, r2]
  34d02e:	4798      	blx	r3
  34d030:	1c01      	adds	r1, r0, #0
  34d032:	9804      	ldr	r0, [sp, #16]
  34d034:	f731 edd4 	blx	27ebe0 <_stack+0x1febe0>
  34d038:	2800      	cmp	r0, #0
  34d03a:	d103      	bne.n	34d044 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x4a4>
  34d03c:	9803      	ldr	r0, [sp, #12]
  34d03e:	582b      	ldr	r3, [r5, r0]
  34d040:	6818      	ldr	r0, [r3, #0]
  34d042:	e6a5      	b.n	34cd90 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x1f0>
  34d044:	4652      	mov	r2, sl
  34d046:	6811      	ldr	r1, [r2, #0]
  34d048:	22b8      	movs	r2, #184
  34d04a:	23a0      	movs	r3, #160
  34d04c:	588a      	ldr	r2, [r1, r2]
  34d04e:	4658      	mov	r0, fp
  34d050:	009b      	lsls	r3, r3, #2
  34d052:	58c3      	ldr	r3, [r0, r3]
  34d054:	4694      	mov	ip, r2
  34d056:	2100      	movs	r1, #0
  34d058:	4650      	mov	r0, sl
  34d05a:	2208      	movs	r2, #8
  34d05c:	47e0      	blx	ip
  34d05e:	9903      	ldr	r1, [sp, #12]
  34d060:	586b      	ldr	r3, [r5, r1]
  34d062:	6818      	ldr	r0, [r3, #0]
  34d064:	e694      	b.n	34cd90 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_+0x1f0>
