/* _ZN12SoundManager6play3DEiRKN6glitch4core8vector3dIfEEbbi.clone.1
 * _ZN12SoundManager6play3DEiRKN6glitch4core8vector3dIfEEbbi.clone.1
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14298
 * Address: 0x00349455  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source-marker subsystem differs:vehicles
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: (14083, 'Vehicle.cpp')
 * Alias local source evidence: [(14083, 'Vehicle.cpp')]
 * Alias symbol indices: 14298
 * Status: analysis listing
 */

00349454 <_ZN12SoundManager6play3DEiRKN6glitch4core8vector3dIfEEbbi.clone.1>:
  349454:	b570      	push	{r4, r5, r6, lr}
  349456:	b086      	sub	sp, #24
  349458:	249f      	movs	r4, #159
  34945a:	1c05      	adds	r5, r0, #0
  34945c:	9e0a      	ldr	r6, [sp, #40]
  34945e:	00a4      	lsls	r4, r4, #2
  349460:	2001      	movs	r0, #1
  349462:	5528      	strb	r0, [r5, r4]
  349464:	20fe      	movs	r0, #254
  349466:	0580      	lsls	r0, r0, #22
  349468:	9000      	str	r0, [sp, #0]
  34946a:	9601      	str	r6, [sp, #4]
  34946c:	9302      	str	r3, [sp, #8]
  34946e:	2600      	movs	r6, #0
  349470:	9003      	str	r0, [sp, #12]
  349472:	2301      	movs	r3, #1
  349474:	1c28      	adds	r0, r5, #0
  349476:	9604      	str	r6, [sp, #16]
  349478:	f027 f86e 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  34947c:	b006      	add	sp, #24
  34947e:	552e      	strb	r6, [r5, r4]
  349480:	bd70      	pop	{r4, r5, r6, pc}
