/* _ZN13CameraManager6setFOVEf
 * CameraManager::setFOV(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67078
 * Address: 0x00350261  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67078
 * Status: analysis listing
 */

00350260 <_ZN13CameraManager6setFOVEf>:
  350260:	b570      	push	{r4, r5, r6, lr}
  350262:	6805      	ldr	r5, [r0, #0]
  350264:	1c08      	adds	r0, r1, #0
  350266:	4905      	ldr	r1, [pc, #20]	(35027c <_ZN13CameraManager6setFOVEf+0x1c>)
  350268:	f72e ef90 	blx	27f18c <_stack+0x1ff18c>
  35026c:	682e      	ldr	r6, [r5, #0]
  35026e:	249e      	movs	r4, #158
  350270:	0064      	lsls	r4, r4, #1
  350272:	1c01      	adds	r1, r0, #0
  350274:	5933      	ldr	r3, [r6, r4]
  350276:	1c28      	adds	r0, r5, #0
  350278:	4798      	blx	r3
  35027a:	bd70      	pop	{r4, r5, r6, pc}
  35027c:	3c8efa35 	.word	0x3c8efa35
