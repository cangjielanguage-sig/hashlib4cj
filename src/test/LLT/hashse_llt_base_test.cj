package hashlib4cj.test.LLT

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.*
import hashlib4cj.test_helper.*
import std.random.Random
import std.collection.ArrayList
import hashlib4cj.extensions.*
import hashlib4cj.toolkit.*
import std.io.*
import std.fs.*
import std.reflect.*
import encoding.hex.*

@TestTemplate
public abstract class HashesLLTBaseTest {
    protected let random: Random = Random()
    protected let creators: ArrayList<() -> Any> = ArrayList<() -> Any>()

    @BeforeAll
    protected func initCreator(): Unit {
        creators.add(
            all: ArrayList<() -> Any>(
                [
                    {=> random.nextRune()},
                    {=> random.nextUInt8()},
                    {=> random.nextUInt16()},
                    {=> random.nextUInt32()},
                    {=> random.nextUInt64()},
                    {=> random.nextInt8()},
                    {=> random.nextInt16()},
                    {=> random.nextInt32()},
                    {=> random.nextInt64()},
                    {=> random.nextFloat32()},
                    {=> random.nextString(random.nextInt64(200))},
                    {=> random.nextRunes(random.nextInt64(200))},
                    {=> random.nextBytes(random.nextInt64(200))},
                    {=> random.nextUInt16s(random.nextInt64(200))},
                    {=> random.nextUInt32s(random.nextInt64(200))}
                ]
            )
        )
    }

    public func testLLT(hash: IHash): Unit {
        // testHashSize(hash)
        // testInitialization(hash)
        // testComputeforms(hash)
        // testHashResult(hash)
        // testFastHash32(hash)
        // testKey(hash)
    }

    protected func testHashSize(hash: IHash): Unit {
        @Expect(hash.hashSize, hash.computeBytes(Array<Byte>(0, repeat: 0)).getBytes().size)
    }

