/* _ZN20FlyingControlHandler20disableAccelerometerEv
 * FlyingControlHandler::disableAccelerometer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61614
 * Address: 0x002c2361  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61614
 * Status: analysis listing
 */

002c2360 <_ZN20FlyingControlHandler20disableAccelerometerEv>:
  2c2360:	b510      	push	{r4, lr}
  2c2362:	6842      	ldr	r2, [r0, #4]
  2c2364:	2300      	movs	r3, #0
  2c2366:	7203      	strb	r3, [r0, #8]
  2c2368:	2a00      	cmp	r2, #0
  2c236a:	d003      	beq.n	2c2374 <_ZN20FlyingControlHandler20disableAccelerometerEv+0x14>
  2c236c:	23f9      	movs	r3, #249
  2c236e:	009b      	lsls	r3, r3, #2
  2c2370:	2100      	movs	r1, #0
  2c2372:	50d1      	str	r1, [r2, r3]
  2c2374:	f08e fd7a 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c2378:	2100      	movs	r1, #0
  2c237a:	f08e fc1b 	bl	350bb4 <_ZN13CameraManager14updateUpVectorEf>
  2c237e:	bd10      	pop	{r4, pc}
