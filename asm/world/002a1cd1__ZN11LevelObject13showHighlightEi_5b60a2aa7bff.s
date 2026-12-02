/* _ZN11LevelObject13showHighlightEi
 * LevelObject::showHighlight(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53921
 * Address: 0x002a1cd1  Size: 0x124
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53921
 * Status: analysis listing
 */

002a1cd0 <_ZN11LevelObject13showHighlightEi>:
  2a1cd0:	b570      	push	{r4, r5, r6, lr}
  2a1cd2:	2326      	movs	r3, #38
  2a1cd4:	4d44      	ldr	r5, [pc, #272]	(2a1de8 <_ZN11LevelObject13showHighlightEi+0x118>)
  2a1cd6:	5cc3      	ldrb	r3, [r0, r3]
  2a1cd8:	1c0e      	adds	r6, r1, #0
  2a1cda:	447d      	add	r5, pc
  2a1cdc:	b094      	sub	sp, #80
  2a1cde:	1c04      	adds	r4, r0, #0
  2a1ce0:	42b3      	cmp	r3, r6
  2a1ce2:	d022      	beq.n	2a1d2a <_ZN11LevelObject13showHighlightEi+0x5a>
  2a1ce4:	6942      	ldr	r2, [r0, #20]
  2a1ce6:	2a00      	cmp	r2, #0
  2a1ce8:	d00c      	beq.n	2a1d04 <_ZN11LevelObject13showHighlightEi+0x34>
  2a1cea:	238e      	movs	r3, #142
  2a1cec:	005b      	lsls	r3, r3, #1
  2a1cee:	58d3      	ldr	r3, [r2, r3]
  2a1cf0:	07da      	lsls	r2, r3, #31
  2a1cf2:	d507      	bpl.n	2a1d04 <_ZN11LevelObject13showHighlightEi+0x34>
  2a1cf4:	2900      	cmp	r1, #0
  2a1cf6:	d005      	beq.n	2a1d04 <_ZN11LevelObject13showHighlightEi+0x34>
  2a1cf8:	1c4b      	adds	r3, r1, #1
  2a1cfa:	d003      	beq.n	2a1d04 <_ZN11LevelObject13showHighlightEi+0x34>
  2a1cfc:	2101      	movs	r1, #1
  2a1cfe:	4249      	negs	r1, r1
  2a1d00:	f7ff ffe6 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2a1d04:	2326      	movs	r3, #38
  2a1d06:	54e6      	strb	r6, [r4, r3]
  2a1d08:	2e00      	cmp	r6, #0
  2a1d0a:	db10      	blt.n	2a1d2e <_ZN11LevelObject13showHighlightEi+0x5e>
  2a1d0c:	4b37      	ldr	r3, [pc, #220]	(2a1dec <_ZN11LevelObject13showHighlightEi+0x11c>)
  2a1d0e:	00b6      	lsls	r6, r6, #2
  2a1d10:	1c20      	adds	r0, r4, #0
  2a1d12:	58eb      	ldr	r3, [r5, r3]
  2a1d14:	681b      	ldr	r3, [r3, #0]
  2a1d16:	5999      	ldr	r1, [r3, r6]
  2a1d18:	f7fd fc14 	bl	29f544 <_ZN11LevelObject10setMapIconEi>
  2a1d1c:	4b34      	ldr	r3, [pc, #208]	(2a1df0 <_ZN11LevelObject13showHighlightEi+0x120>)
  2a1d1e:	58eb      	ldr	r3, [r5, r3]
  2a1d20:	6965      	ldr	r5, [r4, #20]
  2a1d22:	681b      	ldr	r3, [r3, #0]
  2a1d24:	599e      	ldr	r6, [r3, r6]
  2a1d26:	2d00      	cmp	r5, #0
  2a1d28:	d01f      	beq.n	2a1d6a <_ZN11LevelObject13showHighlightEi+0x9a>
  2a1d2a:	b014      	add	sp, #80
  2a1d2c:	bd70      	pop	{r4, r5, r6, pc}
  2a1d2e:	6960      	ldr	r0, [r4, #20]
  2a1d30:	2800      	cmp	r0, #0
  2a1d32:	d0fa      	beq.n	2a1d2a <_ZN11LevelObject13showHighlightEi+0x5a>
  2a1d34:	6803      	ldr	r3, [r0, #0]
  2a1d36:	2100      	movs	r1, #0
  2a1d38:	6c9b      	ldr	r3, [r3, #72]
  2a1d3a:	4798      	blx	r3
  2a1d3c:	2325      	movs	r3, #37
  2a1d3e:	5ce3      	ldrb	r3, [r4, r3]
  2a1d40:	2bff      	cmp	r3, #255
  2a1d42:	d0f2      	beq.n	2a1d2a <_ZN11LevelObject13showHighlightEi+0x5a>
  2a1d44:	6920      	ldr	r0, [r4, #16]
  2a1d46:	2800      	cmp	r0, #0
  2a1d48:	d003      	beq.n	2a1d52 <_ZN11LevelObject13showHighlightEi+0x82>
  2a1d4a:	6803      	ldr	r3, [r0, #0]
  2a1d4c:	6961      	ldr	r1, [r4, #20]
  2a1d4e:	6e1b      	ldr	r3, [r3, #96]
  2a1d50:	4798      	blx	r3
  2a1d52:	f011 fde9 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  2a1d56:	2325      	movs	r3, #37
  2a1d58:	5ce1      	ldrb	r1, [r4, r3]
  2a1d5a:	6962      	ldr	r2, [r4, #20]
  2a1d5c:	f011 fb78 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  2a1d60:	2800      	cmp	r0, #0
  2a1d62:	d0e2      	beq.n	2a1d2a <_ZN11LevelObject13showHighlightEi+0x5a>
  2a1d64:	2300      	movs	r3, #0
  2a1d66:	6163      	str	r3, [r4, #20]
  2a1d68:	e7df      	b.n	2a1d2a <_ZN11LevelObject13showHighlightEi+0x5a>
  2a1d6a:	6923      	ldr	r3, [r4, #16]
  2a1d6c:	2b00      	cmp	r3, #0
  2a1d6e:	d0dc      	beq.n	2a1d2a <_ZN11LevelObject13showHighlightEi+0x5a>
  2a1d70:	f011 fdda 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  2a1d74:	2200      	movs	r2, #0
  2a1d76:	1c31      	adds	r1, r6, #0
  2a1d78:	2300      	movs	r3, #0
  2a1d7a:	9500      	str	r5, [sp, #0]
  2a1d7c:	f012 f8f0 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  2a1d80:	6160      	str	r0, [r4, #20]
  2a1d82:	1c01      	adds	r1, r0, #0
  2a1d84:	6920      	ldr	r0, [r4, #16]
  2a1d86:	2325      	movs	r3, #37
  2a1d88:	54e6      	strb	r6, [r4, r3]
  2a1d8a:	6803      	ldr	r3, [r0, #0]
  2a1d8c:	ad03      	add	r5, sp, #12
  2a1d8e:	6ddb      	ldr	r3, [r3, #92]
  2a1d90:	4798      	blx	r3
  2a1d92:	6960      	ldr	r0, [r4, #20]
  2a1d94:	2101      	movs	r1, #1
  2a1d96:	6803      	ldr	r3, [r0, #0]
  2a1d98:	6c9b      	ldr	r3, [r3, #72]
  2a1d9a:	4798      	blx	r3
  2a1d9c:	6960      	ldr	r0, [r4, #20]
  2a1d9e:	f147 fba9 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  2a1da2:	6803      	ldr	r3, [r0, #0]
  2a1da4:	6898      	ldr	r0, [r3, #8]
  2a1da6:	6803      	ldr	r3, [r0, #0]
  2a1da8:	6c5b      	ldr	r3, [r3, #68]
  2a1daa:	4798      	blx	r3
  2a1dac:	6803      	ldr	r3, [r0, #0]
  2a1dae:	2101      	movs	r1, #1
  2a1db0:	6c1b      	ldr	r3, [r3, #64]
  2a1db2:	4798      	blx	r3
  2a1db4:	1c28      	adds	r0, r5, #0
  2a1db6:	2100      	movs	r1, #0
  2a1db8:	2240      	movs	r2, #64
  2a1dba:	f7dc edce 	blx	27e958 <_stack+0x1fe958>
  2a1dbe:	23fe      	movs	r3, #254
  2a1dc0:	059b      	lsls	r3, r3, #22
  2a1dc2:	616b      	str	r3, [r5, #20]
  2a1dc4:	62ab      	str	r3, [r5, #40]
  2a1dc6:	63eb      	str	r3, [r5, #60]
  2a1dc8:	9303      	str	r3, [sp, #12]
  2a1dca:	2201      	movs	r2, #1
  2a1dcc:	2340      	movs	r3, #64
  2a1dce:	54ea      	strb	r2, [r5, r3]
  2a1dd0:	6960      	ldr	r0, [r4, #20]
  2a1dd2:	1c29      	adds	r1, r5, #0
  2a1dd4:	6803      	ldr	r3, [r0, #0]
  2a1dd6:	6c5b      	ldr	r3, [r3, #68]
  2a1dd8:	4798      	blx	r3
  2a1dda:	6960      	ldr	r0, [r4, #20]
  2a1ddc:	23b8      	movs	r3, #184
  2a1dde:	2100      	movs	r1, #0
  2a1de0:	6802      	ldr	r2, [r0, #0]
  2a1de2:	58d3      	ldr	r3, [r2, r3]
  2a1de4:	4798      	blx	r3
  2a1de6:	e7a0      	b.n	2a1d2a <_ZN11LevelObject13showHighlightEi+0x5a>
  2a1de8:	003d1eaa 	.word	0x003d1eaa
  2a1dec:	00000ecc 	.word	0x00000ecc
  2a1df0:	000030b4 	.word	0x000030b4
