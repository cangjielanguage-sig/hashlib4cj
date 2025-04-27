<div align="center">
<h1>hashlib4cj</h1>
</div>
<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v1.0.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.58.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-98.9%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/state-孵化/毕业-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/domain-Crypto-brightgreen" style="display: inline-block;" />
</p>

## 介绍

**hashlib4cj** 是一个专注于哈希算法与数据完整性校验的开源库，提供 **80+ 种哈希函数**实现，涵盖加密级哈希、非加密哈希、校验和等场景。

### 项目特性

- #### **多类型哈希支持**
  
  - **加密哈希**：
    - **SHA-3系列**：
      - **核心算法**：Keccak（224/256/384/512位）、BLAKE（224/256/384/512位）、Grøstl（224/256/384/512位）、JH（224/256/384/512位）、Shabal（224/256/384/512位）、CubeHash（224/256/384/512位）
      - **NIST决赛候选算法**：Blue Midnight Wish（256/512位）、ECHO（224/256/384/512位）、Luffa（224/256/384/512位）、SIMD（256/512位）、Hamsi（224/256/384/512位）
    - **RIPEMD家族**：RIPEMD-128、RIPEMD-160、RIPEMD-256、RIPEMD-320
    - **GOST系列**：GOST R 34.11-94（256位）
    - **其他经典算法**：
      - Whirlpool（512位）
      - Tiger（128/160/192位）与Tiger2（128/160/192位），支持3轮或4轮变种
      - HAS-160（160位）
      - Panama（256位）
      - RadioGatun（32/64位）
      - Snefru（128/256位，支持4轮或8轮变种）
  - **非加密哈希**：
    - **高性能哈希**：
      - MurmurHash3（128位）
      - SipHash（64位）
    - **轻量级哈希**：
      - 32位系列：AP、Bernstein、BKDR、DEK、DJB、ELF、FNV-1/FNV-1a、PJW、Rotating、RS、SDBM、SuperFast、Shift-and-Xor
      - 64位系列：FNV-64、FNV-1a-64、Murmur2-64
  - **校验和**：
    - **Adler-32**：标准Adler-32校验和
    - **CRC系列**：
      - CRC-32（IEEE、Castagnoli、Koopman、Q等多项式变种）
      - CRC-64（ECMA、ISO等多项式变种）

### 项目计划

计划于2025年5月1日完成

## 项目架构

### 源码目录

