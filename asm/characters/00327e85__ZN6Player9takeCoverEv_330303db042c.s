/* _ZN6Player9takeCoverEv
 * Player::takeCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46634
 * Address: 0x00327e85  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46634
 * Status: analysis listing
 */

00327e84 <_ZN6Player9takeCoverEv>:
  327e84:	b570      	push	{r4, r5, r6, lr}
  327e86:	1d05      	adds	r5, r0, #4
  327e88:	1c04      	adds	r4, r0, #0
  327e8a:	1c28      	adds	r0, r5, #0
  327e8c:	f7e4 faf0 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  327e90:	2800      	cmp	r0, #0
  327e92:	d021      	beq.n	327ed8 <_ZN6Player9takeCoverEv+0x54>
  327e94:	23f3      	movs	r3, #243
  327e96:	00db      	lsls	r3, r3, #3
  327e98:	58e3      	ldr	r3, [r4, r3]
  327e9a:	2b01      	cmp	r3, #1
  327e9c:	d00f      	beq.n	327ebe <_ZN6Player9takeCoverEv+0x3a>
  327e9e:	f75a fab3 	bl	282408 <_ZN11Application11GetInstanceEv>
  327ea2:	4b1c      	ldr	r3, [pc, #112]	(327f14 <_ZN6Player9takeCoverEv+0x90>)
  327ea4:	58c3      	ldr	r3, [r0, r3]
  327ea6:	6a18      	ldr	r0, [r3, #32]
  327ea8:	6803      	ldr	r3, [r0, #0]
  327eaa:	691b      	ldr	r3, [r3, #16]
  327eac:	4798      	blx	r3
  327eae:	23d2      	movs	r3, #210
  327eb0:	00db      	lsls	r3, r3, #3
  327eb2:	58e3      	ldr	r3, [r4, r3]
  327eb4:	332d      	adds	r3, #45
  327eb6:	33ff      	adds	r3, #255
  327eb8:	4298      	cmp	r0, r3
  327eba:	d20a      	bcs.n	327ed2 <_ZN6Player9takeCoverEv+0x4e>
  327ebc:	bd70      	pop	{r4, r5, r6, pc}
  327ebe:	4a16      	ldr	r2, [pc, #88]	(327f18 <_ZN6Player9takeCoverEv+0x94>)
  327ec0:	58a3      	ldr	r3, [r4, r2]
  327ec2:	2b03      	cmp	r3, #3
  327ec4:	d010      	beq.n	327ee8 <_ZN6Player9takeCoverEv+0x64>
  327ec6:	3b01      	subs	r3, #1
  327ec8:	2b01      	cmp	r3, #1
  327eca:	d9f7      	bls.n	327ebc <_ZN6Player9takeCoverEv+0x38>
  327ecc:	2300      	movs	r3, #0
  327ece:	50a3      	str	r3, [r4, r2]
  327ed0:	e7f4      	b.n	327ebc <_ZN6Player9takeCoverEv+0x38>
  327ed2:	4b11      	ldr	r3, [pc, #68]	(327f18 <_ZN6Player9takeCoverEv+0x94>)
  327ed4:	2203      	movs	r2, #3
  327ed6:	50e2      	str	r2, [r4, r3]
  327ed8:	1c20      	adds	r0, r4, #0
  327eda:	4910      	ldr	r1, [pc, #64]	(327f1c <_ZN6Player9takeCoverEv+0x98>)
  327edc:	f7ff fd44 	bl	327968 <_ZN6Player16setCollisionMaskEi>
  327ee0:	1c28      	adds	r0, r5, #0
  327ee2:	f7e7 fb95 	bl	30f610 <_ZN9Character9takeCoverEv>
  327ee6:	e7e9      	b.n	327ebc <_ZN6Player9takeCoverEv+0x38>
  327ee8:	6823      	ldr	r3, [r4, #0]
  327eea:	1c20      	adds	r0, r4, #0
  327eec:	695b      	ldr	r3, [r3, #20]
  327eee:	4798      	blx	r3
  327ef0:	2800      	cmp	r0, #0
  327ef2:	d1e3      	bne.n	327ebc <_ZN6Player9takeCoverEv+0x38>
  327ef4:	f75a fa88 	bl	282408 <_ZN11Application11GetInstanceEv>
  327ef8:	4b06      	ldr	r3, [pc, #24]	(327f14 <_ZN6Player9takeCoverEv+0x90>)
  327efa:	58c3      	ldr	r3, [r0, r3]
  327efc:	6a18      	ldr	r0, [r3, #32]
  327efe:	6803      	ldr	r3, [r0, #0]
  327f00:	691b      	ldr	r3, [r3, #16]
  327f02:	4798      	blx	r3
  327f04:	23d2      	movs	r3, #210
  327f06:	00db      	lsls	r3, r3, #3
  327f08:	58e3      	ldr	r3, [r4, r3]
  327f0a:	332d      	adds	r3, #45
  327f0c:	33ff      	adds	r3, #255
  327f0e:	4298      	cmp	r0, r3
  327f10:	d3d4      	bcc.n	327ebc <_ZN6Player9takeCoverEv+0x38>
  327f12:	e7e1      	b.n	327ed8 <_ZN6Player9takeCoverEv+0x54>
  327f14:	000179bc 	.word	0x000179bc
  327f18:	0000079c 	.word	0x0000079c
  327f1c:	0000fffb 	.word	0x0000fffb
