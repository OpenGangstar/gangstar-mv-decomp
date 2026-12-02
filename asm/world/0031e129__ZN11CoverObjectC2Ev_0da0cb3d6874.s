/* _ZN11CoverObjectC2Ev
 * CoverObject::CoverObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54790
 * Address: 0x0031e129  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CoverObject
 * Source file candidate: CoverObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54790
 * Status: analysis listing
 */

0031e128 <_ZN11CoverObjectC2Ev>:
  31e128:	b570      	push	{r4, r5, r6, lr}
  31e12a:	4d06      	ldr	r5, [pc, #24]	(31e144 <_ZN11CoverObjectC2Ev+0x1c>)
  31e12c:	1c04      	adds	r4, r0, #0
  31e12e:	f781 fa71 	bl	29f614 <_ZN11LevelObjectC2Ev>
  31e132:	4b05      	ldr	r3, [pc, #20]	(31e148 <_ZN11CoverObjectC2Ev+0x20>)
  31e134:	447d      	add	r5, pc
  31e136:	1c20      	adds	r0, r4, #0
  31e138:	58eb      	ldr	r3, [r5, r3]
  31e13a:	3308      	adds	r3, #8
  31e13c:	6023      	str	r3, [r4, #0]
  31e13e:	2300      	movs	r3, #0
  31e140:	62e3      	str	r3, [r4, #44]
  31e142:	bd70      	pop	{r4, r5, r6, pc}
  31e144:	00355a50 	.word	0x00355a50
  31e148:	000023d4 	.word	0x000023d4
