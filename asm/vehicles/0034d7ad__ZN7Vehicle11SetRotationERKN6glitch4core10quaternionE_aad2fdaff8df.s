/* _ZN7Vehicle11SetRotationERKN6glitch4core10quaternionE
 * Vehicle::SetRotation(glitch::core::quaternion const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51372
 * Address: 0x0034d7ad  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51372
 * Status: analysis listing
 */

0034d7ac <_ZN7Vehicle11SetRotationERKN6glitch4core10quaternionE>:
  34d7ac:	b570      	push	{r4, r5, r6, lr}
  34d7ae:	b084      	sub	sp, #16
  34d7b0:	ac01      	add	r4, sp, #4
  34d7b2:	1c0e      	adds	r6, r1, #0
  34d7b4:	1c05      	adds	r5, r0, #0
  34d7b6:	f752 f817 	bl	29f7e8 <_ZN11LevelObject11SetRotationERKN6glitch4core10quaternionE>
  34d7ba:	2300      	movs	r3, #0
  34d7bc:	1c30      	adds	r0, r6, #0
  34d7be:	1c21      	adds	r1, r4, #0
  34d7c0:	9301      	str	r3, [sp, #4]
  34d7c2:	6063      	str	r3, [r4, #4]
  34d7c4:	60a3      	str	r3, [r4, #8]
  34d7c6:	f758 f993 	bl	2a5af0 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  34d7ca:	9b01      	ldr	r3, [sp, #4]
  34d7cc:	6862      	ldr	r2, [r4, #4]
  34d7ce:	b004      	add	sp, #16
  34d7d0:	67eb      	str	r3, [r5, #124]
  34d7d2:	2380      	movs	r3, #128
  34d7d4:	50ea      	str	r2, [r5, r3]
  34d7d6:	68a3      	ldr	r3, [r4, #8]
  34d7d8:	67ab      	str	r3, [r5, #120]
  34d7da:	bd70      	pop	{r4, r5, r6, pc}