```shell
.
├── README.md
├── src
│   ├── blockhash.cj
│   ├── checksum
│   │   ├── adler32.cj
│   │   ├── crc_32
│   │   │   ├── crc.cj
│   │   │   ├── crc_32_castagnoli.cj
│   │   │   ├── crc_32_koopman.cj
│   │   │   ├── crc_32_polynomials.cj
│   │   │   ├── crc_32_ieee.cj
│   │   │   └── ctc_32_q.cj
│   │   └── crc_64
│   │       ├── crc_64.cj
│   │       ├── crc_64_ecma.cj
│   │       ├── crc_64_iso.cj
│   │       └── crc_64_polynomials.cj
│   ├── crypto
│   │   ├── gost.cj
│   │   ├── has160.cj
│   │   ├── panama.cj
│   │   ├── radio_gatun32.cj
│   │   ├── radio_gatun64.cj
│   │   ├── ripemd
│   │   │   ├── md_base.cj
│   │   │   ├── ripemd.cj
│   │   │   ├── ripemd_128.cj
│   │   │   ├── ripemd_160.cj
│   │   │   ├── ripemd_256.cj
│   │   │   └── ripemd_320.cj
│   │   ├── sha3
│   │   │   ├── blake
│   │   │   │   ├── blake_224.cj
│   │   │   │   ├── blake_256.cj
│   │   │   │   ├── blake_256_base.cj
│   │   │   │   ├── blake_384.cj
│   │   │   │   ├── blake_512.cj
│   │   │   │   ├── blake_512_base.cj
│   │   │   │   └── blake_base.cj
│   │   │   ├── blue_midnight_wish
│   │   │   │   ├── blue_midnight_wish_224.cj
│   │   │   │   ├── blue_midnight_wish_256.cj
│   │   │   │   ├── blue_midnight_wish_256_base.cj
│   │   │   │   ├── blue_midnight_wish_384.cj
│   │   │   │   ├── blue_midnight_wish_512.cj
│   │   │   │   ├── blue_midnight_wish_512_base.cj
│   │   │   │   └── blue_midnight_wish_base.cj
│   │   │   ├── cube_hash
│   │   │   │   ├── cube_hash_224.cj
│   │   │   │   ├── cube_hash_256.cj
│   │   │   │   ├── cube_hash_384.cj
│   │   │   │   ├── cube_hash_512.cj
│   │   │   │   └── cube_hash_base.cj
│   │   │   ├── echo
│	│	│	│	├── echo_224.cj
│   │   │   │   ├── echo_256.cj
│	│	│	│	├── echo_384.cj
│   │   │   │   ├── echo_512.cj
│   │   │   │   └── echo_base.cj
│   │   │   ├── groestl
│   │   │   │   ├── groestl_224.cj
│   │   │   │   ├── groestl_256.cj
│   │   │   │   ├── groestl_256_base_.cj
│   │   │   │   ├── groestl_384.cj
│   │   │   │   ├── groestl_512.cj
│   │   │   │   ├── groestl_512_base.cj
│   │   │   │   └── groestl_base.cj
│   │   │   ├── hamsi
│   │   │   │   ├── hamsi_224.cj
│   │   │   │   ├── hamsi_256.cj
│   │   │   │   ├── hamsi_256base.cj
│   │   │   │   ├── hamsi_384.cj
│   │   │   │   ├── hamsi_512.cj
│   │   │   │   ├── hamsi_512base.cj
│   │   │   │   └── hamsi_base.cj
│   │   │   ├── jh
│   │   │   │   ├── jh_224.cj
│   │   │   │   ├── jh_256.cj
│   │   │   │   ├── jh_384.cj
│   │   │   │   ├── jh_512.cj
│   │   │   │   └── jh_base.cj
│   │   │   ├── keccak
│   │   │   │   ├── keccak_224.cj
│   │   │   │   ├── keccak_256.cj
│   │   │   │   ├── keccak_384.cj
│   │   │   │   ├── keccak_512.cj
│   │   │   │   └── keccak_base.cj
│   │   │   ├── luffa
│   │   │   │   ├── luffa_224.cj
│   │   │   │   ├── luffa_256.cj
│   │   │   │   ├── luffa_384.cj
│   │   │   │   ├── luffa_512.cj
│   │   │   │   └── luffa_base.cj
│   │   │   ├── package.cj
│   │   │   ├── shabal
│   │   │   │   ├── shabalBase.cj
│   │   │   │   ├── shabal_224.cj
│   │   │   │   ├── shabal_256.cj
│   │   │   │   ├── shabal_384.cj
│   │   │   │   └── shabal_512.cj
│   │   │   └── simd
│   │   │       ├── simd_224.cj
│   │   │       ├── simd_256.cj
│   │   │       ├── simd_256_base.cj
│   │   │       ├── simd_384.cj
│   │   │       ├── simd_512.cj
│   │   │       ├── simd_512_base.cj
│   │   │       └── simd_base.cj
│   │   ├── snefru
│   │   │   ├── snefru.cj
│   │   │   ├── snefru_rounds4_size128.cj
│   │   │   ├── snefru_rounds4_size256.cj
│   │   │   ├── snefru_rounds8_size128.cj
│   │   │   └── snefru_rounds8_size256.cj
│   │   ├── tiger
│   │   │   ├── tiger.cj
│   │   │   ├── tiger2.cj
│   │   │   ├── tiger_rounds3.cj
│   │   │   └── tiger_rounds4.cj
│   │   └── whirlpool.cj
│   ├── extensions
│   │   ├── array_extensions.cj
│   │   ├── random_extensions.cj
│   │   └── wrappingop_short.cj
│   ├── hash.cj
│   ├── hash128
│   │   └── murmur3_128.cj
│   ├── hash32
│   │   ├── ap.cj
│   │   ├── bernstein.cj
│   │   ├── bkdr.cj
│   │   ├── dek.cj
│   │   ├── djb.cj
│   │   ├── elf.cj
│   │   ├── fnv.cj
│   │   ├── murmur2.cj
│   │   ├── pjw.cj
│   │   ├── rotating.cj
│   │   ├── rs.cj
│   │   ├── sdbm.cj
│   │   ├── shift_and_xor.cj
│   │   └── superfast.cj
│   ├── hash64
│   │   ├── fnv1a64.cj
│   │   ├── fnv64.cj
│   │   ├── murmur2_64.cj
│   │   └── siphash.cj
│   ├── hash_rounds.cj
│   ├── hash_size.cj
│   ├── hashbuffer.cj
│   ├── hashresult.cj
│   ├── ihash.cj
│   ├── ihash_info.cj
│   ├── multiple_transform_nonblock.cj
│   ├── test
│   │   ├── HLT
│   │   ├── LLT
│   │   │   └── toolkit_test
│   ├── test_helper
│   │   ├── assert.cj
│   │   └── test_data_provider.cj
│   └── toolkit
```

