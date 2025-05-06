package hashlib4cj.crypto.ripemd

import hashlib4cj.*
import hashlib4cj.toolkit.*

import hashlib4cj.toolkit.*

public class RIPEMD <: MDBase & ICryptoNotBuildIn {
    public init() {
        super(4, 16)
        initialize()
    }

    @OverflowWrapping
    protected override func transformBlock(data: Array<Byte>, _index: Int) {
        println("data:" + data.toString())
        println("state:" + state.toString())
        let data0 = convertBytesToUInt32(data, index: _index + 4 * 0)
        let data1 = convertBytesToUInt32(data, index: _index + 4 * 1)
        let data2 = convertBytesToUInt32(data, index: _index + 4 * 2)
        let data3 = convertBytesToUInt32(data, index: _index + 4 * 3)
        let data4 = convertBytesToUInt32(data, index: _index + 4 * 4)
        let data5 = convertBytesToUInt32(data, index: _index + 4 * 5)
        let data6 = convertBytesToUInt32(data, index: _index + 4 * 6)
        let data7 = convertBytesToUInt32(data, index: _index + 4 * 7)
        let data8 = convertBytesToUInt32(data, index: _index + 4 * 8)
        let data9 = convertBytesToUInt32(data, index: _index + 4 * 9)
        let data10 = convertBytesToUInt32(data, index: _index + 4 * 10)
        let data11 = convertBytesToUInt32(data, index: _index + 4 * 11)
        let data12 = convertBytesToUInt32(data, index: _index + 4 * 12)
        let data13 = convertBytesToUInt32(data, index: _index + 4 * 13)
        let data14 = convertBytesToUInt32(data, index: _index + 4 * 14)
        let data15 = convertBytesToUInt32(data, index: _index + 4 * 15)
        println("data0:" + data0.toString())
        println("data1:" + data1.toString())
        println("data2:" + data2.toString())
        println("data3:" + data3.toString())
        println("data4:" + data4.toString())
        println("data5:" + data5.toString())
        println("data6:" + data6.toString())
        println("data7:" + data7.toString())
        println("data8:" + data8.toString())
        println("data9:" + data9.toString())
        println("data10:" + data10.toString())
        println("data11:" + data11.toString())
        println("data12:" + data12.toString())
        println("data13:" + data13.toString())
        println("data14:" + data14.toString())
        println("data15:" + data15.toString())

        var a = state[0]
        var b = state[1]
        var c = state[2]
        var d = state[3]
        var aa = a
        var bb = b
        var cc = c
        var dd = d

        a = rotateLeft(P1(b, c, d) + a + data0, 11)
        d = rotateLeft(P1(a, b, c) + d + data1, 14)
        c = rotateLeft(P1(d, a, b) + c + data2, 15)
        b = rotateLeft(P1(c, d, a) + b + data3, 12)
        a = rotateLeft(P1(b, c, d) + a + data4, 5)
        d = rotateLeft(P1(a, b, c) + d + data5, 8)
        c = rotateLeft(P1(d, a, b) + c + data6, 7)
        b = rotateLeft(P1(c, d, a) + b + data7, 9)
        a = rotateLeft(P1(b, c, d) + a + data8, 11)
        d = rotateLeft(P1(a, b, c) + d + data9, 13)
        c = rotateLeft(P1(d, a, b) + c + data10, 14)
        b = rotateLeft(P1(c, d, a) + b + data11, 15)
        a = rotateLeft(P1(b, c, d) + a + data12, 6)
        d = rotateLeft(P1(a, b, c) + d + data13, 7)
        c = rotateLeft(P1(d, a, b) + c + data14, 9)
        b = rotateLeft(P1(c, d, a) + b + data15, 8)

        a = rotateLeft(P2(b, c, d) + a + data7 + C2, 7)
        d = rotateLeft(P2(a, b, c) + d + data4 + C2, 6)
        c = rotateLeft(P2(d, a, b) + c + data13 + C2, 8)
        b = rotateLeft(P2(c, d, a) + b + data1 + C2, 13)
        a = rotateLeft(P2(b, c, d) + a + data10 + C2, 11)
        d = rotateLeft(P2(a, b, c) + d + data6 + C2, 9)
        c = rotateLeft(P2(d, a, b) + c + data15 + C2, 7)
        b = rotateLeft(P2(c, d, a) + b + data3 + C2, 15)
        a = rotateLeft(P2(b, c, d) + a + data12 + C2, 7)
        d = rotateLeft(P2(a, b, c) + d + data0 + C2, 12)
        c = rotateLeft(P2(d, a, b) + c + data9 + C2, 15)
        b = rotateLeft(P2(c, d, a) + b + data5 + C2, 9)
        a = rotateLeft(P2(b, c, d) + a + data14 + C2, 7)
        d = rotateLeft(P2(a, b, c) + d + data2 + C2, 11)
        c = rotateLeft(P2(d, a, b) + c + data11 + C2, 13)
        b = rotateLeft(P2(c, d, a) + b + data8 + C2, 12)

        a = rotateLeft(P3(b, c, d) + a + data3 + C4, 11)
        d = rotateLeft(P3(a, b, c) + d + data10 + C4, 13)
        c = rotateLeft(P3(d, a, b) + c + data2 + C4, 14)
        b = rotateLeft(P3(c, d, a) + b + data4 + C4, 7)
        a = rotateLeft(P3(b, c, d) + a + data9 + C4, 14)
        d = rotateLeft(P3(a, b, c) + d + data15 + C4, 9)
        c = rotateLeft(P3(d, a, b) + c + data8 + C4, 13)
        b = rotateLeft(P3(c, d, a) + b + data1 + C4, 15)
        a = rotateLeft(P3(b, c, d) + a + data14 + C4, 6)
        d = rotateLeft(P3(a, b, c) + d + data7 + C4, 8)
        c = rotateLeft(P3(d, a, b) + c + data0 + C4, 13)
        b = rotateLeft(P3(c, d, a) + b + data6 + C4, 6)
        a = rotateLeft(P3(b, c, d) + a + data11 + C4, 12)
        d = rotateLeft(P3(a, b, c) + d + data13 + C4, 5)
        c = rotateLeft(P3(d, a, b) + c + data5 + C4, 7)
        b = rotateLeft(P3(c, d, a) + b + data12 + C4, 5)

        aa = rotateLeft(P1(bb, cc, dd) + aa + data0 + C1, 11)
        dd = rotateLeft(P1(aa, bb, cc) + dd + data1 + C1, 14)
        cc = rotateLeft(P1(dd, aa, bb) + cc + data2 + C1, 15)
        bb = rotateLeft(P1(cc, dd, aa) + bb + data3 + C1, 12)
        aa = rotateLeft(P1(bb, cc, dd) + aa + data4 + C1, 5)
        dd = rotateLeft(P1(aa, bb, cc) + dd + data5 + C1, 8)
        cc = rotateLeft(P1(dd, aa, bb) + cc + data6 + C1, 7)
        bb = rotateLeft(P1(cc, dd, aa) + bb + data7 + C1, 9)
        aa = rotateLeft(P1(bb, cc, dd) + aa + data8 + C1, 11)
        dd = rotateLeft(P1(aa, bb, cc) + dd + data9 + C1, 13)
        cc = rotateLeft(P1(dd, aa, bb) + cc + data10 + C1, 14)
        bb = rotateLeft(P1(cc, dd, aa) + bb + data11 + C1, 15)
        aa = rotateLeft(P1(bb, cc, dd) + aa + data12 + C1, 6)
        dd = rotateLeft(P1(aa, bb, cc) + dd + data13 + C1, 7)
        cc = rotateLeft(P1(dd, aa, bb) + cc + data14 + C1, 9)
        bb = rotateLeft(P1(cc, dd, aa) + bb + data15 + C1, 8)

        aa = rotateLeft(P2(bb, cc, dd) + aa + data7, 7)
        dd = rotateLeft(P2(aa, bb, cc) + dd + data4, 6)
        cc = rotateLeft(P2(dd, aa, bb) + cc + data13, 8)
        bb = rotateLeft(P2(cc, dd, aa) + bb + data1, 13)
        aa = rotateLeft(P2(bb, cc, dd) + aa + data10, 11)
        dd = rotateLeft(P2(aa, bb, cc) + dd + data6, 9)
        cc = rotateLeft(P2(dd, aa, bb) + cc + data15, 7)
        bb = rotateLeft(P2(cc, dd, aa) + bb + data3, 15)
        aa = rotateLeft(P2(bb, cc, dd) + aa + data12, 7)
        dd = rotateLeft(P2(aa, bb, cc) + dd + data0, 12)
        cc = rotateLeft(P2(dd, aa, bb) + cc + data9, 15)
        bb = rotateLeft(P2(cc, dd, aa) + bb + data5, 9)
        aa = rotateLeft(P2(bb, cc, dd) + aa + data14, 7)
        dd = rotateLeft(P2(aa, bb, cc) + dd + data2, 11)
        cc = rotateLeft(P2(dd, aa, bb) + cc + data11, 13)
        bb = rotateLeft(P2(cc, dd, aa) + bb + data8, 12)

        aa = rotateLeft(P3(bb, cc, dd) + aa + data3 + C3, 11)
        dd = rotateLeft(P3(aa, bb, cc) + dd + data10 + C3, 13)
        cc = rotateLeft(P3(dd, aa, bb) + cc + data2 + C3, 14)
        bb = rotateLeft(P3(cc, dd, aa) + bb + data4 + C3, 7)
        aa = rotateLeft(P3(bb, cc, dd) + aa + data9 + C3, 14)
        dd = rotateLeft(P3(aa, bb, cc) + dd + data15 + C3, 9)
        cc = rotateLeft(P3(dd, aa, bb) + cc + data8 + C3, 13)
        bb = rotateLeft(P3(cc, dd, aa) + bb + data1 + C3, 15)
        aa = rotateLeft(P3(bb, cc, dd) + aa + data14 + C3, 6)
        dd = rotateLeft(P3(aa, bb, cc) + dd + data7 + C3, 8)
        cc = rotateLeft(P3(dd, aa, bb) + cc + data0 + C3, 13)
        bb = rotateLeft(P3(cc, dd, aa) + bb + data6 + C3, 6)
        aa = rotateLeft(P3(bb, cc, dd) + aa + data11 + C3, 12)
        dd = rotateLeft(P3(aa, bb, cc) + dd + data13 + C3, 5)
        cc = rotateLeft(P3(dd, aa, bb) + cc + data5 + C3, 7)
        bb = rotateLeft(P3(cc, dd, aa) + bb + data12 + C3, 5)

        cc += state[0] + b
        state[0] = state[1] + c + dd
        state[1] = state[2] + d + aa
        state[2] = state[3] + a + bb
        state[3] = cc
        println("state:" + state.toString())
    }

    private static func P1(a: UInt32, b: UInt32, c: UInt32): UInt32 {
        return (a & b) | (!a & c)
    }

    private static func P2(a: UInt32, b: UInt32, c: UInt32): UInt32 {
        return (a & b) | (a & c) | (b & c)
    }

    private static func P3(a: UInt32, b: UInt32, c: UInt32): UInt32 {
        return a ^ b ^ c
    }
}