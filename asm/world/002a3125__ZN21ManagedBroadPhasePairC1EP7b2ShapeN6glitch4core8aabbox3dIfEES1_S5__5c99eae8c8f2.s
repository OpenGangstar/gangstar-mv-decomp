/* _ZN21ManagedBroadPhasePairC1EP7b2ShapeN6glitch4core8aabbox3dIfEES1_S5_bbb
 * ManagedBroadPhasePair::ManagedBroadPhasePair(b2Shape*, glitch::core::aabbox3d<float>, b2Shape*, glitch::core::aabbox3d<float>, bool, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51605
 * Address: 0x002a3125  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ManagedBroadPhasePair; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51605
 * Status: analysis listing
 */

002a3124 <_ZN21ManagedBroadPhasePairC1EP7b2ShapeN6glitch4core8aabbox3dIfEES1_S5_bbb>:
  2a3124:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a3126:	4647      	mov	r7, r8
  2a3128:	b480      	push	{r7}
  2a312a:	ad06      	add	r5, sp, #24
  2a312c:	cd10      	ldmia	r5!, {r4}
  2a312e:	4e1d      	ldr	r6, [pc, #116]	(2a31a4 <_ZN21ManagedBroadPhasePairC1EP7b2ShapeN6glitch4core8aabbox3dIfEES1_S5_bbb+0x80>)
  2a3130:	782d      	ldrb	r5, [r5, #0]
  2a3132:	46a8      	mov	r8, r5
  2a3134:	ad08      	add	r5, sp, #32
  2a3136:	782d      	ldrb	r5, [r5, #0]
  2a3138:	46ac      	mov	ip, r5
  2a313a:	ad09      	add	r5, sp, #36
  2a313c:	782f      	ldrb	r7, [r5, #0]
  2a313e:	6001      	str	r1, [r0, #0]
  2a3140:	6086      	str	r6, [r0, #8]
  2a3142:	6206      	str	r6, [r0, #32]
  2a3144:	6811      	ldr	r1, [r2, #0]
  2a3146:	60c6      	str	r6, [r0, #12]
  2a3148:	6246      	str	r6, [r0, #36]
  2a314a:	6081      	str	r1, [r0, #8]
  2a314c:	6851      	ldr	r1, [r2, #4]
  2a314e:	6106      	str	r6, [r0, #16]
  2a3150:	6286      	str	r6, [r0, #40]
  2a3152:	60c1      	str	r1, [r0, #12]
  2a3154:	25fe      	movs	r5, #254
  2a3156:	6891      	ldr	r1, [r2, #8]
  2a3158:	05ad      	lsls	r5, r5, #22
  2a315a:	6145      	str	r5, [r0, #20]
  2a315c:	62c5      	str	r5, [r0, #44]
  2a315e:	6101      	str	r1, [r0, #16]
  2a3160:	68d1      	ldr	r1, [r2, #12]
  2a3162:	6185      	str	r5, [r0, #24]
  2a3164:	61c5      	str	r5, [r0, #28]
  2a3166:	6305      	str	r5, [r0, #48]
  2a3168:	6345      	str	r5, [r0, #52]
  2a316a:	6141      	str	r1, [r0, #20]
  2a316c:	6911      	ldr	r1, [r2, #16]
  2a316e:	6952      	ldr	r2, [r2, #20]
  2a3170:	6043      	str	r3, [r0, #4]
  2a3172:	6823      	ldr	r3, [r4, #0]
  2a3174:	61c2      	str	r2, [r0, #28]
  2a3176:	6181      	str	r1, [r0, #24]
  2a3178:	6203      	str	r3, [r0, #32]
  2a317a:	6863      	ldr	r3, [r4, #4]
  2a317c:	4642      	mov	r2, r8
  2a317e:	6243      	str	r3, [r0, #36]
  2a3180:	68a3      	ldr	r3, [r4, #8]
  2a3182:	6283      	str	r3, [r0, #40]
  2a3184:	68e3      	ldr	r3, [r4, #12]
  2a3186:	62c3      	str	r3, [r0, #44]
  2a3188:	6923      	ldr	r3, [r4, #16]
  2a318a:	6303      	str	r3, [r0, #48]
  2a318c:	6963      	ldr	r3, [r4, #20]
  2a318e:	6343      	str	r3, [r0, #52]
  2a3190:	2338      	movs	r3, #56
  2a3192:	54c2      	strb	r2, [r0, r3]
  2a3194:	233a      	movs	r3, #58
  2a3196:	4662      	mov	r2, ip
  2a3198:	54c2      	strb	r2, [r0, r3]
  2a319a:	2339      	movs	r3, #57
  2a319c:	54c7      	strb	r7, [r0, r3]
  2a319e:	bc04      	pop	{r2}
  2a31a0:	4690      	mov	r8, r2
  2a31a2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a31a4:	bf800000 	.word	0xbf800000
