/* _ZN21DrivingControlHandler20disableAccelerometerEv
 * DrivingControlHandler::disableAccelerometer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46930
 * Address: 0x002c18a1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46930
 * Status: analysis listing
 */

002c18a0 <_ZN21DrivingControlHandler20disableAccelerometerEv>:
  2c18a0:	b510      	push	{r4, lr}
  2c18a2:	6842      	ldr	r2, [r0, #4]
  2c18a4:	2300      	movs	r3, #0
  2c18a6:	7203      	strb	r3, [r0, #8]
  2c18a8:	2a00      	cmp	r2, #0
  2c18aa:	d003      	beq.n	2c18b4 <_ZN21DrivingControlHandler20disableAccelerometerEv+0x14>
  2c18ac:	23f9      	movs	r3, #249
  2c18ae:	009b      	lsls	r3, r3, #2
  2c18b0:	2100      	movs	r1, #0
  2c18b2:	50d1      	str	r1, [r2, r3]
  2c18b4:	f08f fada 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c18b8:	2100      	movs	r1, #0
  2c18ba:	f08f f97b 	bl	350bb4 <_ZN13CameraManager14updateUpVectorEf>
  2c18be:	bd10      	pop	{r4, pc}
