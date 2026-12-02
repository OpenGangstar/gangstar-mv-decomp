/* _ZN14IFileStreamGlfD1Ev
 * IFileStreamGlf::~IFileStreamGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62494
 * Address: 0x00368c09  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IFileStreamGlf
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62494
 * Status: analysis listing
 */

00368c08 <_ZN14IFileStreamGlfD1Ev>:
  368c08:	b570      	push	{r4, r5, r6, lr}
  368c0a:	4c0a      	ldr	r4, [pc, #40]	(368c34 <_ZN14IFileStreamGlfD1Ev+0x2c>)
  368c0c:	4b0a      	ldr	r3, [pc, #40]	(368c38 <_ZN14IFileStreamGlfD1Ev+0x30>)
  368c0e:	1c05      	adds	r5, r0, #0
  368c10:	447c      	add	r4, pc
  368c12:	58e3      	ldr	r3, [r4, r3]
  368c14:	3308      	adds	r3, #8
  368c16:	6003      	str	r3, [r0, #0]
  368c18:	6840      	ldr	r0, [r0, #4]
  368c1a:	2800      	cmp	r0, #0
  368c1c:	d003      	beq.n	368c26 <_ZN14IFileStreamGlfD1Ev+0x1e>
  368c1e:	f719 fa65 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  368c22:	2300      	movs	r3, #0
  368c24:	606b      	str	r3, [r5, #4]
  368c26:	4b05      	ldr	r3, [pc, #20]	(368c3c <_ZN14IFileStreamGlfD1Ev+0x34>)
  368c28:	1c28      	adds	r0, r5, #0
  368c2a:	58e3      	ldr	r3, [r4, r3]
  368c2c:	3308      	adds	r3, #8
  368c2e:	602b      	str	r3, [r5, #0]
  368c30:	bd70      	pop	{r4, r5, r6, pc}
  368c32:	46c0      	nop			(mov r8, r8)
  368c34:	0030af74 	.word	0x0030af74
  368c38:	000015f4 	.word	0x000015f4
  368c3c:	0000211c 	.word	0x0000211c
