/* _ZN13CLightFactoryC1Eb
 * CLightFactory::CLightFactory(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56476
 * Address: 0x002da2a5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56476
 * Status: analysis listing
 */

002da2a4 <_ZN13CLightFactoryC1Eb>:
  2da2a4:	4b03      	ldr	r3, [pc, #12]	(2da2b4 <_ZN13CLightFactoryC1Eb+0x10>)
  2da2a6:	4a04      	ldr	r2, [pc, #16]	(2da2b8 <_ZN13CLightFactoryC1Eb+0x14>)
  2da2a8:	7101      	strb	r1, [r0, #4]
  2da2aa:	447b      	add	r3, pc
  2da2ac:	589a      	ldr	r2, [r3, r2]
  2da2ae:	3208      	adds	r2, #8
  2da2b0:	6002      	str	r2, [r0, #0]
  2da2b2:	4770      	bx	lr
  2da2b4:	003998da 	.word	0x003998da
  2da2b8:	00000b40 	.word	0x00000b40
