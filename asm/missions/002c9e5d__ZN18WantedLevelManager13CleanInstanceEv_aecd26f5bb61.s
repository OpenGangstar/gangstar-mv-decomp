/* _ZN18WantedLevelManager13CleanInstanceEv
 * WantedLevelManager::CleanInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49038
 * Address: 0x002c9e5d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49038
 * Status: analysis listing
 */

002c9e5c <_ZN18WantedLevelManager13CleanInstanceEv>:
  2c9e5c:	b510      	push	{r4, lr}
  2c9e5e:	4b06      	ldr	r3, [pc, #24]	(2c9e78 <_ZN18WantedLevelManager13CleanInstanceEv+0x1c>)
  2c9e60:	4a06      	ldr	r2, [pc, #24]	(2c9e7c <_ZN18WantedLevelManager13CleanInstanceEv+0x20>)
  2c9e62:	447b      	add	r3, pc
  2c9e64:	589c      	ldr	r4, [r3, r2]
  2c9e66:	6820      	ldr	r0, [r4, #0]
  2c9e68:	2800      	cmp	r0, #0
  2c9e6a:	d004      	beq.n	2c9e76 <_ZN18WantedLevelManager13CleanInstanceEv+0x1a>
  2c9e6c:	6803      	ldr	r3, [r0, #0]
  2c9e6e:	685b      	ldr	r3, [r3, #4]
  2c9e70:	4798      	blx	r3
  2c9e72:	2300      	movs	r3, #0
  2c9e74:	6023      	str	r3, [r4, #0]
  2c9e76:	bd10      	pop	{r4, pc}
  2c9e78:	003a9d22 	.word	0x003a9d22
  2c9e7c:	00001fe4 	.word	0x00001fe4
