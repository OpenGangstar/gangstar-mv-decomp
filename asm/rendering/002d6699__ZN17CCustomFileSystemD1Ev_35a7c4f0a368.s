/* _ZN17CCustomFileSystemD1Ev
 * CCustomFileSystem::~CCustomFileSystem()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65928
 * Address: 0x002d6699  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomFileSystem
 * Source file candidate: CCustomFileSystem.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65928
 * Status: analysis listing
 */

002d6698 <_ZN17CCustomFileSystemD1Ev>:
  2d6698:	b510      	push	{r4, lr}
  2d669a:	4b05      	ldr	r3, [pc, #20]	(2d66b0 <_ZN17CCustomFileSystemD1Ev+0x18>)
  2d669c:	4a05      	ldr	r2, [pc, #20]	(2d66b4 <_ZN17CCustomFileSystemD1Ev+0x1c>)
  2d669e:	1c04      	adds	r4, r0, #0
  2d66a0:	447b      	add	r3, pc
  2d66a2:	589a      	ldr	r2, [r3, r2]
  2d66a4:	3208      	adds	r2, #8
  2d66a6:	6002      	str	r2, [r0, #0]
  2d66a8:	f129 fd56 	bl	400158 <_ZN6glitch2io14CGlfFileSystemD2Ev>
  2d66ac:	1c20      	adds	r0, r4, #0
  2d66ae:	bd10      	pop	{r4, pc}
  2d66b0:	0039d4e4 	.word	0x0039d4e4
  2d66b4:	0000269c 	.word	0x0000269c
