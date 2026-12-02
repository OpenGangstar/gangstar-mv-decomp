/* _ZN6Rocket7explodeEb
 * Rocket::explode(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66190
 * Address: 0x002c4e75  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Rocket
 * Source file candidate: Rocket.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66190
 * Status: analysis listing
 */

002c4e74 <_ZN6Rocket7explodeEb>:
  2c4e74:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c4e76:	6ac3      	ldr	r3, [r0, #44]
  2c4e78:	1c0f      	adds	r7, r1, #0
  2c4e7a:	2208      	movs	r2, #8
  2c4e7c:	8819      	ldrh	r1, [r3, #0]
  2c4e7e:	b08f      	sub	sp, #60
  2c4e80:	1c04      	adds	r4, r0, #0
  2c4e82:	430a      	orrs	r2, r1
  2c4e84:	801a      	strh	r2, [r3, #0]
  2c4e86:	218c      	movs	r1, #140
  2c4e88:	2200      	movs	r2, #0
  2c4e8a:	505a      	str	r2, [r3, r1]
  2c4e8c:	641a      	str	r2, [r3, #64]
  2c4e8e:	645a      	str	r2, [r3, #68]
  2c4e90:	649a      	str	r2, [r3, #72]
  2c4e92:	64da      	str	r2, [r3, #76]
  2c4e94:	651a      	str	r2, [r3, #80]
  2c4e96:	655a      	str	r2, [r3, #84]
  2c4e98:	2201      	movs	r2, #1
  2c4e9a:	2358      	movs	r3, #88
  2c4e9c:	54c2      	strb	r2, [r0, r3]
  2c4e9e:	f7c0 f87d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c4ea2:	6823      	ldr	r3, [r4, #0]
  2c4ea4:	ad0b      	add	r5, sp, #44
  2c4ea6:	1c06      	adds	r6, r0, #0
  2c4ea8:	6ddb      	ldr	r3, [r3, #92]
  2c4eaa:	1c28      	adds	r0, r5, #0
  2c4eac:	1c21      	adds	r1, r4, #0
  2c4eae:	4798      	blx	r3
  2c4eb0:	2300      	movs	r3, #0
  2c4eb2:	1c30      	adds	r0, r6, #0
  2c4eb4:	21f9      	movs	r1, #249
  2c4eb6:	1c2a      	adds	r2, r5, #0
  2c4eb8:	9300      	str	r3, [sp, #0]
  2c4eba:	f0a9 fd37 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c4ebe:	2f00      	cmp	r7, #0
  2c4ec0:	d010      	beq.n	2c4ee4 <_ZN6Rocket7explodeEb+0x70>
  2c4ec2:	6823      	ldr	r3, [r4, #0]
  2c4ec4:	ad08      	add	r5, sp, #32
  2c4ec6:	1c21      	adds	r1, r4, #0
  2c4ec8:	6ddb      	ldr	r3, [r3, #92]
  2c4eca:	1c28      	adds	r0, r5, #0
  2c4ecc:	4798      	blx	r3
  2c4ece:	6ca0      	ldr	r0, [r4, #72]
  2c4ed0:	f7b9 ef5e 	blx	27ed90 <_stack+0x1fed90>
  2c4ed4:	aa05      	add	r2, sp, #20
  2c4ed6:	9005      	str	r0, [sp, #20]
  2c4ed8:	6050      	str	r0, [r2, #4]
  2c4eda:	6090      	str	r0, [r2, #8]
  2c4edc:	1c29      	adds	r1, r5, #0
  2c4ede:	2000      	movs	r0, #0
  2c4ee0:	f7fe fe4e 	bl	2c3b80 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_>
  2c4ee4:	6823      	ldr	r3, [r4, #0]
  2c4ee6:	ad02      	add	r5, sp, #8
  2c4ee8:	1c28      	adds	r0, r5, #0
  2c4eea:	1c21      	adds	r1, r4, #0
  2c4eec:	6ddb      	ldr	r3, [r3, #92]
  2c4eee:	6b66      	ldr	r6, [r4, #52]
  2c4ef0:	4798      	blx	r3
  2c4ef2:	6be0      	ldr	r0, [r4, #60]
  2c4ef4:	f7b9 ef4c 	blx	27ed90 <_stack+0x1fed90>
  2c4ef8:	6ba2      	ldr	r2, [r4, #56]
  2c4efa:	1c03      	adds	r3, r0, #0
  2c4efc:	1c31      	adds	r1, r6, #0
  2c4efe:	9200      	str	r2, [sp, #0]
  2c4f00:	2200      	movs	r2, #0
  2c4f02:	9201      	str	r2, [sp, #4]
  2c4f04:	1c20      	adds	r0, r4, #0
  2c4f06:	1c2a      	adds	r2, r5, #0
  2c4f08:	f7fe fc18 	bl	2c373c <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib>
  2c4f0c:	b00f      	add	sp, #60
  2c4f0e:	bdf0      	pop	{r4, r5, r6, r7, pc}
