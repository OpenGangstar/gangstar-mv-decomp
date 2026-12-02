/* _ZN20AnimatorTreeSelector16setBlenderWeightEiif
 * AnimatorTreeSelector::setBlenderWeight(int, int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49285
 * Address: 0x00332c0d  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeSelector
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49285
 * Status: analysis listing
 */

00332c0c <_ZN20AnimatorTreeSelector16setBlenderWeightEiif>:
  332c0c:	310c      	adds	r1, #12
  332c0e:	0089      	lsls	r1, r1, #2
  332c10:	1840      	adds	r0, r0, r1
  332c12:	6841      	ldr	r1, [r0, #4]
  332c14:	2900      	cmp	r1, #0
  332c16:	d002      	beq.n	332c1e <_ZN20AnimatorTreeSelector16setBlenderWeightEiif+0x12>
  332c18:	6b49      	ldr	r1, [r1, #52]
  332c1a:	0092      	lsls	r2, r2, #2
  332c1c:	5053      	str	r3, [r2, r1]
  332c1e:	4770      	bx	lr
