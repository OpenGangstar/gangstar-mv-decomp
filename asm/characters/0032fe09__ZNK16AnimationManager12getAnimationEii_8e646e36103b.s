/* _ZNK16AnimationManager12getAnimationEii
 * AnimationManager::getAnimation(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67122
 * Address: 0x0032fe09  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67122
 * Status: analysis listing
 */

0032fe08 <_ZNK16AnimationManager12getAnimationEii>:
  32fe08:	b510      	push	{r4, lr}
  32fe0a:	4b06      	ldr	r3, [pc, #24]	(32fe24 <_ZNK16AnimationManager12getAnimationEii+0x1c>)
  32fe0c:	4c06      	ldr	r4, [pc, #24]	(32fe28 <_ZNK16AnimationManager12getAnimationEii+0x20>)
  32fe0e:	447b      	add	r3, pc
  32fe10:	591c      	ldr	r4, [r3, r4]
  32fe12:	23ad      	movs	r3, #173
  32fe14:	009b      	lsls	r3, r3, #2
  32fe16:	4359      	muls	r1, r3
  32fe18:	6823      	ldr	r3, [r4, #0]
  32fe1a:	1859      	adds	r1, r3, r1
  32fe1c:	f7ff fff0 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  32fe20:	bd10      	pop	{r4, pc}
  32fe22:	46c0      	nop			(mov r8, r8)
  32fe24:	00343d76 	.word	0x00343d76
  32fe28:	00003040 	.word	0x00003040
