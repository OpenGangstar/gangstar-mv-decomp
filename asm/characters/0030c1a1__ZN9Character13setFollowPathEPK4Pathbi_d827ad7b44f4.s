/* _ZN9Character13setFollowPathEPK4Pathbi
 * Character::setFollowPath(Path const*, bool, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46237
 * Address: 0x0030c1a1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46237
 * Status: analysis listing
 */

0030c1a0 <_ZN9Character13setFollowPathEPK4Pathbi>:
  30c1a0:	b510      	push	{r4, lr}
  30c1a2:	24bc      	movs	r4, #188
  30c1a4:	00e4      	lsls	r4, r4, #3
  30c1a6:	5101      	str	r1, [r0, r4]
  30c1a8:	4904      	ldr	r1, [pc, #16]	(30c1bc <_ZN9Character13setFollowPathEPK4Pathbi+0x1c>)
  30c1aa:	5442      	strb	r2, [r0, r1]
  30c1ac:	22bd      	movs	r2, #189
  30c1ae:	00d2      	lsls	r2, r2, #3
  30c1b0:	5083      	str	r3, [r0, r2]
  30c1b2:	4a03      	ldr	r2, [pc, #12]	(30c1c0 <_ZN9Character13setFollowPathEPK4Pathbi+0x20>)
  30c1b4:	2301      	movs	r3, #1
  30c1b6:	425b      	negs	r3, r3
  30c1b8:	5083      	str	r3, [r0, r2]
  30c1ba:	bd10      	pop	{r4, pc}
  30c1bc:	000005e4 	.word	0x000005e4
  30c1c0:	000005ec 	.word	0x000005ec
