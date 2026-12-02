/* _ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_
 * Explosion::drawExplosion(int, glitch::core::vector3d<float> const&, glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55118
 * Address: 0x002c3b81  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Explosion
 * Source file candidate: Explosion.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55118
 * Status: analysis listing
 */

002c3b80 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_>:
  2c3b80:	b570      	push	{r4, r5, r6, lr}
  2c3b82:	4d1f      	ldr	r5, [pc, #124]	(2c3c00 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_+0x80>)
  2c3b84:	1c04      	adds	r4, r0, #0
  2c3b86:	1c0e      	adds	r6, r1, #0
  2c3b88:	f7ff ff88 	bl	2c3a9c <_ZN9Explosion13loadExplosionEi>
  2c3b8c:	4a1d      	ldr	r2, [pc, #116]	(2c3c04 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_+0x84>)
  2c3b8e:	447d      	add	r5, pc
  2c3b90:	00a1      	lsls	r1, r4, #2
  2c3b92:	58aa      	ldr	r2, [r5, r2]
  2c3b94:	4b1c      	ldr	r3, [pc, #112]	(2c3c08 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_+0x88>)
  2c3b96:	0060      	lsls	r0, r4, #1
  2c3b98:	588a      	ldr	r2, [r1, r2]
  2c3b9a:	58eb      	ldr	r3, [r5, r3]
  2c3b9c:	1904      	adds	r4, r0, r4
  2c3b9e:	18a4      	adds	r4, r4, r2
  2c3ba0:	00a4      	lsls	r4, r4, #2
  2c3ba2:	58e4      	ldr	r4, [r4, r3]
  2c3ba4:	2101      	movs	r1, #1
  2c3ba6:	6823      	ldr	r3, [r4, #0]
  2c3ba8:	1c20      	adds	r0, r4, #0
  2c3baa:	6c9b      	ldr	r3, [r3, #72]
  2c3bac:	4798      	blx	r3
  2c3bae:	6822      	ldr	r2, [r4, #0]
  2c3bb0:	23a4      	movs	r3, #164
  2c3bb2:	1c31      	adds	r1, r6, #0
  2c3bb4:	58d3      	ldr	r3, [r2, r3]
  2c3bb6:	1c20      	adds	r0, r4, #0
  2c3bb8:	4798      	blx	r3
  2c3bba:	6822      	ldr	r2, [r4, #0]
  2c3bbc:	23b8      	movs	r3, #184
  2c3bbe:	1c20      	adds	r0, r4, #0
  2c3bc0:	58d3      	ldr	r3, [r2, r3]
  2c3bc2:	2101      	movs	r1, #1
  2c3bc4:	4798      	blx	r3
  2c3bc6:	1c20      	adds	r0, r4, #0
  2c3bc8:	f125 fc94 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  2c3bcc:	6803      	ldr	r3, [r0, #0]
  2c3bce:	6898      	ldr	r0, [r3, #8]
  2c3bd0:	6803      	ldr	r3, [r0, #0]
  2c3bd2:	6c5b      	ldr	r3, [r3, #68]
  2c3bd4:	4798      	blx	r3
  2c3bd6:	1e06      	subs	r6, r0, #0
  2c3bd8:	d00d      	beq.n	2c3bf6 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_+0x76>
  2c3bda:	6833      	ldr	r3, [r6, #0]
  2c3bdc:	1c30      	adds	r0, r6, #0
  2c3bde:	2100      	movs	r1, #0
  2c3be0:	6c1b      	ldr	r3, [r3, #64]
  2c3be2:	4798      	blx	r3
  2c3be4:	6833      	ldr	r3, [r6, #0]
  2c3be6:	6931      	ldr	r1, [r6, #16]
  2c3be8:	1c30      	adds	r0, r6, #0
  2c3bea:	68db      	ldr	r3, [r3, #12]
  2c3bec:	4798      	blx	r3
  2c3bee:	4b07      	ldr	r3, [pc, #28]	(2c3c0c <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_+0x8c>)
  2c3bf0:	60f4      	str	r4, [r6, #12]
  2c3bf2:	58eb      	ldr	r3, [r5, r3]
  2c3bf4:	60b3      	str	r3, [r6, #8]
  2c3bf6:	4b06      	ldr	r3, [pc, #24]	(2c3c10 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_+0x90>)
  2c3bf8:	4a06      	ldr	r2, [pc, #24]	(2c3c14 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_+0x94>)
  2c3bfa:	58eb      	ldr	r3, [r5, r3]
  2c3bfc:	601a      	str	r2, [r3, #0]
  2c3bfe:	bd70      	pop	{r4, r5, r6, pc}
  2c3c00:	003afff6 	.word	0x003afff6
  2c3c04:	00000f18 	.word	0x00000f18
  2c3c08:	00001578 	.word	0x00001578
  2c3c0c:	00002740 	.word	0x00002740
  2c3c10:	00002b3c 	.word	0x00002b3c
  2c3c14:	447a0000 	.word	0x447a0000
