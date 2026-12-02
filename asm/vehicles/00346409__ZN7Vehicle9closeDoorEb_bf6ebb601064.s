/* _ZN7Vehicle9closeDoorEb
 * Vehicle::closeDoor(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68514
 * Address: 0x00346409  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68514
 * Status: analysis listing
 */

00346408 <_ZN7Vehicle9closeDoorEb>:
  346408:	b510      	push	{r4, lr}
  34640a:	4b08      	ldr	r3, [pc, #32]	(34642c <_ZN7Vehicle9closeDoorEb+0x24>)
  34640c:	447b      	add	r3, pc
  34640e:	1e0a      	subs	r2, r1, #0
  346410:	d107      	bne.n	346422 <_ZN7Vehicle9closeDoorEb+0x1a>
  346412:	4907      	ldr	r1, [pc, #28]	(346430 <_ZN7Vehicle9closeDoorEb+0x28>)
  346414:	2401      	movs	r4, #1
  346416:	5444      	strb	r4, [r0, r1]
  346418:	4906      	ldr	r1, [pc, #24]	(346434 <_ZN7Vehicle9closeDoorEb+0x2c>)
  34641a:	1859      	adds	r1, r3, r1
  34641c:	f7ff ffc2 	bl	3463a4 <_ZN7Vehicle11setDoorAnimEPKcb>
  346420:	bd10      	pop	{r4, pc}
  346422:	4905      	ldr	r1, [pc, #20]	(346438 <_ZN7Vehicle9closeDoorEb+0x30>)
  346424:	2401      	movs	r4, #1
  346426:	5444      	strb	r4, [r0, r1]
  346428:	e7f6      	b.n	346418 <_ZN7Vehicle9closeDoorEb+0x10>
  34642a:	46c0      	nop			(mov r8, r8)
  34642c:	0032d778 	.word	0x0032d778
  346430:	000003f7 	.word	0x000003f7
  346434:	fff4ecbc 	.word	0xfff4ecbc
  346438:	000003f6 	.word	0x000003f6
