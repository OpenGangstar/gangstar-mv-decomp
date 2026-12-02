/* _ZN11CHudManager4freeEv
 * CHudManager::free()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47704
 * Address: 0x002b6c0d  Size: 0x392
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47704
 * Status: analysis listing
 */

002b6c0c <_ZN11CHudManager4freeEv>:
  2b6c0c:	b570      	push	{r4, r5, r6, lr}
  2b6c0e:	1c04      	adds	r4, r0, #0
  2b6c10:	f7ff fc06 	bl	2b6420 <_ZN11CHudManager23unregDrawableComponentsEv>
  2b6c14:	1c20      	adds	r0, r4, #0
  2b6c16:	f7ff fb57 	bl	2b62c8 <_ZN11CHudManager24unregUpdatableComponentsEv>
  2b6c1a:	6ee0      	ldr	r0, [r4, #108]
  2b6c1c:	2800      	cmp	r0, #0
  2b6c1e:	d002      	beq.n	2b6c26 <_ZN11CHudManager4freeEv+0x1a>
  2b6c20:	6803      	ldr	r3, [r0, #0]
  2b6c22:	685b      	ldr	r3, [r3, #4]
  2b6c24:	4798      	blx	r3
  2b6c26:	6f20      	ldr	r0, [r4, #112]
  2b6c28:	2300      	movs	r3, #0
  2b6c2a:	66e3      	str	r3, [r4, #108]
  2b6c2c:	2800      	cmp	r0, #0
  2b6c2e:	d002      	beq.n	2b6c36 <_ZN11CHudManager4freeEv+0x2a>
  2b6c30:	6803      	ldr	r3, [r0, #0]
  2b6c32:	685b      	ldr	r3, [r3, #4]
  2b6c34:	4798      	blx	r3
  2b6c36:	2300      	movs	r3, #0
  2b6c38:	6723      	str	r3, [r4, #112]
  2b6c3a:	2390      	movs	r3, #144
  2b6c3c:	58e0      	ldr	r0, [r4, r3]
  2b6c3e:	2800      	cmp	r0, #0
  2b6c40:	d002      	beq.n	2b6c48 <_ZN11CHudManager4freeEv+0x3c>
  2b6c42:	6803      	ldr	r3, [r0, #0]
  2b6c44:	685b      	ldr	r3, [r3, #4]
  2b6c46:	4798      	blx	r3
  2b6c48:	6a60      	ldr	r0, [r4, #36]
  2b6c4a:	2200      	movs	r2, #0
  2b6c4c:	2390      	movs	r3, #144
  2b6c4e:	50e2      	str	r2, [r4, r3]
  2b6c50:	2800      	cmp	r0, #0
  2b6c52:	d002      	beq.n	2b6c5a <_ZN11CHudManager4freeEv+0x4e>
  2b6c54:	6803      	ldr	r3, [r0, #0]
  2b6c56:	685b      	ldr	r3, [r3, #4]
  2b6c58:	4798      	blx	r3
  2b6c5a:	6aa0      	ldr	r0, [r4, #40]
  2b6c5c:	2300      	movs	r3, #0
  2b6c5e:	6263      	str	r3, [r4, #36]
  2b6c60:	2800      	cmp	r0, #0
  2b6c62:	d002      	beq.n	2b6c6a <_ZN11CHudManager4freeEv+0x5e>
  2b6c64:	6803      	ldr	r3, [r0, #0]
  2b6c66:	685b      	ldr	r3, [r3, #4]
  2b6c68:	4798      	blx	r3
  2b6c6a:	6ae0      	ldr	r0, [r4, #44]
  2b6c6c:	2300      	movs	r3, #0
  2b6c6e:	62a3      	str	r3, [r4, #40]
  2b6c70:	2800      	cmp	r0, #0
  2b6c72:	d002      	beq.n	2b6c7a <_ZN11CHudManager4freeEv+0x6e>
  2b6c74:	6803      	ldr	r3, [r0, #0]
  2b6c76:	685b      	ldr	r3, [r3, #4]
  2b6c78:	4798      	blx	r3
  2b6c7a:	6d60      	ldr	r0, [r4, #84]
  2b6c7c:	2300      	movs	r3, #0
  2b6c7e:	62e3      	str	r3, [r4, #44]
  2b6c80:	2800      	cmp	r0, #0
  2b6c82:	d002      	beq.n	2b6c8a <_ZN11CHudManager4freeEv+0x7e>
  2b6c84:	6803      	ldr	r3, [r0, #0]
  2b6c86:	685b      	ldr	r3, [r3, #4]
  2b6c88:	4798      	blx	r3
  2b6c8a:	6da0      	ldr	r0, [r4, #88]
  2b6c8c:	2300      	movs	r3, #0
  2b6c8e:	6563      	str	r3, [r4, #84]
  2b6c90:	2800      	cmp	r0, #0
  2b6c92:	d002      	beq.n	2b6c9a <_ZN11CHudManager4freeEv+0x8e>
  2b6c94:	6803      	ldr	r3, [r0, #0]
  2b6c96:	685b      	ldr	r3, [r3, #4]
  2b6c98:	4798      	blx	r3
  2b6c9a:	6de0      	ldr	r0, [r4, #92]
  2b6c9c:	2300      	movs	r3, #0
  2b6c9e:	65a3      	str	r3, [r4, #88]
  2b6ca0:	2800      	cmp	r0, #0
  2b6ca2:	d002      	beq.n	2b6caa <_ZN11CHudManager4freeEv+0x9e>
  2b6ca4:	6803      	ldr	r3, [r0, #0]
  2b6ca6:	685b      	ldr	r3, [r3, #4]
  2b6ca8:	4798      	blx	r3
  2b6caa:	6e20      	ldr	r0, [r4, #96]
  2b6cac:	2300      	movs	r3, #0
  2b6cae:	65e3      	str	r3, [r4, #92]
  2b6cb0:	2800      	cmp	r0, #0
  2b6cb2:	d002      	beq.n	2b6cba <_ZN11CHudManager4freeEv+0xae>
  2b6cb4:	6803      	ldr	r3, [r0, #0]
  2b6cb6:	685b      	ldr	r3, [r3, #4]
  2b6cb8:	4798      	blx	r3
  2b6cba:	6e60      	ldr	r0, [r4, #100]
  2b6cbc:	2300      	movs	r3, #0
  2b6cbe:	6623      	str	r3, [r4, #96]
  2b6cc0:	2800      	cmp	r0, #0
  2b6cc2:	d002      	beq.n	2b6cca <_ZN11CHudManager4freeEv+0xbe>
  2b6cc4:	6803      	ldr	r3, [r0, #0]
  2b6cc6:	685b      	ldr	r3, [r3, #4]
  2b6cc8:	4798      	blx	r3
  2b6cca:	6ea0      	ldr	r0, [r4, #104]
  2b6ccc:	2300      	movs	r3, #0
  2b6cce:	6663      	str	r3, [r4, #100]
  2b6cd0:	2800      	cmp	r0, #0
  2b6cd2:	d002      	beq.n	2b6cda <_ZN11CHudManager4freeEv+0xce>
  2b6cd4:	6803      	ldr	r3, [r0, #0]
  2b6cd6:	685b      	ldr	r3, [r3, #4]
  2b6cd8:	4798      	blx	r3
  2b6cda:	6ca0      	ldr	r0, [r4, #72]
  2b6cdc:	2300      	movs	r3, #0
  2b6cde:	66a3      	str	r3, [r4, #104]
  2b6ce0:	2800      	cmp	r0, #0
  2b6ce2:	d002      	beq.n	2b6cea <_ZN11CHudManager4freeEv+0xde>
  2b6ce4:	6803      	ldr	r3, [r0, #0]
  2b6ce6:	685b      	ldr	r3, [r3, #4]
  2b6ce8:	4798      	blx	r3
  2b6cea:	6ce0      	ldr	r0, [r4, #76]
  2b6cec:	2300      	movs	r3, #0
  2b6cee:	64a3      	str	r3, [r4, #72]
  2b6cf0:	2800      	cmp	r0, #0
  2b6cf2:	d002      	beq.n	2b6cfa <_ZN11CHudManager4freeEv+0xee>
  2b6cf4:	6803      	ldr	r3, [r0, #0]
  2b6cf6:	685b      	ldr	r3, [r3, #4]
  2b6cf8:	4798      	blx	r3
  2b6cfa:	6d20      	ldr	r0, [r4, #80]
  2b6cfc:	2300      	movs	r3, #0
  2b6cfe:	64e3      	str	r3, [r4, #76]
  2b6d00:	2800      	cmp	r0, #0
  2b6d02:	d002      	beq.n	2b6d0a <_ZN11CHudManager4freeEv+0xfe>
  2b6d04:	6803      	ldr	r3, [r0, #0]
  2b6d06:	685b      	ldr	r3, [r3, #4]
  2b6d08:	4798      	blx	r3
  2b6d0a:	2300      	movs	r3, #0
  2b6d0c:	6523      	str	r3, [r4, #80]
  2b6d0e:	2398      	movs	r3, #152
  2b6d10:	58e0      	ldr	r0, [r4, r3]
  2b6d12:	2800      	cmp	r0, #0
  2b6d14:	d002      	beq.n	2b6d1c <_ZN11CHudManager4freeEv+0x110>
  2b6d16:	6803      	ldr	r3, [r0, #0]
  2b6d18:	685b      	ldr	r3, [r3, #4]
  2b6d1a:	4798      	blx	r3
  2b6d1c:	2398      	movs	r3, #152
  2b6d1e:	2200      	movs	r2, #0
  2b6d20:	50e2      	str	r2, [r4, r3]
  2b6d22:	239c      	movs	r3, #156
  2b6d24:	58e0      	ldr	r0, [r4, r3]
  2b6d26:	2800      	cmp	r0, #0
  2b6d28:	d002      	beq.n	2b6d30 <_ZN11CHudManager4freeEv+0x124>
  2b6d2a:	6803      	ldr	r3, [r0, #0]
  2b6d2c:	685b      	ldr	r3, [r3, #4]
  2b6d2e:	4798      	blx	r3
  2b6d30:	239c      	movs	r3, #156
  2b6d32:	2200      	movs	r2, #0
  2b6d34:	50e2      	str	r2, [r4, r3]
  2b6d36:	23a0      	movs	r3, #160
  2b6d38:	58e0      	ldr	r0, [r4, r3]
  2b6d3a:	2800      	cmp	r0, #0
  2b6d3c:	d002      	beq.n	2b6d44 <_ZN11CHudManager4freeEv+0x138>
  2b6d3e:	6803      	ldr	r3, [r0, #0]
  2b6d40:	685b      	ldr	r3, [r3, #4]
  2b6d42:	4798      	blx	r3
  2b6d44:	23a0      	movs	r3, #160
  2b6d46:	2200      	movs	r2, #0
  2b6d48:	50e2      	str	r2, [r4, r3]
  2b6d4a:	23a4      	movs	r3, #164
  2b6d4c:	58e0      	ldr	r0, [r4, r3]
  2b6d4e:	2800      	cmp	r0, #0
  2b6d50:	d002      	beq.n	2b6d58 <_ZN11CHudManager4freeEv+0x14c>
  2b6d52:	6803      	ldr	r3, [r0, #0]
  2b6d54:	685b      	ldr	r3, [r3, #4]
  2b6d56:	4798      	blx	r3
  2b6d58:	23a4      	movs	r3, #164
  2b6d5a:	2200      	movs	r2, #0
  2b6d5c:	50e2      	str	r2, [r4, r3]
  2b6d5e:	23a8      	movs	r3, #168
  2b6d60:	58e0      	ldr	r0, [r4, r3]
  2b6d62:	2800      	cmp	r0, #0
  2b6d64:	d002      	beq.n	2b6d6c <_ZN11CHudManager4freeEv+0x160>
  2b6d66:	6803      	ldr	r3, [r0, #0]
  2b6d68:	685b      	ldr	r3, [r3, #4]
  2b6d6a:	4798      	blx	r3
  2b6d6c:	23a8      	movs	r3, #168
  2b6d6e:	2200      	movs	r2, #0
  2b6d70:	50e2      	str	r2, [r4, r3]
  2b6d72:	23ac      	movs	r3, #172
  2b6d74:	58e0      	ldr	r0, [r4, r3]
  2b6d76:	2800      	cmp	r0, #0
  2b6d78:	d002      	beq.n	2b6d80 <_ZN11CHudManager4freeEv+0x174>
  2b6d7a:	6803      	ldr	r3, [r0, #0]
  2b6d7c:	685b      	ldr	r3, [r3, #4]
  2b6d7e:	4798      	blx	r3
  2b6d80:	23ac      	movs	r3, #172
  2b6d82:	2200      	movs	r2, #0
  2b6d84:	50e2      	str	r2, [r4, r3]
  2b6d86:	23b0      	movs	r3, #176
  2b6d88:	58e0      	ldr	r0, [r4, r3]
  2b6d8a:	2800      	cmp	r0, #0
  2b6d8c:	d002      	beq.n	2b6d94 <_ZN11CHudManager4freeEv+0x188>
  2b6d8e:	6803      	ldr	r3, [r0, #0]
  2b6d90:	685b      	ldr	r3, [r3, #4]
  2b6d92:	4798      	blx	r3
  2b6d94:	23b0      	movs	r3, #176
  2b6d96:	2200      	movs	r2, #0
  2b6d98:	50e2      	str	r2, [r4, r3]
  2b6d9a:	23b4      	movs	r3, #180
  2b6d9c:	58e0      	ldr	r0, [r4, r3]
  2b6d9e:	2800      	cmp	r0, #0
  2b6da0:	d002      	beq.n	2b6da8 <_ZN11CHudManager4freeEv+0x19c>
  2b6da2:	6803      	ldr	r3, [r0, #0]
  2b6da4:	685b      	ldr	r3, [r3, #4]
  2b6da6:	4798      	blx	r3
  2b6da8:	23b4      	movs	r3, #180
  2b6daa:	2200      	movs	r2, #0
  2b6dac:	50e2      	str	r2, [r4, r3]
  2b6dae:	23b8      	movs	r3, #184
  2b6db0:	58e0      	ldr	r0, [r4, r3]
  2b6db2:	2800      	cmp	r0, #0
  2b6db4:	d002      	beq.n	2b6dbc <_ZN11CHudManager4freeEv+0x1b0>
  2b6db6:	6803      	ldr	r3, [r0, #0]
  2b6db8:	685b      	ldr	r3, [r3, #4]
  2b6dba:	4798      	blx	r3
  2b6dbc:	23b8      	movs	r3, #184
  2b6dbe:	2200      	movs	r2, #0
  2b6dc0:	50e2      	str	r2, [r4, r3]
  2b6dc2:	23d0      	movs	r3, #208
  2b6dc4:	58e0      	ldr	r0, [r4, r3]
  2b6dc6:	2800      	cmp	r0, #0
  2b6dc8:	d002      	beq.n	2b6dd0 <_ZN11CHudManager4freeEv+0x1c4>
  2b6dca:	6803      	ldr	r3, [r0, #0]
  2b6dcc:	685b      	ldr	r3, [r3, #4]
  2b6dce:	4798      	blx	r3
  2b6dd0:	23d0      	movs	r3, #208
  2b6dd2:	2200      	movs	r2, #0
  2b6dd4:	50e2      	str	r2, [r4, r3]
  2b6dd6:	2380      	movs	r3, #128
  2b6dd8:	58e0      	ldr	r0, [r4, r3]
  2b6dda:	2800      	cmp	r0, #0
  2b6ddc:	d002      	beq.n	2b6de4 <_ZN11CHudManager4freeEv+0x1d8>
  2b6dde:	6803      	ldr	r3, [r0, #0]
  2b6de0:	685b      	ldr	r3, [r3, #4]
  2b6de2:	4798      	blx	r3
  2b6de4:	2380      	movs	r3, #128
  2b6de6:	2200      	movs	r2, #0
  2b6de8:	50e2      	str	r2, [r4, r3]
  2b6dea:	2384      	movs	r3, #132
  2b6dec:	58e0      	ldr	r0, [r4, r3]
  2b6dee:	2800      	cmp	r0, #0
  2b6df0:	d002      	beq.n	2b6df8 <_ZN11CHudManager4freeEv+0x1ec>
  2b6df2:	6803      	ldr	r3, [r0, #0]
  2b6df4:	685b      	ldr	r3, [r3, #4]
  2b6df6:	4798      	blx	r3
  2b6df8:	2384      	movs	r3, #132
  2b6dfa:	2200      	movs	r2, #0
  2b6dfc:	50e2      	str	r2, [r4, r3]
  2b6dfe:	2388      	movs	r3, #136
  2b6e00:	58e0      	ldr	r0, [r4, r3]
  2b6e02:	2800      	cmp	r0, #0
  2b6e04:	d002      	beq.n	2b6e0c <_ZN11CHudManager4freeEv+0x200>
  2b6e06:	6803      	ldr	r3, [r0, #0]
  2b6e08:	685b      	ldr	r3, [r3, #4]
  2b6e0a:	4798      	blx	r3
  2b6e0c:	2388      	movs	r3, #136
  2b6e0e:	2200      	movs	r2, #0
  2b6e10:	50e2      	str	r2, [r4, r3]
  2b6e12:	238c      	movs	r3, #140
  2b6e14:	58e0      	ldr	r0, [r4, r3]
  2b6e16:	2800      	cmp	r0, #0
  2b6e18:	d002      	beq.n	2b6e20 <_ZN11CHudManager4freeEv+0x214>
  2b6e1a:	6803      	ldr	r3, [r0, #0]
  2b6e1c:	685b      	ldr	r3, [r3, #4]
  2b6e1e:	4798      	blx	r3
  2b6e20:	6fe0      	ldr	r0, [r4, #124]
  2b6e22:	2200      	movs	r2, #0
  2b6e24:	238c      	movs	r3, #140
  2b6e26:	50e2      	str	r2, [r4, r3]
  2b6e28:	2800      	cmp	r0, #0
  2b6e2a:	d002      	beq.n	2b6e32 <_ZN11CHudManager4freeEv+0x226>
  2b6e2c:	6803      	ldr	r3, [r0, #0]
  2b6e2e:	685b      	ldr	r3, [r3, #4]
  2b6e30:	4798      	blx	r3
  2b6e32:	68e5      	ldr	r5, [r4, #12]
  2b6e34:	2300      	movs	r3, #0
  2b6e36:	67e3      	str	r3, [r4, #124]
  2b6e38:	2d00      	cmp	r5, #0
  2b6e3a:	d005      	beq.n	2b6e48 <_ZN11CHudManager4freeEv+0x23c>
  2b6e3c:	1c28      	adds	r0, r5, #0
  2b6e3e:	f7fd fef3 	bl	2b4c28 <_ZN11CDrivingHudD1Ev>
  2b6e42:	1c28      	adds	r0, r5, #0
  2b6e44:	f7ca faee 	bl	281424 <_ZdlPv>
  2b6e48:	6925      	ldr	r5, [r4, #16]
  2b6e4a:	2300      	movs	r3, #0
  2b6e4c:	60e3      	str	r3, [r4, #12]
  2b6e4e:	2d00      	cmp	r5, #0
  2b6e50:	d005      	beq.n	2b6e5e <_ZN11CHudManager4freeEv+0x252>
  2b6e52:	1c28      	adds	r0, r5, #0
  2b6e54:	f7fe f9f8 	bl	2b5248 <_ZN10CFlyingHudD1Ev>
  2b6e58:	1c28      	adds	r0, r5, #0
  2b6e5a:	f7ca fae3 	bl	281424 <_ZdlPv>
  2b6e5e:	68a5      	ldr	r5, [r4, #8]
  2b6e60:	2300      	movs	r3, #0
  2b6e62:	6123      	str	r3, [r4, #16]
  2b6e64:	2d00      	cmp	r5, #0
  2b6e66:	d005      	beq.n	2b6e74 <_ZN11CHudManager4freeEv+0x268>
  2b6e68:	1c28      	adds	r0, r5, #0
  2b6e6a:	f000 fe91 	bl	2b7b90 <_ZN11CWalkingHudD1Ev>
  2b6e6e:	1c28      	adds	r0, r5, #0
  2b6e70:	f7ca fad8 	bl	281424 <_ZdlPv>
  2b6e74:	6965      	ldr	r5, [r4, #20]
  2b6e76:	2300      	movs	r3, #0
  2b6e78:	60a3      	str	r3, [r4, #8]
  2b6e7a:	2d00      	cmp	r5, #0
  2b6e7c:	d005      	beq.n	2b6e8a <_ZN11CHudManager4freeEv+0x27e>
  2b6e7e:	1c28      	adds	r0, r5, #0
  2b6e80:	f001 f8f2 	bl	2b8068 <_ZN10CSniperHudD1Ev>
  2b6e84:	1c28      	adds	r0, r5, #0
  2b6e86:	f7ca facd 	bl	281424 <_ZdlPv>
  2b6e8a:	69a5      	ldr	r5, [r4, #24]
  2b6e8c:	2300      	movs	r3, #0
  2b6e8e:	6163      	str	r3, [r4, #20]
  2b6e90:	2d00      	cmp	r5, #0
  2b6e92:	d005      	beq.n	2b6ea0 <_ZN11CHudManager4freeEv+0x294>
  2b6e94:	1c28      	adds	r0, r5, #0
  2b6e96:	f7fd fd4b 	bl	2b4930 <_ZN10CCameraHudD1Ev>
  2b6e9a:	1c28      	adds	r0, r5, #0
  2b6e9c:	f7ca fac2 	bl	281424 <_ZdlPv>
  2b6ea0:	2300      	movs	r3, #0
  2b6ea2:	61a3      	str	r3, [r4, #24]
  2b6ea4:	23bc      	movs	r3, #188
  2b6ea6:	58e0      	ldr	r0, [r4, r3]
  2b6ea8:	2800      	cmp	r0, #0
  2b6eaa:	d002      	beq.n	2b6eb2 <_ZN11CHudManager4freeEv+0x2a6>
  2b6eac:	6803      	ldr	r3, [r0, #0]
  2b6eae:	685b      	ldr	r3, [r3, #4]
  2b6eb0:	4798      	blx	r3
  2b6eb2:	23bc      	movs	r3, #188
  2b6eb4:	2200      	movs	r2, #0
  2b6eb6:	50e2      	str	r2, [r4, r3]
  2b6eb8:	23c0      	movs	r3, #192
  2b6eba:	58e0      	ldr	r0, [r4, r3]
  2b6ebc:	2800      	cmp	r0, #0
  2b6ebe:	d002      	beq.n	2b6ec6 <_ZN11CHudManager4freeEv+0x2ba>
  2b6ec0:	6803      	ldr	r3, [r0, #0]
  2b6ec2:	685b      	ldr	r3, [r3, #4]
  2b6ec4:	4798      	blx	r3
  2b6ec6:	23c0      	movs	r3, #192
  2b6ec8:	2200      	movs	r2, #0
  2b6eca:	50e2      	str	r2, [r4, r3]
  2b6ecc:	23c4      	movs	r3, #196
  2b6ece:	58e0      	ldr	r0, [r4, r3]
  2b6ed0:	2800      	cmp	r0, #0
  2b6ed2:	d002      	beq.n	2b6eda <_ZN11CHudManager4freeEv+0x2ce>
  2b6ed4:	6803      	ldr	r3, [r0, #0]
  2b6ed6:	685b      	ldr	r3, [r3, #4]
  2b6ed8:	4798      	blx	r3
  2b6eda:	23c4      	movs	r3, #196
  2b6edc:	2200      	movs	r2, #0
  2b6ede:	50e2      	str	r2, [r4, r3]
  2b6ee0:	23cc      	movs	r3, #204
  2b6ee2:	58e0      	ldr	r0, [r4, r3]
  2b6ee4:	2800      	cmp	r0, #0
  2b6ee6:	d002      	beq.n	2b6eee <_ZN11CHudManager4freeEv+0x2e2>
  2b6ee8:	6803      	ldr	r3, [r0, #0]
  2b6eea:	685b      	ldr	r3, [r3, #4]
  2b6eec:	4798      	blx	r3
  2b6eee:	23cc      	movs	r3, #204
  2b6ef0:	2200      	movs	r2, #0
  2b6ef2:	50e2      	str	r2, [r4, r3]
  2b6ef4:	23c8      	movs	r3, #200
  2b6ef6:	58e0      	ldr	r0, [r4, r3]
  2b6ef8:	2800      	cmp	r0, #0
  2b6efa:	d002      	beq.n	2b6f02 <_ZN11CHudManager4freeEv+0x2f6>
  2b6efc:	6803      	ldr	r3, [r0, #0]
  2b6efe:	685b      	ldr	r3, [r3, #4]
  2b6f00:	4798      	blx	r3
  2b6f02:	6b20      	ldr	r0, [r4, #48]
  2b6f04:	2200      	movs	r2, #0
  2b6f06:	23c8      	movs	r3, #200
  2b6f08:	50e2      	str	r2, [r4, r3]
  2b6f0a:	2800      	cmp	r0, #0
  2b6f0c:	d002      	beq.n	2b6f14 <_ZN11CHudManager4freeEv+0x308>
  2b6f0e:	6803      	ldr	r3, [r0, #0]
  2b6f10:	685b      	ldr	r3, [r3, #4]
  2b6f12:	4798      	blx	r3
  2b6f14:	6b60      	ldr	r0, [r4, #52]
  2b6f16:	2300      	movs	r3, #0
  2b6f18:	6323      	str	r3, [r4, #48]
  2b6f1a:	2800      	cmp	r0, #0
  2b6f1c:	d002      	beq.n	2b6f24 <_ZN11CHudManager4freeEv+0x318>
  2b6f1e:	6803      	ldr	r3, [r0, #0]
  2b6f20:	685b      	ldr	r3, [r3, #4]
  2b6f22:	4798      	blx	r3
  2b6f24:	6ba0      	ldr	r0, [r4, #56]
  2b6f26:	2300      	movs	r3, #0
  2b6f28:	6363      	str	r3, [r4, #52]
  2b6f2a:	2800      	cmp	r0, #0
  2b6f2c:	d002      	beq.n	2b6f34 <_ZN11CHudManager4freeEv+0x328>
  2b6f2e:	6803      	ldr	r3, [r0, #0]
  2b6f30:	685b      	ldr	r3, [r3, #4]
  2b6f32:	4798      	blx	r3
  2b6f34:	6be0      	ldr	r0, [r4, #60]
  2b6f36:	2300      	movs	r3, #0
  2b6f38:	63a3      	str	r3, [r4, #56]
  2b6f3a:	2800      	cmp	r0, #0
  2b6f3c:	d002      	beq.n	2b6f44 <_ZN11CHudManager4freeEv+0x338>
  2b6f3e:	6803      	ldr	r3, [r0, #0]
  2b6f40:	685b      	ldr	r3, [r3, #4]
  2b6f42:	4798      	blx	r3
  2b6f44:	6c20      	ldr	r0, [r4, #64]
  2b6f46:	2300      	movs	r3, #0
  2b6f48:	63e3      	str	r3, [r4, #60]
  2b6f4a:	2800      	cmp	r0, #0
  2b6f4c:	d002      	beq.n	2b6f54 <_ZN11CHudManager4freeEv+0x348>
  2b6f4e:	6803      	ldr	r3, [r0, #0]
  2b6f50:	685b      	ldr	r3, [r3, #4]
  2b6f52:	4798      	blx	r3
  2b6f54:	6c60      	ldr	r0, [r4, #68]
  2b6f56:	2300      	movs	r3, #0
  2b6f58:	6423      	str	r3, [r4, #64]
  2b6f5a:	2800      	cmp	r0, #0
  2b6f5c:	d002      	beq.n	2b6f64 <_ZN11CHudManager4freeEv+0x358>
  2b6f5e:	6803      	ldr	r3, [r0, #0]
  2b6f60:	685b      	ldr	r3, [r3, #4]
  2b6f62:	4798      	blx	r3
  2b6f64:	6fa0      	ldr	r0, [r4, #120]
  2b6f66:	2300      	movs	r3, #0
  2b6f68:	6463      	str	r3, [r4, #68]
  2b6f6a:	2800      	cmp	r0, #0
  2b6f6c:	d002      	beq.n	2b6f74 <_ZN11CHudManager4freeEv+0x368>
  2b6f6e:	6803      	ldr	r3, [r0, #0]
  2b6f70:	685b      	ldr	r3, [r3, #4]
  2b6f72:	4798      	blx	r3
  2b6f74:	6f60      	ldr	r0, [r4, #116]
  2b6f76:	2300      	movs	r3, #0
  2b6f78:	67a3      	str	r3, [r4, #120]
  2b6f7a:	2800      	cmp	r0, #0
  2b6f7c:	d002      	beq.n	2b6f84 <_ZN11CHudManager4freeEv+0x378>
  2b6f7e:	6803      	ldr	r3, [r0, #0]
  2b6f80:	685b      	ldr	r3, [r3, #4]
  2b6f82:	4798      	blx	r3
  2b6f84:	2300      	movs	r3, #0
  2b6f86:	6763      	str	r3, [r4, #116]
  2b6f88:	2394      	movs	r3, #148
  2b6f8a:	58e0      	ldr	r0, [r4, r3]
  2b6f8c:	2800      	cmp	r0, #0
  2b6f8e:	d002      	beq.n	2b6f96 <_ZN11CHudManager4freeEv+0x38a>
  2b6f90:	6803      	ldr	r3, [r0, #0]
  2b6f92:	685b      	ldr	r3, [r3, #4]
  2b6f94:	4798      	blx	r3
  2b6f96:	2200      	movs	r2, #0
  2b6f98:	2394      	movs	r3, #148
  2b6f9a:	50e2      	str	r2, [r4, r3]
  2b6f9c:	bd70      	pop	{r4, r5, r6, pc}
