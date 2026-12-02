/* _ZN11LevelObject6moveToEPS_
 * LevelObject::moveTo(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71196
 * Address: 0x002a1e59  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71196
 * Status: analysis listing
 */

002a1e58 <_ZN11LevelObject6moveToEPS_>:
  2a1e58:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a1e5a:	4647      	mov	r7, r8
  2a1e5c:	b480      	push	{r7}
  2a1e5e:	b086      	sub	sp, #24
  2a1e60:	1c04      	adds	r4, r0, #0
  2a1e62:	1c0d      	adds	r5, r1, #0
  2a1e64:	f7fd fc5c 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  2a1e68:	2800      	cmp	r0, #0
  2a1e6a:	d029      	beq.n	2a1ec0 <_ZN11LevelObject6moveToEPS_+0x68>
  2a1e6c:	6823      	ldr	r3, [r4, #0]
  2a1e6e:	1c28      	adds	r0, r5, #0
  2a1e70:	6f5e      	ldr	r6, [r3, #116]
  2a1e72:	682b      	ldr	r3, [r5, #0]
  2a1e74:	6e1b      	ldr	r3, [r3, #96]
  2a1e76:	4798      	blx	r3
  2a1e78:	1c01      	adds	r1, r0, #0
  2a1e7a:	1c20      	adds	r0, r4, #0
  2a1e7c:	47b0      	blx	r6
  2a1e7e:	6823      	ldr	r3, [r4, #0]
  2a1e80:	ae03      	add	r6, sp, #12
  2a1e82:	1c30      	adds	r0, r6, #0
  2a1e84:	6edf      	ldr	r7, [r3, #108]
  2a1e86:	682b      	ldr	r3, [r5, #0]
  2a1e88:	1c29      	adds	r1, r5, #0
  2a1e8a:	6ddb      	ldr	r3, [r3, #92]
  2a1e8c:	4798      	blx	r3
  2a1e8e:	1c31      	adds	r1, r6, #0
  2a1e90:	1c20      	adds	r0, r4, #0
  2a1e92:	47b8      	blx	r7
  2a1e94:	682b      	ldr	r3, [r5, #0]
  2a1e96:	1c28      	adds	r0, r5, #0
  2a1e98:	69a7      	ldr	r7, [r4, #24]
  2a1e9a:	6d5b      	ldr	r3, [r3, #84]
  2a1e9c:	4798      	blx	r3
  2a1e9e:	682b      	ldr	r3, [r5, #0]
  2a1ea0:	4680      	mov	r8, r0
  2a1ea2:	1c28      	adds	r0, r5, #0
  2a1ea4:	6d9b      	ldr	r3, [r3, #88]
  2a1ea6:	4798      	blx	r3
  2a1ea8:	6823      	ldr	r3, [r4, #0]
  2a1eaa:	1c06      	adds	r6, r0, #0
  2a1eac:	1c21      	adds	r1, r4, #0
  2a1eae:	6ddb      	ldr	r3, [r3, #92]
  2a1eb0:	4668      	mov	r0, sp
  2a1eb2:	4798      	blx	r3
  2a1eb4:	1c38      	adds	r0, r7, #0
  2a1eb6:	4641      	mov	r1, r8
  2a1eb8:	1c32      	adds	r2, r6, #0
  2a1eba:	466b      	mov	r3, sp
  2a1ebc:	f00d fe32 	bl	2afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>
  2a1ec0:	b006      	add	sp, #24
  2a1ec2:	bc04      	pop	{r2}
  2a1ec4:	4690      	mov	r8, r2
  2a1ec6:	bdf0      	pop	{r4, r5, r6, r7, pc}
