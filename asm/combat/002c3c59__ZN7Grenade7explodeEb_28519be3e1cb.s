/* _ZN7Grenade7explodeEb
 * Grenade::explode(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47008
 * Address: 0x002c3c59  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Grenade
 * Source file candidate: Grenade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47008
 * Status: analysis listing
 */

002c3c58 <_ZN7Grenade7explodeEb>:
  2c3c58:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c3c5a:	6ac3      	ldr	r3, [r0, #44]
  2c3c5c:	1c0f      	adds	r7, r1, #0
  2c3c5e:	2208      	movs	r2, #8
  2c3c60:	8819      	ldrh	r1, [r3, #0]
  2c3c62:	b08f      	sub	sp, #60
  2c3c64:	1c04      	adds	r4, r0, #0
  2c3c66:	430a      	orrs	r2, r1
  2c3c68:	801a      	strh	r2, [r3, #0]
  2c3c6a:	218c      	movs	r1, #140
  2c3c6c:	2200      	movs	r2, #0
  2c3c6e:	505a      	str	r2, [r3, r1]
  2c3c70:	641a      	str	r2, [r3, #64]
  2c3c72:	645a      	str	r2, [r3, #68]
  2c3c74:	649a      	str	r2, [r3, #72]
  2c3c76:	64da      	str	r2, [r3, #76]
  2c3c78:	651a      	str	r2, [r3, #80]
  2c3c7a:	655a      	str	r2, [r3, #84]
  2c3c7c:	2201      	movs	r2, #1
  2c3c7e:	2360      	movs	r3, #96
  2c3c80:	54c2      	strb	r2, [r0, r3]
  2c3c82:	f7c1 f98b 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c3c86:	6823      	ldr	r3, [r4, #0]
  2c3c88:	ad0b      	add	r5, sp, #44
  2c3c8a:	1c06      	adds	r6, r0, #0
  2c3c8c:	6ddb      	ldr	r3, [r3, #92]
  2c3c8e:	1c28      	adds	r0, r5, #0
  2c3c90:	1c21      	adds	r1, r4, #0
  2c3c92:	4798      	blx	r3
  2c3c94:	2300      	movs	r3, #0
  2c3c96:	1c30      	adds	r0, r6, #0
  2c3c98:	21e7      	movs	r1, #231
  2c3c9a:	1c2a      	adds	r2, r5, #0
  2c3c9c:	9300      	str	r3, [sp, #0]
  2c3c9e:	f0aa fe45 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c3ca2:	2f00      	cmp	r7, #0
  2c3ca4:	d010      	beq.n	2c3cc8 <_ZN7Grenade7explodeEb+0x70>
  2c3ca6:	6823      	ldr	r3, [r4, #0]
  2c3ca8:	ad08      	add	r5, sp, #32
  2c3caa:	1c21      	adds	r1, r4, #0
  2c3cac:	6ddb      	ldr	r3, [r3, #92]
  2c3cae:	1c28      	adds	r0, r5, #0
  2c3cb0:	4798      	blx	r3
  2c3cb2:	6ca0      	ldr	r0, [r4, #72]
  2c3cb4:	f7bb e86c 	blx	27ed90 <_stack+0x1fed90>
  2c3cb8:	aa05      	add	r2, sp, #20
  2c3cba:	9005      	str	r0, [sp, #20]
  2c3cbc:	6050      	str	r0, [r2, #4]
  2c3cbe:	6090      	str	r0, [r2, #8]
  2c3cc0:	1c29      	adds	r1, r5, #0
  2c3cc2:	2000      	movs	r0, #0
  2c3cc4:	f7ff ff5c 	bl	2c3b80 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_>
  2c3cc8:	6823      	ldr	r3, [r4, #0]
  2c3cca:	ae02      	add	r6, sp, #8
  2c3ccc:	1c30      	adds	r0, r6, #0
  2c3cce:	1c21      	adds	r1, r4, #0
  2c3cd0:	6ddb      	ldr	r3, [r3, #92]
  2c3cd2:	6b67      	ldr	r7, [r4, #52]
  2c3cd4:	4798      	blx	r3
  2c3cd6:	6be0      	ldr	r0, [r4, #60]
  2c3cd8:	f7bb e85a 	blx	27ed90 <_stack+0x1fed90>
  2c3cdc:	6ba2      	ldr	r2, [r4, #56]
  2c3cde:	2500      	movs	r5, #0
  2c3ce0:	1c03      	adds	r3, r0, #0
  2c3ce2:	9200      	str	r2, [sp, #0]
  2c3ce4:	1c39      	adds	r1, r7, #0
  2c3ce6:	1c32      	adds	r2, r6, #0
  2c3ce8:	1c20      	adds	r0, r4, #0
  2c3cea:	9501      	str	r5, [sp, #4]
  2c3cec:	f7ff fd26 	bl	2c373c <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib>
  2c3cf0:	6b23      	ldr	r3, [r4, #48]
  2c3cf2:	b00f      	add	sp, #60
  2c3cf4:	66dd      	str	r5, [r3, #108]
  2c3cf6:	bdf0      	pop	{r4, r5, r6, r7, pc}
