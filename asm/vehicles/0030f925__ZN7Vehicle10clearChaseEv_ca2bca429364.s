/* _ZN7Vehicle10clearChaseEv
 * Vehicle::clearChase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56141
 * Address: 0x0030f925  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source-marker subsystem differs:characters
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56141
 * Status: analysis listing
 */

0030f924 <_ZN7Vehicle10clearChaseEv>:
  30f924:	b510      	push	{r4, lr}
  30f926:	1c04      	adds	r4, r0, #0
  30f928:	f03c fca6 	bl	34c278 <_ZN7Vehicle9stopSirenEv>
  30f92c:	2000      	movs	r0, #0
  30f92e:	f036 fdd5 	bl	3464dc <_ZN7Vehicle20getSpawnInitialSpeedEi>
  30f932:	23c0      	movs	r3, #192
  30f934:	005b      	lsls	r3, r3, #1
  30f936:	58e2      	ldr	r2, [r4, r3]
  30f938:	0093      	lsls	r3, r2, #2
  30f93a:	d402      	bmi.n	30f942 <_ZN7Vehicle10clearChaseEv+0x1e>
  30f93c:	23a7      	movs	r3, #167
  30f93e:	009b      	lsls	r3, r3, #2
  30f940:	50e0      	str	r0, [r4, r3]
  30f942:	4903      	ldr	r1, [pc, #12]	(30f950 <_ZN7Vehicle10clearChaseEv+0x2c>)
  30f944:	23c0      	movs	r3, #192
  30f946:	005b      	lsls	r3, r3, #1
  30f948:	400a      	ands	r2, r1
  30f94a:	50e2      	str	r2, [r4, r3]
  30f94c:	bd10      	pop	{r4, pc}
  30f94e:	46c0      	nop			(mov r8, r8)
  30f950:	ffffafff 	.word	0xffffafff
