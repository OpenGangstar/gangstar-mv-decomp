/* _Z14SetOrientationN3glf5EventE
 * SetOrientation(glf::Event)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64939
 * Address: 0x0028374d  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SetOrientation; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64939
 * Status: analysis listing
 */

0028374c <_Z14SetOrientationN3glf5EventE>:
  28374c:	b570      	push	{r4, r5, r6, lr}
  28374e:	4c0b      	ldr	r4, [pc, #44]	(28377c <_Z14SetOrientationN3glf5EventE+0x30>)
  283750:	4b0b      	ldr	r3, [pc, #44]	(283780 <_Z14SetOrientationN3glf5EventE+0x34>)
  283752:	1c05      	adds	r5, r0, #0
  283754:	447c      	add	r4, pc
  283756:	58e3      	ldr	r3, [r4, r3]
  283758:	681a      	ldr	r2, [r3, #0]
  28375a:	2a00      	cmp	r2, #0
  28375c:	d00b      	beq.n	283776 <_Z14SetOrientationN3glf5EventE+0x2a>
  28375e:	42aa      	cmp	r2, r5
  283760:	d008      	beq.n	283774 <_Z14SetOrientationN3glf5EventE+0x28>
  283762:	6018      	str	r0, [r3, #0]
  283764:	f7fe fe50 	bl	282408 <_ZN11Application11GetInstanceEv>
  283768:	4a06      	ldr	r2, [pc, #24]	(283784 <_Z14SetOrientationN3glf5EventE+0x38>)
  28376a:	6803      	ldr	r3, [r0, #0]
  28376c:	1c29      	adds	r1, r5, #0
  28376e:	18a2      	adds	r2, r4, r2
  283770:	6c9b      	ldr	r3, [r3, #72]
  283772:	4798      	blx	r3
  283774:	bd70      	pop	{r4, r5, r6, pc}
  283776:	6018      	str	r0, [r3, #0]
  283778:	e7fc      	b.n	283774 <_Z14SetOrientationN3glf5EventE+0x28>
  28377a:	46c0      	nop			(mov r8, r8)
  28377c:	003f0430 	.word	0x003f0430
  283780:	00000eec 	.word	0x00000eec
  283784:	fff87614 	.word	0xfff87614
