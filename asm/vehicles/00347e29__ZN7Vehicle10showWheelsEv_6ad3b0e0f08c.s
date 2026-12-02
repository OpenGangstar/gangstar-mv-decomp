/* _ZN7Vehicle10showWheelsEv
 * Vehicle::showWheels()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67984
 * Address: 0x00347e29  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67984
 * Status: analysis listing
 */

00347e28 <_ZN7Vehicle10showWheelsEv>:
  347e28:	b5f0      	push	{r4, r5, r6, r7, lr}
  347e2a:	4647      	mov	r7, r8
  347e2c:	b480      	push	{r7}
  347e2e:	2384      	movs	r3, #132
  347e30:	58c3      	ldr	r3, [r0, r3]
  347e32:	1c06      	adds	r6, r0, #0
  347e34:	2b00      	cmp	r3, #0
  347e36:	dd0f      	ble.n	347e58 <_ZN7Vehicle10showWheelsEv+0x30>
  347e38:	2284      	movs	r2, #132
  347e3a:	2500      	movs	r5, #0
  347e3c:	2400      	movs	r4, #0
  347e3e:	2788      	movs	r7, #136
  347e40:	4690      	mov	r8, r2
  347e42:	59f3      	ldr	r3, [r6, r7]
  347e44:	2101      	movs	r1, #1
  347e46:	3401      	adds	r4, #1
  347e48:	5958      	ldr	r0, [r3, r5]
  347e4a:	f746 fd15 	bl	28e878 <_ZN9GS3DStuff13SetVisibilityEPN6glitch5scene10ISceneNodeEb>
  347e4e:	4642      	mov	r2, r8
  347e50:	58b3      	ldr	r3, [r6, r2]
  347e52:	3548      	adds	r5, #72
  347e54:	42a3      	cmp	r3, r4
  347e56:	dcf4      	bgt.n	347e42 <_ZN7Vehicle10showWheelsEv+0x1a>
  347e58:	bc04      	pop	{r2}
  347e5a:	4690      	mov	r8, r2
  347e5c:	bdf0      	pop	{r4, r5, r6, r7, pc}
