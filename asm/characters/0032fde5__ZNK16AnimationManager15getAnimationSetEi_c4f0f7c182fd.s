/* _ZNK16AnimationManager15getAnimationSetEi
 * AnimationManager::getAnimationSet(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65763
 * Address: 0x0032fde5  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65763
 * Status: analysis listing
 */

0032fde4 <_ZNK16AnimationManager15getAnimationSetEi>:
  32fde4:	4b04      	ldr	r3, [pc, #16]	(32fdf8 <_ZNK16AnimationManager15getAnimationSetEi+0x14>)
  32fde6:	4a05      	ldr	r2, [pc, #20]	(32fdfc <_ZNK16AnimationManager15getAnimationSetEi+0x18>)
  32fde8:	447b      	add	r3, pc
  32fdea:	589a      	ldr	r2, [r3, r2]
  32fdec:	23ad      	movs	r3, #173
  32fdee:	009b      	lsls	r3, r3, #2
  32fdf0:	434b      	muls	r3, r1
  32fdf2:	6810      	ldr	r0, [r2, #0]
  32fdf4:	18c0      	adds	r0, r0, r3
  32fdf6:	4770      	bx	lr
  32fdf8:	00343d9c 	.word	0x00343d9c
  32fdfc:	00003040 	.word	0x00003040
