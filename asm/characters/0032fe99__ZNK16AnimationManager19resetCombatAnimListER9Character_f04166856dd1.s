/* _ZNK16AnimationManager19resetCombatAnimListER9Character
 * AnimationManager::resetCombatAnimList(Character&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51102
 * Address: 0x0032fe99  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51102
 * Status: analysis listing
 */

0032fe98 <_ZNK16AnimationManager19resetCombatAnimListER9Character>:
  32fe98:	b570      	push	{r4, r5, r6, lr}
  32fe9a:	4b0d      	ldr	r3, [pc, #52]	(32fed0 <_ZNK16AnimationManager19resetCombatAnimListER9Character+0x38>)
  32fe9c:	4a0d      	ldr	r2, [pc, #52]	(32fed4 <_ZNK16AnimationManager19resetCombatAnimListER9Character+0x3c>)
  32fe9e:	1c0c      	adds	r4, r1, #0
  32fea0:	447b      	add	r3, pc
  32fea2:	589e      	ldr	r6, [r3, r2]
  32fea4:	22b8      	movs	r2, #184
  32fea6:	0092      	lsls	r2, r2, #2
  32fea8:	588a      	ldr	r2, [r1, r2]
  32feaa:	23ad      	movs	r3, #173
  32feac:	009b      	lsls	r3, r3, #2
  32feae:	4353      	muls	r3, r2
  32feb0:	6832      	ldr	r2, [r6, #0]
  32feb2:	342c      	adds	r4, #44
  32feb4:	1c21      	adds	r1, r4, #0
  32feb6:	18d2      	adds	r2, r2, r3
  32feb8:	1c05      	adds	r5, r0, #0
  32feba:	f7ff ffcd 	bl	32fe58 <_ZNK16AnimationManager16switchAnimationsERN4Data12AnimationSetERKS1_>
  32febe:	6832      	ldr	r2, [r6, #0]
  32fec0:	4b05      	ldr	r3, [pc, #20]	(32fed8 <_ZNK16AnimationManager19resetCombatAnimListER9Character+0x40>)
  32fec2:	1c28      	adds	r0, r5, #0
  32fec4:	1c21      	adds	r1, r4, #0
  32fec6:	18d2      	adds	r2, r2, r3
  32fec8:	f7ff ffc6 	bl	32fe58 <_ZNK16AnimationManager16switchAnimationsERN4Data12AnimationSetERKS1_>
  32fecc:	bd70      	pop	{r4, r5, r6, pc}
  32fece:	46c0      	nop			(mov r8, r8)
  32fed0:	00343ce4 	.word	0x00343ce4
  32fed4:	00003040 	.word	0x00003040
  32fed8:	000040e0 	.word	0x000040e0
