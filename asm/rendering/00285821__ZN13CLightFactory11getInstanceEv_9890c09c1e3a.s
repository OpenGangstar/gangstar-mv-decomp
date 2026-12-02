/* _ZN13CLightFactory11getInstanceEv
 * CLightFactory::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62220
 * Address: 0x00285821  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62220
 * Status: analysis listing
 */

00285820 <_ZN13CLightFactory11getInstanceEv>:
  285820:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  285822:	4c10      	ldr	r4, [pc, #64]	(285864 <_ZN13CLightFactory11getInstanceEv+0x44>)
  285824:	4b10      	ldr	r3, [pc, #64]	(285868 <_ZN13CLightFactory11getInstanceEv+0x48>)
  285826:	447c      	add	r4, pc
  285828:	58e5      	ldr	r5, [r4, r3]
  28582a:	682b      	ldr	r3, [r5, #0]
  28582c:	07da      	lsls	r2, r3, #31
  28582e:	d502      	bpl.n	285836 <_ZN13CLightFactory11getInstanceEv+0x16>
  285830:	4e0e      	ldr	r6, [pc, #56]	(28586c <_ZN13CLightFactory11getInstanceEv+0x4c>)
  285832:	59a0      	ldr	r0, [r4, r6]
  285834:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  285836:	1c28      	adds	r0, r5, #0
  285838:	f7f9 e9ea 	blx	27ec10 <_stack+0x1fec10>
  28583c:	2800      	cmp	r0, #0
  28583e:	d0f7      	beq.n	285830 <_ZN13CLightFactory11getInstanceEv+0x10>
  285840:	4e0a      	ldr	r6, [pc, #40]	(28586c <_ZN13CLightFactory11getInstanceEv+0x4c>)
  285842:	2100      	movs	r1, #0
  285844:	59a7      	ldr	r7, [r4, r6]
  285846:	1c38      	adds	r0, r7, #0
  285848:	f054 fd2c 	bl	2da2a4 <_ZN13CLightFactoryC1Eb>
  28584c:	1c28      	adds	r0, r5, #0
  28584e:	f7f9 eb00 	blx	27ee50 <_stack+0x1fee50>
  285852:	4b07      	ldr	r3, [pc, #28]	(285870 <_ZN13CLightFactory11getInstanceEv+0x50>)
  285854:	1c38      	adds	r0, r7, #0
  285856:	58e1      	ldr	r1, [r4, r3]
  285858:	4b06      	ldr	r3, [pc, #24]	(285874 <_ZN13CLightFactory11getInstanceEv+0x54>)
  28585a:	58e2      	ldr	r2, [r4, r3]
  28585c:	f7f8 eff2 	blx	27e844 <_stack+0x1fe844>
  285860:	e7e7      	b.n	285832 <_ZN13CLightFactory11getInstanceEv+0x12>
  285862:	46c0      	nop			(mov r8, r8)
  285864:	003ee35e 	.word	0x003ee35e
  285868:	00000bf4 	.word	0x00000bf4
  28586c:	0000318c 	.word	0x0000318c
  285870:	000032bc 	.word	0x000032bc
  285874:	00001220 	.word	0x00001220
