/* _ZN21DrivingControlHandler15handleWheelTurnEPK11EvWheelTurn
 * DrivingControlHandler::handleWheelTurn(EvWheelTurn const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67438
 * Address: 0x002c175d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67438
 * Status: analysis listing
 */

002c175c <_ZN21DrivingControlHandler15handleWheelTurnEPK11EvWheelTurn>:
  2c175c:	b510      	push	{r4, lr}
  2c175e:	4b07      	ldr	r3, [pc, #28]	(2c177c <_ZN21DrivingControlHandler15handleWheelTurnEPK11EvWheelTurn+0x20>)
  2c1760:	1c0a      	adds	r2, r1, #0
  2c1762:	4907      	ldr	r1, [pc, #28]	(2c1780 <_ZN21DrivingControlHandler15handleWheelTurnEPK11EvWheelTurn+0x24>)
  2c1764:	447b      	add	r3, pc
  2c1766:	585b      	ldr	r3, [r3, r1]
  2c1768:	7a11      	ldrb	r1, [r2, #8]
  2c176a:	68d2      	ldr	r2, [r2, #12]
  2c176c:	681b      	ldr	r3, [r3, #0]
  2c176e:	685c      	ldr	r4, [r3, #4]
  2c1770:	1d18      	adds	r0, r3, #4
  2c1772:	23e8      	movs	r3, #232
  2c1774:	58e3      	ldr	r3, [r4, r3]
  2c1776:	4798      	blx	r3
  2c1778:	bd10      	pop	{r4, pc}
  2c177a:	46c0      	nop			(mov r8, r8)
  2c177c:	003b2420 	.word	0x003b2420
  2c1780:	00002844 	.word	0x00002844
