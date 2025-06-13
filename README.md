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
      - **NIST决赛候选算法**：Blue Midnight Wish（224/256/384/512位）、ECHO（224/256/384/512位）、Luffa（224/256/384/512位）、SIMD（224/256/384/512位）、Hamsi（224/256/384/512位）
    - **RIPEMD家族**：RIPEMD-128、RIPEMD-160、RIPEMD-256、RIPEMD-320
    - **GOST系列**：GOST R 34.11-94（256位）
    - **其他经典算法**：
      - Whirlpool（512位）
      - Tiger（192位,支持3轮或4轮变种）与Tiger2（192位），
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

计划于2025年5月8日发布`1.0.0`

### 特别说明

本项目参考自[HashLib](https://codeplexarchive.org/project/HashLib)，单元测试中所使用的测试文件由参考项目生成。

提醒：由于参考项目中的字符串默认为UTF16编码，直接使用String相关的API计算哈希值的情况下会与本项目得到不同结果。

## 项目架构

### 源码目录

```shell
.
src
├── blockhash.cj
├── checksum
│   ├── adler32.cj
│   ├── crc_32
│   │   ├── crc.cj
│   │   ├── crc_32_castagnoli.cj
│   │   ├── crc_32_ieee.cj
│   │   ├── crc_32_koopman.cj
│   │   ├── crc_32_polynomials.cj
│   │   └── ctc_32_q.cj
│   └── crc_64
│       ├── crc_64.cj
│       ├── crc_64_ecma.cj
│       ├── crc_64_iso.cj
│       └── crc_64_polynomials.cj
├── crypto
│   ├── gost.cj
│   ├── has160.cj
│   ├── panama.cj
│   ├── radio_gatun32.cj
│   ├── radio_gatun64.cj
│   ├── ripemd
│   │   ├── md_base.cj
│   │   ├── ripemd.cj
│   │   ├── ripemd_128.cj
│   │   ├── ripemd_160.cj
│   │   ├── ripemd_256.cj
│   │   └── ripemd_320.cj
│   ├── sha3
│   │   ├── blake
│   │   ├── blue_midnight_wish
│   │   ├── cube_hash
│   │   ├── echo
│   │   ├── fugue
│   │   ├── groestl
│   │   ├── hamsi
│   │   ├── jh
│   │   ├── keccak
│   │   ├── luffa
│   │   ├── package.cj
│   │   ├── shabal
│   │   └── simd
│   ├── snefru
│   │   ├── snefru.cj
│   │   ├── snefru_rounds4_size128.cj
│   │   ├── snefru_rounds4_size256.cj
│   │   ├── snefru_rounds8_size128.cj
│   │   └── snefru_rounds8_size256.cj
│   ├── tiger
│   │   ├── tiger.cj
│   │   ├── tiger2.cj
│   │   ├── tiger_rounds3.cj
│   │   └── tiger_rounds4.cj
│   └── whirlpool.cj
├── extensions
│   ├── array_extensions.cj
│   ├── random_extensions.cj
│   └── wrappingop_short.cj
├── hash.cj
├── hash128
│   └── murmur3_128.cj
├── hash32
│   ├── ap.cj
│   ├── bernstein.cj
│   ├── bkdr.cj
│   ├── dek.cj
│   ├── djb.cj
│   ├── elf.cj
│   ├── fnv.cj
│   ├── murmur2.cj
│   ├── pjw.cj
│   ├── rotating.cj
│   ├── rs.cj
│   ├── sdbm.cj
│   ├── shift_and_xor.cj
│   └── superfast.cj
├── hash64
│   ├── fnv1a64.cj
│   ├── fnv64.cj
│   ├── murmur2_64.cj
│   └── siphash.cj
├── hash_rounds.cj
├── hash_size.cj
├── hashbuffer.cj
├── hashresult.cj
├── ihash.cj
├── ihash_info.cj
├── multiple_transform_nonblock.cj
├── test
│   ├── HLT
│   ├── LLT
│   └── package.cj
├── test_helper
│   ├── assert.cj
│   └── test_data_provider.cj
├── toolkit
│   ├── array_segment.cj
│   ├── bit_converter.cj
│   ├── bit_rotations.cj
│   ├── block_copy.cj
│   ├── bytemask.cj
│   ├── file_reader.cj
│   └── value_restorer.cj
```

### 接口说明

主要是核心类和成员函数说明,详情见 [API](https://gitcode.com/FriskKA/hashlib4cj/blob/main/doc/feature_api.md)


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
40484FF47B824758E508AB20C478008738569B2BC6DF3C5745285B31A58A36F3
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
-3174266761618810304
```

#### 增量哈希计算示例

支持多种数据的增量哈希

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
2DC3ED61D86DEB390588C495A33A01C0859745F64E725E0CBBEE72F0E6D04A44
```

## 约束与限制

支持仓颉版本 `0.58.3`

## 开源协议

本项目基于[MIT License](LICENSE)，欢迎给我们提交PR，欢迎参与任何形式的贡献。

## 参与贡献

本项目committer：[@FriskKA](https://gitcode.com/FriskKa)

This project is supervised by [@zhangyin_gitcode](https://gitcode.com/zhangyin_gitcode) (HUAWEI Developer Advocate).
