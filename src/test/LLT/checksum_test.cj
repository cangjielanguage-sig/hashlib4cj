package hashlib4cj.test.LLT

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.checksum.Adler32
import hashlib4cj.checksum.crc_32.*
import hashlib4cj.checksum.crc_64.*

@Test
class CheckSumTest <: HashesLLTBaseTest {
    @TestCase
    func test_checksum_alder_32(): Unit {
        testLLT(Adler32())
    }

    @TestCase
    func test_checksum_crc_32_castagnoli(): Unit {
        testLLT(CRC32CASTAGNOLI())
    }

    @TestCase
    func test_checksum_crc_32_koopman(): Unit {
        testLLT(CRC32KOOPMAN())
    }

    @TestCase
    func test_checksum_crc_32_q(): Unit {
        testLLT(CRC32Q())
    }

    @TestCase
    func test_checksum_crc_64_ecma(): Unit {
        testLLT(CRC64ECMA())
    }

    @TestCase
    func test_checksum_crc_64_iso(): Unit {
        testLLT(CRC64ISO())
    }
}