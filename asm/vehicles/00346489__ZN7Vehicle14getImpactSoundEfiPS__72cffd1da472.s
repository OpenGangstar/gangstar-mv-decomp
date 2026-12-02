/* _ZN7Vehicle14getImpactSoundEfiPS_
 * Vehicle::getImpactSound(float, int, Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53532
 * Address: 0x00346489  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53532
 * Status: analysis listing
 */

00346488 <_ZN7Vehicle14getImpactSoundEfiPS_>:
  346488:	b570      	push	{r4, r5, r6, lr}
  34648a:	1c04      	adds	r4, r0, #0
  34648c:	1c0d      	adds	r5, r1, #0
  34648e:	2a0b      	cmp	r2, #11
  346490:	d00d      	beq.n	3464ae <_ZN7Vehicle14getImpactSoundEfiPS_+0x26>
  346492:	2a08      	cmp	r2, #8
  346494:	d00b      	beq.n	3464ae <_ZN7Vehicle14getImpactSoundEfiPS_+0x26>
  346496:	1c08      	adds	r0, r1, #0
  346498:	490e      	ldr	r1, [pc, #56]	(3464d4 <_ZN7Vehicle14getImpactSoundEfiPS_+0x4c>)
  34649a:	f738 e9ce 	blx	27e838 <_stack+0x1fe838>
  34649e:	2800      	cmp	r0, #0
  3464a0:	d111      	bne.n	3464c6 <_ZN7Vehicle14getImpactSoundEfiPS_+0x3e>
  3464a2:	1c28      	adds	r0, r5, #0
  3464a4:	490c      	ldr	r1, [pc, #48]	(3464d8 <_ZN7Vehicle14getImpactSoundEfiPS_+0x50>)
  3464a6:	f738 e9c8 	blx	27e838 <_stack+0x1fe838>
  3464aa:	2800      	cmp	r0, #0
  3464ac:	d105      	bne.n	3464ba <_ZN7Vehicle14getImpactSoundEfiPS_+0x32>
  3464ae:	6822      	ldr	r2, [r4, #0]
  3464b0:	23d4      	movs	r3, #212
  3464b2:	1c20      	adds	r0, r4, #0
  3464b4:	58d3      	ldr	r3, [r2, r3]
  3464b6:	4798      	blx	r3
  3464b8:	bd70      	pop	{r4, r5, r6, pc}
  3464ba:	6822      	ldr	r2, [r4, #0]
  3464bc:	23d8      	movs	r3, #216
  3464be:	1c20      	adds	r0, r4, #0
  3464c0:	58d3      	ldr	r3, [r2, r3]
  3464c2:	4798      	blx	r3
  3464c4:	e7f8      	b.n	3464b8 <_ZN7Vehicle14getImpactSoundEfiPS_+0x30>
  3464c6:	6822      	ldr	r2, [r4, #0]
  3464c8:	23dc      	movs	r3, #220
  3464ca:	1c20      	adds	r0, r4, #0
  3464cc:	58d3      	ldr	r3, [r2, r3]
  3464ce:	4798      	blx	r3
  3464d0:	e7f2      	b.n	3464b8 <_ZN7Vehicle14getImpactSoundEfiPS_+0x30>
  3464d2:	46c0      	nop			(mov r8, r8)
  3464d4:	42700000 	.word	0x42700000
  3464d8:	41f00000 	.word	0x41f00000