    protected func testInitialization(iHash: IHash) {
        let hash = (iHash as Hash).getOrThrow()
        for (i in 0..(hash.blockSize * 3 + 1)) {
            let hash2 = (ClassTypeInfo.of(hash).construct([]) as Hash).getOrThrow()
            let v: Array<Byte> = random.nextBytes(i)

            let h1: HashResult = hash.computeBytes(v)
            let h2: HashResult = hash2.computeBytes(v)
            @Expect(h1,h2)
        }

        hash.transformByte(0x55)
        let r1: HashResult = hash.computeBytes([0x55, 0x55])

        hash.transformByte(0x55)
        hash.initialize()
        let r2: HashResult = hash.computeBytes([0x55, 0x55])

        hash.computeBytes([0x55, 0x55])
        hash.transformByte(0x55)
        hash.transformByte(0x55)
        let r3: HashResult = hash.transformFinal()

        hash.computeBytes([0x55, 0x55])
        hash.initialize()
        hash.transformByte(0x55)
        hash.transformByte(0x55)
        let r4: HashResult = hash.transformFinal()

        hash.transformByte(0x55)
        hash.initialize()
        hash.transformByte(0x55)
        hash.transformByte(0x55)
        let r5: HashResult = hash.transformFinal()

        @Expect(r1, r2)
        @Expect(r2, r3)
        @Expect(r3, r4)
        @Expect(r4, r5)

        hash.initialize()
        let r6: HashResult = hash.transformFinal()
        let r7: HashResult = hash.transformFinal()
        hash.computeBytes([0x55, 0x55])
        let r8: HashResult = hash.transformFinal()

        let hash3 = (ClassTypeInfo.of(hash).construct([]) as Hash).getOrThrow()
        let r9: HashResult = hash3.transformFinal()

        @Expect(r6, r7)
        @Expect(r7, r8)
        @Expect(r9, r9)

        hash.initialize()
        hash.transformByte(0x55)
        let h1: HashResult = hash.transformFinal()
        hash.initialize()
        hash.transformByte(0x55)
        hash.computeBytes([0x55, 0x55])
        hash.transformByte(0x55)
        let h2: HashResult = hash.transformFinal()

        @Expect(h1, h2)

        hash.initialize()
        hash.transformByte(0x55)
        let h3: HashResult = hash.transformFinal()
        hash.initialize()
        hash.transformByte(0x55)
        hash.computeBytes([0x55, 0x55])
        hash.transformByte(0xA3)
        let h4: HashResult = hash.transformFinal()
        @Expect(h3 != h4)
        if (hash is IFastHash32) {
            let fastHash: IFastHash32 = (hash as IFastHash32).getOrThrow()
            let fastList: ArrayList<() -> Unit> = ArrayList<() -> Unit>(
                [
                    {=> fastHash.computeByteFast(55)},
                    {=> fastHash.computeBytesFast([0x55, 0x55])},
                    {=> fastHash.computeRuneFast(r'c')},
                    {=> fastHash.computeRunesFast([r'c', r'c'])},
                    {=> fastHash.computeFloat64Fast(3.456489566e156)},
                    {=> fastHash.computeFloat64sFast([3.456489566e156, 3.456489566e156])},
                    {=> fastHash.computeFloat32Fast(3.45698986e16)},
                    {=> fastHash.computeFloat32sFast([3.45698986e16, 3.45698986e16])},
                    {=> fastHash.computeInt32Fast(1234567456)},
                    {=> fastHash.computeInt32sFast([1234567456, 1234567456])},
                    {=> fastHash.computeInt64Fast(7632345678765765765)},
                    {=> fastHash.computeInt64sFast([7632345678765765765, 7632345678765765765])},
                    {=> fastHash.computeInt16Fast(22345)},
                    {=> fastHash.computeInt16sFast([22345, 22345])},
                    {=> fastHash.computeStringFast("test")},
                    {=> fastHash.computeUInt32Fast(3234567456)},
                    {=> fastHash.computeUInt32sFast([3234567456, 3234567456])},
                    {=> fastHash.computeUInt64Fast(9632345678765765765)},
                    {=> fastHash.computeUInt64sFast([9632345678765765765, 9632345678765765765])},
                    {=> fastHash.computeUInt16Fast(42345)},
                    {=> fastHash.computeUInt16sFast([42345, 42345])}
                ]
            )
            for (fast in fastList) {
                hash.initialize()
                hash.transformByte(0x55)
                let h1: HashResult = hash.transformFinal()
                hash.initialize()
                hash.transformByte(0x55)
                fast()
                hash.transformByte(0xA3)
                let h2: HashResult = hash.transformFinal()

                @Expect(h1 != h2)
            }
        }
    }

    protected func testComputeforms(hash: IHash): Unit {
        for (creator in creators) {
            for (i in 1..10) {
                var data = creator()
                let bytes = convertToBytes(data)
                var res1 = hash.computeAny(data)
                var res2 = hash.computeBytes(bytes)
                areEqual(res1, res2, "${hash.name} computeAny and computeBytes are not equal")
                @Expect(res1, res2)
            }
        }
    }

    protected func testHashResult(hash: IHash): Unit {
        hash.initialize()
        hash.transformBytes(random.nextBytes(64))
        let res1: HashResult = hash.transformFinal().clone()
        let res2 = res1.getBytes().clone()
        let res3: HashResult = hash.computeBytes(random.nextBytes(64))
        let res4 = res3.getBytes().clone()
        @Expect(random.nextBytes(64)!=random.nextBytes(64))
        @Expect(res1.getBytes()!=res3.getBytes())
        @Expect(res1.getBytes(), res2)
        @Expect(res3.getBytes(), res4)
        @Expect(res1!=res3)
        @Expect(res2!=res4)
        @Expect(res1.getBytes()!=res4)
    }

    private func createDataList(): (ArrayList<Any>, Array<Byte>) {
        let anys: ArrayList<Any> = ArrayList<Any>()
        for (creator in creators) {
            anys.add(creator())
        }

        let bytes = ArrayList<Array<Byte>>()
        for (tempAny in anys) {
            bytes.add(convertToBytes(tempAny))
        }

        var length = 0
        for (array in bytes) {
            length += array.size
        }

        var bytesArray = Array<Byte>(length, repeat: 0)
        var dstStart = 0
        for (array in bytes) {
            array.copyTo(bytesArray, 0, dstStart, array.size)
            dstStart += array.size
        }
        return (anys, bytesArray)
    }

