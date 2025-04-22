package hashlib4cj.test.HLT

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.*
import hashlib4cj.*

@Test
class Hash32Test <: HashesHLTBaseTest {
    @TestCase
    func test_hash32_ap(): Unit {
        testHLT(AP())
    }

    @TestCase
    func test_hash32_bernstein(): Unit {
        testHLT(Bernstein())
    }

    @TestCase
    func test_hash32_bkdr(): Unit {
        testHLT(BKDR())
    }

    @TestCase
    func test_hash32_dek(): Unit {
        testHLT(DEK())
    }

    @TestCase
    func test_hash32_djb(): Unit {
        testHLT(DJB())
    }

    @TestCase
    func test_hash32_elf(): Unit {
        testHLT(ELF())
    }

    @TestCase
    func test_hash32_fnv(): Unit {
        testHLT(FNV())
    }

    @TestCase
    func test_hash32_pjw(): Unit {
        testHLT(PJW())
    }

    @TestCase
    func test_hash32_rotating(): Unit {
        testHLT(Rotating())
    }

    @TestCase
    func test_hash32_rs(): Unit {
        testHLT(RS())
    }

    @TestCase
    func test_hash32_sdbm(): Unit {
        testHLT(SDBM())
    }

    @TestCase
    func test_hash32_shiftandxor(): Unit {
        testHLT(ShiftAndXor())
    }
    @TestCase
    func test_hash32_murmur2(): Unit {
        testHLT(Murmur2())
    }

    @TestCase
    func test_hash32_superfast(): Unit {
        testHLT(SuperFast())
    }
}
