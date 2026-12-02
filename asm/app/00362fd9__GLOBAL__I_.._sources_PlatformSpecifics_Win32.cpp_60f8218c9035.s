/* _GLOBAL__I_.._sources_PlatformSpecifics_Win32.cpp
 * global constructors keyed to .._sources_PlatformSpecifics_Win32.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15793
 * Address: 0x00362fd9  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:Win32.cpp
 * Source file candidate: Win32.cpp
 * Section: .text
 * Local source marker: (15790, 'Win32.cpp')
 * Alias local source evidence: [(15790, 'Win32.cpp')]
 * Alias symbol indices: 15793
 * Status: analysis listing
 */

00362fd8 <_GLOBAL__I_.._sources_PlatformSpecifics_Win32.cpp>:
  362fd8:	4b04      	ldr	r3, [pc, #16]	(362fec <_GLOBAL__I_.._sources_PlatformSpecifics_Win32.cpp+0x14>)
  362fda:	4a05      	ldr	r2, [pc, #20]	(362ff0 <_GLOBAL__I_.._sources_PlatformSpecifics_Win32.cpp+0x18>)
  362fdc:	447b      	add	r3, pc
  362fde:	189b      	adds	r3, r3, r2
  362fe0:	22fc      	movs	r2, #252
  362fe2:	0592      	lsls	r2, r2, #22
  362fe4:	601a      	str	r2, [r3, #0]
  362fe6:	605a      	str	r2, [r3, #4]
  362fe8:	609a      	str	r2, [r3, #8]
  362fea:	4770      	bx	lr
  362fec:	00310ba8 	.word	0x00310ba8
  362ff0:	00434ed4 	.word	0x00434ed4
