/* _ZN10Helicopter14getImpactSoundEfiP7Vehicle
 * Helicopter::getImpactSound(float, int, Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63109
 * Address: 0x0034129d  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63109
 * Status: analysis listing
 */

0034129c <_ZN10Helicopter14getImpactSoundEfiP7Vehicle>:
  34129c:	b510      	push	{r4, lr}
  34129e:	4c09      	ldr	r4, [pc, #36]	(3412c4 <_ZN10Helicopter14getImpactSoundEfiP7Vehicle+0x28>)
  3412a0:	447c      	add	r4, pc
  3412a2:	2a08      	cmp	r2, #8
  3412a4:	d009      	beq.n	3412ba <_ZN10Helicopter14getImpactSoundEfiP7Vehicle+0x1e>
  3412a6:	f73d ef90 	blx	27f1c8 <_stack+0x1ff1c8>
  3412aa:	4b07      	ldr	r3, [pc, #28]	(3412c8 <_ZN10Helicopter14getImpactSoundEfiP7Vehicle+0x2c>)
  3412ac:	2103      	movs	r1, #3
  3412ae:	58e4      	ldr	r4, [r4, r3]
  3412b0:	f73d ed3e 	blx	27ed30 <_stack+0x1fed30>
  3412b4:	0089      	lsls	r1, r1, #2
  3412b6:	5908      	ldr	r0, [r1, r4]
  3412b8:	bd10      	pop	{r4, pc}
  3412ba:	f73d ef86 	blx	27f1c8 <_stack+0x1ff1c8>
  3412be:	4b03      	ldr	r3, [pc, #12]	(3412cc <_ZN10Helicopter14getImpactSoundEfiP7Vehicle+0x30>)
  3412c0:	e7f4      	b.n	3412ac <_ZN10Helicopter14getImpactSoundEfiP7Vehicle+0x10>
  3412c2:	46c0      	nop			(mov r8, r8)
  3412c4:	003328e4 	.word	0x003328e4
  3412c8:	00001ab4 	.word	0x00001ab4
  3412cc:	000031bc 	.word	0x000031bc
