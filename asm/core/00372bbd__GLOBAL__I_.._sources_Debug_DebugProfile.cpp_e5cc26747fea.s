/* _GLOBAL__I_.._sources_Debug_DebugProfile.cpp
 * global constructors keyed to .._sources_Debug_DebugProfile.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17034
 * Address: 0x00372bbd  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:DebugProfile.cpp
 * Source file candidate: DebugProfile.cpp
 * Section: .text
 * Local source marker: (17025, 'DebugProfile.cpp')
 * Alias local source evidence: [(17025, 'DebugProfile.cpp')]
 * Alias symbol indices: 17034
 * Status: analysis listing
 */

00372bbc <_GLOBAL__I_.._sources_Debug_DebugProfile.cpp>:
  372bbc:	4b04      	ldr	r3, [pc, #16]	(372bd0 <_GLOBAL__I_.._sources_Debug_DebugProfile.cpp+0x14>)
  372bbe:	4a05      	ldr	r2, [pc, #20]	(372bd4 <_GLOBAL__I_.._sources_Debug_DebugProfile.cpp+0x18>)
  372bc0:	447b      	add	r3, pc
  372bc2:	189b      	adds	r3, r3, r2
  372bc4:	22fc      	movs	r2, #252
  372bc6:	0592      	lsls	r2, r2, #22
  372bc8:	601a      	str	r2, [r3, #0]
  372bca:	605a      	str	r2, [r3, #4]
  372bcc:	609a      	str	r2, [r3, #8]
  372bce:	4770      	bx	lr
  372bd0:	00300fc4 	.word	0x00300fc4
  372bd4:	0043751c 	.word	0x0043751c
