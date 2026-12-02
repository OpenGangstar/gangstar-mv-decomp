/* _ZN18WantedLevelManager18restoreWantedLevelEv
 * WantedLevelManager::restoreWantedLevel()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51819
 * Address: 0x002c9edd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51819
 * Status: analysis listing
 */

002c9edc <_ZN18WantedLevelManager18restoreWantedLevelEv>:
  2c9edc:	b570      	push	{r4, r5, r6, lr}
  2c9ede:	1c05      	adds	r5, r0, #0
  2c9ee0:	6980      	ldr	r0, [r0, #24]
  2c9ee2:	2164      	movs	r1, #100
  2c9ee4:	4c07      	ldr	r4, [pc, #28]	(2c9f04 <_ZN18WantedLevelManager18restoreWantedLevelEv+0x28>)
  2c9ee6:	60e8      	str	r0, [r5, #12]
  2c9ee8:	f7b4 ec88 	blx	27e7fc <_stack+0x1fe7fc>
  2c9eec:	4b06      	ldr	r3, [pc, #24]	(2c9f08 <_ZN18WantedLevelManager18restoreWantedLevelEv+0x2c>)
  2c9eee:	447c      	add	r4, pc
  2c9ef0:	6068      	str	r0, [r5, #4]
  2c9ef2:	58e3      	ldr	r3, [r4, r3]
  2c9ef4:	681a      	ldr	r2, [r3, #0]
  2c9ef6:	23bc      	movs	r3, #188
  2c9ef8:	58d3      	ldr	r3, [r2, r3]
  2c9efa:	2805      	cmp	r0, #5
  2c9efc:	d800      	bhi.n	2c9f00 <_ZN18WantedLevelManager18restoreWantedLevelEv+0x24>
  2c9efe:	66d8      	str	r0, [r3, #108]
  2c9f00:	bd70      	pop	{r4, r5, r6, pc}
  2c9f02:	46c0      	nop			(mov r8, r8)
  2c9f04:	003a9c96 	.word	0x003a9c96
  2c9f08:	000034a4 	.word	0x000034a4
