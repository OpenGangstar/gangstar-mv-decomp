/* _ZN14TouchScreenGlfC1ERN3glf12InputManagerE
 * TouchScreenGlf::TouchScreenGlf(glf::InputManager&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49338
 * Address: 0x003678e5  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenGlf
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49338
 * Status: analysis listing
 */

003678e4 <_ZN14TouchScreenGlfC1ERN3glf12InputManagerE>:
  3678e4:	b570      	push	{r4, r5, r6, lr}
  3678e6:	4d0b      	ldr	r5, [pc, #44]	(367914 <_ZN14TouchScreenGlfC1ERN3glf12InputManagerE+0x30>)
  3678e8:	1c04      	adds	r4, r0, #0
  3678ea:	1c0e      	adds	r6, r1, #0
  3678ec:	f7ff fb9c 	bl	367028 <_ZN15TouchScreenBaseC2Ev>
  3678f0:	4b09      	ldr	r3, [pc, #36]	(367918 <_ZN14TouchScreenGlfC1ERN3glf12InputManagerE+0x34>)
  3678f2:	447d      	add	r5, pc
  3678f4:	2200      	movs	r2, #0
  3678f6:	58eb      	ldr	r3, [r5, r3]
  3678f8:	1c20      	adds	r0, r4, #0
  3678fa:	3308      	adds	r3, #8
  3678fc:	6023      	str	r3, [r4, #0]
  3678fe:	23ec      	movs	r3, #236
  367900:	005b      	lsls	r3, r3, #1
  367902:	50e6      	str	r6, [r4, r3]
  367904:	4b05      	ldr	r3, [pc, #20]	(36791c <_ZN14TouchScreenGlfC1ERN3glf12InputManagerE+0x38>)
  367906:	58eb      	ldr	r3, [r5, r3]
  367908:	601c      	str	r4, [r3, #0]
  36790a:	23ea      	movs	r3, #234
  36790c:	005b      	lsls	r3, r3, #1
  36790e:	50e2      	str	r2, [r4, r3]
  367910:	bd70      	pop	{r4, r5, r6, pc}
  367912:	46c0      	nop			(mov r8, r8)
  367914:	0030c292 	.word	0x0030c292
  367918:	00002e5c 	.word	0x00002e5c
  36791c:	00000554 	.word	0x00000554