    public func testKey(hash: IHash): Unit {
        ifSome(
            hash as IHashWithKey,
            {
                keyedHash =>
                let keyLength = match (keyedHash.keyLength) {
                    case Some(value) => value
                    case None => 251
                }
                let key: Array<Byte> = random.nextBytes(keyLength)
                key[0] = 11

                keyedHash.key = key
                @Expect(key, keyedHash.key)

                keyedHash.key[0] = 12
                @Expect(key, keyedHash.key)

                key[0] = 12
                @Expect(key!=keyedHash.key)

                key[0] = 11
                @Expect(key, keyedHash.key)

                keyedHash.initialize()
                @Expect(key, keyedHash.key)

                keyedHash.computeByte(56)
                @Expect(key, keyedHash.key)

                keyedHash.computeBytes(key)
                @Expect(key, keyedHash.key)

                keyedHash.initialize()
                keyedHash.transformBytes(key)
                keyedHash.transformFinal()
                @Expect(key, keyedHash.key)

                keyedHash.initialize()
                keyedHash.transformBytes(key)
                keyedHash.transformBytes(key)
                let res1 = keyedHash.transformFinal()

                keyedHash.initialize()
                keyedHash.transformBytes(key)
                key[0] = 12
                keyedHash.key = key
                key[0] = 11
                keyedHash.transformBytes(key)
                let res2 = keyedHash.transformFinal()
                // areEqual(res1, res2, "${hash.name} computeAny and computeBytes are not equal")
                @Expect(res1, res2)
            }
        )
    }

    public func testFastHash32(hash: IHash): Unit {
        ifSome(
            hash as IFastHash32,
            {
                fastHash => for (i in 0..10) {
                    var data1: Array<Byte> = random.nextBytes(
                        match (i) {
                            case 0 => 0
                            case _ => Int64(random.nextUInt32() % 200)
                        })
                    let res1 = fastHash.computeBytesFast(data1)
                    let res2 = hash.computeBytes(data1)
                    @Expect(res1, res2.getInt32())

                    let data2 = random.nextUInt32()
                    let res3 = fastHash.computeUInt32Fast(data2)
                    let res4 = hash.computeUInt32(data2)
                    @Expect(res3, res4.getInt32())

                    let data3 = random.nextUInt8()
                    let res5 = fastHash.computeByteFast(data3)
                    let res6 = hash.computeByte(data3)
                    @Expect(res5, res6.getInt32())

                    let data4 = random.nextInt32()
                    let res7 = fastHash.computeInt32Fast(data4)
                    let res8 = hash.computeInt32(data4)
                    @Expect(res7, res8.getInt32())

                    let data5 = random.nextFloat64()
                    let res9 = fastHash.computeFloat64Fast(data5)
                    let res10 = hash.computeFloat64(data5)
                    @Expect(res9, res10.getInt32())

                    let data6 = random.nextInt64()
                    let res11 = fastHash.computeInt64Fast(data6)
                    let res12 = hash.computeInt64(data6)
                    @Expect(res11, res12.getInt32())

                    func testArray<T>(gen: (Int) -> Array<T>, fast: (Array<T>) -> Int32,
                        normal: (Array<T>) -> HashResult) {
                        let arr = gen(match (i) {
                            case 0 => 0
                            case _ => Int64(random.nextUInt32() % 200)
                        })

                        @Expect(fast(arr), normal(arr).getInt32())
                    }

                    testArray(
                        random.nextUInt32s,
                        fastHash.computeUInt32sFast,
                        hash.computeUInt32s
                    )

                    testArray(
                        random.nextFloat32s,
                        fastHash.computeFloat32sFast,
                        hash.computeFloat32s
                    )

                    let strData = random.nextString(match (i) {
                        case 0 => 0
                        case _ => Int64(random.nextUInt32() % 200)
                    })
                    let res13 = fastHash.computeStringFast(strData)
                    let res14 = hash.computeStringUTF8(strData)
                    @Expect(res13, res14.getInt32())

                    let runeData = random.nextRune()
                    let res15 = fastHash.computeRuneFast(runeData)
                    let res16 = hash.computeRune(runeData)
                    @Expect(res15, res16.getInt32())
                }
            }
        )
    }
}
