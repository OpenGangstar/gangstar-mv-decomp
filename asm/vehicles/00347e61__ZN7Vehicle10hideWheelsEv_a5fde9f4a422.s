/* _ZN7Vehicle10hideWheelsEv
 * Vehicle::hideWheels()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64687
 * Address: 0x00347e61  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64687
 * Status: analysis listing
 */

00347e60 <_ZN7Vehicle10hideWheelsEv>:
  347e60:	b5f0      	push	{r4, r5, r6, r7, lr}
  347e62:	4647      	mov	r7, r8
  347e64:	b480      	push	{r7}
  347e66:	2384      	movs	r3, #132
  347e68:	58c3      	ldr	r3, [r0, r3]
  347e6a:	1c06      	adds	r6, r0, #0
  347e6c:	2b00      	cmp	r3, #0
  347e6e:	dd0f      	ble.n	347e90 <_ZN7Vehicle10hideWheelsEv+0x30>
  347e70:	2284      	movs	r2, #132
  347e72:	2500      	movs	r5, #0
  347e74:	2400      	movs	r4, #0
  347e76:	2788      	movs	r7, #136
  347e78:	4690      	mov	r8, r2
  347e7a:	59f3      	ldr	r3, [r6, r7]
  347e7c:	2100      	movs	r1, #0
  347e7e:	3401      	adds	r4, #1
  347e80:	5958      	ldr	r0, [r3, r5]
  347e82:	f746 fcf9 	bl	28e878 <_ZN9GS3DStuff13SetVisibilityEPN6glitch5scene10ISceneNodeEb>
  347e86:	4642      	mov	r2, r8
  347e88:	58b3      	ldr	r3, [r6, r2]
  347e8a:	3548      	adds	r5, #72
  347e8c:	42a3      	cmp	r3, r4
  347e8e:	dcf4      	bgt.n	347e7a <_ZN7Vehicle10hideWheelsEv+0x1a>
  347e90:	bc04      	pop	{r2}
  347e92:	4690      	mov	r8, r2
  347e94:	bdf0      	pop	{r4, r5, r6, r7, pc}
