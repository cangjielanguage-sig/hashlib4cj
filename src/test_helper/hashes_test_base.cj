package hashlib4cj.test_helper

import hashlib4cj.*
import std.random.Random
import std.collection.ArrayList
import hashlib4cj.extendsions.RandomExtensions
import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.toolkit.*

public class HashesTestBase {
    protected let random: Random = Random()
    protected let creators: ArrayList<() -> Any> = ArrayList<() -> Any>()

    protected func initCreator(): Unit {
        creators.appendAll(
            ArrayList<() -> Any>(
                [
                    {=> Rune(random.nextUInt32())},
                    // Byte为内置类型 UInt8 的别名
                    {=> random.nextUInt8()},
                    {=> random.nextUInt16()},
                    {=> random.nextUInt32()},
                    {=> random.nextUInt64()},
                    {=> random.nextInt8()},
                    {=> random.nextInt16()},
                    {=> random.nextInt32()},
                    {=> random.nextInt64()},
                    {=> random.nextFloat32()},
                    {=> random.nextFloat16()},
                    {=> random.nextString(random.nextInt64(200))},
                    {=> random.nextRunes(random.nextInt64(200))},
                    {=> random.nextBytes(random.nextInt64(200))},
                    {=> random.nextUInt16s(random.nextInt64(200))},
                    {=> random.nextUInt32s(random.nextInt64(200))}
                ]
            )
        )
    }

    //考虑使用宏来构建一个可以自由使用的断言类?
    protected func testHashSize(hash: IHash): Unit {
        areEqual(hash.hashSize, hash.computeBytes(Array<Byte>(0, repeat: 0)).getBytes().size)
    }

    protected func testComputeforms(hash: IHash): Unit {
        for(creator in creators) {
            for(i in 1..10)
            {
                var data = creator()
                // var setData: Array<Byte> = Array<Byte>(1024, repeat: 0)
                let bytes = convertToBytes(data)
                var res1 = hash.computeAny(data)
                var res2 = hash.computeBytes(bytes)
                areEqual(res1, res2,"${hash.name} computeAny and computeBytes are not equal")
            }
        }
    }
}
