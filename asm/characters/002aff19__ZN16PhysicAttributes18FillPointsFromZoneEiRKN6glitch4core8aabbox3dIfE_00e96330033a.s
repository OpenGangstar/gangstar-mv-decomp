/* _ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE
 * PhysicAttributes::FillPointsFromZone(int, glitch::core::aabbox3d<float> const&, std::vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58185
 * Address: 0x002aff19  Size: 0x3a4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58185
 * Status: analysis listing
 */

002aff18 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE>:
  2aff18:	b5f0      	push	{r4, r5, r6, r7, lr}
  2aff1a:	465f      	mov	r7, fp
  2aff1c:	4656      	mov	r6, sl
  2aff1e:	464d      	mov	r5, r9
  2aff20:	4644      	mov	r4, r8
  2aff22:	b4f0      	push	{r4, r5, r6, r7}
  2aff24:	4bd3      	ldr	r3, [pc, #844]	(2b0274 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x35c>)
  2aff26:	b0a3      	sub	sp, #140
  2aff28:	1c0c      	adds	r4, r1, #0
  2aff2a:	447b      	add	r3, pc
  2aff2c:	9309      	str	r3, [sp, #36]
  2aff2e:	920d      	str	r2, [sp, #52]
  2aff30:	2808      	cmp	r0, #8
  2aff32:	d00c      	beq.n	2aff4e <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x36>
  2aff34:	2803      	cmp	r0, #3
  2aff36:	d100      	bne.n	2aff3a <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x22>
  2aff38:	e12c      	b.n	2b0194 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x27c>
  2aff3a:	2805      	cmp	r0, #5
  2aff3c:	d100      	bne.n	2aff40 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x28>
  2aff3e:	e13d      	b.n	2b01bc <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x2a4>
  2aff40:	b023      	add	sp, #140
  2aff42:	bc3c      	pop	{r2, r3, r4, r5}
  2aff44:	4690      	mov	r8, r2
  2aff46:	4699      	mov	r9, r3
  2aff48:	46a2      	mov	sl, r4
  2aff4a:	46ab      	mov	fp, r5
  2aff4c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2aff4e:	4eca      	ldr	r6, [pc, #808]	(2b0278 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x360>)
  2aff50:	199d      	adds	r5, r3, r6
  2aff52:	6aab      	ldr	r3, [r5, #40]
  2aff54:	07df      	lsls	r7, r3, #31
  2aff56:	d400      	bmi.n	2aff5a <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x42>
  2aff58:	e13d      	b.n	2b01d6 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x2be>
  2aff5a:	9b09      	ldr	r3, [sp, #36]
  2aff5c:	2702      	movs	r7, #2
  2aff5e:	9710      	str	r7, [sp, #64]
  2aff60:	199e      	adds	r6, r3, r6
  2aff62:	362c      	adds	r6, #44
  2aff64:	960f      	str	r6, [sp, #60]
  2aff66:	4ac5      	ldr	r2, [pc, #788]	(2b027c <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x364>)
  2aff68:	9909      	ldr	r1, [sp, #36]
  2aff6a:	2300      	movs	r3, #0
  2aff6c:	930e      	str	r3, [sp, #56]
  2aff6e:	588a      	ldr	r2, [r1, r2]
  2aff70:	9211      	str	r2, [sp, #68]
  2aff72:	4ac3      	ldr	r2, [pc, #780]	(2b0280 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x368>)
  2aff74:	920c      	str	r2, [sp, #48]
  2aff76:	9f0f      	ldr	r7, [sp, #60]
  2aff78:	009b      	lsls	r3, r3, #2
  2aff7a:	9911      	ldr	r1, [sp, #68]
  2aff7c:	59db      	ldr	r3, [r3, r7]
  2aff7e:	9307      	str	r3, [sp, #28]
  2aff80:	9f07      	ldr	r7, [sp, #28]
  2aff82:	680b      	ldr	r3, [r1, #0]
  2aff84:	007a      	lsls	r2, r7, #1
  2aff86:	5ad2      	ldrh	r2, [r2, r3]
  2aff88:	920a      	str	r2, [sp, #40]
  2aff8a:	2a00      	cmp	r2, #0
  2aff8c:	d100      	bne.n	2aff90 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x78>
  2aff8e:	e147      	b.n	2b0220 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x308>
  2aff90:	2202      	movs	r2, #2
  2aff92:	00b9      	lsls	r1, r7, #2
  2aff94:	4692      	mov	sl, r2
  2aff96:	9f09      	ldr	r7, [sp, #36]
  2aff98:	4aba      	ldr	r2, [pc, #744]	(2b0284 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x36c>)
  2aff9a:	2300      	movs	r3, #0
  2aff9c:	910b      	str	r1, [sp, #44]
  2aff9e:	58ba      	ldr	r2, [r7, r2]
  2affa0:	9308      	str	r3, [sp, #32]
  2affa2:	1c1d      	adds	r5, r3, #0
  2affa4:	4691      	mov	r9, r2
  2affa6:	4ab8      	ldr	r2, [pc, #736]	(2b0288 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x370>)
  2affa8:	58ba      	ldr	r2, [r7, r2]
  2affaa:	4693      	mov	fp, r2
  2affac:	e053      	b.n	2b0056 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x13e>
  2affae:	6920      	ldr	r0, [r4, #16]
  2affb0:	9902      	ldr	r1, [sp, #8]
  2affb2:	f7ce ece4 	blx	27e97c <_stack+0x1fe97c>
  2affb6:	2800      	cmp	r0, #0
  2affb8:	d100      	bne.n	2affbc <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0xa4>
  2affba:	e0e8      	b.n	2b018e <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x276>
  2affbc:	9900      	ldr	r1, [sp, #0]
  2affbe:	2201      	movs	r2, #1
  2affc0:	4011      	ands	r1, r2
  2affc2:	9100      	str	r1, [sp, #0]
  2affc4:	9801      	ldr	r0, [sp, #4]
  2affc6:	1c39      	adds	r1, r7, #0
  2affc8:	f7ce ef00 	blx	27edcc <_stack+0x1fedcc>
  2affcc:	2800      	cmp	r0, #0
  2affce:	d03a      	beq.n	2b0046 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x12e>
  2affd0:	1c30      	adds	r0, r6, #0
  2affd2:	1c39      	adds	r1, r7, #0
  2affd4:	f7ce ecd2 	blx	27e97c <_stack+0x1fe97c>
  2affd8:	2800      	cmp	r0, #0
  2affda:	d034      	beq.n	2b0046 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x12e>
  2affdc:	9f00      	ldr	r7, [sp, #0]
  2affde:	2101      	movs	r1, #1
  2affe0:	420f      	tst	r7, r1
  2affe2:	d030      	beq.n	2b0046 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x12e>
  2affe4:	9a09      	ldr	r2, [sp, #36]
  2affe6:	9f0c      	ldr	r7, [sp, #48]
  2affe8:	9907      	ldr	r1, [sp, #28]
  2affea:	59d3      	ldr	r3, [r2, r7]
  2affec:	681b      	ldr	r3, [r3, #0]
  2affee:	4299      	cmp	r1, r3
  2afff0:	d100      	bne.n	2afff4 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0xdc>
  2afff2:	e11e      	b.n	2b0232 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x31a>
  2afff4:	2300      	movs	r3, #0
  2afff6:	469c      	mov	ip, r3
  2afff8:	1c18      	adds	r0, r3, #0
  2afffa:	1c1e      	adds	r6, r3, #0
  2afffc:	49a3      	ldr	r1, [pc, #652]	(2b028c <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x374>)
  2afffe:	9a09      	ldr	r2, [sp, #36]
  2b0000:	9f08      	ldr	r7, [sp, #32]
  2b0002:	5851      	ldr	r1, [r2, r1]
  2b0004:	3701      	adds	r7, #1
  2b0006:	9708      	str	r7, [sp, #32]
  2b0008:	6809      	ldr	r1, [r1, #0]
  2b000a:	9f07      	ldr	r7, [sp, #28]
  2b000c:	428f      	cmp	r7, r1
  2b000e:	d100      	bne.n	2b0012 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0xfa>
  2b0010:	e0fa      	b.n	2b0208 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x2f0>
  2b0012:	2200      	movs	r2, #0
  2b0014:	9214      	str	r2, [sp, #80]
  2b0016:	921c      	str	r2, [sp, #112]
  2b0018:	921d      	str	r2, [sp, #116]
  2b001a:	466f      	mov	r7, sp
  2b001c:	221c      	movs	r2, #28
  2b001e:	5dd7      	ldrb	r7, [r2, r7]
  2b0020:	a913      	add	r1, sp, #76
  2b0022:	2201      	movs	r2, #1
  2b0024:	700f      	strb	r7, [r1, #0]
  2b0026:	704a      	strb	r2, [r1, #1]
  2b0028:	9f03      	ldr	r7, [sp, #12]
  2b002a:	9a02      	ldr	r2, [sp, #8]
  2b002c:	61c8      	str	r0, [r1, #28]
  2b002e:	608f      	str	r7, [r1, #8]
  2b0030:	60ca      	str	r2, [r1, #12]
  2b0032:	4647      	mov	r7, r8
  2b0034:	4662      	mov	r2, ip
  2b0036:	804d      	strh	r5, [r1, #2]
  2b0038:	610f      	str	r7, [r1, #16]
  2b003a:	620e      	str	r6, [r1, #32]
  2b003c:	618a      	str	r2, [r1, #24]
  2b003e:	614b      	str	r3, [r1, #20]
  2b0040:	980d      	ldr	r0, [sp, #52]
  2b0042:	f7f5 ff45 	bl	2a5ed0 <_ZNSt6vectorI14SpawnPointInfo13GameAllocatorIS0_EE9push_backERKS0_>
  2b0046:	9f0a      	ldr	r7, [sp, #40]
  2b0048:	2306      	movs	r3, #6
  2b004a:	3503      	adds	r5, #3
  2b004c:	449a      	add	sl, r3
  2b004e:	1c2b      	adds	r3, r5, #0
  2b0050:	42af      	cmp	r7, r5
  2b0052:	d800      	bhi.n	2b0056 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x13e>
  2b0054:	e0e4      	b.n	2b0220 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x308>
  2b0056:	4649      	mov	r1, r9
  2b0058:	680a      	ldr	r2, [r1, #0]
  2b005a:	9f0b      	ldr	r7, [sp, #44]
  2b005c:	005b      	lsls	r3, r3, #1
  2b005e:	4659      	mov	r1, fp
  2b0060:	59d6      	ldr	r6, [r2, r7]
  2b0062:	6809      	ldr	r1, [r1, #0]
  2b0064:	5b9b      	ldrh	r3, [r3, r6]
  2b0066:	005f      	lsls	r7, r3, #1
  2b0068:	18ff      	adds	r7, r7, r3
  2b006a:	007f      	lsls	r7, r7, #1
  2b006c:	19cf      	adds	r7, r1, r7
  2b006e:	2202      	movs	r2, #2
  2b0070:	5eb8      	ldrsh	r0, [r7, r2]
  2b0072:	0080      	lsls	r0, r0, #2
  2b0074:	f7ce ee8c 	blx	27ed90 <_stack+0x1fed90>
  2b0078:	9006      	str	r0, [sp, #24]
  2b007a:	2304      	movs	r3, #4
  2b007c:	5ef8      	ldrsh	r0, [r7, r3]
  2b007e:	f7ce ee88 	blx	27ed90 <_stack+0x1fed90>
  2b0082:	4651      	mov	r1, sl
  2b0084:	9005      	str	r0, [sp, #20]
  2b0086:	5a73      	ldrh	r3, [r6, r1]
  2b0088:	4659      	mov	r1, fp
  2b008a:	4456      	add	r6, sl
  2b008c:	005a      	lsls	r2, r3, #1
  2b008e:	18d3      	adds	r3, r2, r3
  2b0090:	680a      	ldr	r2, [r1, #0]
  2b0092:	005b      	lsls	r3, r3, #1
  2b0094:	18d2      	adds	r2, r2, r3
  2b0096:	2302      	movs	r3, #2
  2b0098:	5ed0      	ldrsh	r0, [r2, r3]
  2b009a:	4690      	mov	r8, r2
  2b009c:	0080      	lsls	r0, r0, #2
  2b009e:	f7ce ee78 	blx	27ed90 <_stack+0x1fed90>
  2b00a2:	4641      	mov	r1, r8
  2b00a4:	9002      	str	r0, [sp, #8]
  2b00a6:	2204      	movs	r2, #4
  2b00a8:	5e88      	ldrsh	r0, [r1, r2]
  2b00aa:	f7ce ee72 	blx	27ed90 <_stack+0x1fed90>
  2b00ae:	9004      	str	r0, [sp, #16]
  2b00b0:	8873      	ldrh	r3, [r6, #2]
  2b00b2:	005e      	lsls	r6, r3, #1
  2b00b4:	18f6      	adds	r6, r6, r3
  2b00b6:	465b      	mov	r3, fp
  2b00b8:	681b      	ldr	r3, [r3, #0]
  2b00ba:	0076      	lsls	r6, r6, #1
  2b00bc:	199e      	adds	r6, r3, r6
  2b00be:	2102      	movs	r1, #2
  2b00c0:	5e70      	ldrsh	r0, [r6, r1]
  2b00c2:	0080      	lsls	r0, r0, #2
  2b00c4:	f7ce ee64 	blx	27ed90 <_stack+0x1fed90>
  2b00c8:	9001      	str	r0, [sp, #4]
  2b00ca:	2204      	movs	r2, #4
  2b00cc:	5eb0      	ldrsh	r0, [r6, r2]
  2b00ce:	f7ce ee60 	blx	27ed90 <_stack+0x1fed90>
  2b00d2:	9000      	str	r0, [sp, #0]
  2b00d4:	2300      	movs	r3, #0
  2b00d6:	5ef8      	ldrsh	r0, [r7, r3]
  2b00d8:	0080      	lsls	r0, r0, #2
  2b00da:	f7ce ee5a 	blx	27ed90 <_stack+0x1fed90>
  2b00de:	4641      	mov	r1, r8
  2b00e0:	1c07      	adds	r7, r0, #0
  2b00e2:	2200      	movs	r2, #0
  2b00e4:	5e88      	ldrsh	r0, [r1, r2]
  2b00e6:	0080      	lsls	r0, r0, #2
  2b00e8:	f7ce ee52 	blx	27ed90 <_stack+0x1fed90>
  2b00ec:	1c01      	adds	r1, r0, #0
  2b00ee:	1c38      	adds	r0, r7, #0
  2b00f0:	f7ce ef74 	blx	27efdc <_stack+0x1fefdc>
  2b00f4:	1c07      	adds	r7, r0, #0
  2b00f6:	2300      	movs	r3, #0
  2b00f8:	5ef0      	ldrsh	r0, [r6, r3]
  2b00fa:	0080      	lsls	r0, r0, #2
  2b00fc:	f7ce ee48 	blx	27ed90 <_stack+0x1fed90>
  2b0100:	1c01      	adds	r1, r0, #0
  2b0102:	1c38      	adds	r0, r7, #0
  2b0104:	f7ce ef6a 	blx	27efdc <_stack+0x1fefdc>
  2b0108:	4961      	ldr	r1, [pc, #388]	(2b0290 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x378>)
  2b010a:	f7cf e840 	blx	27f18c <_stack+0x1ff18c>
  2b010e:	9902      	ldr	r1, [sp, #8]
  2b0110:	9003      	str	r0, [sp, #12]
  2b0112:	9806      	ldr	r0, [sp, #24]
  2b0114:	f7ce ef62 	blx	27efdc <_stack+0x1fefdc>
  2b0118:	9901      	ldr	r1, [sp, #4]
  2b011a:	f7ce ef60 	blx	27efdc <_stack+0x1fefdc>
  2b011e:	495c      	ldr	r1, [pc, #368]	(2b0290 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x378>)
  2b0120:	f7cf e834 	blx	27f18c <_stack+0x1ff18c>
  2b0124:	9002      	str	r0, [sp, #8]
  2b0126:	9904      	ldr	r1, [sp, #16]
  2b0128:	9805      	ldr	r0, [sp, #20]
  2b012a:	f7ce ef58 	blx	27efdc <_stack+0x1fefdc>
  2b012e:	9900      	ldr	r1, [sp, #0]
  2b0130:	f7ce ef54 	blx	27efdc <_stack+0x1fefdc>
  2b0134:	4956      	ldr	r1, [pc, #344]	(2b0290 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x378>)
  2b0136:	f7cf e82a 	blx	27f18c <_stack+0x1ff18c>
  2b013a:	6966      	ldr	r6, [r4, #20]
  2b013c:	68a7      	ldr	r7, [r4, #8]
  2b013e:	4680      	mov	r8, r0
  2b0140:	4641      	mov	r1, r8
  2b0142:	1c30      	adds	r0, r6, #0
  2b0144:	9701      	str	r7, [sp, #4]
  2b0146:	f7ce ed4c 	blx	27ebe0 <_stack+0x1febe0>
  2b014a:	1c37      	adds	r7, r6, #0
  2b014c:	2800      	cmp	r0, #0
  2b014e:	d107      	bne.n	2b0160 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x248>
  2b0150:	9801      	ldr	r0, [sp, #4]
  2b0152:	4641      	mov	r1, r8
  2b0154:	f7ce eb70 	blx	27e838 <_stack+0x1fe838>
  2b0158:	9f01      	ldr	r7, [sp, #4]
  2b015a:	2800      	cmp	r0, #0
  2b015c:	d100      	bne.n	2b0160 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x248>
  2b015e:	4647      	mov	r7, r8
  2b0160:	9903      	ldr	r1, [sp, #12]
  2b0162:	6820      	ldr	r0, [r4, #0]
  2b0164:	f7ce ee32 	blx	27edcc <_stack+0x1fedcc>
  2b0168:	2100      	movs	r1, #0
  2b016a:	9100      	str	r1, [sp, #0]
  2b016c:	2800      	cmp	r0, #0
  2b016e:	d007      	beq.n	2b0180 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x268>
  2b0170:	68e0      	ldr	r0, [r4, #12]
  2b0172:	9903      	ldr	r1, [sp, #12]
  2b0174:	f7ce ec02 	blx	27e97c <_stack+0x1fe97c>
  2b0178:	2800      	cmp	r0, #0
  2b017a:	d001      	beq.n	2b0180 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x268>
  2b017c:	2301      	movs	r3, #1
  2b017e:	9300      	str	r3, [sp, #0]
  2b0180:	6860      	ldr	r0, [r4, #4]
  2b0182:	9902      	ldr	r1, [sp, #8]
  2b0184:	f7ce ee22 	blx	27edcc <_stack+0x1fedcc>
  2b0188:	2800      	cmp	r0, #0
  2b018a:	d000      	beq.n	2b018e <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x276>
  2b018c:	e70f      	b.n	2affae <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x96>
  2b018e:	2300      	movs	r3, #0
  2b0190:	9300      	str	r3, [sp, #0]
  2b0192:	e717      	b.n	2affc4 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0xac>
  2b0194:	9b09      	ldr	r3, [sp, #36]
  2b0196:	4e38      	ldr	r6, [pc, #224]	(2b0278 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x360>)
  2b0198:	199d      	adds	r5, r3, r6
  2b019a:	6b6b      	ldr	r3, [r5, #52]
  2b019c:	07df      	lsls	r7, r3, #31
  2b019e:	d406      	bmi.n	2b01ae <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x296>
  2b01a0:	1c2f      	adds	r7, r5, #0
  2b01a2:	3734      	adds	r7, #52
  2b01a4:	1c38      	adds	r0, r7, #0
  2b01a6:	f7ce ed34 	blx	27ec10 <_stack+0x1fec10>
  2b01aa:	2800      	cmp	r0, #0
  2b01ac:	d176      	bne.n	2b029c <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x384>
  2b01ae:	9909      	ldr	r1, [sp, #36]
  2b01b0:	2201      	movs	r2, #1
  2b01b2:	9210      	str	r2, [sp, #64]
  2b01b4:	198e      	adds	r6, r1, r6
  2b01b6:	3638      	adds	r6, #56
  2b01b8:	960f      	str	r6, [sp, #60]
  2b01ba:	e6d4      	b.n	2aff66 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x4e>
  2b01bc:	9b09      	ldr	r3, [sp, #36]
  2b01be:	4e2e      	ldr	r6, [pc, #184]	(2b0278 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x360>)
  2b01c0:	199d      	adds	r5, r3, r6
  2b01c2:	6beb      	ldr	r3, [r5, #60]
  2b01c4:	07df      	lsls	r7, r3, #31
  2b01c6:	d540      	bpl.n	2b024a <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x332>
  2b01c8:	9b09      	ldr	r3, [sp, #36]
  2b01ca:	2701      	movs	r7, #1
  2b01cc:	9710      	str	r7, [sp, #64]
  2b01ce:	199e      	adds	r6, r3, r6
  2b01d0:	3640      	adds	r6, #64
  2b01d2:	960f      	str	r6, [sp, #60]
  2b01d4:	e6c7      	b.n	2aff66 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x4e>
  2b01d6:	1c2f      	adds	r7, r5, #0
  2b01d8:	3728      	adds	r7, #40
  2b01da:	1c38      	adds	r0, r7, #0
  2b01dc:	f7ce ed18 	blx	27ec10 <_stack+0x1fec10>
  2b01e0:	2800      	cmp	r0, #0
  2b01e2:	d100      	bne.n	2b01e6 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x2ce>
  2b01e4:	e6b9      	b.n	2aff5a <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x42>
  2b01e6:	9909      	ldr	r1, [sp, #36]
  2b01e8:	4b2a      	ldr	r3, [pc, #168]	(2b0294 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x37c>)
  2b01ea:	1c38      	adds	r0, r7, #0
  2b01ec:	58cb      	ldr	r3, [r1, r3]
  2b01ee:	681b      	ldr	r3, [r3, #0]
  2b01f0:	62eb      	str	r3, [r5, #44]
  2b01f2:	4b26      	ldr	r3, [pc, #152]	(2b028c <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x374>)
  2b01f4:	58cb      	ldr	r3, [r1, r3]
  2b01f6:	681b      	ldr	r3, [r3, #0]
  2b01f8:	632b      	str	r3, [r5, #48]
  2b01fa:	f7ce ee2a 	blx	27ee50 <_stack+0x1fee50>
  2b01fe:	352c      	adds	r5, #44
  2b0200:	2202      	movs	r2, #2
  2b0202:	950f      	str	r5, [sp, #60]
  2b0204:	9210      	str	r2, [sp, #64]
  2b0206:	e6ae      	b.n	2aff66 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x4e>
  2b0208:	9908      	ldr	r1, [sp, #32]
  2b020a:	0789      	lsls	r1, r1, #30
  2b020c:	d100      	bne.n	2b0210 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x2f8>
  2b020e:	e700      	b.n	2b0012 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0xfa>
  2b0210:	9f0a      	ldr	r7, [sp, #40]
  2b0212:	2306      	movs	r3, #6
  2b0214:	3503      	adds	r5, #3
  2b0216:	449a      	add	sl, r3
  2b0218:	1c2b      	adds	r3, r5, #0
  2b021a:	42af      	cmp	r7, r5
  2b021c:	d900      	bls.n	2b0220 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x308>
  2b021e:	e71a      	b.n	2b0056 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x13e>
  2b0220:	990e      	ldr	r1, [sp, #56]
  2b0222:	9a10      	ldr	r2, [sp, #64]
  2b0224:	3101      	adds	r1, #1
  2b0226:	910e      	str	r1, [sp, #56]
  2b0228:	1c0b      	adds	r3, r1, #0
  2b022a:	428a      	cmp	r2, r1
  2b022c:	d900      	bls.n	2b0230 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x318>
  2b022e:	e6a2      	b.n	2aff76 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x5e>
  2b0230:	e686      	b.n	2aff40 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x28>
  2b0232:	ae1e      	add	r6, sp, #120
  2b0234:	1c30      	adds	r0, r6, #0
  2b0236:	1c2a      	adds	r2, r5, #0
  2b0238:	9907      	ldr	r1, [sp, #28]
  2b023a:	f7ff fd7d 	bl	2afd38 <_Z18GetRotationFromTriii>
  2b023e:	6872      	ldr	r2, [r6, #4]
  2b0240:	68b0      	ldr	r0, [r6, #8]
  2b0242:	9b1e      	ldr	r3, [sp, #120]
  2b0244:	4694      	mov	ip, r2
  2b0246:	68f6      	ldr	r6, [r6, #12]
  2b0248:	e6d8      	b.n	2afffc <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0xe4>
  2b024a:	1c2f      	adds	r7, r5, #0
  2b024c:	373c      	adds	r7, #60
  2b024e:	1c38      	adds	r0, r7, #0
  2b0250:	f7ce ecde 	blx	27ec10 <_stack+0x1fec10>
  2b0254:	2800      	cmp	r0, #0
  2b0256:	d0b7      	beq.n	2b01c8 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x2b0>
  2b0258:	9909      	ldr	r1, [sp, #36]
  2b025a:	4b0f      	ldr	r3, [pc, #60]	(2b0298 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x380>)
  2b025c:	1c38      	adds	r0, r7, #0
  2b025e:	58cb      	ldr	r3, [r1, r3]
  2b0260:	681b      	ldr	r3, [r3, #0]
  2b0262:	642b      	str	r3, [r5, #64]
  2b0264:	f7ce edf4 	blx	27ee50 <_stack+0x1fee50>
  2b0268:	3540      	adds	r5, #64
  2b026a:	2201      	movs	r2, #1
  2b026c:	950f      	str	r5, [sp, #60]
  2b026e:	9210      	str	r2, [sp, #64]
  2b0270:	e679      	b.n	2aff66 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x4e>
  2b0272:	46c0      	nop			(mov r8, r8)
  2b0274:	003c3c5a 	.word	0x003c3c5a
  2b0278:	0042dde0 	.word	0x0042dde0
  2b027c:	00001d8c 	.word	0x00001d8c
  2b0280:	00000f24 	.word	0x00000f24
  2b0284:	000024c4 	.word	0x000024c4
  2b0288:	0000250c 	.word	0x0000250c
  2b028c:	00000e70 	.word	0x00000e70
  2b0290:	3eaaaaab 	.word	0x3eaaaaab
  2b0294:	00001b2c 	.word	0x00001b2c
  2b0298:	000033a4 	.word	0x000033a4
  2b029c:	9909      	ldr	r1, [sp, #36]
  2b029e:	4b06      	ldr	r3, [pc, #24]	(2b02b8 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x3a0>)
  2b02a0:	1c38      	adds	r0, r7, #0
  2b02a2:	58cb      	ldr	r3, [r1, r3]
  2b02a4:	681b      	ldr	r3, [r3, #0]
  2b02a6:	63ab      	str	r3, [r5, #56]
  2b02a8:	f7ce edd2 	blx	27ee50 <_stack+0x1fee50>
  2b02ac:	3538      	adds	r5, #56
  2b02ae:	2201      	movs	r2, #1
  2b02b0:	950f      	str	r5, [sp, #60]
  2b02b2:	9210      	str	r2, [sp, #64]
  2b02b4:	e657      	b.n	2aff66 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE+0x4e>
  2b02b6:	46c0      	nop			(mov r8, r8)
  2b02b8:	00000f24 	.word	0x00000f24
