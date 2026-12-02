/* _ZN21DrivingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove
 * DrivingControlHandler::handleUpDownStickMove(EvUpDownStickMove const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68744
 * Address: 0x002c1721  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68744
 * Status: analysis listing
 */

002c1720 <_ZN21DrivingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove>:
  2c1720:	b510      	push	{r4, lr}
  2c1722:	4b0c      	ldr	r3, [pc, #48]	(2c1754 <_ZN21DrivingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove+0x34>)
  2c1724:	7a0a      	ldrb	r2, [r1, #8]
  2c1726:	447b      	add	r3, pc
  2c1728:	2a00      	cmp	r2, #0
  2c172a:	d109      	bne.n	2c1740 <_ZN21DrivingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove+0x20>
  2c172c:	4a0a      	ldr	r2, [pc, #40]	(2c1758 <_ZN21DrivingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove+0x38>)
  2c172e:	68c9      	ldr	r1, [r1, #12]
  2c1730:	589b      	ldr	r3, [r3, r2]
  2c1732:	681b      	ldr	r3, [r3, #0]
  2c1734:	685a      	ldr	r2, [r3, #4]
  2c1736:	1d18      	adds	r0, r3, #4
  2c1738:	23e4      	movs	r3, #228
  2c173a:	58d3      	ldr	r3, [r2, r3]
  2c173c:	4798      	blx	r3
  2c173e:	bd10      	pop	{r4, pc}
  2c1740:	4a05      	ldr	r2, [pc, #20]	(2c1758 <_ZN21DrivingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove+0x38>)
  2c1742:	68c9      	ldr	r1, [r1, #12]
  2c1744:	589b      	ldr	r3, [r3, r2]
  2c1746:	681b      	ldr	r3, [r3, #0]
  2c1748:	685a      	ldr	r2, [r3, #4]
  2c174a:	1d18      	adds	r0, r3, #4
  2c174c:	23e0      	movs	r3, #224
  2c174e:	58d3      	ldr	r3, [r2, r3]
  2c1750:	4798      	blx	r3
  2c1752:	e7f4      	b.n	2c173e <_ZN21DrivingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove+0x1e>
  2c1754:	003b245e 	.word	0x003b245e
  2c1758:	00002844 	.word	0x00002844
