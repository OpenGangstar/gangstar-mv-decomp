/* _ZN9Character4turnEbf
 * Character::turn(bool, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50353
 * Address: 0x0030c495  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50353
 * Status: analysis listing
 */

0030c494 <_ZN9Character4turnEbf>:
  30c494:	b510      	push	{r4, lr}
  30c496:	4b08      	ldr	r3, [pc, #32]	(30c4b8 <_ZN9Character4turnEbf+0x24>)
  30c498:	54c1      	strb	r1, [r0, r3]
  30c49a:	238e      	movs	r3, #142
  30c49c:	00db      	lsls	r3, r3, #3
  30c49e:	50c2      	str	r2, [r0, r3]
  30c4a0:	23ab      	movs	r3, #171
  30c4a2:	00db      	lsls	r3, r3, #3
  30c4a4:	58c0      	ldr	r0, [r0, r3]
  30c4a6:	2800      	cmp	r0, #0
  30c4a8:	d004      	beq.n	30c4b4 <_ZN9Character4turnEbf+0x20>
  30c4aa:	6804      	ldr	r4, [r0, #0]
  30c4ac:	2388      	movs	r3, #136
  30c4ae:	005b      	lsls	r3, r3, #1
  30c4b0:	58e3      	ldr	r3, [r4, r3]
  30c4b2:	4798      	blx	r3
  30c4b4:	bd10      	pop	{r4, pc}
  30c4b6:	46c0      	nop			(mov r8, r8)
  30c4b8:	00000474 	.word	0x00000474
