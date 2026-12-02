/* _ZN21DrivingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove
 * DrivingControlHandler::handleLeftRightStickMove(EvLeftRightStickMove const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58943
 * Address: 0x002c16f9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58943
 * Status: analysis listing
 */

002c16f8 <_ZN21DrivingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove>:
  2c16f8:	b510      	push	{r4, lr}
  2c16fa:	4b07      	ldr	r3, [pc, #28]	(2c1718 <_ZN21DrivingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove+0x20>)
  2c16fc:	1c0a      	adds	r2, r1, #0
  2c16fe:	4907      	ldr	r1, [pc, #28]	(2c171c <_ZN21DrivingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove+0x24>)
  2c1700:	447b      	add	r3, pc
  2c1702:	585b      	ldr	r3, [r3, r1]
  2c1704:	7a11      	ldrb	r1, [r2, #8]
  2c1706:	68d2      	ldr	r2, [r2, #12]
  2c1708:	681b      	ldr	r3, [r3, #0]
  2c170a:	685c      	ldr	r4, [r3, #4]
  2c170c:	1d18      	adds	r0, r3, #4
  2c170e:	23e8      	movs	r3, #232
  2c1710:	58e3      	ldr	r3, [r4, r3]
  2c1712:	4798      	blx	r3
  2c1714:	bd10      	pop	{r4, pc}
  2c1716:	46c0      	nop			(mov r8, r8)
  2c1718:	003b2484 	.word	0x003b2484
  2c171c:	00002844 	.word	0x00002844
