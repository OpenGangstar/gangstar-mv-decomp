/* _ZN6MenuFX15GetCurrentStateEv
 * MenuFX::GetCurrentState()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61113
 * Address: 0x003b0b51  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61113
 * Status: analysis listing
 */

003b0b50 <_ZN6MenuFX15GetCurrentStateEv>:
  3b0b50:	238c      	movs	r3, #140
  3b0b52:	005b      	lsls	r3, r3, #1
  3b0b54:	58c2      	ldr	r2, [r0, r3]
  3b0b56:	2300      	movs	r3, #0
  3b0b58:	2a00      	cmp	r2, #0
  3b0b5a:	dd05      	ble.n	3b0b68 <_ZN6MenuFX15GetCurrentStateEv+0x18>
  3b0b5c:	238a      	movs	r3, #138
  3b0b5e:	005b      	lsls	r3, r3, #1
  3b0b60:	58c3      	ldr	r3, [r0, r3]
  3b0b62:	3a01      	subs	r2, #1
  3b0b64:	0092      	lsls	r2, r2, #2
  3b0b66:	58d3      	ldr	r3, [r2, r3]
  3b0b68:	1c18      	adds	r0, r3, #0
  3b0b6a:	4770      	bx	lr
