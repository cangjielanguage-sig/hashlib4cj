package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.*
import hashlib4cj.*


@Test
class Hash32Test <: HashesBaseTest {
    @TestCase
    func test_hash32_ap(): Unit {
        testAll(AP())
    }
    
    @TestCase
    func test_hash32_bernstein(): Unit {
        testAll(Bernstein())
    }

    @TestCase
    func test_hash32_bkdr(): Unit {
        testAll(BKDR())
    }

    @TestCase
    func test_hash32_dek(): Unit {
        testAll(DEK())
    }

    @TestCase
    func test_hash32_djb(): Unit {
        testAll(DJB())
    }

    @TestCase
    func test_hash32_elf(): Unit {
        testAll(ELF())
    }

    @TestCase
    func test_hash32_fnv(): Unit {
        testAll(FNV())
    }

    @TestCase
    func test_hash32_pjw(): Unit {
        testAll(PJW())
    }

    @TestCase
    func test_hash32_rotating(): Unit {
        testAll(Rotating())
    }

    @TestCase
    func test_hash32_rs(): Unit {
        testAll(RS())
    }

    @TestCase
    func test_hash32_sdbm(): Unit {
        testAll(SDBM())
    }

    @TestCase
    func test_hash32_shiftandxor(): Unit {
        testAll(ShiftAndXor())
    }
            @TestCase
    func test_hash32_murmur2(): Unit {
        testAll(Murmur2())
    }

    @TestCase
    func test_hash32_superfast(): Unit {
        testAll(SuperFast())
    }
}
