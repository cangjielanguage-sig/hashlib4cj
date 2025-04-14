package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.checksum.Adler32
import hashlib4cj.checksum.crc_32.*
import hashlib4cj.checksum.crc_64.*

@Test
class CheckSumTest <: HashesBaseTest {
    @TestCase
    func test_checksum_alder_32(): Unit {
        testAll(Adler32())
    }

    @TestCase
    func test_checksum_crc_32_castagnoli(): Unit {
        testAll(CRC32CASTAGNOLI())
    }

    @TestCase
    func test_checksum_crc_32_koopman(): Unit {
        testAll(CRC32KOOPMAN())
    }

    @TestCase
    func test_checksum_crc_32_q(): Unit {
        testAll(CRC32Q())
    }

    @TestCase
    func test_checksum_crc_64_ecma(): Unit {
        testAll(CRC64ECMA())
    }

    @TestCase
    func test_checksum_crc_64_iso(): Unit {
        testAll(CRC64ISO())
    }
}