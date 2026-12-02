/* _ZN4Moto21loadExtraNodeElementsEv
 * Moto::loadExtraNodeElements()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59715
 * Address: 0x00343ca1  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59715
 * Status: analysis listing
 */

00343ca0 <_ZN4Moto21loadExtraNodeElementsEv>:
  343ca0:	b5f0      	push	{r4, r5, r6, r7, lr}
  343ca2:	465f      	mov	r7, fp
  343ca4:	4656      	mov	r6, sl
  343ca6:	464d      	mov	r5, r9
  343ca8:	4644      	mov	r4, r8
  343caa:	b4f0      	push	{r4, r5, r6, r7}
  343cac:	b083      	sub	sp, #12
  343cae:	4d2a      	ldr	r5, [pc, #168]	(343d58 <_ZN4Moto21loadExtraNodeElementsEv+0xb8>)
  343cb0:	1c04      	adds	r4, r0, #0
  343cb2:	f73e fba9 	bl	282408 <_ZN11Application11GetInstanceEv>
  343cb6:	4929      	ldr	r1, [pc, #164]	(343d5c <_ZN4Moto21loadExtraNodeElementsEv+0xbc>)
  343cb8:	447d      	add	r5, pc
  343cba:	2788      	movs	r7, #136
  343cbc:	1869      	adds	r1, r5, r1
  343cbe:	6920      	ldr	r0, [r4, #16]
  343cc0:	59e6      	ldr	r6, [r4, r7]
  343cc2:	f0a6 fd17 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  343cc6:	4926      	ldr	r1, [pc, #152]	(343d60 <_ZN4Moto21loadExtraNodeElementsEv+0xc0>)
  343cc8:	6030      	str	r0, [r6, #0]
  343cca:	6920      	ldr	r0, [r4, #16]
  343ccc:	1869      	adds	r1, r5, r1
  343cce:	59e6      	ldr	r6, [r4, r7]
  343cd0:	f0a6 fd10 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  343cd4:	4923      	ldr	r1, [pc, #140]	(343d64 <_ZN4Moto21loadExtraNodeElementsEv+0xc4>)
  343cd6:	64b0      	str	r0, [r6, #72]
  343cd8:	6920      	ldr	r0, [r4, #16]
  343cda:	1869      	adds	r1, r5, r1
  343cdc:	f0a6 fd0a 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  343ce0:	4921      	ldr	r1, [pc, #132]	(343d68 <_ZN4Moto21loadExtraNodeElementsEv+0xc8>)
  343ce2:	239e      	movs	r3, #158
  343ce4:	009b      	lsls	r3, r3, #2
  343ce6:	50e0      	str	r0, [r4, r3]
  343ce8:	1869      	adds	r1, r5, r1
  343cea:	6920      	ldr	r0, [r4, #16]
  343cec:	f0a6 fd02 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  343cf0:	4b1e      	ldr	r3, [pc, #120]	(343d6c <_ZN4Moto21loadExtraNodeElementsEv+0xcc>)
  343cf2:	50e0      	str	r0, [r4, r3]
  343cf4:	3330      	adds	r3, #48
  343cf6:	58e2      	ldr	r2, [r4, r3]
  343cf8:	2a00      	cmp	r2, #0
  343cfa:	db26      	blt.n	343d4a <_ZN4Moto21loadExtraNodeElementsEv+0xaa>
  343cfc:	2284      	movs	r2, #132
  343cfe:	58a2      	ldr	r2, [r4, r2]
  343d00:	2a00      	cmp	r2, #0
  343d02:	dd22      	ble.n	343d4a <_ZN4Moto21loadExtraNodeElementsEv+0xaa>
  343d04:	2700      	movs	r7, #0
  343d06:	2284      	movs	r2, #132
  343d08:	2500      	movs	r5, #0
  343d0a:	2688      	movs	r6, #136
  343d0c:	469a      	mov	sl, r3
  343d0e:	46bb      	mov	fp, r7
  343d10:	4691      	mov	r9, r2
  343d12:	59a3      	ldr	r3, [r4, r6]
  343d14:	3701      	adds	r7, #1
  343d16:	195b      	adds	r3, r3, r5
  343d18:	4698      	mov	r8, r3
  343d1a:	f76f fe05 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  343d1e:	4653      	mov	r3, sl
  343d20:	465a      	mov	r2, fp
  343d22:	58e1      	ldr	r1, [r4, r3]
  343d24:	9200      	str	r2, [sp, #0]
  343d26:	2300      	movs	r3, #0
  343d28:	2200      	movs	r2, #0
  343d2a:	f770 f919 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  343d2e:	4643      	mov	r3, r8
  343d30:	6058      	str	r0, [r3, #4]
  343d32:	59a3      	ldr	r3, [r4, r6]
  343d34:	2100      	movs	r1, #0
  343d36:	195b      	adds	r3, r3, r5
  343d38:	6858      	ldr	r0, [r3, #4]
  343d3a:	3548      	adds	r5, #72
  343d3c:	6803      	ldr	r3, [r0, #0]
  343d3e:	6c9b      	ldr	r3, [r3, #72]
  343d40:	4798      	blx	r3
  343d42:	464a      	mov	r2, r9
  343d44:	58a3      	ldr	r3, [r4, r2]
  343d46:	42bb      	cmp	r3, r7
  343d48:	dce3      	bgt.n	343d12 <_ZN4Moto21loadExtraNodeElementsEv+0x72>
  343d4a:	b003      	add	sp, #12
  343d4c:	bc3c      	pop	{r2, r3, r4, r5}
  343d4e:	4690      	mov	r8, r2
  343d50:	4699      	mov	r9, r3
  343d52:	46a2      	mov	sl, r4
  343d54:	46ab      	mov	fp, r5
  343d56:	bdf0      	pop	{r4, r5, r6, r7, pc}
  343d58:	0032fecc 	.word	0x0032fecc
  343d5c:	fff4df98 	.word	0xfff4df98
  343d60:	fff4dfac 	.word	0xfff4dfac
  343d64:	fff4dfbc 	.word	0xfff4dfbc
  343d68:	fff4dfd4 	.word	0xfff4dfd4
  343d6c:	00000424 	.word	0x00000424
