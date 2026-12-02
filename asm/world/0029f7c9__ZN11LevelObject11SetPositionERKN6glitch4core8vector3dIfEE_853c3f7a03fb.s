/* _ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE
 * LevelObject::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65882
 * Address: 0x0029f7c9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65882
 * Status: analysis listing
 */

0029f7c8 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE>:
  29f7c8:	b510      	push	{r4, lr}
  29f7ca:	1c04      	adds	r4, r0, #0
  29f7cc:	6900      	ldr	r0, [r0, #16]
  29f7ce:	2800      	cmp	r0, #0
  29f7d0:	d009      	beq.n	29f7e6 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE+0x1e>
  29f7d2:	6802      	ldr	r2, [r0, #0]
  29f7d4:	23a4      	movs	r3, #164
  29f7d6:	58d3      	ldr	r3, [r2, r3]
  29f7d8:	4798      	blx	r3
  29f7da:	6920      	ldr	r0, [r4, #16]
  29f7dc:	23b8      	movs	r3, #184
  29f7de:	2100      	movs	r1, #0
  29f7e0:	6802      	ldr	r2, [r0, #0]
  29f7e2:	58d3      	ldr	r3, [r2, r3]
  29f7e4:	4798      	blx	r3
  29f7e6:	bd10      	pop	{r4, pc}
