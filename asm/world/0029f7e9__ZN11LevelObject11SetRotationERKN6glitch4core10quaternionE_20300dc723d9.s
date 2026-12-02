/* _ZN11LevelObject11SetRotationERKN6glitch4core10quaternionE
 * LevelObject::SetRotation(glitch::core::quaternion const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72535
 * Address: 0x0029f7e9  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72535
 * Status: analysis listing
 */

0029f7e8 <_ZN11LevelObject11SetRotationERKN6glitch4core10quaternionE>:
  29f7e8:	b510      	push	{r4, lr}
  29f7ea:	6900      	ldr	r0, [r0, #16]
  29f7ec:	2800      	cmp	r0, #0
  29f7ee:	d003      	beq.n	29f7f8 <_ZN11LevelObject11SetRotationERKN6glitch4core10quaternionE+0x10>
  29f7f0:	6802      	ldr	r2, [r0, #0]
  29f7f2:	239c      	movs	r3, #156
  29f7f4:	58d3      	ldr	r3, [r2, r3]
  29f7f6:	4798      	blx	r3
  29f7f8:	bd10      	pop	{r4, pc}
