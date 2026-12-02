/* _ZN9Character16setMoveAnimationEfb
 * Character::setMoveAnimation(float, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66176
 * Address: 0x0030ee71  Size: 0x118
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66176
 * Status: analysis listing
 */

0030ee70 <_ZN9Character16setMoveAnimationEfb>:
  30ee70:	b5f0      	push	{r4, r5, r6, r7, lr}
  30ee72:	4657      	mov	r7, sl
  30ee74:	4646      	mov	r6, r8
  30ee76:	b4c0      	push	{r6, r7}
  30ee78:	b085      	sub	sp, #20
  30ee7a:	1c04      	adds	r4, r0, #0
  30ee7c:	1c0e      	adds	r6, r1, #0
  30ee7e:	4692      	mov	sl, r2
  30ee80:	f7fd fd6a 	bl	30c958 <_ZN9Character14calculateScaleEf>
  30ee84:	4b3e      	ldr	r3, [pc, #248]	(30ef80 <_ZN9Character16setMoveAnimationEfb+0x110>)
  30ee86:	1c05      	adds	r5, r0, #0
  30ee88:	5ce7      	ldrb	r7, [r4, r3]
  30ee8a:	2f00      	cmp	r7, #0
  30ee8c:	d01d      	beq.n	30eeca <_ZN9Character16setMoveAnimationEfb+0x5a>
  30ee8e:	2200      	movs	r2, #0
  30ee90:	3301      	adds	r3, #1
  30ee92:	2100      	movs	r1, #0
  30ee94:	54e2      	strb	r2, [r4, r3]
  30ee96:	1c30      	adds	r0, r6, #0
  30ee98:	f76f ecce 	blx	27e838 <_stack+0x1fe838>
  30ee9c:	2185      	movs	r1, #133
  30ee9e:	2800      	cmp	r0, #0
  30eea0:	d03b      	beq.n	30ef1a <_ZN9Character16setMoveAnimationEfb+0xaa>
  30eea2:	2001      	movs	r0, #1
  30eea4:	6822      	ldr	r2, [r4, #0]
  30eea6:	9000      	str	r0, [sp, #0]
  30eea8:	207d      	movs	r0, #125
  30eeaa:	9001      	str	r0, [sp, #4]
  30eeac:	23c4      	movs	r3, #196
  30eeae:	2000      	movs	r0, #0
  30eeb0:	9002      	str	r0, [sp, #8]
  30eeb2:	005b      	lsls	r3, r3, #1
  30eeb4:	58d6      	ldr	r6, [r2, r3]
  30eeb6:	1c20      	adds	r0, r4, #0
  30eeb8:	1c2a      	adds	r2, r5, #0
  30eeba:	2301      	movs	r3, #1
  30eebc:	47b0      	blx	r6
  30eebe:	b005      	add	sp, #20
  30eec0:	1c28      	adds	r0, r5, #0
  30eec2:	bc0c      	pop	{r2, r3}
  30eec4:	4690      	mov	r8, r2
  30eec6:	469a      	mov	sl, r3
  30eec8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30eeca:	4a2e      	ldr	r2, [pc, #184]	(30ef84 <_ZN9Character16setMoveAnimationEfb+0x114>)
  30eecc:	5ca3      	ldrb	r3, [r4, r2]
  30eece:	4690      	mov	r8, r2
  30eed0:	2b00      	cmp	r3, #0
  30eed2:	d10d      	bne.n	30eef0 <_ZN9Character16setMoveAnimationEfb+0x80>
  30eed4:	21fc      	movs	r1, #252
  30eed6:	54a3      	strb	r3, [r4, r2]
  30eed8:	1c30      	adds	r0, r6, #0
  30eeda:	0589      	lsls	r1, r1, #22
  30eedc:	f76f ecac 	blx	27e838 <_stack+0x1fe838>
  30eee0:	2800      	cmp	r0, #0
  30eee2:	d00e      	beq.n	30ef02 <_ZN9Character16setMoveAnimationEfb+0x92>
  30eee4:	4653      	mov	r3, sl
  30eee6:	217b      	movs	r1, #123
  30eee8:	2b00      	cmp	r3, #0
  30eeea:	d1da      	bne.n	30eea2 <_ZN9Character16setMoveAnimationEfb+0x32>
  30eeec:	2103      	movs	r1, #3
  30eeee:	e7d8      	b.n	30eea2 <_ZN9Character16setMoveAnimationEfb+0x32>
  30eef0:	21fc      	movs	r1, #252
  30eef2:	1c30      	adds	r0, r6, #0
  30eef4:	0589      	lsls	r1, r1, #22
  30eef6:	f76f eca0 	blx	27e838 <_stack+0x1fe838>
  30eefa:	2800      	cmp	r0, #0
  30eefc:	d115      	bne.n	30ef2a <_ZN9Character16setMoveAnimationEfb+0xba>
  30eefe:	4643      	mov	r3, r8
  30ef00:	54e7      	strb	r7, [r4, r3]
  30ef02:	1c30      	adds	r0, r6, #0
  30ef04:	2100      	movs	r1, #0
  30ef06:	f76f ec98 	blx	27e838 <_stack+0x1fe838>
  30ef0a:	2800      	cmp	r0, #0
  30ef0c:	d009      	beq.n	30ef22 <_ZN9Character16setMoveAnimationEfb+0xb2>
  30ef0e:	4652      	mov	r2, sl
  30ef10:	21a4      	movs	r1, #164
  30ef12:	2a00      	cmp	r2, #0
  30ef14:	d1c5      	bne.n	30eea2 <_ZN9Character16setMoveAnimationEfb+0x32>
  30ef16:	2105      	movs	r1, #5
  30ef18:	e7c3      	b.n	30eea2 <_ZN9Character16setMoveAnimationEfb+0x32>
  30ef1a:	25fe      	movs	r5, #254
  30ef1c:	2186      	movs	r1, #134
  30ef1e:	05ad      	lsls	r5, r5, #22
  30ef20:	e7bf      	b.n	30eea2 <_ZN9Character16setMoveAnimationEfb+0x32>
  30ef22:	25fe      	movs	r5, #254
  30ef24:	2153      	movs	r1, #83
  30ef26:	05ad      	lsls	r5, r5, #22
  30ef28:	e7bb      	b.n	30eea2 <_ZN9Character16setMoveAnimationEfb+0x32>
  30ef2a:	6823      	ldr	r3, [r4, #0]
  30ef2c:	269e      	movs	r6, #158
  30ef2e:	0076      	lsls	r6, r6, #1
  30ef30:	599b      	ldr	r3, [r3, r6]
  30ef32:	1c20      	adds	r0, r4, #0
  30ef34:	4798      	blx	r3
  30ef36:	2800      	cmp	r0, #0
  30ef38:	d007      	beq.n	30ef4a <_ZN9Character16setMoveAnimationEfb+0xda>
  30ef3a:	6823      	ldr	r3, [r4, #0]
  30ef3c:	1c20      	adds	r0, r4, #0
  30ef3e:	599b      	ldr	r3, [r3, r6]
  30ef40:	4798      	blx	r3
  30ef42:	f7b6 fb21 	bl	2c5588 <_ZNK6Weapon11isTwoHandedEv>
  30ef46:	2800      	cmp	r0, #0
  30ef48:	d10e      	bne.n	30ef68 <_ZN9Character16setMoveAnimationEfb+0xf8>
  30ef4a:	f790 f97f 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30ef4e:	1c23      	adds	r3, r4, #0
  30ef50:	332c      	adds	r3, #44
  30ef52:	2283      	movs	r2, #131
  30ef54:	1c19      	adds	r1, r3, #0
  30ef56:	9200      	str	r2, [sp, #0]
  30ef58:	f020 ff6e 	bl	32fe38 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  30ef5c:	2395      	movs	r3, #149
  30ef5e:	00db      	lsls	r3, r3, #3
  30ef60:	2200      	movs	r2, #0
  30ef62:	54e2      	strb	r2, [r4, r3]
  30ef64:	2183      	movs	r1, #131
  30ef66:	e79c      	b.n	30eea2 <_ZN9Character16setMoveAnimationEfb+0x32>
  30ef68:	f790 f970 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30ef6c:	1c23      	adds	r3, r4, #0
  30ef6e:	332c      	adds	r3, #44
  30ef70:	2284      	movs	r2, #132
  30ef72:	9200      	str	r2, [sp, #0]
  30ef74:	1c19      	adds	r1, r3, #0
  30ef76:	2283      	movs	r2, #131
  30ef78:	f020 ff5e 	bl	32fe38 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  30ef7c:	e7ee      	b.n	30ef5c <_ZN9Character16setMoveAnimationEfb+0xec>
  30ef7e:	46c0      	nop			(mov r8, r8)
  30ef80:	00000665 	.word	0x00000665
  30ef84:	00000666 	.word	0x00000666
