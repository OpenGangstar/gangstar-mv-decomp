/* _ZN6MenuFX8GetStateEPKc
 * MenuFX::GetState(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46553
 * Address: 0x003b0dc1  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46553
 * Status: analysis listing
 */

003b0dc0 <_ZN6MenuFX8GetStateEPKc>:
  3b0dc0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b0dc2:	4647      	mov	r7, r8
  3b0dc4:	b480      	push	{r7}
  3b0dc6:	2384      	movs	r3, #132
  3b0dc8:	005b      	lsls	r3, r3, #1
  3b0dca:	58c6      	ldr	r6, [r0, r3]
  3b0dcc:	1c0f      	adds	r7, r1, #0
  3b0dce:	2e00      	cmp	r6, #0
  3b0dd0:	dd16      	ble.n	3b0e00 <_ZN6MenuFX8GetStateEPKc+0x40>
  3b0dd2:	2382      	movs	r3, #130
  3b0dd4:	005b      	lsls	r3, r3, #1
  3b0dd6:	58c3      	ldr	r3, [r0, r3]
  3b0dd8:	2400      	movs	r4, #0
  3b0dda:	4698      	mov	r8, r3
  3b0ddc:	e002      	b.n	3b0de4 <_ZN6MenuFX8GetStateEPKc+0x24>
  3b0dde:	3401      	adds	r4, #1
  3b0de0:	42b4      	cmp	r4, r6
  3b0de2:	da0d      	bge.n	3b0e00 <_ZN6MenuFX8GetStateEPKc+0x40>
  3b0de4:	00a3      	lsls	r3, r4, #2
  3b0de6:	4642      	mov	r2, r8
  3b0de8:	589d      	ldr	r5, [r3, r2]
  3b0dea:	1c39      	adds	r1, r7, #0
  3b0dec:	1c28      	adds	r0, r5, #0
  3b0dee:	3008      	adds	r0, #8
  3b0df0:	f6cd ed34 	blx	27e85c <_stack+0x1fe85c>
  3b0df4:	2800      	cmp	r0, #0
  3b0df6:	d1f2      	bne.n	3b0dde <_ZN6MenuFX8GetStateEPKc+0x1e>
  3b0df8:	1c28      	adds	r0, r5, #0
  3b0dfa:	bc04      	pop	{r2}
  3b0dfc:	4690      	mov	r8, r2
  3b0dfe:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b0e00:	2500      	movs	r5, #0
  3b0e02:	e7f9      	b.n	3b0df8 <_ZN6MenuFX8GetStateEPKc+0x38>
