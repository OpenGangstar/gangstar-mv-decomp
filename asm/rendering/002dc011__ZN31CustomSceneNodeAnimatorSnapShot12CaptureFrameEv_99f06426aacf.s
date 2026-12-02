/* _ZN31CustomSceneNodeAnimatorSnapShot12CaptureFrameEv
 * CustomSceneNodeAnimatorSnapShot::CaptureFrame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65617
 * Address: 0x002dc011  Size: 0x5e
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorSnapShot
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65617
 * Status: analysis listing
 */

002dc010 <_ZN31CustomSceneNodeAnimatorSnapShot12CaptureFrameEv>:
  2dc010:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dc012:	4657      	mov	r7, sl
  2dc014:	464e      	mov	r6, r9
  2dc016:	4645      	mov	r5, r8
  2dc018:	b4e0      	push	{r5, r6, r7}
  2dc01a:	6803      	ldr	r3, [r0, #0]
  2dc01c:	1c05      	adds	r5, r0, #0
  2dc01e:	6f1b      	ldr	r3, [r3, #112]
  2dc020:	4798      	blx	r3
  2dc022:	6eaf      	ldr	r7, [r5, #104]
  2dc024:	4682      	mov	sl, r0
  2dc026:	2800      	cmp	r0, #0
  2dc028:	dd1c      	ble.n	2dc064 <_ZN31CustomSceneNodeAnimatorSnapShot12CaptureFrameEv+0x54>
  2dc02a:	228c      	movs	r2, #140
  2dc02c:	2400      	movs	r4, #0
  2dc02e:	4691      	mov	r9, r2
  2dc030:	6eeb      	ldr	r3, [r5, #108]
  2dc032:	00a2      	lsls	r2, r4, #2
  2dc034:	58d6      	ldr	r6, [r2, r3]
  2dc036:	2e00      	cmp	r6, #0
  2dc038:	d011      	beq.n	2dc05e <_ZN31CustomSceneNodeAnimatorSnapShot12CaptureFrameEv+0x4e>
  2dc03a:	682b      	ldr	r3, [r5, #0]
  2dc03c:	1c21      	adds	r1, r4, #0
  2dc03e:	1c28      	adds	r0, r5, #0
  2dc040:	6f5b      	ldr	r3, [r3, #116]
  2dc042:	4798      	blx	r3
  2dc044:	682b      	ldr	r3, [r5, #0]
  2dc046:	4680      	mov	r8, r0
  2dc048:	1c21      	adds	r1, r4, #0
  2dc04a:	6d9b      	ldr	r3, [r3, #88]
  2dc04c:	1c28      	adds	r0, r5, #0
  2dc04e:	4798      	blx	r3
  2dc050:	6803      	ldr	r3, [r0, #0]
  2dc052:	464a      	mov	r2, r9
  2dc054:	1c31      	adds	r1, r6, #0
  2dc056:	589b      	ldr	r3, [r3, r2]
  2dc058:	1c3a      	adds	r2, r7, #0
  2dc05a:	4798      	blx	r3
  2dc05c:	4447      	add	r7, r8
  2dc05e:	3401      	adds	r4, #1
  2dc060:	45a2      	cmp	sl, r4
  2dc062:	dce5      	bgt.n	2dc030 <_ZN31CustomSceneNodeAnimatorSnapShot12CaptureFrameEv+0x20>
  2dc064:	bc1c      	pop	{r2, r3, r4}
  2dc066:	4690      	mov	r8, r2
  2dc068:	4699      	mov	r9, r3
  2dc06a:	46a2      	mov	sl, r4
  2dc06c:	bdf0      	pop	{r4, r5, r6, r7, pc}
