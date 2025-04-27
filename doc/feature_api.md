# Hashlib4cj

## 接口说明：

### 	`IHash`

其成员函数如下：

```cangjie
    func initialize(): Unit
    
    /*一次性哈希计算*/
    func computeAny(data: Any): HashResult
    func computeByte(data: Byte): HashResult
    func computeBool(data: Bool): HashResult
    func computeRune(data: Rune): HashResult
    func computeStringUTF8(data: String): HashResult
    func computeInt16(data: Int16): HashResult
    func computeInt32(data: Int32): HashResult
    func computeInt64(data: Int64): HashResult
    func computeUInt16(data: UInt16): HashResult
    func computeUInt32(data: UInt32): HashResult
    func computeUInt64(data: UInt64): HashResult
    func computeFloat32(data: Float32): HashResult
    func computeFloat64(data: Float64): HashResult
    func computeRunes(data: Array<Rune>): HashResult
    func computeBytes(data: Array<Byte>): HashResult
    func computeInt16s(data: Array<Int16>): HashResult
    func computeInt32s(data: Array<Int32>): HashResult
    func computeInt64s(data: Array<Int64>): HashResult
    func computeUInt16s(data: Array<UInt16>): HashResult
    func computeUInt32s(data: Array<UInt32>): HashResult
    func computeUInt64s(data: Array<UInt64>): HashResult
    func computeFloat32s(data: Array<Float32>): HashResult
    func computeFloat64s(data: Array<Float64>): HashResult
    func computeStream(data: IOStream, length!: Int64): HashResult
    func computeFile(fileName: String, from: Int64, length: Int64): HashResult
    func computeFileFromPath(fileName: Path, from: Int64, length: Int64): HashResult
    
    /*增量哈希计算*/
    /*结束计算，返回计算的结果*/
    func transformFinal(): HashResult
    func transformBytes(data: Array<Byte>): Unit
    func transformBytes(data: Array<Byte>, index: Int64): Unit
    func transformBytes(data: Array<Byte>, index: Int64, length: Int64): Unit
    func transformAny(data: Any): Unit
    func transformByte(data: Byte): Unit
    func transformBool(data: Bool): Unit
    func transformRune(data: Rune): Unit
    func transformStringUTF8(data: String): Unit
    func transformInt16(data: Int16): Unit
    func transformInt32(data: Int32): Unit
    func transformInt64(data: Int64): Unit
    func transformUInt16(data: UInt16): Unit
    func transformUInt32(data: UInt32): Unit
    func transformUInt64(data: UInt64): Unit
    func transformFloat32(data: Float32): Unit
    func transformFloat64(data: Float64): Unit
    func transformRunes(data: Array<Rune>): Unit
    func transformInt16Array(data: Array<Int16>): Unit
    func transformInt32s(data: Array<Int32>): Unit
    func transformInt64s(data: Array<Int64>): Unit
    func transformUInt16s(data: Array<UInt16>): Unit
    func transformUInt32s(data: Array<UInt32>): Unit
    func transformUInt64s(data: Array<UInt64>): Unit
    func transformFloat32s(data: Array<Float32>): Unit
    func transformFloat64s(data: Array<Float64>): Unit
    func transformStream(data: IOStream, length!: Int64): Unit
    func transformFile(fileName: String, from: Int64, length: Int64): Unit
    func transformFile(fileName: Path, from: Int64, length: Int64): Unit
```

## 类：

### `HashResult`

对多种类型的输入和输出提供支持：

```cangjie
    public init(data: UInt32)
    public init(data: Int32)
    public init(data: UInt64)
    public init(data: Int64)
    public init(data: Array<Byte>)
    /*多种输出*/
    public func getBytes(): Array<Byte>
    public func getUInt32(): UInt32
    public func getInt32(): Int32
    public func getUInt64(): UInt64
    public func getInt64(): Int64
    public func toString(): String
    public func equals(other: HashResult): Bool
    public operator func ==(rhs: HashResult): Bool
    public func clone(): HashResult
    public func getHashCode(): Int64
```