/* _ZN6Weapon24getTargetPointedByWeaponEP9Character
 * Weapon::getTargetPointedByWeapon(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48125
 * Address: 0x002c5b4d  Size: 0xee
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48125
 * Status: analysis listing
 */

002c5b4c <_ZN6Weapon24getTargetPointedByWeaponEP9Character>:
  2c5b4c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c5b4e:	465f      	mov	r7, fp
  2c5b50:	4656      	mov	r6, sl
  2c5b52:	464d      	mov	r5, r9
  2c5b54:	4644      	mov	r4, r8
  2c5b56:	b4f0      	push	{r4, r5, r6, r7}
  2c5b58:	b099      	sub	sp, #100
  2c5b5a:	9107      	str	r1, [sp, #28]
  2c5b5c:	4681      	mov	r9, r0
  2c5b5e:	f08b f985 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c5b62:	f08a fe53 	bl	35080c <_ZNK13CameraManager11getPositionEv>
  2c5b66:	6803      	ldr	r3, [r0, #0]
  2c5b68:	ac14      	add	r4, sp, #80
  2c5b6a:	ad11      	add	r5, sp, #68
  2c5b6c:	9314      	str	r3, [sp, #80]
  2c5b6e:	6843      	ldr	r3, [r0, #4]
  2c5b70:	6063      	str	r3, [r4, #4]
  2c5b72:	6883      	ldr	r3, [r0, #8]
  2c5b74:	60a3      	str	r3, [r4, #8]
  2c5b76:	f08b f979 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c5b7a:	f08a feb5 	bl	3508e8 <_ZNK13CameraManager9getLookAtEv>
  2c5b7e:	6861      	ldr	r1, [r4, #4]
  2c5b80:	1c06      	adds	r6, r0, #0
  2c5b82:	6840      	ldr	r0, [r0, #4]
  2c5b84:	f7b8 ee8e 	blx	27e8a4 <_stack+0x1fe8a4>
  2c5b88:	68a1      	ldr	r1, [r4, #8]
  2c5b8a:	1c07      	adds	r7, r0, #0
  2c5b8c:	68b0      	ldr	r0, [r6, #8]
  2c5b8e:	f7b8 ee8a 	blx	27e8a4 <_stack+0x1fe8a4>
  2c5b92:	9914      	ldr	r1, [sp, #80]
  2c5b94:	4680      	mov	r8, r0
  2c5b96:	6830      	ldr	r0, [r6, #0]
  2c5b98:	f7b8 ee84 	blx	27e8a4 <_stack+0x1fe8a4>
  2c5b9c:	4642      	mov	r2, r8
  2c5b9e:	9011      	str	r0, [sp, #68]
  2c5ba0:	1c28      	adds	r0, r5, #0
  2c5ba2:	606f      	str	r7, [r5, #4]
  2c5ba4:	60aa      	str	r2, [r5, #8]
  2c5ba6:	af0e      	add	r7, sp, #56
  2c5ba8:	f7ca f966 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2c5bac:	2300      	movs	r3, #0
  2c5bae:	aa0b      	add	r2, sp, #44
  2c5bb0:	6053      	str	r3, [r2, #4]
  2c5bb2:	6093      	str	r3, [r2, #8]
  2c5bb4:	607b      	str	r3, [r7, #4]
  2c5bb6:	60bb      	str	r3, [r7, #8]
  2c5bb8:	4648      	mov	r0, r9
  2c5bba:	469a      	mov	sl, r3
  2c5bbc:	4690      	mov	r8, r2
  2c5bbe:	930e      	str	r3, [sp, #56]
  2c5bc0:	930b      	str	r3, [sp, #44]
  2c5bc2:	9317      	str	r3, [sp, #92]
  2c5bc4:	f7ff fcb8 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  2c5bc8:	f7b9 e8e2 	blx	27ed90 <_stack+0x1fed90>
  2c5bcc:	6869      	ldr	r1, [r5, #4]
  2c5bce:	1c06      	adds	r6, r0, #0
  2c5bd0:	f7b9 eadc 	blx	27f18c <_stack+0x1ff18c>
  2c5bd4:	68a9      	ldr	r1, [r5, #8]
  2c5bd6:	4683      	mov	fp, r0
  2c5bd8:	1c30      	adds	r0, r6, #0
  2c5bda:	f7b9 ead8 	blx	27f18c <_stack+0x1ff18c>
  2c5bde:	9911      	ldr	r1, [sp, #68]
  2c5be0:	4681      	mov	r9, r0
  2c5be2:	1c30      	adds	r0, r6, #0
  2c5be4:	f7b9 ead2 	blx	27f18c <_stack+0x1ff18c>
  2c5be8:	ad08      	add	r5, sp, #32
  2c5bea:	465b      	mov	r3, fp
  2c5bec:	606b      	str	r3, [r5, #4]
  2c5bee:	464a      	mov	r2, r9
  2c5bf0:	2301      	movs	r3, #1
  2c5bf2:	60aa      	str	r2, [r5, #8]
  2c5bf4:	9300      	str	r3, [sp, #0]
  2c5bf6:	4653      	mov	r3, sl
  2c5bf8:	9301      	str	r3, [sp, #4]
  2c5bfa:	ab17      	add	r3, sp, #92
  2c5bfc:	4642      	mov	r2, r8
  2c5bfe:	9304      	str	r3, [sp, #16]
  2c5c00:	4653      	mov	r3, sl
  2c5c02:	9008      	str	r0, [sp, #32]
  2c5c04:	9203      	str	r2, [sp, #12]
  2c5c06:	9305      	str	r3, [sp, #20]
  2c5c08:	9807      	ldr	r0, [sp, #28]
  2c5c0a:	2300      	movs	r3, #0
  2c5c0c:	1c21      	adds	r1, r4, #0
  2c5c0e:	1c2a      	adds	r2, r5, #0
  2c5c10:	9702      	str	r7, [sp, #8]
  2c5c12:	f7d9 ffef 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  2c5c16:	9b17      	ldr	r3, [sp, #92]
  2c5c18:	2b00      	cmp	r3, #0
  2c5c1a:	d00c      	beq.n	2c5c36 <_ZN6Weapon24getTargetPointedByWeaponEP9Character+0xea>
  2c5c1c:	68da      	ldr	r2, [r3, #12]
  2c5c1e:	2390      	movs	r3, #144
  2c5c20:	58d3      	ldr	r3, [r2, r3]
  2c5c22:	2b00      	cmp	r3, #0
  2c5c24:	d007      	beq.n	2c5c36 <_ZN6Weapon24getTargetPointedByWeaponEP9Character+0xea>
  2c5c26:	6818      	ldr	r0, [r3, #0]
  2c5c28:	b019      	add	sp, #100
  2c5c2a:	bc3c      	pop	{r2, r3, r4, r5}
  2c5c2c:	4690      	mov	r8, r2
  2c5c2e:	4699      	mov	r9, r3
  2c5c30:	46a2      	mov	sl, r4
  2c5c32:	46ab      	mov	fp, r5
  2c5c34:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c5c36:	2000      	movs	r0, #0
  2c5c38:	e7f6      	b.n	2c5c28 <_ZN6Weapon24getTargetPointedByWeaponEP9Character+0xdc>
