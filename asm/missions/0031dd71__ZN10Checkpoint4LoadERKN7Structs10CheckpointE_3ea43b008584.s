/* _ZN10Checkpoint4LoadERKN7Structs10CheckpointE
 * Checkpoint::Load(Structs::Checkpoint const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55915
 * Address: 0x0031dd71  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: Checkpoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55915
 * Status: analysis listing
 */

0031dd70 <_ZN10Checkpoint4LoadERKN7Structs10CheckpointE>:
  31dd70:	b570      	push	{r4, r5, r6, lr}
  31dd72:	1c0d      	adds	r5, r1, #0
  31dd74:	1c04      	adds	r4, r0, #0
  31dd76:	f767 fd53 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  31dd7a:	1c29      	adds	r1, r5, #0
  31dd7c:	1c02      	adds	r2, r0, #0
  31dd7e:	1c20      	adds	r0, r4, #0
  31dd80:	f011 ff30 	bl	32fbe4 <_ZN14Transformation4LoadERKN7Structs6MarkerEPN6glitch7collada15CColladaFactoryE>
  31dd84:	6d2b      	ldr	r3, [r5, #80]
  31dd86:	64e3      	str	r3, [r4, #76]
  31dd88:	6ceb      	ldr	r3, [r5, #76]
  31dd8a:	6523      	str	r3, [r4, #80]
  31dd8c:	6cab      	ldr	r3, [r5, #72]
  31dd8e:	6563      	str	r3, [r4, #84]
  31dd90:	2354      	movs	r3, #84
  31dd92:	5cea      	ldrb	r2, [r5, r3]
  31dd94:	2358      	movs	r3, #88
  31dd96:	54e2      	strb	r2, [r4, r3]
  31dd98:	bd70      	pop	{r4, r5, r6, pc}
