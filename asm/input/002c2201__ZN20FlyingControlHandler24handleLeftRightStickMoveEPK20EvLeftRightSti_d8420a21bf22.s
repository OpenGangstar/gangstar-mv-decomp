/* _ZN20FlyingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove
 * FlyingControlHandler::handleLeftRightStickMove(EvLeftRightStickMove const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62984
 * Address: 0x002c2201  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62984
 * Status: analysis listing
 */

002c2200 <_ZN20FlyingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove>:
  2c2200:	b510      	push	{r4, lr}
  2c2202:	4b07      	ldr	r3, [pc, #28]	(2c2220 <_ZN20FlyingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove+0x20>)
  2c2204:	1c0a      	adds	r2, r1, #0
  2c2206:	4907      	ldr	r1, [pc, #28]	(2c2224 <_ZN20FlyingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove+0x24>)
  2c2208:	447b      	add	r3, pc
  2c220a:	585b      	ldr	r3, [r3, r1]
  2c220c:	7a11      	ldrb	r1, [r2, #8]
  2c220e:	68d2      	ldr	r2, [r2, #12]
  2c2210:	681b      	ldr	r3, [r3, #0]
  2c2212:	685c      	ldr	r4, [r3, #4]
  2c2214:	1d18      	adds	r0, r3, #4
  2c2216:	23e8      	movs	r3, #232
  2c2218:	58e3      	ldr	r3, [r4, r3]
  2c221a:	4798      	blx	r3
  2c221c:	bd10      	pop	{r4, pc}
  2c221e:	46c0      	nop			(mov r8, r8)
  2c2220:	003b197c 	.word	0x003b197c
  2c2224:	00002844 	.word	0x00002844
