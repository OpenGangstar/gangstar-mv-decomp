/* _Z16isChapterTexturePKc
 * isChapterTexture(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60598
 * Address: 0x00354af5  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:isChapterTexture
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60598
 * Status: analysis listing
 */

00354af4 <_Z16isChapterTexturePKc>:
  354af4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  354af6:	4b0c      	ldr	r3, [pc, #48]	(354b28 <_Z16isChapterTexturePKc+0x34>)
  354af8:	4a0c      	ldr	r2, [pc, #48]	(354b2c <_Z16isChapterTexturePKc+0x38>)
  354afa:	1c07      	adds	r7, r0, #0
  354afc:	447b      	add	r3, pc
  354afe:	189b      	adds	r3, r3, r2
  354b00:	681e      	ldr	r6, [r3, #0]
  354b02:	2e00      	cmp	r6, #0
  354b04:	dd0e      	ble.n	354b24 <_Z16isChapterTexturePKc+0x30>
  354b06:	685c      	ldr	r4, [r3, #4]
  354b08:	2500      	movs	r5, #0
  354b0a:	e003      	b.n	354b14 <_Z16isChapterTexturePKc+0x20>
  354b0c:	3501      	adds	r5, #1
  354b0e:	3404      	adds	r4, #4
  354b10:	42b5      	cmp	r5, r6
  354b12:	da07      	bge.n	354b24 <_Z16isChapterTexturePKc+0x30>
  354b14:	6821      	ldr	r1, [r4, #0]
  354b16:	1c38      	adds	r0, r7, #0
  354b18:	f729 eea0 	blx	27e85c <_stack+0x1fe85c>
  354b1c:	2800      	cmp	r0, #0
  354b1e:	d1f5      	bne.n	354b0c <_Z16isChapterTexturePKc+0x18>
  354b20:	2001      	movs	r0, #1
  354b22:	e000      	b.n	354b26 <_Z16isChapterTexturePKc+0x32>
  354b24:	2000      	movs	r0, #0
  354b26:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  354b28:	0031f088 	.word	0x0031f088
  354b2c:	004343b4 	.word	0x004343b4
