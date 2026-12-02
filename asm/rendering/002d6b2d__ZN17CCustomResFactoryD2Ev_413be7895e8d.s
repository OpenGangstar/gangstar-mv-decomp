/* _ZN17CCustomResFactoryD2Ev
 * CCustomResFactory::~CCustomResFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60233
 * Address: 0x002d6b2d  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomResFactory
 * Source file candidate: CCustomIrrFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60233
 * Status: analysis listing
 */

002d6b2c <_ZN17CCustomResFactoryD2Ev>:
  2d6b2c:	b570      	push	{r4, r5, r6, lr}
  2d6b2e:	4c0f      	ldr	r4, [pc, #60]	(2d6b6c <_ZN17CCustomResFactoryD2Ev+0x40>)
  2d6b30:	4b0f      	ldr	r3, [pc, #60]	(2d6b70 <_ZN17CCustomResFactoryD2Ev+0x44>)
  2d6b32:	1c05      	adds	r5, r0, #0
  2d6b34:	447c      	add	r4, pc
  2d6b36:	58e3      	ldr	r3, [r4, r3]
  2d6b38:	3308      	adds	r3, #8
  2d6b3a:	6003      	str	r3, [r0, #0]
  2d6b3c:	4b0d      	ldr	r3, [pc, #52]	(2d6b74 <_ZN17CCustomResFactoryD2Ev+0x48>)
  2d6b3e:	58e6      	ldr	r6, [r4, r3]
  2d6b40:	6830      	ldr	r0, [r6, #0]
  2d6b42:	2800      	cmp	r0, #0
  2d6b44:	d003      	beq.n	2d6b4e <_ZN17CCustomResFactoryD2Ev+0x22>
  2d6b46:	f7aa fc67 	bl	281418 <_ZdaPv>
  2d6b4a:	2300      	movs	r3, #0
  2d6b4c:	6033      	str	r3, [r6, #0]
  2d6b4e:	4b0a      	ldr	r3, [pc, #40]	(2d6b78 <_ZN17CCustomResFactoryD2Ev+0x4c>)
  2d6b50:	58e4      	ldr	r4, [r4, r3]
  2d6b52:	6820      	ldr	r0, [r4, #0]
  2d6b54:	2800      	cmp	r0, #0
  2d6b56:	d003      	beq.n	2d6b60 <_ZN17CCustomResFactoryD2Ev+0x34>
  2d6b58:	f7aa fc5e 	bl	281418 <_ZdaPv>
  2d6b5c:	2300      	movs	r3, #0
  2d6b5e:	6023      	str	r3, [r4, #0]
  2d6b60:	1c28      	adds	r0, r5, #0
  2d6b62:	f1bd f873 	bl	493c4c <_ZN6glitch7collada11CResFactoryD2Ev>
  2d6b66:	1c28      	adds	r0, r5, #0
  2d6b68:	bd70      	pop	{r4, r5, r6, pc}
  2d6b6a:	46c0      	nop			(mov r8, r8)
  2d6b6c:	0039d050 	.word	0x0039d050
  2d6b70:	00000824 	.word	0x00000824
  2d6b74:	00000544 	.word	0x00000544
  2d6b78:	00002a6c 	.word	0x00002a6c
