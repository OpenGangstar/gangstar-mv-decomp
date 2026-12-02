/* _ZNK11LevelObject8GetFrontEv
 * LevelObject::GetFront() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63683
 * Address: 0x0029f835  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63683
 * Status: analysis listing
 */

0029f834 <_ZNK11LevelObject8GetFrontEv>:
  29f834:	b510      	push	{r4, lr}
  29f836:	1c04      	adds	r4, r0, #0
  29f838:	6908      	ldr	r0, [r1, #16]
  29f83a:	6803      	ldr	r3, [r0, #0]
  29f83c:	6b9b      	ldr	r3, [r3, #56]
  29f83e:	4798      	blx	r3
  29f840:	6901      	ldr	r1, [r0, #16]
  29f842:	6942      	ldr	r2, [r0, #20]
  29f844:	6983      	ldr	r3, [r0, #24]
  29f846:	2080      	movs	r0, #128
  29f848:	0600      	lsls	r0, r0, #24
  29f84a:	1809      	adds	r1, r1, r0
  29f84c:	1812      	adds	r2, r2, r0
  29f84e:	181b      	adds	r3, r3, r0
  29f850:	6021      	str	r1, [r4, #0]
  29f852:	1c20      	adds	r0, r4, #0
  29f854:	6062      	str	r2, [r4, #4]
  29f856:	60a3      	str	r3, [r4, #8]
  29f858:	bd10      	pop	{r4, pc}
