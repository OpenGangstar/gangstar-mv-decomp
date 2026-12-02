/* _ZN12FlyingCamera5enterEv
 * FlyingCamera::enter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54030
 * Address: 0x00351f1d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: FlyingCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54030
 * Status: analysis listing
 */

00351f1c <_ZN12FlyingCamera5enterEv>:
  351f1c:	b570      	push	{r4, r5, r6, lr}
  351f1e:	2580      	movs	r5, #128
  351f20:	5d43      	ldrb	r3, [r0, r5]
  351f22:	1c04      	adds	r4, r0, #0
  351f24:	2b00      	cmp	r3, #0
  351f26:	d104      	bne.n	351f32 <_ZN12FlyingCamera5enterEv+0x16>
  351f28:	6840      	ldr	r0, [r0, #4]
  351f2a:	f7fa f823 	bl	34bf74 <_ZN7Vehicle13onCameraEnterEv>
  351f2e:	2301      	movs	r3, #1
  351f30:	5563      	strb	r3, [r4, r5]
  351f32:	bd70      	pop	{r4, r5, r6, pc}
