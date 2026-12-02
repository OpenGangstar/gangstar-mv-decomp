/* _ZN14TouchScreenGlfD2Ev
 * TouchScreenGlf::~TouchScreenGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57300
 * Address: 0x00367921  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenGlf
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57300
 * Status: analysis listing
 */

00367920 <_ZN14TouchScreenGlfD2Ev>:
  367920:	b510      	push	{r4, lr}
  367922:	4b05      	ldr	r3, [pc, #20]	(367938 <_ZN14TouchScreenGlfD2Ev+0x18>)
  367924:	4a05      	ldr	r2, [pc, #20]	(36793c <_ZN14TouchScreenGlfD2Ev+0x1c>)
  367926:	1c04      	adds	r4, r0, #0
  367928:	447b      	add	r3, pc
  36792a:	589a      	ldr	r2, [r3, r2]
  36792c:	3208      	adds	r2, #8
  36792e:	6002      	str	r2, [r0, #0]
  367930:	f7ff fcb6 	bl	3672a0 <_ZN15TouchScreenBaseD2Ev>
  367934:	1c20      	adds	r0, r4, #0
  367936:	bd10      	pop	{r4, pc}
  367938:	0030c25c 	.word	0x0030c25c
  36793c:	00002e5c 	.word	0x00002e5c
