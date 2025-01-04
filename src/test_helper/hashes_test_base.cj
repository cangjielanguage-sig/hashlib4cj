package hashlib4cj.test_helper

import std.random.Random
import std.collection.ArrayList
import hashlib4cj.extendsions.RandomExtensions

public class HashesTestBase {
    protected let random: Random = Random()
    protected let creators: ArrayList<() -> Any> = ArrayList<() -> Any>()
    protected HashesTestBase() {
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
}
