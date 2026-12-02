/* _ZN20AmbulanceSideMissionD1Ev
 * AmbulanceSideMission::~AmbulanceSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50313
 * Address: 0x002e3241  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:AmbulanceSideMission
 * Source file candidate: AmbulanceSideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50313
 * Status: analysis listing
 */

002e3240 <_ZN20AmbulanceSideMissionD1Ev>:
  2e3240:	b510      	push	{r4, lr}
  2e3242:	4b0c      	ldr	r3, [pc, #48]	(2e3274 <_ZN20AmbulanceSideMissionD1Ev+0x34>)
  2e3244:	4a0c      	ldr	r2, [pc, #48]	(2e3278 <_ZN20AmbulanceSideMissionD1Ev+0x38>)
  2e3246:	6a81      	ldr	r1, [r0, #40]
  2e3248:	447b      	add	r3, pc
  2e324a:	589a      	ldr	r2, [r3, r2]
  2e324c:	6a43      	ldr	r3, [r0, #36]
  2e324e:	1c04      	adds	r4, r0, #0
  2e3250:	3208      	adds	r2, #8
  2e3252:	6002      	str	r2, [r0, #0]
  2e3254:	428b      	cmp	r3, r1
  2e3256:	d001      	beq.n	2e325c <_ZN20AmbulanceSideMissionD1Ev+0x1c>
  2e3258:	6283      	str	r3, [r0, #40]
  2e325a:	1c19      	adds	r1, r3, #0
  2e325c:	2900      	cmp	r1, #0
  2e325e:	d006      	beq.n	2e326e <_ZN20AmbulanceSideMissionD1Ev+0x2e>
  2e3260:	6ae2      	ldr	r2, [r4, #44]
  2e3262:	1c20      	adds	r0, r4, #0
  2e3264:	302c      	adds	r0, #44
  2e3266:	1a52      	subs	r2, r2, r1
  2e3268:	1092      	asrs	r2, r2, #2
  2e326a:	f7ff ffdd 	bl	2e3228 <_ZNSaIP10CheckpointE10deallocateEPS0_j>
  2e326e:	1c20      	adds	r0, r4, #0
  2e3270:	bd10      	pop	{r4, pc}
  2e3272:	46c0      	nop			(mov r8, r8)
  2e3274:	0039093c 	.word	0x0039093c
  2e3278:	00000a10 	.word	0x00000a10
