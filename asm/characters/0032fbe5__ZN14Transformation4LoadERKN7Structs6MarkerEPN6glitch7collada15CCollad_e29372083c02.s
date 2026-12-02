/* _ZN14Transformation4LoadERKN7Structs6MarkerEPN6glitch7collada15CColladaFactoryE
 * Transformation::Load(Structs::Marker const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63984
 * Address: 0x0032fbe5  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: Transformation.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63984
 * Status: analysis listing
 */

0032fbe4 <_ZN14Transformation4LoadERKN7Structs6MarkerEPN6glitch7collada15CColladaFactoryE>:
  32fbe4:	b570      	push	{r4, r5, r6, lr}
  32fbe6:	1c0d      	adds	r5, r1, #0
  32fbe8:	2200      	movs	r2, #0
  32fbea:	1c04      	adds	r4, r0, #0
  32fbec:	f772 f96c 	bl	2a1ec8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  32fbf0:	6c2a      	ldr	r2, [r5, #64]
  32fbf2:	2348      	movs	r3, #72
  32fbf4:	52e2      	strh	r2, [r4, r3]
  32fbf6:	6c6a      	ldr	r2, [r5, #68]
  32fbf8:	234a      	movs	r3, #74
  32fbfa:	52e2      	strh	r2, [r4, r3]
  32fbfc:	bd70      	pop	{r4, r5, r6, pc}
