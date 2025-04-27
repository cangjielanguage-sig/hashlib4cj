<div align="center">
<h1>hashlib4cj</h1>
</div>
<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v1.0.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.58.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-95.4%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/state-孵化/毕业-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/domain-Crypto-brightgreen" style="display: inline-block;" />
</p>


## 介绍

**hashlib4cj** 是一个专注于哈希算法与数据完整性校验的开源库，提供 **80+ 种哈希函数**实现，涵盖加密级哈希、非加密哈希、校验和等场景。

### 项目特性

- **多类型哈希支持**
  - **加密哈希**：SHA-3系列（Keccak、BLAKE、Groestl等）、RIPEMD（128/160/256/320）、GOST、Whirlpool、Tiger等
  - **非加密哈希**：MurmurHash3（128位）、SipHash（64位）等
  - **校验和**：Adler-32、CRC32等轻量级校验
- **多比特位宽覆盖**
  - 全比特位支持：32位（Hash32）、64位（Hash64）、128位（Hash128）及扩展位宽（如224/256/384/512位）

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
│   │   │   ├── crc_ieee.cj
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
│   │   │   │   ├── echo_256.cj
│   │   │   │   ├── echo_512.cj
│   │   │   │   └── echo_base.cj
│   │   │   ├── fugue
│   │   │   │   ├── fugue_256_base.cj
│   │   │   │   └── fugue_base.cj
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
│   │   │   ├── checksum_test.cj
│   │   │   ├── crypro_test.cj
│   │   │   ├── hash128_test.cj
│   │   │   ├── hash32_test.cj
│   │   │   ├── hash64_test.cj
│   │   │   ├── hashes_hlt_base_test.cj
│   │   │   ├── hashresult_test.cj
│   │   ├── LLT
│   │   │   ├── checksum_test.cj
│   │   │   ├── crypro_test.cj
│   │   │   ├── hash128_test.cj
│   │   │   ├── hash32_test.cj
│   │   │   ├── hash64_test.cj
│   │   │   ├── hashresutl_test.cj
│   │   │   ├── hashse_llt_base_test.cj
│   │   │   └── toolkit_test
│   │   │       ├── array_segment_test.cj
│   │   │       ├── bit_converter_test.cj
│   │   │       └── block_copy_test.cj
│   │   └── package.cj
│   ├── test_helper
│   │   ├── assert.cj
│   │   └── test_data_provider.cj
│   └── toolkit
│       ├── array_segment.cj
│       ├── bit_converter.cj
│       ├── bit_rotations.cj
│       ├── block_copy.cj
│       ├── file_reader.cj
│       └── value_restorer.cj


```

### 接口说明

主要类和函数接口说明，详见 [API](./doc/feature_api.md)


## 使用说明
### 编译构建

描述具体的编译过程：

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

```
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

​	需要CangJie编译器 v0.58.3 或更高版本

## 参与贡献

本项目基于 MIT License，欢迎给我们提交PR，欢迎参与任何形式的贡献。

本项目committer：[@FriskKA](https://gitcode.com/FriskKa)

This project is supervised by [@zhangyin_gitcode](https://gitcode.com/zhangyin_gitcode) (HUAWEI Developer Advocate).

![img](https://raw.gitcode.com/SIGCANGJIE/homepage/attachment/uploads/9b648c07-efc2-4eb3-b02f-eab18c77beea/devadvocate.png?id=4920641)