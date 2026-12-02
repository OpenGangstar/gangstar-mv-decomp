/* _ZNK16AnimationManager18getDrivingAnimListER9CharacterRK7Vehicle
 * AnimationManager::getDrivingAnimList(Character&, Vehicle const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68150
 * Address: 0x0032ff81  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68150
 * Status: analysis listing
 */

0032ff80 <_ZNK16AnimationManager18getDrivingAnimListER9CharacterRK7Vehicle>:
  32ff80:	b570      	push	{r4, r5, r6, lr}
  32ff82:	4b08      	ldr	r3, [pc, #32]	(32ffa4 <_ZNK16AnimationManager18getDrivingAnimListER9CharacterRK7Vehicle+0x24>)
  32ff84:	4c08      	ldr	r4, [pc, #32]	(32ffa8 <_ZNK16AnimationManager18getDrivingAnimListER9CharacterRK7Vehicle+0x28>)
  32ff86:	312c      	adds	r1, #44
  32ff88:	447b      	add	r3, pc
  32ff8a:	591d      	ldr	r5, [r3, r4]
  32ff8c:	24a2      	movs	r4, #162
  32ff8e:	0064      	lsls	r4, r4, #1
  32ff90:	5912      	ldr	r2, [r2, r4]
  32ff92:	23ad      	movs	r3, #173
  32ff94:	009b      	lsls	r3, r3, #2
  32ff96:	4353      	muls	r3, r2
  32ff98:	682a      	ldr	r2, [r5, #0]
  32ff9a:	18d2      	adds	r2, r2, r3
  32ff9c:	f7ff ff5c 	bl	32fe58 <_ZNK16AnimationManager16switchAnimationsERN4Data12AnimationSetERKS1_>
  32ffa0:	bd70      	pop	{r4, r5, r6, pc}
  32ffa2:	46c0      	nop			(mov r8, r8)
  32ffa4:	00343bfc 	.word	0x00343bfc
  32ffa8:	00003040 	.word	0x00003040
