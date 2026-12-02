/* _ZN5Metro4LoadERKN7Structs5MetroE
 * Metro::Load(Structs::Metro const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70228
 * Address: 0x003248b5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Metro
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70228
 * Status: analysis listing
 */

003248b4 <_ZN5Metro4LoadERKN7Structs5MetroE>:
  3248b4:	b510      	push	{r4, lr}
  3248b6:	1c04      	adds	r4, r0, #0
  3248b8:	2200      	movs	r2, #0
  3248ba:	f77d fb05 	bl	2a1ec8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  3248be:	6823      	ldr	r3, [r4, #0]
  3248c0:	1c20      	adds	r0, r4, #0
  3248c2:	2100      	movs	r1, #0
  3248c4:	681b      	ldr	r3, [r3, #0]
  3248c6:	2200      	movs	r2, #0
  3248c8:	4798      	blx	r3
  3248ca:	bd10      	pop	{r4, pc}
