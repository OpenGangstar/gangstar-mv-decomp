/* _ZN20FlyingControlHandler15handleWheelTurnEPK11EvWheelTurn
 * FlyingControlHandler::handleWheelTurn(EvWheelTurn const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56568
 * Address: 0x002c2265  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56568
 * Status: analysis listing
 */

002c2264 <_ZN20FlyingControlHandler15handleWheelTurnEPK11EvWheelTurn>:
  2c2264:	b510      	push	{r4, lr}
  2c2266:	4b07      	ldr	r3, [pc, #28]	(2c2284 <_ZN20FlyingControlHandler15handleWheelTurnEPK11EvWheelTurn+0x20>)
  2c2268:	1c0a      	adds	r2, r1, #0
  2c226a:	4907      	ldr	r1, [pc, #28]	(2c2288 <_ZN20FlyingControlHandler15handleWheelTurnEPK11EvWheelTurn+0x24>)
  2c226c:	447b      	add	r3, pc
  2c226e:	585b      	ldr	r3, [r3, r1]
  2c2270:	7a11      	ldrb	r1, [r2, #8]
  2c2272:	68d2      	ldr	r2, [r2, #12]
  2c2274:	681b      	ldr	r3, [r3, #0]
  2c2276:	685c      	ldr	r4, [r3, #4]
  2c2278:	1d18      	adds	r0, r3, #4
  2c227a:	23e8      	movs	r3, #232
  2c227c:	58e3      	ldr	r3, [r4, r3]
  2c227e:	4798      	blx	r3
  2c2280:	bd10      	pop	{r4, pc}
  2c2282:	46c0      	nop			(mov r8, r8)
  2c2284:	003b1918 	.word	0x003b1918
  2c2288:	00002844 	.word	0x00002844
