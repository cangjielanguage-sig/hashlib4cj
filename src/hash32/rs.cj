package hashlib4cj.hash32

import hashlib4cj.*

public class RS <: Hash & IHash32 & IBlockHash {
    // 常量定义
    private let B: UInt32 = 378551

    // 成员变量
    private var a: UInt32 = 63689
    private var currentHash: UInt32 = 0

    // 构造函数
    public init() {
        super(4, 1)
    }

    // 初始化方法
    public override func initialize(): Unit {
        currentHash = 0
        a = 63689
    }

    // 字节转换方法
    public override func transformBytes(bytes: Array<UInt8>, index: Int, length: Int): Unit {
        // 参数检查保留为注释
        // debug.assert(index >= 0 && length >= 0)
        // debug.assert(index + length <= bytes.size)
        var currentIndex = index
        for (i in index..(index + length)) {
            // 提升到64位运算
            let hashTemp = UInt64(currentHash) * UInt64(a) + UInt64(bytes[currentIndex])
            let aTemp = UInt64(a) * UInt64(B)

            // 截断为32位
            currentHash = UInt32(hashTemp & 0xFFFFFFFF)
            a = UInt32(aTemp & 0xFFFFFFFF)
            currentIndex += 1
        }
    }

    // 最终结果处理
    public override func transformFinal(): HashResult {
        return HashResult(currentHash)
    }
}
