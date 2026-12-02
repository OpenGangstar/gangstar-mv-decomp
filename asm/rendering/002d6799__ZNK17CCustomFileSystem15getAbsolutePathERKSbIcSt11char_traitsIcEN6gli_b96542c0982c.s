/* _ZNK17CCustomFileSystem15getAbsolutePathERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE
 * CCustomFileSystem::getAbsolutePath(std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> > const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62787
 * Address: 0x002d6799  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomFileSystem
 * Source file candidate: CCustomFileSystem.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62787
 * Status: analysis listing
 */

002d6798 <_ZNK17CCustomFileSystem15getAbsolutePathERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE>:
  2d6798:	b510      	push	{r4, lr}
  2d679a:	6951      	ldr	r1, [r2, #20]
  2d679c:	1c13      	adds	r3, r2, #0
  2d679e:	3310      	adds	r3, #16
  2d67a0:	b082      	sub	sp, #8
  2d67a2:	1c04      	adds	r4, r0, #0
  2d67a4:	4299      	cmp	r1, r3
  2d67a6:	d000      	beq.n	2d67aa <_ZNK17CCustomFileSystem15getAbsolutePathERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x12>
  2d67a8:	6812      	ldr	r2, [r2, #0]
  2d67aa:	1c11      	adds	r1, r2, #0
  2d67ac:	1c20      	adds	r0, r4, #0
  2d67ae:	aa01      	add	r2, sp, #4
  2d67b0:	f7b2 f982 	bl	288ab8 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEEC1EPKcRKS6_>
  2d67b4:	b002      	add	sp, #8
  2d67b6:	1c20      	adds	r0, r4, #0
  2d67b8:	bd10      	pop	{r4, pc}
