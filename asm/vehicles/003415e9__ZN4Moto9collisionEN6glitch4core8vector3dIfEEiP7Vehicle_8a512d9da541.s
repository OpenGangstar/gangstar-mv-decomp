/* _ZN4Moto9collisionEN6glitch4core8vector3dIfEEiP7Vehicle
 * Moto::collision(glitch::core::vector3d<float>, int, Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62212
 * Address: 0x003415e9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62212
 * Status: analysis listing
 */

003415e8 <_ZN4Moto9collisionEN6glitch4core8vector3dIfEEiP7Vehicle>:
  3415e8:	b530      	push	{r4, r5, lr}
  3415ea:	1c04      	adds	r4, r0, #0
  3415ec:	6808      	ldr	r0, [r1, #0]
  3415ee:	b085      	sub	sp, #20
  3415f0:	ad01      	add	r5, sp, #4
  3415f2:	9001      	str	r0, [sp, #4]
  3415f4:	6848      	ldr	r0, [r1, #4]
  3415f6:	6889      	ldr	r1, [r1, #8]
  3415f8:	6068      	str	r0, [r5, #4]
  3415fa:	60a9      	str	r1, [r5, #8]
  3415fc:	1c20      	adds	r0, r4, #0
  3415fe:	1c29      	adds	r1, r5, #0
  341600:	f00b face 	bl	34cba0 <_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_>
  341604:	238b      	movs	r3, #139
  341606:	00db      	lsls	r3, r3, #3
  341608:	2201      	movs	r2, #1
  34160a:	b005      	add	sp, #20
  34160c:	54e2      	strb	r2, [r4, r3]
  34160e:	bd30      	pop	{r4, r5, pc}
