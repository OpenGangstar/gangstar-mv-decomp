/* _ZN6Player15getThreatFactorEP9Character
 * Player::getThreatFactor(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66121
 * Address: 0x00327ad9  Size: 0xe8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66121
 * Status: analysis listing
 */

00327ad8 <_ZN6Player15getThreatFactorEP9Character>:
  327ad8:	b570      	push	{r4, r5, r6, lr}
  327ada:	1c06      	adds	r6, r0, #0
  327adc:	1c08      	adds	r0, r1, #0
  327ade:	1c0c      	adds	r4, r1, #0
  327ae0:	f766 fe36 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  327ae4:	2800      	cmp	r0, #0
  327ae6:	d03b      	beq.n	327b60 <_ZN6Player15getThreatFactorEP9Character+0x88>
  327ae8:	23b3      	movs	r3, #179
  327aea:	00db      	lsls	r3, r3, #3
  327aec:	58e3      	ldr	r3, [r4, r3]
  327aee:	25fc      	movs	r5, #252
  327af0:	05ad      	lsls	r5, r5, #22
  327af2:	2b02      	cmp	r3, #2
  327af4:	d03b      	beq.n	327b6e <_ZN6Player15getThreatFactorEP9Character+0x96>
  327af6:	23ca      	movs	r3, #202
  327af8:	00db      	lsls	r3, r3, #3
  327afa:	58f3      	ldr	r3, [r6, r3]
  327afc:	429c      	cmp	r4, r3
  327afe:	d049      	beq.n	327b94 <_ZN6Player15getThreatFactorEP9Character+0xbc>
  327b00:	4a2d      	ldr	r2, [pc, #180]	(327bb8 <_ZN6Player15getThreatFactorEP9Character+0xe0>)
  327b02:	1d33      	adds	r3, r6, #4
  327b04:	58a2      	ldr	r2, [r4, r2]
  327b06:	429a      	cmp	r2, r3
  327b08:	d04f      	beq.n	327baa <_ZN6Player15getThreatFactorEP9Character+0xd2>
  327b0a:	1c20      	adds	r0, r4, #0
  327b0c:	f7e5 ff26 	bl	30d95c <_ZNK9Character6isDownEv>
  327b10:	2800      	cmp	r0, #0
  327b12:	d005      	beq.n	327b20 <_ZN6Player15getThreatFactorEP9Character+0x48>
  327b14:	21fa      	movs	r1, #250
  327b16:	1c28      	adds	r0, r5, #0
  327b18:	0589      	lsls	r1, r1, #22
  327b1a:	f757 eb38 	blx	27f18c <_stack+0x1ff18c>
  327b1e:	1c05      	adds	r5, r0, #0
  327b20:	1c20      	adds	r0, r4, #0
  327b22:	f7e4 fe9b 	bl	30c85c <_ZNK9Character12isKnockedOutEv>
  327b26:	2800      	cmp	r0, #0
  327b28:	d124      	bne.n	327b74 <_ZN6Player15getThreatFactorEP9Character+0x9c>
  327b2a:	23b3      	movs	r3, #179
  327b2c:	00db      	lsls	r3, r3, #3
  327b2e:	58e3      	ldr	r3, [r4, r3]
  327b30:	2b01      	cmp	r3, #1
  327b32:	d029      	beq.n	327b88 <_ZN6Player15getThreatFactorEP9Character+0xb0>
  327b34:	21ff      	movs	r1, #255
  327b36:	1c28      	adds	r0, r5, #0
  327b38:	0589      	lsls	r1, r1, #22
  327b3a:	f757 eb28 	blx	27f18c <_stack+0x1ff18c>
  327b3e:	1c05      	adds	r5, r0, #0
  327b40:	f79b fddc 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  327b44:	4b1d      	ldr	r3, [pc, #116]	(327bbc <_ZN6Player15getThreatFactorEP9Character+0xe4>)
  327b46:	58f1      	ldr	r1, [r6, r3]
  327b48:	23b3      	movs	r3, #179
  327b4a:	00db      	lsls	r3, r3, #3
  327b4c:	58e2      	ldr	r2, [r4, r3]
  327b4e:	f7fa f953 	bl	321df8 <_ZN15FactionsManager18getReputationLevelEii>
  327b52:	4240      	negs	r0, r0
  327b54:	f757 e91c 	blx	27ed90 <_stack+0x1fed90>
  327b58:	1c29      	adds	r1, r5, #0
  327b5a:	f757 ea40 	blx	27efdc <_stack+0x1fefdc>
  327b5e:	bd70      	pop	{r4, r5, r6, pc}
  327b60:	23b3      	movs	r3, #179
  327b62:	00db      	lsls	r3, r3, #3
  327b64:	58e3      	ldr	r3, [r4, r3]
  327b66:	25fe      	movs	r5, #254
  327b68:	05ad      	lsls	r5, r5, #22
  327b6a:	2b02      	cmp	r3, #2
  327b6c:	d1c3      	bne.n	327af6 <_ZN6Player15getThreatFactorEP9Character+0x1e>
  327b6e:	2080      	movs	r0, #128
  327b70:	05c0      	lsls	r0, r0, #23
  327b72:	e7f4      	b.n	327b5e <_ZN6Player15getThreatFactorEP9Character+0x86>
  327b74:	1c28      	adds	r0, r5, #0
  327b76:	2100      	movs	r1, #0
  327b78:	f757 eb08 	blx	27f18c <_stack+0x1ff18c>
  327b7c:	23b3      	movs	r3, #179
  327b7e:	00db      	lsls	r3, r3, #3
  327b80:	58e3      	ldr	r3, [r4, r3]
  327b82:	1c05      	adds	r5, r0, #0
  327b84:	2b01      	cmp	r3, #1
  327b86:	d1d5      	bne.n	327b34 <_ZN6Player15getThreatFactorEP9Character+0x5c>
  327b88:	1c28      	adds	r0, r5, #0
  327b8a:	2100      	movs	r1, #0
  327b8c:	f757 eafe 	blx	27f18c <_stack+0x1ff18c>
  327b90:	1c05      	adds	r5, r0, #0
  327b92:	e7d5      	b.n	327b40 <_ZN6Player15getThreatFactorEP9Character+0x68>
  327b94:	21ff      	movs	r1, #255
  327b96:	1c28      	adds	r0, r5, #0
  327b98:	0589      	lsls	r1, r1, #22
  327b9a:	f757 eaf8 	blx	27f18c <_stack+0x1ff18c>
  327b9e:	4a06      	ldr	r2, [pc, #24]	(327bb8 <_ZN6Player15getThreatFactorEP9Character+0xe0>)
  327ba0:	1d33      	adds	r3, r6, #4
  327ba2:	1c05      	adds	r5, r0, #0
  327ba4:	58a2      	ldr	r2, [r4, r2]
  327ba6:	429a      	cmp	r2, r3
  327ba8:	d1af      	bne.n	327b0a <_ZN6Player15getThreatFactorEP9Character+0x32>
  327baa:	21ff      	movs	r1, #255
  327bac:	1c28      	adds	r0, r5, #0
  327bae:	0589      	lsls	r1, r1, #22
  327bb0:	f757 eaec 	blx	27f18c <_stack+0x1ff18c>
  327bb4:	1c05      	adds	r5, r0, #0
  327bb6:	e7a8      	b.n	327b0a <_ZN6Player15getThreatFactorEP9Character+0x32>
  327bb8:	0000064c 	.word	0x0000064c
  327bbc:	0000059c 	.word	0x0000059c
