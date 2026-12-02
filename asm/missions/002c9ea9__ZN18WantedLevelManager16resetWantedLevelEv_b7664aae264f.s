/* _ZN18WantedLevelManager16resetWantedLevelEv
 * WantedLevelManager::resetWantedLevel()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69681
 * Address: 0x002c9ea9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69681
 * Status: analysis listing
 */

002c9ea8 <_ZN18WantedLevelManager16resetWantedLevelEv>:
  2c9ea8:	b530      	push	{r4, r5, lr}
  2c9eaa:	4b0a      	ldr	r3, [pc, #40]	(2c9ed4 <_ZN18WantedLevelManager16resetWantedLevelEv+0x2c>)
  2c9eac:	490a      	ldr	r1, [pc, #40]	(2c9ed8 <_ZN18WantedLevelManager16resetWantedLevelEv+0x30>)
  2c9eae:	2200      	movs	r2, #0
  2c9eb0:	447b      	add	r3, pc
  2c9eb2:	585b      	ldr	r3, [r3, r1]
  2c9eb4:	6042      	str	r2, [r0, #4]
  2c9eb6:	60c2      	str	r2, [r0, #12]
  2c9eb8:	6819      	ldr	r1, [r3, #0]
  2c9eba:	23bc      	movs	r3, #188
  2c9ebc:	2470      	movs	r4, #112
  2c9ebe:	58cd      	ldr	r5, [r1, r3]
  2c9ec0:	552a      	strb	r2, [r5, r4]
  2c9ec2:	6842      	ldr	r2, [r0, #4]
  2c9ec4:	58cb      	ldr	r3, [r1, r3]
  2c9ec6:	2a05      	cmp	r2, #5
  2c9ec8:	d800      	bhi.n	2c9ecc <_ZN18WantedLevelManager16resetWantedLevelEv+0x24>
  2c9eca:	66da      	str	r2, [r3, #108]
  2c9ecc:	2300      	movs	r3, #0
  2c9ece:	6083      	str	r3, [r0, #8]
  2c9ed0:	61c3      	str	r3, [r0, #28]
  2c9ed2:	bd30      	pop	{r4, r5, pc}
  2c9ed4:	003a9cd4 	.word	0x003a9cd4
  2c9ed8:	000034a4 	.word	0x000034a4
