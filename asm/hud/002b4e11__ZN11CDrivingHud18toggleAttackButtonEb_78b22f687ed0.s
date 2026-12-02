/* _ZN11CDrivingHud18toggleAttackButtonEb
 * CDrivingHud::toggleAttackButton(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50787
 * Address: 0x002b4e11  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CDrivingHud
 * Source file candidate: CDrivingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50787
 * Status: analysis listing
 */

002b4e10 <_ZN11CDrivingHud18toggleAttackButtonEb>:
  2b4e10:	b510      	push	{r4, lr}
  2b4e12:	7903      	ldrb	r3, [r0, #4]
  2b4e14:	2b00      	cmp	r3, #0
  2b4e16:	d00d      	beq.n	2b4e34 <_ZN11CDrivingHud18toggleAttackButtonEb+0x24>
  2b4e18:	2900      	cmp	r1, #0
  2b4e1a:	d00c      	beq.n	2b4e36 <_ZN11CDrivingHud18toggleAttackButtonEb+0x26>
  2b4e1c:	6901      	ldr	r1, [r0, #16]
  2b4e1e:	23e0      	movs	r3, #224
  2b4e20:	02db      	lsls	r3, r3, #11
  2b4e22:	6a0a      	ldr	r2, [r1, #32]
  2b4e24:	429a      	cmp	r2, r3
  2b4e26:	d041      	beq.n	2b4eac <_ZN11CDrivingHud18toggleAttackButtonEb+0x9c>
  2b4e28:	4b25      	ldr	r3, [pc, #148]	(2b4ec0 <_ZN11CDrivingHud18toggleAttackButtonEb+0xb0>)
  2b4e2a:	429a      	cmp	r2, r3
  2b4e2c:	d018      	beq.n	2b4e60 <_ZN11CDrivingHud18toggleAttackButtonEb+0x50>
  2b4e2e:	4b25      	ldr	r3, [pc, #148]	(2b4ec4 <_ZN11CDrivingHud18toggleAttackButtonEb+0xb4>)
  2b4e30:	429a      	cmp	r2, r3
  2b4e32:	d028      	beq.n	2b4e86 <_ZN11CDrivingHud18toggleAttackButtonEb+0x76>
  2b4e34:	bd10      	pop	{r4, pc}
  2b4e36:	6901      	ldr	r1, [r0, #16]
  2b4e38:	23e0      	movs	r3, #224
  2b4e3a:	02db      	lsls	r3, r3, #11
  2b4e3c:	6a0a      	ldr	r2, [r1, #32]
  2b4e3e:	429a      	cmp	r2, r3
  2b4e40:	d02b      	beq.n	2b4e9a <_ZN11CDrivingHud18toggleAttackButtonEb+0x8a>
  2b4e42:	4b1f      	ldr	r3, [pc, #124]	(2b4ec0 <_ZN11CDrivingHud18toggleAttackButtonEb+0xb0>)
  2b4e44:	429a      	cmp	r2, r3
  2b4e46:	d015      	beq.n	2b4e74 <_ZN11CDrivingHud18toggleAttackButtonEb+0x64>
  2b4e48:	4b1e      	ldr	r3, [pc, #120]	(2b4ec4 <_ZN11CDrivingHud18toggleAttackButtonEb+0xb4>)
  2b4e4a:	429a      	cmp	r2, r3
  2b4e4c:	d1f2      	bne.n	2b4e34 <_ZN11CDrivingHud18toggleAttackButtonEb+0x24>
  2b4e4e:	6882      	ldr	r2, [r0, #8]
  2b4e50:	4b1d      	ldr	r3, [pc, #116]	(2b4ec8 <_ZN11CDrivingHud18toggleAttackButtonEb+0xb8>)
  2b4e52:	4013      	ands	r3, r2
  2b4e54:	6083      	str	r3, [r0, #8]
  2b4e56:	6b48      	ldr	r0, [r1, #52]
  2b4e58:	6803      	ldr	r3, [r0, #0]
  2b4e5a:	68db      	ldr	r3, [r3, #12]
  2b4e5c:	4798      	blx	r3
  2b4e5e:	e7e9      	b.n	2b4e34 <_ZN11CDrivingHud18toggleAttackButtonEb+0x24>
  2b4e60:	6882      	ldr	r2, [r0, #8]
  2b4e62:	2380      	movs	r3, #128
  2b4e64:	035b      	lsls	r3, r3, #13
  2b4e66:	4313      	orrs	r3, r2
  2b4e68:	6083      	str	r3, [r0, #8]
  2b4e6a:	6e88      	ldr	r0, [r1, #104]
  2b4e6c:	6803      	ldr	r3, [r0, #0]
  2b4e6e:	691b      	ldr	r3, [r3, #16]
  2b4e70:	4798      	blx	r3
  2b4e72:	e7df      	b.n	2b4e34 <_ZN11CDrivingHud18toggleAttackButtonEb+0x24>
  2b4e74:	6882      	ldr	r2, [r0, #8]
  2b4e76:	4b15      	ldr	r3, [pc, #84]	(2b4ecc <_ZN11CDrivingHud18toggleAttackButtonEb+0xbc>)
  2b4e78:	4013      	ands	r3, r2
  2b4e7a:	6083      	str	r3, [r0, #8]
  2b4e7c:	6e88      	ldr	r0, [r1, #104]
  2b4e7e:	6803      	ldr	r3, [r0, #0]
  2b4e80:	68db      	ldr	r3, [r3, #12]
  2b4e82:	4798      	blx	r3
  2b4e84:	e7d6      	b.n	2b4e34 <_ZN11CDrivingHud18toggleAttackButtonEb+0x24>
  2b4e86:	6882      	ldr	r2, [r0, #8]
  2b4e88:	2380      	movs	r3, #128
  2b4e8a:	01db      	lsls	r3, r3, #7
  2b4e8c:	4313      	orrs	r3, r2
  2b4e8e:	6083      	str	r3, [r0, #8]
  2b4e90:	6b48      	ldr	r0, [r1, #52]
  2b4e92:	6803      	ldr	r3, [r0, #0]
  2b4e94:	691b      	ldr	r3, [r3, #16]
  2b4e96:	4798      	blx	r3
  2b4e98:	e7cc      	b.n	2b4e34 <_ZN11CDrivingHud18toggleAttackButtonEb+0x24>
  2b4e9a:	6882      	ldr	r2, [r0, #8]
  2b4e9c:	4b0c      	ldr	r3, [pc, #48]	(2b4ed0 <_ZN11CDrivingHud18toggleAttackButtonEb+0xc0>)
  2b4e9e:	4013      	ands	r3, r2
  2b4ea0:	6083      	str	r3, [r0, #8]
  2b4ea2:	6e08      	ldr	r0, [r1, #96]
  2b4ea4:	6803      	ldr	r3, [r0, #0]
  2b4ea6:	68db      	ldr	r3, [r3, #12]
  2b4ea8:	4798      	blx	r3
  2b4eaa:	e7c3      	b.n	2b4e34 <_ZN11CDrivingHud18toggleAttackButtonEb+0x24>
  2b4eac:	6882      	ldr	r2, [r0, #8]
  2b4eae:	2380      	movs	r3, #128
  2b4eb0:	025b      	lsls	r3, r3, #9
  2b4eb2:	4313      	orrs	r3, r2
  2b4eb4:	6083      	str	r3, [r0, #8]
  2b4eb6:	6e08      	ldr	r0, [r1, #96]
  2b4eb8:	6803      	ldr	r3, [r0, #0]
  2b4eba:	691b      	ldr	r3, [r3, #16]
  2b4ebc:	4798      	blx	r3
  2b4ebe:	e7b9      	b.n	2b4e34 <_ZN11CDrivingHud18toggleAttackButtonEb+0x24>
  2b4ec0:	00300008 	.word	0x00300008
  2b4ec4:	0000c004 	.word	0x0000c004
  2b4ec8:	ffffbfff 	.word	0xffffbfff
  2b4ecc:	ffefffff 	.word	0xffefffff
  2b4ed0:	fffeffff 	.word	0xfffeffff
