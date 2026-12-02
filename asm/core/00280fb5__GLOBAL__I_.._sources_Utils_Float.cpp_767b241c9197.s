/* _GLOBAL__I_.._sources_Utils_Float.cpp
 * global constructors keyed to .._sources_Utils_Float.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 96
 * Address: 0x00280fb5  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:Float.cpp
 * Source file candidate: Float.cpp
 * Section: .text
 * Local source marker: (93, 'Float.cpp')
 * Alias local source evidence: [(93, 'Float.cpp')]
 * Alias symbol indices: 96
 * Status: analysis listing
 */

00280fb4 <_GLOBAL__I_.._sources_Utils_Float.cpp>:
  280fb4:	4b04      	ldr	r3, [pc, #16]	(280fc8 <_GLOBAL__I_.._sources_Utils_Float.cpp+0x14>)
  280fb6:	4a05      	ldr	r2, [pc, #20]	(280fcc <_GLOBAL__I_.._sources_Utils_Float.cpp+0x18>)
  280fb8:	447b      	add	r3, pc
  280fba:	189b      	adds	r3, r3, r2
  280fbc:	22fc      	movs	r2, #252
  280fbe:	0592      	lsls	r2, r2, #22
  280fc0:	601a      	str	r2, [r3, #0]
  280fc2:	605a      	str	r2, [r3, #4]
  280fc4:	609a      	str	r2, [r3, #8]
  280fc6:	4770      	bx	lr
  280fc8:	003f2bcc 	.word	0x003f2bcc
  280fcc:	0000d4f8 	.word	0x0000d4f8
