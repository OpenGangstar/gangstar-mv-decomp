/* _ZN14TouchScreenGlfD1Ev
 * TouchScreenGlf::~TouchScreenGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52401
 * Address: 0x00367941  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenGlf
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52401
 * Status: analysis listing
 */

00367940 <_ZN14TouchScreenGlfD1Ev>:
  367940:	b510      	push	{r4, lr}
  367942:	4b05      	ldr	r3, [pc, #20]	(367958 <_ZN14TouchScreenGlfD1Ev+0x18>)
  367944:	4a05      	ldr	r2, [pc, #20]	(36795c <_ZN14TouchScreenGlfD1Ev+0x1c>)
  367946:	1c04      	adds	r4, r0, #0
  367948:	447b      	add	r3, pc
  36794a:	589a      	ldr	r2, [r3, r2]
  36794c:	3208      	adds	r2, #8
  36794e:	6002      	str	r2, [r0, #0]
  367950:	f7ff fca6 	bl	3672a0 <_ZN15TouchScreenBaseD2Ev>
  367954:	1c20      	adds	r0, r4, #0
  367956:	bd10      	pop	{r4, pc}
  367958:	0030c23c 	.word	0x0030c23c
  36795c:	00002e5c 	.word	0x00002e5c
