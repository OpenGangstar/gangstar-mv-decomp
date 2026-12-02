/* _ZN17CCustomResFactoryD1Ev
 * CCustomResFactory::~CCustomResFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65527
 * Address: 0x002d6b7d  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomResFactory
 * Source file candidate: CCustomIrrFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65527
 * Status: analysis listing
 */

002d6b7c <_ZN17CCustomResFactoryD1Ev>:
  2d6b7c:	b570      	push	{r4, r5, r6, lr}
  2d6b7e:	4c0f      	ldr	r4, [pc, #60]	(2d6bbc <_ZN17CCustomResFactoryD1Ev+0x40>)
  2d6b80:	4b0f      	ldr	r3, [pc, #60]	(2d6bc0 <_ZN17CCustomResFactoryD1Ev+0x44>)
  2d6b82:	1c05      	adds	r5, r0, #0
  2d6b84:	447c      	add	r4, pc
  2d6b86:	58e3      	ldr	r3, [r4, r3]
  2d6b88:	3308      	adds	r3, #8
  2d6b8a:	6003      	str	r3, [r0, #0]
  2d6b8c:	4b0d      	ldr	r3, [pc, #52]	(2d6bc4 <_ZN17CCustomResFactoryD1Ev+0x48>)
  2d6b8e:	58e6      	ldr	r6, [r4, r3]
  2d6b90:	6830      	ldr	r0, [r6, #0]
  2d6b92:	2800      	cmp	r0, #0
  2d6b94:	d003      	beq.n	2d6b9e <_ZN17CCustomResFactoryD1Ev+0x22>
  2d6b96:	f7aa fc3f 	bl	281418 <_ZdaPv>
  2d6b9a:	2300      	movs	r3, #0
  2d6b9c:	6033      	str	r3, [r6, #0]
  2d6b9e:	4b0a      	ldr	r3, [pc, #40]	(2d6bc8 <_ZN17CCustomResFactoryD1Ev+0x4c>)
  2d6ba0:	58e4      	ldr	r4, [r4, r3]
  2d6ba2:	6820      	ldr	r0, [r4, #0]
  2d6ba4:	2800      	cmp	r0, #0
  2d6ba6:	d003      	beq.n	2d6bb0 <_ZN17CCustomResFactoryD1Ev+0x34>
  2d6ba8:	f7aa fc36 	bl	281418 <_ZdaPv>
  2d6bac:	2300      	movs	r3, #0
  2d6bae:	6023      	str	r3, [r4, #0]
  2d6bb0:	1c28      	adds	r0, r5, #0
  2d6bb2:	f1bd f84b 	bl	493c4c <_ZN6glitch7collada11CResFactoryD2Ev>
  2d6bb6:	1c28      	adds	r0, r5, #0
  2d6bb8:	bd70      	pop	{r4, r5, r6, pc}
  2d6bba:	46c0      	nop			(mov r8, r8)
  2d6bbc:	0039d000 	.word	0x0039d000
  2d6bc0:	00000824 	.word	0x00000824
  2d6bc4:	00000544 	.word	0x00000544
  2d6bc8:	00002a6c 	.word	0x00002a6c
