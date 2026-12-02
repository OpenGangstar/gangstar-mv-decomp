/* _ZN13ScriptManagerD1Ev
 * ScriptManager::~ScriptManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71167
 * Address: 0x00306c65  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71167
 * Status: analysis listing
 */

00306c64 <_ZN13ScriptManagerD1Ev>:
  306c64:	4b03      	ldr	r3, [pc, #12]	(306c74 <_ZN13ScriptManagerD1Ev+0x10>)
  306c66:	4a04      	ldr	r2, [pc, #16]	(306c78 <_ZN13ScriptManagerD1Ev+0x14>)
  306c68:	447b      	add	r3, pc
  306c6a:	589a      	ldr	r2, [r3, r2]
  306c6c:	3208      	adds	r2, #8
  306c6e:	6002      	str	r2, [r0, #0]
  306c70:	4770      	bx	lr
  306c72:	46c0      	nop			(mov r8, r8)
  306c74:	0036cf1c 	.word	0x0036cf1c
  306c78:	000008ec 	.word	0x000008ec
