/* _Z23AndroidGetSoundFielNamei
 * AndroidGetSoundFielName(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59823
 * Address: 0x00283c0d  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidGetSoundFielName; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59823
 * Status: analysis listing
 */

00283c0c <_Z23AndroidGetSoundFielNamei>:
  283c0c:	b510      	push	{r4, lr}
  283c0e:	4b04      	ldr	r3, [pc, #16]	(283c20 <_Z23AndroidGetSoundFielNamei+0x14>)
  283c10:	4a04      	ldr	r2, [pc, #16]	(283c24 <_Z23AndroidGetSoundFielNamei+0x18>)
  283c12:	1c01      	adds	r1, r0, #0
  283c14:	447b      	add	r3, pc
  283c16:	589b      	ldr	r3, [r3, r2]
  283c18:	6818      	ldr	r0, [r3, #0]
  283c1a:	f7fd fe73 	bl	281904 <_ZN11FileManager11_GetDvdNameEi>
  283c1e:	bd10      	pop	{r4, pc}
  283c20:	003eff70 	.word	0x003eff70
  283c24:	00002900 	.word	0x00002900
