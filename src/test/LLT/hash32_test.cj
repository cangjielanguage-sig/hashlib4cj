package hashlib4cj.test.LLT

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.*
import hashlib4cj.*

@Test
class Hash32Test <: HashesLLTBaseTest {
    @TestCase
    func test_hash32_ap(): Unit {
        testLLT(AP())
    }

    @TestCase
    func test_hash32_bernstein(): Unit {
        testLLT(Bernstein())
    }

    @TestCase
    func test_hash32_bkdr(): Unit {
        testLLT(BKDR())
    }

    @TestCase
    func test_hash32_dek(): Unit {
        testLLT(DEK())
    }

    @TestCase
    func test_hash32_djb(): Unit {
        testLLT(DJB())
    }

    @TestCase
    func test_hash32_elf(): Unit {
        testLLT(ELF())
    }

    @TestCase
    func test_hash32_fnv(): Unit {
        testLLT(FNV())
    }

    @TestCase
    func test_hash32_pjw(): Unit {
        testLLT(PJW())
    }

    @TestCase
    func test_hash32_rotating(): Unit {
        testLLT(Rotating())
    }

    @TestCase
    func test_hash32_rs(): Unit {
        testLLT(RS())
    }

    @TestCase
    func test_hash32_sdbm(): Unit {
        testLLT(SDBM())
    }

    @TestCase
    func test_hash32_shiftandxor(): Unit {
        testLLT(ShiftAndXor())
    }
    @TestCase
    func test_hash32_murmur2(): Unit {
        testLLT(Murmur2())
    }

    @TestCase
    func test_hash32_superfast(): Unit {
        testLLT(SuperFast())
    }
}
