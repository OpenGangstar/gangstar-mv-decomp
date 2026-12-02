/* _ZN5Metro11SetPositionERKN6glitch4core8vector3dIfEE
 * Metro::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60564
 * Address: 0x00324c61  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Metro
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60564
 * Status: analysis listing
 */

00324c60 <_ZN5Metro11SetPositionERKN6glitch4core8vector3dIfEE>:
  324c60:	b570      	push	{r4, r5, r6, lr}
  324c62:	1c04      	adds	r4, r0, #0
  324c64:	b088      	sub	sp, #32
  324c66:	f77a fdaf 	bl	29f7c8 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE>
  324c6a:	6ae3      	ldr	r3, [r4, #44]
  324c6c:	2b00      	cmp	r3, #0
  324c6e:	d01a      	beq.n	324ca6 <_ZN5Metro11SetPositionERKN6glitch4core8vector3dIfEE+0x46>
  324c70:	6823      	ldr	r3, [r4, #0]
  324c72:	a803      	add	r0, sp, #12
  324c74:	1c21      	adds	r1, r4, #0
  324c76:	6ddb      	ldr	r3, [r3, #92]
  324c78:	4798      	blx	r3
  324c7a:	9803      	ldr	r0, [sp, #12]
  324c7c:	490b      	ldr	r1, [pc, #44]	(324cac <_ZN5Metro11SetPositionERKN6glitch4core8vector3dIfEE+0x4c>)
  324c7e:	f75a ea1a 	blx	27f0b4 <_stack+0x1ff0b4>
  324c82:	6823      	ldr	r3, [r4, #0]
  324c84:	1c06      	adds	r6, r0, #0
  324c86:	1c21      	adds	r1, r4, #0
  324c88:	6ddb      	ldr	r3, [r3, #92]
  324c8a:	4668      	mov	r0, sp
  324c8c:	466d      	mov	r5, sp
  324c8e:	4798      	blx	r3
  324c90:	4906      	ldr	r1, [pc, #24]	(324cac <_ZN5Metro11SetPositionERKN6glitch4core8vector3dIfEE+0x4c>)
  324c92:	6868      	ldr	r0, [r5, #4]
  324c94:	f75a ea0e 	blx	27f0b4 <_stack+0x1ff0b4>
  324c98:	a906      	add	r1, sp, #24
  324c9a:	6048      	str	r0, [r1, #4]
  324c9c:	6ae0      	ldr	r0, [r4, #44]
  324c9e:	9606      	str	r6, [sp, #24]
  324ca0:	6b82      	ldr	r2, [r0, #56]
  324ca2:	f242 fc5f 	bl	567564 <_ZN6b2Body8SetXFormERK6b2Vec2f>
  324ca6:	b008      	add	sp, #32
  324ca8:	bd70      	pop	{r4, r5, r6, pc}
  324caa:	46c0      	nop			(mov r8, r8)
  324cac:	42c80000 	.word	0x42c80000
