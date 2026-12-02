/* _ZNK11Application21GetScreenScaleFactorsERfS0_
 * Application::GetScreenScaleFactors(float&, float&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67217
 * Address: 0x002836e9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67217
 * Status: analysis listing
 */

002836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>:
  2836e8:	b530      	push	{r4, r5, lr}
  2836ea:	b083      	sub	sp, #12
  2836ec:	1c0d      	adds	r5, r1, #0
  2836ee:	1c14      	adds	r4, r2, #0
  2836f0:	a901      	add	r1, sp, #4
  2836f2:	466a      	mov	r2, sp
  2836f4:	f7ff ffea 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  2836f8:	9801      	ldr	r0, [sp, #4]
  2836fa:	f7fb eb4a 	blx	27ed90 <_stack+0x1fed90>
  2836fe:	4906      	ldr	r1, [pc, #24]	(283718 <_ZNK11Application21GetScreenScaleFactorsERfS0_+0x30>)
  283700:	f7fb ecd8 	blx	27f0b4 <_stack+0x1ff0b4>
  283704:	6028      	str	r0, [r5, #0]
  283706:	9800      	ldr	r0, [sp, #0]
  283708:	f7fb eb42 	blx	27ed90 <_stack+0x1fed90>
  28370c:	4903      	ldr	r1, [pc, #12]	(28371c <_ZNK11Application21GetScreenScaleFactorsERfS0_+0x34>)
  28370e:	f7fb ecd2 	blx	27f0b4 <_stack+0x1ff0b4>
  283712:	b003      	add	sp, #12
  283714:	6020      	str	r0, [r4, #0]
  283716:	bd30      	pop	{r4, r5, pc}
  283718:	43f00000 	.word	0x43f00000
  28371c:	43a00000 	.word	0x43a00000
