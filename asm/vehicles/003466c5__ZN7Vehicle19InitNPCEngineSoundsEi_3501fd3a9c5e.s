/* _ZN7Vehicle19InitNPCEngineSoundsEi
 * Vehicle::InitNPCEngineSounds(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69539
 * Address: 0x003466c5  Size: 0xe0
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69539
 * Status: analysis listing
 */

003466c4 <_ZN7Vehicle19InitNPCEngineSoundsEi>:
  3466c4:	4b35      	ldr	r3, [pc, #212]	(34679c <_ZN7Vehicle19InitNPCEngineSoundsEi+0xd8>)
  3466c6:	447b      	add	r3, pc
  3466c8:	290d      	cmp	r1, #13
  3466ca:	d80b      	bhi.n	3466e4 <_ZN7Vehicle19InitNPCEngineSoundsEi+0x20>
  3466cc:	4a34      	ldr	r2, [pc, #208]	(3467a0 <_ZN7Vehicle19InitNPCEngineSoundsEi+0xdc>)
  3466ce:	0089      	lsls	r1, r1, #2
  3466d0:	189b      	adds	r3, r3, r2
  3466d2:	585a      	ldr	r2, [r3, r1]
  3466d4:	18d3      	adds	r3, r2, r3
  3466d6:	469f      	mov	pc, r3
  3466d8:	2297      	movs	r2, #151
  3466da:	23cc      	movs	r3, #204
  3466dc:	50c2      	str	r2, [r0, r3]
  3466de:	2298      	movs	r2, #152
  3466e0:	23d0      	movs	r3, #208
  3466e2:	50c2      	str	r2, [r0, r3]
  3466e4:	4770      	bx	lr
  3466e6:	227f      	movs	r2, #127
  3466e8:	23cc      	movs	r3, #204
  3466ea:	50c2      	str	r2, [r0, r3]
  3466ec:	2280      	movs	r2, #128
  3466ee:	23d0      	movs	r3, #208
  3466f0:	50c2      	str	r2, [r0, r3]
  3466f2:	e7f7      	b.n	3466e4 <_ZN7Vehicle19InitNPCEngineSoundsEi+0x20>
  3466f4:	227d      	movs	r2, #125
  3466f6:	23cc      	movs	r3, #204
  3466f8:	50c2      	str	r2, [r0, r3]
  3466fa:	227e      	movs	r2, #126
  3466fc:	23d0      	movs	r3, #208
  3466fe:	50c2      	str	r2, [r0, r3]
  346700:	e7f0      	b.n	3466e4 <_ZN7Vehicle19InitNPCEngineSoundsEi+0x20>
  346702:	22a3      	movs	r2, #163
  346704:	23cc      	movs	r3, #204
  346706:	50c2      	str	r2, [r0, r3]
  346708:	22a4      	movs	r2, #164
  34670a:	23d0      	movs	r3, #208
  34670c:	50c2      	str	r2, [r0, r3]
  34670e:	e7e9      	b.n	3466e4 <_ZN7Vehicle19InitNPCEngineSoundsEi+0x20>
  346710:	22a1      	movs	r2, #161
  346712:	23cc      	movs	r3, #204
  346714:	50c2      	str	r2, [r0, r3]
  346716:	22a2      	movs	r2, #162
  346718:	23d0      	movs	r3, #208
  34671a:	50c2      	str	r2, [r0, r3]
  34671c:	e7e2      	b.n	3466e4 <_ZN7Vehicle19InitNPCEngineSoundsEi+0x20>
  34671e:	22a5      	movs	r2, #165
  346720:	23cc      	movs	r3, #204
  346722:	50c2      	str	r2, [r0, r3]
  346724:	22a6      	movs	r2, #166
  346726:	23d0      	movs	r3, #208
  346728:	50c2      	str	r2, [r0, r3]
  34672a:	e7db      	b.n	3466e4 <_ZN7Vehicle19InitNPCEngineSoundsEi+0x20>
  34672c:	228d      	movs	r2, #141
  34672e:	23cc      	movs	r3, #204
  346730:	50c2      	str	r2, [r0, r3]
  346732:	228e      	movs	r2, #142
  346734:	23d0      	movs	r3, #208
  346736:	50c2      	str	r2, [r0, r3]
  346738:	e7d4      	b.n	3466e4 <_ZN7Vehicle19InitNPCEngineSoundsEi+0x20>
  34673a:	229b      	movs	r2, #155
  34673c:	23cc      	movs	r3, #204
  34673e:	50c2      	str	r2, [r0, r3]
  346740:	229c      	movs	r2, #156
  346742:	23d0      	movs	r3, #208
  346744:	50c2      	str	r2, [r0, r3]
  346746:	e7cd      	b.n	3466e4 <_ZN7Vehicle19InitNPCEngineSoundsEi+0x20>
  346748:	229d      	movs	r2, #157
  34674a:	23cc      	movs	r3, #204
  34674c:	50c2      	str	r2, [r0, r3]
  34674e:	229e      	movs	r2, #158
  346750:	23d0      	movs	r3, #208
  346752:	50c2      	str	r2, [r0, r3]
  346754:	e7c6      	b.n	3466e4 <_ZN7Vehicle19InitNPCEngineSoundsEi+0x20>
  346756:	228f      	movs	r2, #143
  346758:	23cc      	movs	r3, #204
  34675a:	50c2      	str	r2, [r0, r3]
  34675c:	2290      	movs	r2, #144
  34675e:	23d0      	movs	r3, #208
  346760:	50c2      	str	r2, [r0, r3]
  346762:	e7bf      	b.n	3466e4 <_ZN7Vehicle19InitNPCEngineSoundsEi+0x20>
  346764:	2281      	movs	r2, #129
  346766:	23cc      	movs	r3, #204
  346768:	50c2      	str	r2, [r0, r3]
  34676a:	2282      	movs	r2, #130
  34676c:	23d0      	movs	r3, #208
  34676e:	50c2      	str	r2, [r0, r3]
  346770:	e7b8      	b.n	3466e4 <_ZN7Vehicle19InitNPCEngineSoundsEi+0x20>
  346772:	2285      	movs	r2, #133
  346774:	23cc      	movs	r3, #204
  346776:	50c2      	str	r2, [r0, r3]
  346778:	2286      	movs	r2, #134
  34677a:	23d0      	movs	r3, #208
  34677c:	50c2      	str	r2, [r0, r3]
  34677e:	e7b1      	b.n	3466e4 <_ZN7Vehicle19InitNPCEngineSoundsEi+0x20>
  346780:	2283      	movs	r2, #131
  346782:	23cc      	movs	r3, #204
  346784:	50c2      	str	r2, [r0, r3]
  346786:	2284      	movs	r2, #132
  346788:	23d0      	movs	r3, #208
  34678a:	50c2      	str	r2, [r0, r3]
  34678c:	e7aa      	b.n	3466e4 <_ZN7Vehicle19InitNPCEngineSoundsEi+0x20>
  34678e:	2299      	movs	r2, #153
  346790:	23cc      	movs	r3, #204
  346792:	50c2      	str	r2, [r0, r3]
  346794:	229a      	movs	r2, #154
  346796:	23d0      	movs	r3, #208
  346798:	50c2      	str	r2, [r0, r3]
  34679a:	e7a3      	b.n	3466e4 <_ZN7Vehicle19InitNPCEngineSoundsEi+0x20>
  34679c:	0032d4be 	.word	0x0032d4be
  3467a0:	fff4e90c 	.word	0xfff4e90c
