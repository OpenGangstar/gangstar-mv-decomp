/* _ZN11CoverObjectC1Ev
 * CoverObject::CoverObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62509
 * Address: 0x0031e105  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CoverObject
 * Source file candidate: CoverObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62509
 * Status: analysis listing
 */

0031e104 <_ZN11CoverObjectC1Ev>:
  31e104:	b570      	push	{r4, r5, r6, lr}
  31e106:	4d06      	ldr	r5, [pc, #24]	(31e120 <_ZN11CoverObjectC1Ev+0x1c>)
  31e108:	1c04      	adds	r4, r0, #0
  31e10a:	f781 fa83 	bl	29f614 <_ZN11LevelObjectC2Ev>
  31e10e:	4b05      	ldr	r3, [pc, #20]	(31e124 <_ZN11CoverObjectC1Ev+0x20>)
  31e110:	447d      	add	r5, pc
  31e112:	1c20      	adds	r0, r4, #0
  31e114:	58eb      	ldr	r3, [r5, r3]
  31e116:	3308      	adds	r3, #8
  31e118:	6023      	str	r3, [r4, #0]
  31e11a:	2300      	movs	r3, #0
  31e11c:	62e3      	str	r3, [r4, #44]
  31e11e:	bd70      	pop	{r4, r5, r6, pc}
  31e120:	00355a74 	.word	0x00355a74
  31e124:	000023d4 	.word	0x000023d4
