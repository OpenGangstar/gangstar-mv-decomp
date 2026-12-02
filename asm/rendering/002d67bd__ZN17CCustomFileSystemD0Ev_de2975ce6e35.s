/* _ZN17CCustomFileSystemD0Ev
 * CCustomFileSystem::~CCustomFileSystem()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62052
 * Address: 0x002d67bd  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomFileSystem
 * Source file candidate: CCustomFileSystem.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62052
 * Status: analysis listing
 */

002d67bc <_ZN17CCustomFileSystemD0Ev>:
  2d67bc:	b510      	push	{r4, lr}
  2d67be:	4b07      	ldr	r3, [pc, #28]	(2d67dc <_ZN17CCustomFileSystemD0Ev+0x20>)
  2d67c0:	4a07      	ldr	r2, [pc, #28]	(2d67e0 <_ZN17CCustomFileSystemD0Ev+0x24>)
  2d67c2:	1c04      	adds	r4, r0, #0
  2d67c4:	447b      	add	r3, pc
  2d67c6:	589a      	ldr	r2, [r3, r2]
  2d67c8:	3208      	adds	r2, #8
  2d67ca:	6002      	str	r2, [r0, #0]
  2d67cc:	f129 fcc4 	bl	400158 <_ZN6glitch2io14CGlfFileSystemD2Ev>
  2d67d0:	1c20      	adds	r0, r4, #0
  2d67d2:	f7aa fe27 	bl	281424 <_ZdlPv>
  2d67d6:	1c20      	adds	r0, r4, #0
  2d67d8:	bd10      	pop	{r4, pc}
  2d67da:	46c0      	nop			(mov r8, r8)
  2d67dc:	0039d3c0 	.word	0x0039d3c0
  2d67e0:	0000269c 	.word	0x0000269c
