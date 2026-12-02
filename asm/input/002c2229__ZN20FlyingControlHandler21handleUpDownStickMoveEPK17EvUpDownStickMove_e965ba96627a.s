/* _ZN20FlyingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove
 * FlyingControlHandler::handleUpDownStickMove(EvUpDownStickMove const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50756
 * Address: 0x002c2229  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50756
 * Status: analysis listing
 */

002c2228 <_ZN20FlyingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove>:
  2c2228:	b510      	push	{r4, lr}
  2c222a:	4b0c      	ldr	r3, [pc, #48]	(2c225c <_ZN20FlyingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove+0x34>)
  2c222c:	7a0a      	ldrb	r2, [r1, #8]
  2c222e:	447b      	add	r3, pc
  2c2230:	2a00      	cmp	r2, #0
  2c2232:	d109      	bne.n	2c2248 <_ZN20FlyingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove+0x20>
  2c2234:	4a0a      	ldr	r2, [pc, #40]	(2c2260 <_ZN20FlyingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove+0x38>)
  2c2236:	68c9      	ldr	r1, [r1, #12]
  2c2238:	589b      	ldr	r3, [r3, r2]
  2c223a:	681b      	ldr	r3, [r3, #0]
  2c223c:	685a      	ldr	r2, [r3, #4]
  2c223e:	1d18      	adds	r0, r3, #4
  2c2240:	23e4      	movs	r3, #228
  2c2242:	58d3      	ldr	r3, [r2, r3]
  2c2244:	4798      	blx	r3
  2c2246:	bd10      	pop	{r4, pc}
  2c2248:	4a05      	ldr	r2, [pc, #20]	(2c2260 <_ZN20FlyingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove+0x38>)
  2c224a:	68c9      	ldr	r1, [r1, #12]
  2c224c:	589b      	ldr	r3, [r3, r2]
  2c224e:	681b      	ldr	r3, [r3, #0]
  2c2250:	685a      	ldr	r2, [r3, #4]
  2c2252:	1d18      	adds	r0, r3, #4
  2c2254:	23e0      	movs	r3, #224
  2c2256:	58d3      	ldr	r3, [r2, r3]
  2c2258:	4798      	blx	r3
  2c225a:	e7f4      	b.n	2c2246 <_ZN20FlyingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove+0x1e>
  2c225c:	003b1956 	.word	0x003b1956
  2c2260:	00002844 	.word	0x00002844