### API说明

#### 	Hash：

```cangjie
    func initialize(): Unit
    //一次性哈希计算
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
    
    //增量哈希计算
    func transformFinal(): HashResult//得到结果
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

#### HashResult

支持多种类型的输入和输出：

```cangjie
    public init(data: UInt32)
    public init(data: Int32)
    public init(data: UInt64)
    public init(data: Int64)
    public init(data: Array<Byte>)
    //多种输出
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

## 使用说明

### 引入依赖

在 `cjpm.toml` 中的 `[dependencies]` 内添加如下内容：

```toml
hashlib4cj = { git = "https://gitcode.com/FriskKA/hashlib4cj", branch = "main" }
```

在控制台输入

```shell
cjpm update
```

### 编译构建

在控制台输入：

```shell
cjpm build
```

### 功能示例
#### 基本计算示例

进行哈希计算：

示例代码如下：

```cangjie
import hashlib4cj.crypto.sha3.echo.Echo256
main(): Unit {
    let echo = Echo256()
    let res = echo.computeStringUTF8("hashlib4cj")
    println(res)
}
```

执行结果如下：

```shell
DE460C8BD178BFD595155E37F5DFFB149C8AD6CFA2019C68FCECC4A6A728C559
```

#### 多样化类型支持示例

支持多种输入和输出

```cangjie
import hashlib4cj.crypto.Gost

main(): Unit {
    let gost = Gost()
    let res = gost.computeInt32(4)
    println(res.getInt64())
}
```

执行结果如下：

```
-2468955340102554258
```

#### 增量哈希计算示例

功能示例描述:支持逐步添加多种数据到哈希计算中。

示例代码如下：

```cangjie
import hashlib4cj.crypto.Gost
main(): Unit {
    let gost = Gost()
    gost.transformInt8(4)
    gost.transformStringUTF8("hashlib4cj")
    let res1 = gost.transformFinal()
    println(res1)
}
```

执行结果如下：

```shell
86EFD80615BEACABE1CE4314BB9214D81CCEF902B150C290B7C51BBF726676FC
```

## 约束与限制

支持仓颉版本 `0.58.3`

## 开源协议

本项目基于[MIT License](LICENSE)，欢迎给我们提交PR，欢迎参与任何形式的贡献。

## 参与贡献

本项目committer：[@FriskKA](https://gitcode.com/FriskKa)

This project is supervised by [@zhangyin_gitcode](https://gitcode.com/zhangyin_gitcode) (HUAWEI Developer Advocate).
