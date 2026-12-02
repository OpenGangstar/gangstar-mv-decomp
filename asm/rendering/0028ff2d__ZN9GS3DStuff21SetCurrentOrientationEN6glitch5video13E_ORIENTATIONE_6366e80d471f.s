/* _ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE
 * GS3DStuff::SetCurrentOrientation(glitch::video::E_ORIENTATION)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70919
 * Address: 0x0028ff2d  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70919
 * Status: analysis listing
 */

0028ff2c <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE>:
  28ff2c:	b510      	push	{r4, lr}
  28ff2e:	4b09      	ldr	r3, [pc, #36]	(28ff54 <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE+0x28>)
  28ff30:	4a09      	ldr	r2, [pc, #36]	(28ff58 <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE+0x2c>)
  28ff32:	447b      	add	r3, pc
  28ff34:	589c      	ldr	r4, [r3, r2]
  28ff36:	6020      	str	r0, [r4, #0]
  28ff38:	f7f2 fa66 	bl	282408 <_ZN11Application11GetInstanceEv>
  28ff3c:	4b07      	ldr	r3, [pc, #28]	(28ff5c <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE+0x30>)
  28ff3e:	6821      	ldr	r1, [r4, #0]
  28ff40:	58c3      	ldr	r3, [r0, r3]
  28ff42:	3903      	subs	r1, #3
  28ff44:	6918      	ldr	r0, [r3, #16]
  28ff46:	1e4b      	subs	r3, r1, #1
  28ff48:	4199      	sbcs	r1, r3
  28ff4a:	0049      	lsls	r1, r1, #1
  28ff4c:	f1d3 fdaa 	bl	463aa4 <_ZN6glitch5video12IVideoDriver14setOrientationENS0_13E_ORIENTATIONE>
  28ff50:	bd10      	pop	{r4, pc}
  28ff52:	46c0      	nop			(mov r8, r8)
  28ff54:	003e3c52 	.word	0x003e3c52
  28ff58:	00000984 	.word	0x00000984
  28ff5c:	000179bc 	.word	0x000179bc
