package hashlib4cj.test.HLT

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.checksum.Adler32
import hashlib4cj.checksum.crc_32.*
import hashlib4cj.checksum.crc_64.*

@Test
class CheckSumTest <: HashesHLTBaseTest {
    @TestCase
    func test_checksum_alder_32(): Unit {
        testHLT(Adler32())
    }

    @TestCase
    func test_checksum_crc_32_castagnoli(): Unit {
        testHLT(CRC32CASTAGNOLI())
    }

    @TestCase
    func test_checksum_crc_32_ieee(): Unit {
        testHLT(CRC32IEEE())
    }

    @TestCase
    func test_checksum_crc_32_koopman(): Unit {
        testHLT(CRC32KOOPMAN())
    }

    @TestCase
    func test_checksum_crc_32_q(): Unit {
        testHLT(CRC32Q())
    }

    @TestCase
    func test_checksum_crc_64_ecma(): Unit {
        testHLT(CRC64ECMA())
    }

    @TestCase
    func test_checksum_crc_64_iso(): Unit {
        testHLT(CRC64ISO())
    }
}