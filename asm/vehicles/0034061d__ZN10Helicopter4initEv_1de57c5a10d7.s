/* _ZN10Helicopter4initEv
 * Helicopter::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68657
 * Address: 0x0034061d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68657
 * Status: analysis listing
 */

0034061c <_ZN10Helicopter4initEv>:
  34061c:	b510      	push	{r4, lr}
  34061e:	1c04      	adds	r4, r0, #0
  340620:	f00e f900 	bl	34e824 <_ZN7Vehicle4initEv>
  340624:	4a07      	ldr	r2, [pc, #28]	(340644 <_ZN10Helicopter4initEv+0x28>)
  340626:	2300      	movs	r3, #0
  340628:	2100      	movs	r1, #0
  34062a:	50a3      	str	r3, [r4, r2]
  34062c:	2287      	movs	r2, #135
  34062e:	00d2      	lsls	r2, r2, #3
  340630:	50a3      	str	r3, [r4, r2]
  340632:	4a05      	ldr	r2, [pc, #20]	(340648 <_ZN10Helicopter4initEv+0x2c>)
  340634:	50a3      	str	r3, [r4, r2]
  340636:	2288      	movs	r2, #136
  340638:	00d2      	lsls	r2, r2, #3
  34063a:	50a1      	str	r1, [r4, r2]
  34063c:	2284      	movs	r2, #132
  34063e:	00d2      	lsls	r2, r2, #3
  340640:	50a3      	str	r3, [r4, r2]
  340642:	bd10      	pop	{r4, pc}
  340644:	00000434 	.word	0x00000434
  340648:	0000043c 	.word	0x0000043c
