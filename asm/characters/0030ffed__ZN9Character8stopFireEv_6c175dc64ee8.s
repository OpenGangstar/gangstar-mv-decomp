/* _ZN9Character8stopFireEv
 * Character::stopFire()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53365
 * Address: 0x0030ffed  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53365
 * Status: analysis listing
 */

0030ffec <_ZN9Character8stopFireEv>:
  30ffec:	b510      	push	{r4, lr}
  30ffee:	4b07      	ldr	r3, [pc, #28]	(31000c <_ZN9Character8stopFireEv+0x20>)
  30fff0:	4a07      	ldr	r2, [pc, #28]	(310010 <_ZN9Character8stopFireEv+0x24>)
  30fff2:	447b      	add	r3, pc
  30fff4:	589b      	ldr	r3, [r3, r2]
  30fff6:	781b      	ldrb	r3, [r3, #0]
  30fff8:	2b00      	cmp	r3, #0
  30fffa:	d005      	beq.n	310008 <_ZN9Character8stopFireEv+0x1c>
  30fffc:	4b05      	ldr	r3, [pc, #20]	(310014 <_ZN9Character8stopFireEv+0x28>)
  30fffe:	58c3      	ldr	r3, [r0, r3]
  310000:	2b00      	cmp	r3, #0
  310002:	d001      	beq.n	310008 <_ZN9Character8stopFireEv+0x1c>
  310004:	f7ff ffce 	bl	30ffa4 <_ZN9Character15freeFireObjectsEv>
  310008:	bd10      	pop	{r4, pc}
  31000a:	46c0      	nop			(mov r8, r8)
  31000c:	00363b92 	.word	0x00363b92
  310010:	00001da4 	.word	0x00001da4
  310014:	000004c4 	.word	0x000004c4
