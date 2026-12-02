/* _ZN14ScriptCommands14ActorExitClimb5setupEv
 * ScriptCommands::ActorExitClimb::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55746
 * Address: 0x002f2ecd  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55746
 * Status: analysis listing
 */

002f2ecc <_ZN14ScriptCommands14ActorExitClimb5setupEv>:
  2f2ecc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2f2ece:	4647      	mov	r7, r8
  2f2ed0:	b480      	push	{r7}
  2f2ed2:	1c03      	adds	r3, r0, #0
  2f2ed4:	b08a      	sub	sp, #40
  2f2ed6:	6959      	ldr	r1, [r3, #20]
  2f2ed8:	6840      	ldr	r0, [r0, #4]
  2f2eda:	f7f4 ffcd 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2ede:	1c04      	adds	r4, r0, #0
  2f2ee0:	f01d fdf0 	bl	310ac4 <_ZN9Character15resetCollisionsEv>
  2f2ee4:	4b24      	ldr	r3, [pc, #144]	(2f2f78 <_ZN14ScriptCommands14ActorExitClimb5setupEv+0xac>)
  2f2ee6:	6920      	ldr	r0, [r4, #16]
  2f2ee8:	2501      	movs	r5, #1
  2f2eea:	54e5      	strb	r5, [r4, r3]
  2f2eec:	6802      	ldr	r2, [r0, #0]
  2f2eee:	23a0      	movs	r3, #160
  2f2ef0:	ae07      	add	r6, sp, #28
  2f2ef2:	58d3      	ldr	r3, [r2, r3]
  2f2ef4:	4798      	blx	r3
  2f2ef6:	6803      	ldr	r3, [r0, #0]
  2f2ef8:	27a4      	movs	r7, #164
  2f2efa:	9307      	str	r3, [sp, #28]
  2f2efc:	6843      	ldr	r3, [r0, #4]
  2f2efe:	6073      	str	r3, [r6, #4]
  2f2f00:	6883      	ldr	r3, [r0, #8]
  2f2f02:	1c20      	adds	r0, r4, #0
  2f2f04:	60b3      	str	r3, [r6, #8]
  2f2f06:	6822      	ldr	r2, [r4, #0]
  2f2f08:	239c      	movs	r3, #156
  2f2f0a:	58d3      	ldr	r3, [r2, r3]
  2f2f0c:	4798      	blx	r3
  2f2f0e:	6883      	ldr	r3, [r0, #8]
  2f2f10:	1c31      	adds	r1, r6, #0
  2f2f12:	60b3      	str	r3, [r6, #8]
  2f2f14:	6920      	ldr	r0, [r4, #16]
  2f2f16:	2600      	movs	r6, #0
  2f2f18:	6803      	ldr	r3, [r0, #0]
  2f2f1a:	59db      	ldr	r3, [r3, r7]
  2f2f1c:	4798      	blx	r3
  2f2f1e:	23ba      	movs	r3, #186
  2f2f20:	009b      	lsls	r3, r3, #2
  2f2f22:	58e0      	ldr	r0, [r4, r3]
  2f2f24:	a904      	add	r1, sp, #16
  2f2f26:	2200      	movs	r2, #0
  2f2f28:	6803      	ldr	r3, [r0, #0]
  2f2f2a:	59db      	ldr	r3, [r3, r7]
  2f2f2c:	9204      	str	r2, [sp, #16]
  2f2f2e:	604a      	str	r2, [r1, #4]
  2f2f30:	608a      	str	r2, [r1, #8]
  2f2f32:	4798      	blx	r3
  2f2f34:	6823      	ldr	r3, [r4, #0]
  2f2f36:	27c4      	movs	r7, #196
  2f2f38:	9500      	str	r5, [sp, #0]
  2f2f3a:	007f      	lsls	r7, r7, #1
  2f2f3c:	9601      	str	r6, [sp, #4]
  2f2f3e:	9602      	str	r6, [sp, #8]
  2f2f40:	59db      	ldr	r3, [r3, r7]
  2f2f42:	22fe      	movs	r2, #254
  2f2f44:	0592      	lsls	r2, r2, #22
  2f2f46:	469c      	mov	ip, r3
  2f2f48:	1c20      	adds	r0, r4, #0
  2f2f4a:	2153      	movs	r1, #83
  2f2f4c:	2300      	movs	r3, #0
  2f2f4e:	4690      	mov	r8, r2
  2f2f50:	47e0      	blx	ip
  2f2f52:	6823      	ldr	r3, [r4, #0]
  2f2f54:	9500      	str	r5, [sp, #0]
  2f2f56:	9601      	str	r6, [sp, #4]
  2f2f58:	9602      	str	r6, [sp, #8]
  2f2f5a:	59de      	ldr	r6, [r3, r7]
  2f2f5c:	4642      	mov	r2, r8
  2f2f5e:	1c20      	adds	r0, r4, #0
  2f2f60:	215b      	movs	r1, #91
  2f2f62:	2300      	movs	r3, #0
  2f2f64:	47b0      	blx	r6
  2f2f66:	23ea      	movs	r3, #234
  2f2f68:	009b      	lsls	r3, r3, #2
  2f2f6a:	54e5      	strb	r5, [r4, r3]
  2f2f6c:	4b03      	ldr	r3, [pc, #12]	(2f2f7c <_ZN14ScriptCommands14ActorExitClimb5setupEv+0xb0>)
  2f2f6e:	b00a      	add	sp, #40
  2f2f70:	54e5      	strb	r5, [r4, r3]
  2f2f72:	bc04      	pop	{r2}
  2f2f74:	4690      	mov	r8, r2
  2f2f76:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2f2f78:	0000045a 	.word	0x0000045a
  2f2f7c:	000003a9 	.word	0x000003a9
