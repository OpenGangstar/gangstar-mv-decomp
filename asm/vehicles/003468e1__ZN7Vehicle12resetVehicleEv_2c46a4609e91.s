/* _ZN7Vehicle12resetVehicleEv
 * Vehicle::resetVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50230
 * Address: 0x003468e1  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50230
 * Status: analysis listing
 */

003468e0 <_ZN7Vehicle12resetVehicleEv>:
  3468e0:	b510      	push	{r4, lr}
  3468e2:	6803      	ldr	r3, [r0, #0]
  3468e4:	4a18      	ldr	r2, [pc, #96]	(346948 <_ZN7Vehicle12resetVehicleEv+0x68>)
  3468e6:	b084      	sub	sp, #16
  3468e8:	6edb      	ldr	r3, [r3, #108]
  3468ea:	9201      	str	r2, [sp, #4]
  3468ec:	4a17      	ldr	r2, [pc, #92]	(34694c <_ZN7Vehicle12resetVehicleEv+0x6c>)
  3468ee:	a901      	add	r1, sp, #4
  3468f0:	1c04      	adds	r4, r0, #0
  3468f2:	604a      	str	r2, [r1, #4]
  3468f4:	4a16      	ldr	r2, [pc, #88]	(346950 <_ZN7Vehicle12resetVehicleEv+0x70>)
  3468f6:	608a      	str	r2, [r1, #8]
  3468f8:	4798      	blx	r3
  3468fa:	22fe      	movs	r2, #254
  3468fc:	0592      	lsls	r2, r2, #22
  3468fe:	2300      	movs	r3, #0
  346900:	64a2      	str	r2, [r4, #72]
  346902:	6422      	str	r2, [r4, #64]
  346904:	65e2      	str	r2, [r4, #92]
  346906:	2280      	movs	r2, #128
  346908:	50a3      	str	r3, [r4, r2]
  34690a:	22a1      	movs	r2, #161
  34690c:	0092      	lsls	r2, r2, #2
  34690e:	50a3      	str	r3, [r4, r2]
  346910:	22a2      	movs	r2, #162
  346912:	0092      	lsls	r2, r2, #2
  346914:	50a3      	str	r3, [r4, r2]
  346916:	229a      	movs	r2, #154
  346918:	0092      	lsls	r2, r2, #2
  34691a:	50a3      	str	r3, [r4, r2]
  34691c:	22ff      	movs	r2, #255
  34691e:	0592      	lsls	r2, r2, #22
  346920:	64e3      	str	r3, [r4, #76]
  346922:	6523      	str	r3, [r4, #80]
  346924:	63e3      	str	r3, [r4, #60]
  346926:	6463      	str	r3, [r4, #68]
  346928:	6563      	str	r3, [r4, #84]
  34692a:	65a3      	str	r3, [r4, #88]
  34692c:	67a3      	str	r3, [r4, #120]
  34692e:	67e3      	str	r3, [r4, #124]
  346930:	6323      	str	r3, [r4, #48]
  346932:	6362      	str	r2, [r4, #52]
  346934:	63a3      	str	r3, [r4, #56]
  346936:	1c20      	adds	r0, r4, #0
  346938:	f7ff ff34 	bl	3467a4 <_ZN7Vehicle16resetPreviousPosEv>
  34693c:	2387      	movs	r3, #135
  34693e:	009b      	lsls	r3, r3, #2
  346940:	2200      	movs	r2, #0
  346942:	b004      	add	sp, #16
  346944:	54e2      	strb	r2, [r4, r3]
  346946:	bd10      	pop	{r4, pc}
  346948:	c724dd00 	.word	0xc724dd00
  34694c:	c6d51e00 	.word	0xc6d51e00
  346950:	44298000 	.word	0x44298000
