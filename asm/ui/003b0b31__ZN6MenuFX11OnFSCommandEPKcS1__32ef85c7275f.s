/* _ZN6MenuFX11OnFSCommandEPKcS1_
 * MenuFX::OnFSCommand(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70371
 * Address: 0x003b0b31  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70371
 * Status: analysis listing
 */

003b0b30 <_ZN6MenuFX11OnFSCommandEPKcS1_>:
  3b0b30:	b510      	push	{r4, lr}
  3b0b32:	238c      	movs	r3, #140
  3b0b34:	005b      	lsls	r3, r3, #1
  3b0b36:	58c3      	ldr	r3, [r0, r3]
  3b0b38:	2b00      	cmp	r3, #0
  3b0b3a:	dd08      	ble.n	3b0b4e <_ZN6MenuFX11OnFSCommandEPKcS1_+0x1e>
  3b0b3c:	248a      	movs	r4, #138
  3b0b3e:	0064      	lsls	r4, r4, #1
  3b0b40:	5900      	ldr	r0, [r0, r4]
  3b0b42:	3b01      	subs	r3, #1
  3b0b44:	009b      	lsls	r3, r3, #2
  3b0b46:	5818      	ldr	r0, [r3, r0]
  3b0b48:	6803      	ldr	r3, [r0, #0]
  3b0b4a:	6b1b      	ldr	r3, [r3, #48]
  3b0b4c:	4798      	blx	r3
  3b0b4e:	bd10      	pop	{r4, pc}
