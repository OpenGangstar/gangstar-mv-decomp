/* _ZNK11LevelObject8GetRightEv
 * LevelObject::GetRight() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68586
 * Address: 0x0029f80d  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68586
 * Status: analysis listing
 */

0029f80c <_ZNK11LevelObject8GetRightEv>:
  29f80c:	b510      	push	{r4, lr}
  29f80e:	1c04      	adds	r4, r0, #0
  29f810:	6908      	ldr	r0, [r1, #16]
  29f812:	6803      	ldr	r3, [r0, #0]
  29f814:	6b9b      	ldr	r3, [r3, #56]
  29f816:	4798      	blx	r3
  29f818:	6801      	ldr	r1, [r0, #0]
  29f81a:	6842      	ldr	r2, [r0, #4]
  29f81c:	6883      	ldr	r3, [r0, #8]
  29f81e:	2080      	movs	r0, #128
  29f820:	0600      	lsls	r0, r0, #24
  29f822:	1809      	adds	r1, r1, r0
  29f824:	1812      	adds	r2, r2, r0
  29f826:	181b      	adds	r3, r3, r0
  29f828:	6021      	str	r1, [r4, #0]
  29f82a:	1c20      	adds	r0, r4, #0
  29f82c:	6062      	str	r2, [r4, #4]
  29f82e:	60a3      	str	r3, [r4, #8]
  29f830:	bd10      	pop	{r4, pc}
