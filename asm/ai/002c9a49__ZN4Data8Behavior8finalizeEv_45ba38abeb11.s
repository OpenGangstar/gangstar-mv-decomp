/* _ZN4Data8Behavior8finalizeEv
 * Data::Behavior::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51682
 * Address: 0x002c9a49  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of ai:Data::Behavior
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51682
 * Status: analysis listing
 */

002c9a48 <_ZN4Data8Behavior8finalizeEv>:
  2c9a48:	b570      	push	{r4, r5, r6, lr}
  2c9a4a:	6943      	ldr	r3, [r0, #20]
  2c9a4c:	1c06      	adds	r6, r0, #0
  2c9a4e:	2b00      	cmp	r3, #0
  2c9a50:	d019      	beq.n	2c9a86 <_ZN4Data8Behavior8finalizeEv+0x3e>
  2c9a52:	1f1a      	subs	r2, r3, #4
  2c9a54:	6812      	ldr	r2, [r2, #0]
  2c9a56:	0055      	lsls	r5, r2, #1
  2c9a58:	18ad      	adds	r5, r5, r2
  2c9a5a:	00ed      	lsls	r5, r5, #3
  2c9a5c:	195d      	adds	r5, r3, r5
  2c9a5e:	42ab      	cmp	r3, r5
  2c9a60:	d00a      	beq.n	2c9a78 <_ZN4Data8Behavior8finalizeEv+0x30>
  2c9a62:	1c2c      	adds	r4, r5, #0
  2c9a64:	3c18      	subs	r4, #24
  2c9a66:	6823      	ldr	r3, [r4, #0]
  2c9a68:	1c20      	adds	r0, r4, #0
  2c9a6a:	1c25      	adds	r5, r4, #0
  2c9a6c:	681b      	ldr	r3, [r3, #0]
  2c9a6e:	4798      	blx	r3
  2c9a70:	6973      	ldr	r3, [r6, #20]
  2c9a72:	3c18      	subs	r4, #24
  2c9a74:	429d      	cmp	r5, r3
  2c9a76:	d1f6      	bne.n	2c9a66 <_ZN4Data8Behavior8finalizeEv+0x1e>
  2c9a78:	1c28      	adds	r0, r5, #0
  2c9a7a:	3808      	subs	r0, #8
  2c9a7c:	f7b7 fccc 	bl	281418 <_ZdaPv>
  2c9a80:	2300      	movs	r3, #0
  2c9a82:	6173      	str	r3, [r6, #20]
  2c9a84:	6133      	str	r3, [r6, #16]
  2c9a86:	6a30      	ldr	r0, [r6, #32]
  2c9a88:	2800      	cmp	r0, #0
  2c9a8a:	d004      	beq.n	2c9a96 <_ZN4Data8Behavior8finalizeEv+0x4e>
  2c9a8c:	f7b7 fcc4 	bl	281418 <_ZdaPv>
  2c9a90:	2300      	movs	r3, #0
  2c9a92:	6233      	str	r3, [r6, #32]
  2c9a94:	61f3      	str	r3, [r6, #28]
  2c9a96:	6ab0      	ldr	r0, [r6, #40]
  2c9a98:	2800      	cmp	r0, #0
  2c9a9a:	d004      	beq.n	2c9aa6 <_ZN4Data8Behavior8finalizeEv+0x5e>
  2c9a9c:	f7b7 fcbc 	bl	281418 <_ZdaPv>
  2c9aa0:	2300      	movs	r3, #0
  2c9aa2:	62b3      	str	r3, [r6, #40]
  2c9aa4:	6273      	str	r3, [r6, #36]
  2c9aa6:	68f0      	ldr	r0, [r6, #12]
  2c9aa8:	2800      	cmp	r0, #0
  2c9aaa:	d004      	beq.n	2c9ab6 <_ZN4Data8Behavior8finalizeEv+0x6e>
  2c9aac:	f7b7 fcb4 	bl	281418 <_ZdaPv>
  2c9ab0:	2300      	movs	r3, #0
  2c9ab2:	60f3      	str	r3, [r6, #12]
  2c9ab4:	60b3      	str	r3, [r6, #8]
  2c9ab6:	bd70      	pop	{r4, r5, r6, pc}
