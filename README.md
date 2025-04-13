<div align="center">
<h1>Hashlib4cj</h1>
</div>
<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.0.1-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.58.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-0.0%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>



## 介绍

`hashlib4cj` 是一个专注于哈希算法与数据完整性校验的开源库，提供 **80+ 种哈希函数**实现，涵盖加密级哈希、非加密哈希、校验和等场景。

### 项目特性

- **多类型哈希支持**
  - **加密哈希**：SHA-3系列（Keccak、BLAKE、Groestl等）、RIPEMD（128/160/256/320）、GOST、Whirlpool、Tiger等
  - **非加密哈希**：MurmurHash3（128位）、SipHash（64位）等
  - **校验和**：Adler-32、CRC32等轻量级校验

- **多比特位宽覆盖**
  - 全比特位支持：32位（Hash32）、64位（Hash64）、128位（Hash128）及扩展位宽（如224/256/384/512位）

### 项目计划

介绍开发和维护等关键里程碑

## 项目架构

架构图文说明，包括模块说明、架构层次等详细说明。

### 源码目录

```shell
.
├── README.md             #整体介绍
├── doc                   #文档目录，包括设计文档，API接口文档等
│   ├── design.md         #设计文档
│   └── feature_api.md    #特性接口文档
├── src                   #源码目录
│   └── Template.cj       #描述关键代码文件的功能
└── test                  #测试代码目录
    ├── HLT
    └── LLT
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
#### xxx 功能示例

功能示例描述:

示例代码如下：

```cangjie
import xxx.*
main() {
 xxxx
}
```

执行结果如下：

```shell
xxx
```

#### xxxx 功能示例

功能示例描述:

示例代码如下：

```cangjie
import xxx.*
main() {
 xxxx
}
```

执行结果如下：

```shell
xxx
```

## 约束与限制
描述环境限制，版本限制，依赖版本等

## 开源协议
xx License

## 参与贡献

欢迎给我们提交PR，欢迎给我们提交Issue，欢迎参与任何形式的贡献。