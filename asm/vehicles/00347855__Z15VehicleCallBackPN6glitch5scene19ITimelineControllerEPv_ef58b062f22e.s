/* _Z15VehicleCallBackPN6glitch5scene19ITimelineControllerEPv
 * VehicleCallBack(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47181
 * Address: 0x00347855  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCallBack
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47181
 * Status: analysis listing
 */

00347854 <_Z15VehicleCallBackPN6glitch5scene19ITimelineControllerEPv>:
  347854:	b510      	push	{r4, lr}
  347856:	1c0c      	adds	r4, r1, #0
  347858:	4908      	ldr	r1, [pc, #32]	(34787c <_Z15VehicleCallBackPN6glitch5scene19ITimelineControllerEPv+0x28>)
  34785a:	22f4      	movs	r2, #244
  34785c:	0092      	lsls	r2, r2, #2
  34785e:	4b08      	ldr	r3, [pc, #32]	(347880 <_Z15VehicleCallBackPN6glitch5scene19ITimelineControllerEPv+0x2c>)
  347860:	50a1      	str	r1, [r4, r2]
  347862:	4908      	ldr	r1, [pc, #32]	(347884 <_Z15VehicleCallBackPN6glitch5scene19ITimelineControllerEPv+0x30>)
  347864:	447b      	add	r3, pc
  347866:	1c20      	adds	r0, r4, #0
  347868:	1859      	adds	r1, r3, r1
  34786a:	23fe      	movs	r3, #254
  34786c:	2200      	movs	r2, #0
  34786e:	059b      	lsls	r3, r3, #22
  347870:	f7ff ff6a 	bl	347748 <_ZN7Vehicle7setAnimEPKcbf>
  347874:	1c20      	adds	r0, r4, #0
  347876:	f7ff ff45 	bl	347704 <_ZN7Vehicle20playCurAnimFromStartEv>
  34787a:	bd10      	pop	{r4, pc}
  34787c:	0001869f 	.word	0x0001869f
  347880:	0032c320 	.word	0x0032c320
  347884:	fff4ed74 	.word	0xfff4ed74
