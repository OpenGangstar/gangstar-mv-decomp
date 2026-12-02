/* _ZN9Character12setGuardZoneEN6glitch4core8vector3dIfEES3_
 * Character::setGuardZone(glitch::core::vector3d<float>, glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49682
 * Address: 0x0030daf5  Size: 0x82
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49682
 * Status: analysis listing
 */

0030daf4 <_ZN9Character12setGuardZoneEN6glitch4core8vector3dIfEES3_>:
  30daf4:	b5f0      	push	{r4, r5, r6, r7, lr}
  30daf6:	4647      	mov	r7, r8
  30daf8:	b480      	push	{r7}
  30dafa:	b090      	sub	sp, #64
  30dafc:	1c06      	adds	r6, r0, #0
  30dafe:	20fe      	movs	r0, #254
  30db00:	ac03      	add	r4, sp, #12
  30db02:	2300      	movs	r3, #0
  30db04:	0580      	lsls	r0, r0, #22
  30db06:	6063      	str	r3, [r4, #4]
  30db08:	60a3      	str	r3, [r4, #8]
  30db0a:	60e0      	str	r0, [r4, #12]
  30db0c:	9303      	str	r3, [sp, #12]
  30db0e:	1c0d      	adds	r5, r1, #0
  30db10:	6851      	ldr	r1, [r2, #4]
  30db12:	2780      	movs	r7, #128
  30db14:	063f      	lsls	r7, r7, #24
  30db16:	187f      	adds	r7, r7, r1
  30db18:	46bc      	mov	ip, r7
  30db1a:	6897      	ldr	r7, [r2, #8]
  30db1c:	6812      	ldr	r2, [r2, #0]
  30db1e:	2180      	movs	r1, #128
  30db20:	0609      	lsls	r1, r1, #24
  30db22:	4690      	mov	r8, r2
  30db24:	2280      	movs	r2, #128
  30db26:	0612      	lsls	r2, r2, #24
  30db28:	4490      	add	r8, r2
  30db2a:	4642      	mov	r2, r8
  30db2c:	1879      	adds	r1, r7, r1
  30db2e:	1c0f      	adds	r7, r1, #0
  30db30:	920d      	str	r2, [sp, #52]
  30db32:	a90d      	add	r1, sp, #52
  30db34:	4662      	mov	r2, ip
  30db36:	604a      	str	r2, [r1, #4]
  30db38:	aa0a      	add	r2, sp, #40
  30db3a:	608f      	str	r7, [r1, #8]
  30db3c:	6050      	str	r0, [r2, #4]
  30db3e:	6093      	str	r3, [r2, #8]
  30db40:	1c20      	adds	r0, r4, #0
  30db42:	930a      	str	r3, [sp, #40]
  30db44:	f79a ff18 	bl	2a8978 <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  30db48:	1c20      	adds	r0, r4, #0
  30db4a:	f782 f945 	bl	28fdd8 <_ZN6glitch4core10quaternion9normalizeEv>
  30db4e:	682b      	ldr	r3, [r5, #0]
  30db50:	a907      	add	r1, sp, #28
  30db52:	1c30      	adds	r0, r6, #0
  30db54:	9307      	str	r3, [sp, #28]
  30db56:	686b      	ldr	r3, [r5, #4]
  30db58:	604b      	str	r3, [r1, #4]
  30db5a:	68ab      	ldr	r3, [r5, #8]
  30db5c:	608b      	str	r3, [r1, #8]
  30db5e:	68a3      	ldr	r3, [r4, #8]
  30db60:	9a03      	ldr	r2, [sp, #12]
  30db62:	9300      	str	r3, [sp, #0]
  30db64:	68e3      	ldr	r3, [r4, #12]
  30db66:	9301      	str	r3, [sp, #4]
  30db68:	6863      	ldr	r3, [r4, #4]
  30db6a:	f7ff ffb1 	bl	30dad0 <_ZN9Character12setGuardZoneEN6glitch4core8vector3dIfEENS1_10quaternionE>
  30db6e:	b010      	add	sp, #64
  30db70:	bc04      	pop	{r2}
  30db72:	4690      	mov	r8, r2
  30db74:	bdf0      	pop	{r4, r5, r6, r7, pc}
