/* _ZN11MenuManager17allowCheatsUnlockEb
 * MenuManager::allowCheatsUnlock(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63389
 * Address: 0x00354929  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63389
 * Status: analysis listing
 */

00354928 <_ZN11MenuManager17allowCheatsUnlockEb>:
  354928:	4a04      	ldr	r2, [pc, #16]	(35493c <_ZN11MenuManager17allowCheatsUnlockEb+0x14>)
  35492a:	4b05      	ldr	r3, [pc, #20]	(354940 <_ZN11MenuManager17allowCheatsUnlockEb+0x18>)
  35492c:	5481      	strb	r1, [r0, r2]
  35492e:	4a05      	ldr	r2, [pc, #20]	(354944 <_ZN11MenuManager17allowCheatsUnlockEb+0x1c>)
  354930:	447b      	add	r3, pc
  354932:	589b      	ldr	r3, [r3, r2]
  354934:	2200      	movs	r2, #0
  354936:	601a      	str	r2, [r3, #0]
  354938:	4770      	bx	lr
  35493a:	46c0      	nop			(mov r8, r8)
  35493c:	000001db 	.word	0x000001db
  354940:	0031f254 	.word	0x0031f254
  354944:	000004cc 	.word	0x000004cc
