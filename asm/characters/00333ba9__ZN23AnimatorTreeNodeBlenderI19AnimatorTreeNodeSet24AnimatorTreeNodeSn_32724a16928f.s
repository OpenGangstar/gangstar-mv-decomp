/* _ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSet24AnimatorTreeNodeSnapShotED1Ev
 * AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSnapShot>::~AnimatorTreeNodeBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64433
 * Address: 0x00333ba9  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeBlender
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64433
 * Status: analysis listing
 */

00333ba8 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSet24AnimatorTreeNodeSnapShotED1Ev>:
  333ba8:	b570      	push	{r4, r5, r6, lr}
  333baa:	4d18      	ldr	r5, [pc, #96]	(333c0c <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSet24AnimatorTreeNodeSnapShotED1Ev+0x64>)
  333bac:	4b18      	ldr	r3, [pc, #96]	(333c10 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSet24AnimatorTreeNodeSnapShotED1Ev+0x68>)
  333bae:	1c04      	adds	r4, r0, #0
  333bb0:	447d      	add	r5, pc
  333bb2:	58eb      	ldr	r3, [r5, r3]
  333bb4:	4e17      	ldr	r6, [pc, #92]	(333c14 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSet24AnimatorTreeNodeSnapShotED1Ev+0x6c>)
  333bb6:	3308      	adds	r3, #8
  333bb8:	6003      	str	r3, [r0, #0]
  333bba:	4b17      	ldr	r3, [pc, #92]	(333c18 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSet24AnimatorTreeNodeSnapShotED1Ev+0x70>)
  333bbc:	58eb      	ldr	r3, [r5, r3]
  333bbe:	3308      	adds	r3, #8
  333bc0:	6103      	str	r3, [r0, #16]
  333bc2:	6943      	ldr	r3, [r0, #20]
  333bc4:	681a      	ldr	r2, [r3, #0]
  333bc6:	3a0c      	subs	r2, #12
  333bc8:	6810      	ldr	r0, [r2, #0]
  333bca:	1818      	adds	r0, r3, r0
  333bcc:	f74e fa8e 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333bd0:	4b12      	ldr	r3, [pc, #72]	(333c1c <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSet24AnimatorTreeNodeSnapShotED1Ev+0x74>)
  333bd2:	59ae      	ldr	r6, [r5, r6]
  333bd4:	58eb      	ldr	r3, [r5, r3]
  333bd6:	3608      	adds	r6, #8
  333bd8:	6126      	str	r6, [r4, #16]
  333bda:	3308      	adds	r3, #8
  333bdc:	60a3      	str	r3, [r4, #8]
  333bde:	68e3      	ldr	r3, [r4, #12]
  333be0:	681a      	ldr	r2, [r3, #0]
  333be2:	3a0c      	subs	r2, #12
  333be4:	6810      	ldr	r0, [r2, #0]
  333be6:	1818      	adds	r0, r3, r0
  333be8:	f74e fa80 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333bec:	4b0c      	ldr	r3, [pc, #48]	(333c20 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSet24AnimatorTreeNodeSnapShotED1Ev+0x78>)
  333bee:	60a6      	str	r6, [r4, #8]
  333bf0:	58eb      	ldr	r3, [r5, r3]
  333bf2:	3308      	adds	r3, #8
  333bf4:	6023      	str	r3, [r4, #0]
  333bf6:	6863      	ldr	r3, [r4, #4]
  333bf8:	681a      	ldr	r2, [r3, #0]
  333bfa:	3a0c      	subs	r2, #12
  333bfc:	6810      	ldr	r0, [r2, #0]
  333bfe:	1818      	adds	r0, r3, r0
  333c00:	f74e fa74 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  333c04:	6026      	str	r6, [r4, #0]
  333c06:	1c20      	adds	r0, r4, #0
  333c08:	bd70      	pop	{r4, r5, r6, pc}
  333c0a:	46c0      	nop			(mov r8, r8)
  333c0c:	0033ffd4 	.word	0x0033ffd4
  333c10:	00001bec 	.word	0x00001bec
  333c14:	0000305c 	.word	0x0000305c
  333c18:	000012b8 	.word	0x000012b8
  333c1c:	00001ddc 	.word	0x00001ddc
  333c20:	00001234 	.word	0x00001234
