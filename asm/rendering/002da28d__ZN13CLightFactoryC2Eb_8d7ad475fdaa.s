/* _ZN13CLightFactoryC2Eb
 * CLightFactory::CLightFactory(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65100
 * Address: 0x002da28d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65100
 * Status: analysis listing
 */

002da28c <_ZN13CLightFactoryC2Eb>:
  2da28c:	4b03      	ldr	r3, [pc, #12]	(2da29c <_ZN13CLightFactoryC2Eb+0x10>)
  2da28e:	4a04      	ldr	r2, [pc, #16]	(2da2a0 <_ZN13CLightFactoryC2Eb+0x14>)
  2da290:	7101      	strb	r1, [r0, #4]
  2da292:	447b      	add	r3, pc
  2da294:	589a      	ldr	r2, [r3, r2]
  2da296:	3208      	adds	r2, #8
  2da298:	6002      	str	r2, [r0, #0]
  2da29a:	4770      	bx	lr
  2da29c:	003998f2 	.word	0x003998f2
  2da2a0:	00000b40 	.word	0x00000b40
