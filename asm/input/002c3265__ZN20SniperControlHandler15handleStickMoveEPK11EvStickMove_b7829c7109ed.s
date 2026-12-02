/* _ZN20SniperControlHandler15handleStickMoveEPK11EvStickMove
 * SniperControlHandler::handleStickMove(EvStickMove const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70870
 * Address: 0x002c3265  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: SniperControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70870
 * Status: analysis listing
 */

002c3264 <_ZN20SniperControlHandler15handleStickMoveEPK11EvStickMove>:
  2c3264:	b570      	push	{r4, r5, r6, lr}
  2c3266:	68cc      	ldr	r4, [r1, #12]
  2c3268:	1c06      	adds	r6, r0, #0
  2c326a:	1c0d      	adds	r5, r1, #0
  2c326c:	1c20      	adds	r0, r4, #0
  2c326e:	2100      	movs	r1, #0
  2c3270:	f7bb eae2 	blx	27e838 <_stack+0x1fe838>
  2c3274:	2800      	cmp	r0, #0
  2c3276:	d007      	beq.n	2c3288 <_ZN20SniperControlHandler15handleStickMoveEPK11EvStickMove+0x24>
  2c3278:	6870      	ldr	r0, [r6, #4]
  2c327a:	23be      	movs	r3, #190
  2c327c:	005b      	lsls	r3, r3, #1
  2c327e:	6802      	ldr	r2, [r0, #0]
  2c3280:	68a9      	ldr	r1, [r5, #8]
  2c3282:	58d3      	ldr	r3, [r2, r3]
  2c3284:	1c22      	adds	r2, r4, #0
  2c3286:	4798      	blx	r3
  2c3288:	bd70      	pop	{r4, r5, r6, pc}
