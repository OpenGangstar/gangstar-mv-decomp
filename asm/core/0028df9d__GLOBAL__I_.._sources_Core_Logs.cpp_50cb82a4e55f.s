/* _GLOBAL__I_.._sources_Core_Logs.cpp
 * global constructors keyed to .._sources_Core_Logs.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 999
 * Address: 0x0028df9d  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:Logs.cpp
 * Source file candidate: Logs.cpp
 * Section: .text
 * Local source marker: (990, 'Logs.cpp')
 * Alias local source evidence: [(990, 'Logs.cpp')]
 * Alias symbol indices: 999
 * Status: analysis listing
 */

0028df9c <_GLOBAL__I_.._sources_Core_Logs.cpp>:
  28df9c:	4b04      	ldr	r3, [pc, #16]	(28dfb0 <_GLOBAL__I_.._sources_Core_Logs.cpp+0x14>)
  28df9e:	4a05      	ldr	r2, [pc, #20]	(28dfb4 <_GLOBAL__I_.._sources_Core_Logs.cpp+0x18>)
  28dfa0:	447b      	add	r3, pc
  28dfa2:	189b      	adds	r3, r3, r2
  28dfa4:	22fc      	movs	r2, #252
  28dfa6:	0592      	lsls	r2, r2, #22
  28dfa8:	601a      	str	r2, [r3, #0]
  28dfaa:	605a      	str	r2, [r3, #4]
  28dfac:	609a      	str	r2, [r3, #8]
  28dfae:	4770      	bx	lr
  28dfb0:	003e5be4 	.word	0x003e5be4
  28dfb4:	0000d950 	.word	0x0000d950
