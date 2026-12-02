/* _ZN13VehicleCamera5enterEv
 * VehicleCamera::enter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68564
 * Address: 0x00353d85  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: VehicleCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68564
 * Status: analysis listing
 */

00353d84 <_ZN13VehicleCamera5enterEv>:
  353d84:	b570      	push	{r4, r5, r6, lr}
  353d86:	2558      	movs	r5, #88
  353d88:	5d43      	ldrb	r3, [r0, r5]
  353d8a:	1c04      	adds	r4, r0, #0
  353d8c:	2b00      	cmp	r3, #0
  353d8e:	d104      	bne.n	353d9a <_ZN13VehicleCamera5enterEv+0x16>
  353d90:	6840      	ldr	r0, [r0, #4]
  353d92:	f7f8 f8ef 	bl	34bf74 <_ZN7Vehicle13onCameraEnterEv>
  353d96:	2301      	movs	r3, #1
  353d98:	5563      	strb	r3, [r4, r5]
  353d9a:	bd70      	pop	{r4, r5, r6, pc}
