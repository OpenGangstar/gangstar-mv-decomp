/* _ZN13ScriptManagerD2Ev
 * ScriptManager::~ScriptManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46833
 * Address: 0x00306c4d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46833
 * Status: analysis listing
 */

00306c4c <_ZN13ScriptManagerD2Ev>:
  306c4c:	4b03      	ldr	r3, [pc, #12]	(306c5c <_ZN13ScriptManagerD2Ev+0x10>)
  306c4e:	4a04      	ldr	r2, [pc, #16]	(306c60 <_ZN13ScriptManagerD2Ev+0x14>)
  306c50:	447b      	add	r3, pc
  306c52:	589a      	ldr	r2, [r3, r2]
  306c54:	3208      	adds	r2, #8
  306c56:	6002      	str	r2, [r0, #0]
  306c58:	4770      	bx	lr
  306c5a:	46c0      	nop			(mov r8, r8)
  306c5c:	0036cf34 	.word	0x0036cf34
  306c60:	000008ec 	.word	0x000008ec
