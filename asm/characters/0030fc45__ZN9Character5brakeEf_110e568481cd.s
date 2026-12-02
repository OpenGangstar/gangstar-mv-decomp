/* _ZN9Character5brakeEf
 * Character::brake(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58487
 * Address: 0x0030fc45  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58487
 * Status: analysis listing
 */

0030fc44 <_ZN9Character5brakeEf>:
  30fc44:	b510      	push	{r4, lr}
  30fc46:	4b05      	ldr	r3, [pc, #20]	(30fc5c <_ZN9Character5brakeEf+0x18>)
  30fc48:	50c1      	str	r1, [r0, r3]
  30fc4a:	23ab      	movs	r3, #171
  30fc4c:	00db      	lsls	r3, r3, #3
  30fc4e:	58c0      	ldr	r0, [r0, r3]
  30fc50:	2800      	cmp	r0, #0
  30fc52:	d001      	beq.n	30fc58 <_ZN9Character5brakeEf+0x14>
  30fc54:	f036 f8c0 	bl	345dd8 <_ZN7Vehicle5brakeEf>
  30fc58:	bd10      	pop	{r4, pc}
  30fc5a:	46c0      	nop			(mov r8, r8)
  30fc5c:	0000046c 	.word	0x0000046c
