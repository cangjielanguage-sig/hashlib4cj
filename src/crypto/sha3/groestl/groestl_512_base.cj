package hashlib4cj.crypto.sha3.groestl

import hashlib4cj.*
import hashlib4cj.toolkit.*

internal abstract class Groestl512Base <: GroestlBase {
    public init(hashSize: HashSize) {
        super(hashSize, 128)
    }

    @OverflowWrapping
    protected override func transformBlock(inputData: Array<UInt8>, index: Int64): Unit {
        if (inputData.size == 0) {
            return
        }
        let m = convertBytesToUInt64s(inputData, index: index, length: blockSize)

        var y0: UInt64 = 0
        var y1: UInt64 = 0
        var y2: UInt64 = 0
        var y3: UInt64 = 0
        var y4: UInt64 = 0
        var y5: UInt64 = 0
        var y6: UInt64 = 0
        var y7: UInt64 = 0
        var y8: UInt64 = 0
        var y9: UInt64 = 0
        var y10: UInt64 = 0
        var y11: UInt64 = 0
        var y12: UInt64 = 0
        var y13: UInt64 = 0
        var y14: UInt64 = 0
        var y15: UInt64 = 0

        var z0: UInt64 = 0
        var z1: UInt64 = 0
        var z2: UInt64 = 0
        var z3: UInt64 = 0
        var z4: UInt64 = 0
        var z5: UInt64 = 0
        var z6: UInt64 = 0
        var z7: UInt64 = 0
        var z8: UInt64 = 0
        var z9: UInt64 = 0
        var z10: UInt64 = 0
        var z11: UInt64 = 0
        var z12: UInt64 = 0
        var z13: UInt64 = 0
        var z14: UInt64 = 0
        var z15: UInt64 = 0

        var s0: UInt64 = 0
        var s1: UInt64 = 0
        var s2: UInt64 = 0
        var s3: UInt64 = 0
        var s4: UInt64 = 0
        var s5: UInt64 = 0
        var s6: UInt64 = 0
        var s7: UInt64 = 0
        var s8: UInt64 = 0
        var s9: UInt64 = 0
        var s10: UInt64 = 0
        var s11: UInt64 = 0
        var s12: UInt64 = 0
        var s13: UInt64 = 0
        var s14: UInt64 = 0
        var s15: UInt64 = 0

        var w0 = state[0] ^ m[0]
        var w1 = state[1] ^ m[1]
        var w2 = state[2] ^ m[2]
        var w3 = state[3] ^ m[3]
        var w4 = state[4] ^ m[4]
        var w5 = state[5] ^ m[5]
        var w6 = state[6] ^ m[6]
        var w7 = state[7] ^ m[7]
        var w8 = state[8] ^ m[8]
        var w9 = state[9] ^ m[9]
        var w10 = state[10] ^ m[10]
        var w11 = state[11] ^ m[11]
        var w12 = state[12] ^ m[12]
        var w13 = state[13] ^ m[13]
        var w14 = state[14] ^ m[14]
        var w15 = state[15] ^ m[15]

        z0 = ((((0xffffffffffffffffu64 << 8) | (0xffffffffffffffffu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffffu64 <<
            24) | (0xffffffffffffffffu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffffu64 << 40) | (0xffffffffffffffffu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffffu64 << 56) | (0xffffffffffffffffu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ m[0]

        z1 = ((((0xffffffffffffffefu64 << 8) | (0xffffffffffffffefu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffefu64 <<
            24) | (0xffffffffffffffefu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffefu64 << 40) | (0xffffffffffffffefu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffefu64 << 56) | (0xffffffffffffffefu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ m[1]
        z2 = ((((0xffffffffffffffdfu64 << 8) | (0xffffffffffffffdfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffdfu64 <<
            24) | (0xffffffffffffffdfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffdfu64 << 40) | (0xffffffffffffffdfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffdfu64 << 56) | (0xffffffffffffffdfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ m[2]
        z3 = ((((0xffffffffffffffcfu64 << 8) | (0xffffffffffffffcfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffcfu64 <<
            24) | (0xffffffffffffffcfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffcfu64 << 40) | (0xffffffffffffffcfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffcfu64 << 56) | (0xffffffffffffffcfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ m[3]
        z4 = ((((0xffffffffffffffbfu64 << 8) | (0xffffffffffffffbfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffbfu64 <<
            24) | (0xffffffffffffffbfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffbfu64 << 40) | (0xffffffffffffffbfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffbfu64 << 56) | (0xffffffffffffffbfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ m[4]
        z5 = ((((0xffffffffffffffafu64 << 8) | (0xffffffffffffffafu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffafu64 <<
            24) | (0xffffffffffffffafu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffafu64 << 40) | (0xffffffffffffffafu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffafu64 << 56) | (0xffffffffffffffafu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ m[5]
        z6 = ((((0xffffffffffffff9fu64 << 8) | (0xffffffffffffff9fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff9fu64 <<
            24) | (0xffffffffffffff9fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff9fu64 << 40) | (0xffffffffffffff9fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff9fu64 << 56) | (0xffffffffffffff9fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ m[6]
        z7 = ((((0xffffffffffffff8fu64 << 8) | (0xffffffffffffff8fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff8fu64 <<
            24) | (0xffffffffffffff8fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff8fu64 << 40) | (0xffffffffffffff8fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff8fu64 << 56) | (0xffffffffffffff8fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ m[7]
        z8 = ((((0xffffffffffffff7fu64 << 8) | (0xffffffffffffff7fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff7fu64 <<
            24) | (0xffffffffffffff7fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff7fu64 << 40) | (0xffffffffffffff7fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff7fu64 << 56) | (0xffffffffffffff7fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ m[8]
        z9 = ((((0xffffffffffffff6fu64 << 8) | (0xffffffffffffff6fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff6fu64 <<
            24) | (0xffffffffffffff6fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff6fu64 << 40) | (0xffffffffffffff6fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff6fu64 << 56) | (0xffffffffffffff6fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ m[9]
        z10 = ((((0xffffffffffffff5fu64 << 8) | (0xffffffffffffff5fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff5fu64 <<
            24) | (0xffffffffffffff5fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff5fu64 << 40) | (0xffffffffffffff5fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff5fu64 << 56) | (0xffffffffffffff5fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ m[10]
        z11 = ((((0xffffffffffffff4fu64 << 8) | (0xffffffffffffff4fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff4fu64 <<
            24) | (0xffffffffffffff4fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff4fu64 << 40) | (0xffffffffffffff4fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff4fu64 << 56) | (0xffffffffffffff4fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ m[11]
        z12 = ((((0xffffffffffffff3fu64 << 8) | (0xffffffffffffff3fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff3fu64 <<
            24) | (0xffffffffffffff3fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff3fu64 << 40) | (0xffffffffffffff3fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff3fu64 << 56) | (0xffffffffffffff3fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ m[12]
        z13 = ((((0xffffffffffffff2fu64 << 8) | (0xffffffffffffff2fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff2fu64 <<
            24) | (0xffffffffffffff2fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff2fu64 << 40) | (0xffffffffffffff2fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff2fu64 << 56) | (0xffffffffffffff2fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ m[13]
        z14 = ((((0xffffffffffffff1fu64 << 8) | (0xffffffffffffff1fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff1fu64 <<
            24) | (0xffffffffffffff1fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff1fu64 << 40) | (0xffffffffffffff1fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff1fu64 << 56) | (0xffffffffffffff1fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ m[14]
        z15 = ((((0xffffffffffffff0fu64 << 8) | (0xffffffffffffff0fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff0fu64 <<
            24) | (0xffffffffffffff0fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff0fu64 << 40) | (0xffffffffffffff0fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff0fu64 << 56) | (0xffffffffffffff0fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ m[15]

        y15 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z10 >> (8 * 3))] ^ T[4 * 256 + toIndex(z15 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(z5 >> (8 * 7))]
        y14 = T[0 * 256 + toIndex(z15 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z9 >> (8 * 3))] ^ T[4 * 256 + toIndex(z14 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(z4 >> (8 * 7))]
        y13 = T[0 * 256 + toIndex(z14 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z8 >> (8 * 3))] ^ T[4 * 256 + toIndex(z13 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z15 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(z3 >> (8 * 7))]
        y12 = T[0 * 256 + toIndex(z13 >> (8 * 0))] ^ T[1 * 256 + toIndex(z15 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z12 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z14 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(z2 >> (8 * 7))]
        y11 = T[0 * 256 + toIndex(z12 >> (8 * 0))] ^ T[1 * 256 + toIndex(z14 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z11 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z13 >> (8 * 5))] ^ T[6 * 256 + toIndex(z15 >> (8 * 6))] ^ T[7 * 256 + toIndex(z1 >> (8 * 7))]
        y10 = T[0 * 256 + toIndex(z11 >> (8 * 0))] ^ T[1 * 256 + toIndex(z13 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z15 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z10 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z12 >> (8 * 5))] ^ T[6 * 256 + toIndex(z14 >> (8 * 6))] ^ T[7 * 256 + toIndex(z0 >> (8 * 7))]
        y9 = T[0 * 256 + toIndex(z10 >> (8 * 0))] ^ T[1 * 256 + toIndex(z12 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z14 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z9 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z11 >> (8 * 5))] ^ T[6 * 256 + toIndex(z13 >> (8 * 6))] ^ T[7 * 256 + toIndex(z15 >> (8 * 7))]
        y8 = T[0 * 256 + toIndex(z9 >> (8 * 0))] ^ T[1 * 256 + toIndex(z11 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z13 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z8 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z10 >> (8 * 5))] ^ T[6 * 256 + toIndex(z12 >> (8 * 6))] ^ T[7 * 256 + toIndex(z14 >> (8 * 7))]
        y7 = T[0 * 256 + toIndex(z8 >> (8 * 0))] ^ T[1 * 256 + toIndex(z10 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z12 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z9 >> (8 * 5))] ^ T[6 * 256 + toIndex(z11 >> (8 * 6))] ^ T[7 * 256 + toIndex(z13 >> (8 * 7))]
        y6 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z9 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z11 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z8 >> (8 * 5))] ^ T[6 * 256 + toIndex(z10 >> (8 * 6))] ^ T[7 * 256 + toIndex(z12 >> (8 * 7))]
        y5 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z8 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z10 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z9 >> (8 * 6))] ^ T[7 * 256 + toIndex(z11 >> (8 * 7))]
        y4 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z9 >> (8 * 2))] ^ T[3 * 256 + toIndex(z15 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z8 >> (8 * 6))] ^ T[7 * 256 + toIndex(z10 >> (8 * 7))]
        y3 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z8 >> (8 * 2))] ^ T[3 * 256 + toIndex(z14 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(z9 >> (8 * 7))]
        y2 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z13 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(z8 >> (8 * 7))]
        y1 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z12 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(z7 >> (8 * 7))]
        y0 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z11 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(z6 >> (8 * 7))]

        for (i in 1..(14 - 1) : 2) {
            y0 ^= ((((0xffffffffffffffffu64 << 8) | (0xffffffffffffffffu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffffu64 <<
                24) | (0xffffffffffffffffu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffffu64 << 40) | (0xffffffffffffffffu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffffu64 << 56) | (0xffffffffffffffffu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 8) | (UInt64(i) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 24) | (UInt64(i) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 40) | (UInt64(i) >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56) | (UInt64(i) >> (64 - 56))) & (0xFF000000FF000000)))

            y1 ^= ((((0xffffffffffffffefu64 << 8) | (0xffffffffffffffefu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffefu64 <<
                24) | (0xffffffffffffffefu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffefu64 << 40) | (0xffffffffffffffefu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffefu64 << 56) | (0xffffffffffffffefu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 8) | (UInt64(i) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 24) | (UInt64(i) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 40) | (UInt64(i) >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56) | (UInt64(i) >> (64 - 56))) & (0xFF000000FF000000)))
            y2 ^= ((((0xffffffffffffffdfu64 << 8) | (0xffffffffffffffdfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffdfu64 <<
                24) | (0xffffffffffffffdfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffdfu64 << 40) | (0xffffffffffffffdfu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffdfu64 << 56) | (0xffffffffffffffdfu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 8) | (UInt64(i) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 24) | (UInt64(i) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 40) | (UInt64(i) >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56) | (UInt64(i) >> (64 - 56))) & (0xFF000000FF000000)))
            y3 ^= ((((0xffffffffffffffcfu64 << 8) | (0xffffffffffffffcfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffcfu64 <<
                24) | (0xffffffffffffffcfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffcfu64 << 40) | (0xffffffffffffffcfu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffcfu64 << 56) | (0xffffffffffffffcfu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 8) | (UInt64(i) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 24) | (UInt64(i) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 40) | (UInt64(i) >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56) | (UInt64(i) >> (64 - 56))) & (0xFF000000FF000000)))
            y4 ^= ((((0xffffffffffffffbfu64 << 8) | (0xffffffffffffffbfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffbfu64 <<
                24) | (0xffffffffffffffbfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffbfu64 << 40) | (0xffffffffffffffbfu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffbfu64 << 56) | (0xffffffffffffffbfu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 8) | (UInt64(i) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 24) | (UInt64(i) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 40) | (UInt64(i) >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56) | (UInt64(i) >> (64 - 56))) & (0xFF000000FF000000)))
            y5 ^= ((((0xffffffffffffffafu64 << 8) | (0xffffffffffffffafu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffafu64 <<
                24) | (0xffffffffffffffafu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffafu64 << 40) | (0xffffffffffffffafu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffafu64 << 56) | (0xffffffffffffffafu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 8) | (UInt64(i) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 24) | (UInt64(i) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 40) | (UInt64(i) >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56) | (UInt64(i) >> (64 - 56))) & (0xFF000000FF000000)))
            y6 ^= ((((0xffffffffffffff9fu64 << 8) | (0xffffffffffffff9fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff9fu64 <<
                24) | (0xffffffffffffff9fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff9fu64 << 40) | (0xffffffffffffff9fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff9fu64 << 56) | (0xffffffffffffff9fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 8) | (UInt64(i) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 24) | (UInt64(i) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 40) | (UInt64(i) >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56) | (UInt64(i) >> (64 - 56))) & (0xFF000000FF000000)))
            y7 ^= ((((0xffffffffffffff8fu64 << 8) | (0xffffffffffffff8fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff8fu64 <<
                24) | (0xffffffffffffff8fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff8fu64 << 40) | (0xffffffffffffff8fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff8fu64 << 56) | (0xffffffffffffff8fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 8) | (UInt64(i) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 24) | (UInt64(i) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 40) | (UInt64(i) >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56) | (UInt64(i) >> (64 - 56))) & (0xFF000000FF000000)))
            y8 ^= ((((0xffffffffffffff7fu64 << 8) | (0xffffffffffffff7fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff7fu64 <<
                24) | (0xffffffffffffff7fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff7fu64 << 40) | (0xffffffffffffff7fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff7fu64 << 56) | (0xffffffffffffff7fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 8) | (UInt64(i) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 24) | (UInt64(i) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 40) | (UInt64(i) >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56) | (UInt64(i) >> (64 - 56))) & (0xFF000000FF000000)))
            y9 ^= ((((0xffffffffffffff6fu64 << 8) | (0xffffffffffffff6fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff6fu64 <<
                24) | (0xffffffffffffff6fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff6fu64 << 40) | (0xffffffffffffff6fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff6fu64 << 56) | (0xffffffffffffff6fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 8) | (UInt64(i) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 24) | (UInt64(i) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 40) | (UInt64(i) >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56) | (UInt64(i) >> (64 - 56))) & (0xFF000000FF000000)))
            y10 ^= ((((0xffffffffffffff5fu64 << 8) | (0xffffffffffffff5fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff5fu64 <<
                24) | (0xffffffffffffff5fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff5fu64 << 40) | (0xffffffffffffff5fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff5fu64 << 56) | (0xffffffffffffff5fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 8) | (UInt64(i) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 24) | (UInt64(i) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 40) | (UInt64(i) >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56) | (UInt64(i) >> (64 - 56))) & (0xFF000000FF000000)))
            y11 ^= ((((0xffffffffffffff4fu64 << 8) | (0xffffffffffffff4fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff4fu64 <<
                24) | (0xffffffffffffff4fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff4fu64 << 40) | (0xffffffffffffff4fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff4fu64 << 56) | (0xffffffffffffff4fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 8) | (UInt64(i) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 24) | (UInt64(i) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 40) | (UInt64(i) >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56) | (UInt64(i) >> (64 - 56))) & (0xFF000000FF000000)))
            y12 ^= ((((0xffffffffffffff3fu64 << 8) | (0xffffffffffffff3fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff3fu64 <<
                24) | (0xffffffffffffff3fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff3fu64 << 40) | (0xffffffffffffff3fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff3fu64 << 56) | (0xffffffffffffff3fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 8) | (UInt64(i) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 24) | (UInt64(i) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 40) | (UInt64(i) >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56) | (UInt64(i) >> (64 - 56))) & (0xFF000000FF000000)))
            y13 ^= ((((0xffffffffffffff2fu64 << 8) | (0xffffffffffffff2fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff2fu64 <<
                24) | (0xffffffffffffff2fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff2fu64 << 40) | (0xffffffffffffff2fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff2fu64 << 56) | (0xffffffffffffff2fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 8) | (UInt64(i) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 24) | (UInt64(i) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 40) | (UInt64(i) >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56) | (UInt64(i) >> (64 - 56))) & (0xFF000000FF000000)))
            y14 ^= ((((0xffffffffffffff1fu64 << 8) | (0xffffffffffffff1fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff1fu64 <<
                24) | (0xffffffffffffff1fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff1fu64 << 40) | (0xffffffffffffff1fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff1fu64 << 56) | (0xffffffffffffff1fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 8) | (UInt64(i) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 24) | (UInt64(i) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 40) | (UInt64(i) >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56) | (UInt64(i) >> (64 - 56))) & (0xFF000000FF000000)))
            y15 ^= ((((0xffffffffffffff0fu64 << 8) | (0xffffffffffffff0fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff0fu64 <<
                24) | (0xffffffffffffff0fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff0fu64 << 40) | (0xffffffffffffff0fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff0fu64 << 56) | (0xffffffffffffff0fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 8) | (UInt64(i) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 24) | (UInt64(i) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 40) | (UInt64(i) >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56) | (UInt64(i) >> (64 - 56))) & (0xFF000000FF000000)))

            z15 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y10 >> (8 * 3))] ^ T[4 * 256 + toIndex(y15 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y5 >> (8 * 7))]
            z14 = T[0 * 256 + toIndex(y15 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y9 >> (8 * 3))] ^ T[4 * 256 + toIndex(y14 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y4 >> (8 * 7))]
            z13 = T[0 * 256 + toIndex(y14 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y8 >> (8 * 3))] ^ T[4 * 256 + toIndex(y13 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y15 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y3 >> (8 * 7))]
            z12 = T[0 * 256 + toIndex(y13 >> (8 * 0))] ^ T[1 * 256 + toIndex(y15 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y12 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y14 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y2 >> (8 * 7))]
            z11 = T[0 * 256 + toIndex(y12 >> (8 * 0))] ^ T[1 * 256 + toIndex(y14 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y11 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y13 >> (8 * 5))] ^ T[6 * 256 + toIndex(y15 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y1 >> (8 * 7))]
            z10 = T[0 * 256 + toIndex(y11 >> (8 * 0))] ^ T[1 * 256 + toIndex(y13 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y15 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y10 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y12 >> (8 * 5))] ^ T[6 * 256 + toIndex(y14 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y0 >> (8 * 7))]
            z9 = T[0 * 256 + toIndex(y10 >> (8 * 0))] ^ T[1 * 256 + toIndex(y12 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y14 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y9 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y11 >> (8 * 5))] ^ T[6 * 256 + toIndex(y13 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y15 >> (8 * 7))]
            z8 = T[0 * 256 + toIndex(y9 >> (8 * 0))] ^ T[1 * 256 + toIndex(y11 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y13 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y8 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y10 >> (8 * 5))] ^ T[6 * 256 + toIndex(y12 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y14 >> (8 * 7))]
            z7 = T[0 * 256 + toIndex(y8 >> (8 * 0))] ^ T[1 * 256 + toIndex(y10 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y12 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y9 >> (8 * 5))] ^ T[6 * 256 + toIndex(y11 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y13 >> (8 * 7))]
            z6 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y9 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y11 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y8 >> (8 * 5))] ^ T[6 * 256 + toIndex(y10 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y12 >> (8 * 7))]
            z5 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y8 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y10 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y9 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y11 >> (8 * 7))]
            z4 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y9 >> (8 * 2))] ^ T[3 * 256 + toIndex(y15 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y8 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y10 >> (8 * 7))]
            z3 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y8 >> (8 * 2))] ^ T[3 * 256 + toIndex(y14 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y9 >> (8 * 7))]
            z2 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y13 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y8 >> (8 * 7))]
            z1 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y12 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y7 >> (8 * 7))]
            z0 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y11 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y6 >> (8 * 7))]

            z0 ^= ((((0xffffffffffffffffu64 << 8) | (0xffffffffffffffffu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffffu64 <<
                24) | (0xffffffffffffffffu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffffu64 << 40) | (0xffffffffffffffffu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffffu64 << 56) | (0xffffffffffffffffu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 8) | (UInt64(i + 1) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 24) | (UInt64(i + 1) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i + 1) << 40) |
                (UInt64(i + 1) >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56) | (UInt64(i + 1) >> (64 -
                56))) & (0xFF000000FF000000)))
            z1 ^= ((((0xffffffffffffffefu64 << 8) | (0xffffffffffffffefu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffefu64 <<
                24) | (0xffffffffffffffefu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffefu64 << 40) | (0xffffffffffffffefu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffefu64 << 56) | (0xffffffffffffffefu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 8) | (UInt64(i + 1) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 24) | (UInt64(i + 1) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i + 1) << 40) |
                (UInt64(i + 1) >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56) | (UInt64(i + 1) >> (64 -
                56))) & (0xFF000000FF000000)))
            z2 ^= ((((0xffffffffffffffdfu64 << 8) | (0xffffffffffffffdfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffdfu64 <<
                24) | (0xffffffffffffffdfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffdfu64 << 40) | (0xffffffffffffffdfu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffdfu64 << 56) | (0xffffffffffffffdfu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 8) | (UInt64(i + 1) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 24) | (UInt64(i + 1) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i + 1) << 40) |
                (UInt64(i + 1) >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56) | (UInt64(i + 1) >> (64 -
                56))) & (0xFF000000FF000000)))
            z3 ^= ((((0xffffffffffffffcfu64 << 8) | (0xffffffffffffffcfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffcfu64 <<
                24) | (0xffffffffffffffcfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffcfu64 << 40) | (0xffffffffffffffcfu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffcfu64 << 56) | (0xffffffffffffffcfu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 8) | (UInt64(i + 1) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 24) | (UInt64(i + 1) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i + 1) << 40) |
                (UInt64(i + 1) >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56) | (UInt64(i + 1) >> (64 -
                56))) & (0xFF000000FF000000)))
            z4 ^= ((((0xffffffffffffffbfu64 << 8) | (0xffffffffffffffbfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffbfu64 <<
                24) | (0xffffffffffffffbfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffbfu64 << 40) | (0xffffffffffffffbfu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffbfu64 << 56) | (0xffffffffffffffbfu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 8) | (UInt64(i + 1) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 24) | (UInt64(i + 1) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i + 1) << 40) |
                (UInt64(i + 1) >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56) | (UInt64(i + 1) >> (64 -
                56))) & (0xFF000000FF000000)))
            z5 ^= ((((0xffffffffffffffafu64 << 8) | (0xffffffffffffffafu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffafu64 <<
                24) | (0xffffffffffffffafu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffafu64 << 40) | (0xffffffffffffffafu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffafu64 << 56) | (0xffffffffffffffafu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 8) | (UInt64(i + 1) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 24) | (UInt64(i + 1) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i + 1) << 40) |
                (UInt64(i + 1) >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56) | (UInt64(i + 1) >> (64 -
                56))) & (0xFF000000FF000000)))
            z6 ^= ((((0xffffffffffffff9fu64 << 8) | (0xffffffffffffff9fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff9fu64 <<
                24) | (0xffffffffffffff9fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff9fu64 << 40) | (0xffffffffffffff9fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff9fu64 << 56) | (0xffffffffffffff9fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 8) | (UInt64(i + 1) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 24) | (UInt64(i + 1) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i + 1) << 40) |
                (UInt64(i + 1) >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56) | (UInt64(i + 1) >> (64 -
                56))) & (0xFF000000FF000000)))
            z7 ^= ((((0xffffffffffffff8fu64 << 8) | (0xffffffffffffff8fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff8fu64 <<
                24) | (0xffffffffffffff8fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff8fu64 << 40) | (0xffffffffffffff8fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff8fu64 << 56) | (0xffffffffffffff8fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 8) | (UInt64(i + 1) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 24) | (UInt64(i + 1) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i + 1) << 40) |
                (UInt64(i + 1) >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56) | (UInt64(i + 1) >> (64 -
                56))) & (0xFF000000FF000000)))
            z8 ^= ((((0xffffffffffffff7fu64 << 8) | (0xffffffffffffff7fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff7fu64 <<
                24) | (0xffffffffffffff7fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff7fu64 << 40) | (0xffffffffffffff7fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff7fu64 << 56) | (0xffffffffffffff7fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 8) | (UInt64(i + 1) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 24) | (UInt64(i + 1) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i + 1) << 40) |
                (UInt64(i + 1) >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56) | (UInt64(i + 1) >> (64 -
                56))) & (0xFF000000FF000000)))
            z9 ^= ((((0xffffffffffffff6fu64 << 8) | (0xffffffffffffff6fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff6fu64 <<
                24) | (0xffffffffffffff6fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff6fu64 << 40) | (0xffffffffffffff6fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff6fu64 << 56) | (0xffffffffffffff6fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 8) | (UInt64(i + 1) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 24) | (UInt64(i + 1) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i + 1) << 40) |
                (UInt64(i + 1) >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56) | (UInt64(i + 1) >> (64 -
                56))) & (0xFF000000FF000000)))
            z10 ^= ((((0xffffffffffffff5fu64 << 8) | (0xffffffffffffff5fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff5fu64 <<
                24) | (0xffffffffffffff5fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff5fu64 << 40) | (0xffffffffffffff5fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff5fu64 << 56) | (0xffffffffffffff5fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 8) | (UInt64(i + 1) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 24) | (UInt64(i + 1) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i + 1) << 40) |
                (UInt64(i + 1) >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56) | (UInt64(i + 1) >> (64 -
                56))) & (0xFF000000FF000000)))
            z11 ^= ((((0xffffffffffffff4fu64 << 8) | (0xffffffffffffff4fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff4fu64 <<
                24) | (0xffffffffffffff4fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff4fu64 << 40) | (0xffffffffffffff4fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff4fu64 << 56) | (0xffffffffffffff4fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 8) | (UInt64(i + 1) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 24) | (UInt64(i + 1) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i + 1) << 40) |
                (UInt64(i + 1) >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56) | (UInt64(i + 1) >> (64 -
                56))) & (0xFF000000FF000000)))
            z12 ^= ((((0xffffffffffffff3fu64 << 8) | (0xffffffffffffff3fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff3fu64 <<
                24) | (0xffffffffffffff3fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff3fu64 << 40) | (0xffffffffffffff3fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff3fu64 << 56) | (0xffffffffffffff3fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 8) | (UInt64(i + 1) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 24) | (UInt64(i + 1) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i + 1) << 40) |
                (UInt64(i + 1) >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56) | (UInt64(i + 1) >> (64 -
                56))) & (0xFF000000FF000000)))
            z13 ^= ((((0xffffffffffffff2fu64 << 8) | (0xffffffffffffff2fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff2fu64 <<
                24) | (0xffffffffffffff2fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff2fu64 << 40) | (0xffffffffffffff2fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff2fu64 << 56) | (0xffffffffffffff2fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 8) | (UInt64(i + 1) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 24) | (UInt64(i + 1) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i + 1) << 40) |
                (UInt64(i + 1) >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56) | (UInt64(i + 1) >> (64 -
                56))) & (0xFF000000FF000000)))
            z14 ^= ((((0xffffffffffffff1fu64 << 8) | (0xffffffffffffff1fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff1fu64 <<
                24) | (0xffffffffffffff1fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff1fu64 << 40) | (0xffffffffffffff1fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff1fu64 << 56) | (0xffffffffffffff1fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 8) | (UInt64(i + 1) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 24) | (UInt64(i + 1) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i + 1) << 40) |
                (UInt64(i + 1) >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56) | (UInt64(i + 1) >> (64 -
                56))) & (0xFF000000FF000000)))
            z15 ^= ((((0xffffffffffffff0fu64 << 8) | (0xffffffffffffff0fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff0fu64 <<
                24) | (0xffffffffffffff0fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff0fu64 << 40) | (0xffffffffffffff0fu64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff0fu64 << 56) | (0xffffffffffffff0fu64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 8) | (UInt64(i + 1) >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 24) | (UInt64(i + 1) >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i + 1) << 40) |
                (UInt64(i + 1) >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56) | (UInt64(i + 1) >> (64 -
                56))) & (0xFF000000FF000000)))

            y15 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z10 >> (8 * 3))] ^ T[4 * 256 + toIndex(z15 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z5 >> (8 * 7))]
            y14 = T[0 * 256 + toIndex(z15 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z9 >> (8 * 3))] ^ T[4 * 256 + toIndex(z14 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z4 >> (8 * 7))]
            y13 = T[0 * 256 + toIndex(z14 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z8 >> (8 * 3))] ^ T[4 * 256 + toIndex(z13 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z15 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z3 >> (8 * 7))]
            y12 = T[0 * 256 + toIndex(z13 >> (8 * 0))] ^ T[1 * 256 + toIndex(z15 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z12 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z14 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z2 >> (8 * 7))]
            y11 = T[0 * 256 + toIndex(z12 >> (8 * 0))] ^ T[1 * 256 + toIndex(z14 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z11 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z13 >> (8 * 5))] ^ T[6 * 256 + toIndex(z15 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z1 >> (8 * 7))]
            y10 = T[0 * 256 + toIndex(z11 >> (8 * 0))] ^ T[1 * 256 + toIndex(z13 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z15 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z10 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z12 >> (8 * 5))] ^ T[6 * 256 + toIndex(z14 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z0 >> (8 * 7))]
            y9 = T[0 * 256 + toIndex(z10 >> (8 * 0))] ^ T[1 * 256 + toIndex(z12 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z14 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z9 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z11 >> (8 * 5))] ^ T[6 * 256 + toIndex(z13 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z15 >> (8 * 7))]
            y8 = T[0 * 256 + toIndex(z9 >> (8 * 0))] ^ T[1 * 256 + toIndex(z11 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z13 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z8 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z10 >> (8 * 5))] ^ T[6 * 256 + toIndex(z12 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z14 >> (8 * 7))]
            y7 = T[0 * 256 + toIndex(z8 >> (8 * 0))] ^ T[1 * 256 + toIndex(z10 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z12 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z9 >> (8 * 5))] ^ T[6 * 256 + toIndex(z11 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z13 >> (8 * 7))]
            y6 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z9 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z11 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z8 >> (8 * 5))] ^ T[6 * 256 + toIndex(z10 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z12 >> (8 * 7))]
            y5 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z8 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z10 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z9 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z11 >> (8 * 7))]
            y4 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z9 >> (8 * 2))] ^ T[3 * 256 + toIndex(z15 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z8 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z10 >> (8 * 7))]
            y3 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z8 >> (8 * 2))] ^ T[3 * 256 + toIndex(z14 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z9 >> (8 * 7))]
            y2 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z13 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z8 >> (8 * 7))]
            y1 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z12 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z7 >> (8 * 7))]
            y0 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z11 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z6 >> (8 * 7))]
        }

        y0 ^= ((((0xffffffffffffffffu64 << 8) | (0xffffffffffffffffu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffffu64 <<
            24) | (0xffffffffffffffffu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffffu64 << 40) | (0xffffffffffffffffu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffffu64 << 56) | (0xffffffffffffffffu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 8) | (13u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 << 24) | (13u64 >>
            (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 40) | (13u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((13u64 <<
            56) | (13u64 >> (64 - 56))) & (0xFF000000FF000000)))

        y1 ^= ((((0xffffffffffffffefu64 << 8) | (0xffffffffffffffefu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffefu64 <<
            24) | (0xffffffffffffffefu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffefu64 << 40) | (0xffffffffffffffefu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffefu64 << 56) | (0xffffffffffffffefu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 8) | (13u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 << 24) | (13u64 >>
            (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 40) | (13u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((13u64 <<
            56) | (13u64 >> (64 - 56))) & (0xFF000000FF000000)))
        y2 ^= ((((0xffffffffffffffdfu64 << 8) | (0xffffffffffffffdfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffdfu64 <<
            24) | (0xffffffffffffffdfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffdfu64 << 40) | (0xffffffffffffffdfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffdfu64 << 56) | (0xffffffffffffffdfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 8) | (13u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 << 24) | (13u64 >>
            (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 40) | (13u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((13u64 <<
            56) | (13u64 >> (64 - 56))) & (0xFF000000FF000000)))
        y3 ^= ((((0xffffffffffffffcfu64 << 8) | (0xffffffffffffffcfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffcfu64 <<
            24) | (0xffffffffffffffcfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffcfu64 << 40) | (0xffffffffffffffcfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffcfu64 << 56) | (0xffffffffffffffcfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 8) | (13u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 << 24) | (13u64 >>
            (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 40) | (13u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((13u64 <<
            56) | (13u64 >> (64 - 56))) & (0xFF000000FF000000)))
        y4 ^= ((((0xffffffffffffffbfu64 << 8) | (0xffffffffffffffbfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffbfu64 <<
            24) | (0xffffffffffffffbfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffbfu64 << 40) | (0xffffffffffffffbfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffbfu64 << 56) | (0xffffffffffffffbfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 8) | (13u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 << 24) | (13u64 >>
            (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 40) | (13u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((13u64 <<
            56) | (13u64 >> (64 - 56))) & (0xFF000000FF000000)))
        y5 ^= ((((0xffffffffffffffafu64 << 8) | (0xffffffffffffffafu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffafu64 <<
            24) | (0xffffffffffffffafu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffafu64 << 40) | (0xffffffffffffffafu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffafu64 << 56) | (0xffffffffffffffafu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 8) | (13u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 << 24) | (13u64 >>
            (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 40) | (13u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((13u64 <<
            56) | (13u64 >> (64 - 56))) & (0xFF000000FF000000)))
        y6 ^= ((((0xffffffffffffff9fu64 << 8) | (0xffffffffffffff9fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff9fu64 <<
            24) | (0xffffffffffffff9fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff9fu64 << 40) | (0xffffffffffffff9fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff9fu64 << 56) | (0xffffffffffffff9fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 8) | (13u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 << 24) | (13u64 >>
            (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 40) | (13u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((13u64 <<
            56) | (13u64 >> (64 - 56))) & (0xFF000000FF000000)))
        y7 ^= ((((0xffffffffffffff8fu64 << 8) | (0xffffffffffffff8fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff8fu64 <<
            24) | (0xffffffffffffff8fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff8fu64 << 40) | (0xffffffffffffff8fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff8fu64 << 56) | (0xffffffffffffff8fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 8) | (13u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 << 24) | (13u64 >>
            (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 40) | (13u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((13u64 <<
            56) | (13u64 >> (64 - 56))) & (0xFF000000FF000000)))
        y8 ^= ((((0xffffffffffffff7fu64 << 8) | (0xffffffffffffff7fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff7fu64 <<
            24) | (0xffffffffffffff7fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff7fu64 << 40) | (0xffffffffffffff7fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff7fu64 << 56) | (0xffffffffffffff7fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 8) | (13u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 << 24) | (13u64 >>
            (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 40) | (13u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((13u64 <<
            56) | (13u64 >> (64 - 56))) & (0xFF000000FF000000)))
        y9 ^= ((((0xffffffffffffff6fu64 << 8) | (0xffffffffffffff6fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff6fu64 <<
            24) | (0xffffffffffffff6fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff6fu64 << 40) | (0xffffffffffffff6fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff6fu64 << 56) | (0xffffffffffffff6fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 8) | (13u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 << 24) | (13u64 >>
            (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 40) | (13u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((13u64 <<
            56) | (13u64 >> (64 - 56))) & (0xFF000000FF000000)))
        y10 ^= ((((0xffffffffffffff5fu64 << 8) | (0xffffffffffffff5fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff5fu64 <<
            24) | (0xffffffffffffff5fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff5fu64 << 40) | (0xffffffffffffff5fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff5fu64 << 56) | (0xffffffffffffff5fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 8) | (13u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 << 24) | (13u64 >>
            (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 40) | (13u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((13u64 <<
            56) | (13u64 >> (64 - 56))) & (0xFF000000FF000000)))
        y11 ^= ((((0xffffffffffffff4fu64 << 8) | (0xffffffffffffff4fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff4fu64 <<
            24) | (0xffffffffffffff4fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff4fu64 << 40) | (0xffffffffffffff4fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff4fu64 << 56) | (0xffffffffffffff4fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 8) | (13u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 << 24) | (13u64 >>
            (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 40) | (13u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((13u64 <<
            56) | (13u64 >> (64 - 56))) & (0xFF000000FF000000)))
        y12 ^= ((((0xffffffffffffff3fu64 << 8) | (0xffffffffffffff3fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff3fu64 <<
            24) | (0xffffffffffffff3fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff3fu64 << 40) | (0xffffffffffffff3fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff3fu64 << 56) | (0xffffffffffffff3fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 8) | (13u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 << 24) | (13u64 >>
            (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 40) | (13u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((13u64 <<
            56) | (13u64 >> (64 - 56))) & (0xFF000000FF000000)))
        y13 ^= ((((0xffffffffffffff2fu64 << 8) | (0xffffffffffffff2fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff2fu64 <<
            24) | (0xffffffffffffff2fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff2fu64 << 40) | (0xffffffffffffff2fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff2fu64 << 56) | (0xffffffffffffff2fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 8) | (13u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 << 24) | (13u64 >>
            (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 40) | (13u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((13u64 <<
            56) | (13u64 >> (64 - 56))) & (0xFF000000FF000000)))
        y14 ^= ((((0xffffffffffffff1fu64 << 8) | (0xffffffffffffff1fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff1fu64 <<
            24) | (0xffffffffffffff1fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff1fu64 << 40) | (0xffffffffffffff1fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff1fu64 << 56) | (0xffffffffffffff1fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 8) | (13u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 << 24) | (13u64 >>
            (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 40) | (13u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((13u64 <<
            56) | (13u64 >> (64 - 56))) & (0xFF000000FF000000)))
        y15 ^= ((((0xffffffffffffff0fu64 << 8) | (0xffffffffffffff0fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff0fu64 <<
            24) | (0xffffffffffffff0fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff0fu64 << 40) | (0xffffffffffffff0fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff0fu64 << 56) | (0xffffffffffffff0fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 8) | (13u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 << 24) | (13u64 >>
            (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 40) | (13u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((13u64 <<
            56) | (13u64 >> (64 - 56))) & (0xFF000000FF000000)))

        s15 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y10 >> (8 * 3))] ^ T[4 * 256 + toIndex(y15 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(y5 >> (8 * 7))]

        s14 = T[0 * 256 + toIndex(y15 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y9 >> (8 * 3))] ^ T[4 * 256 + toIndex(y14 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(y4 >> (8 * 7))]
        s13 = T[0 * 256 + toIndex(y14 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y8 >> (8 * 3))] ^ T[4 * 256 + toIndex(y13 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y15 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(y3 >> (8 * 7))]
        s12 = T[0 * 256 + toIndex(y13 >> (8 * 0))] ^ T[1 * 256 + toIndex(y15 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y12 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y14 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(y2 >> (8 * 7))]
        s11 = T[0 * 256 + toIndex(y12 >> (8 * 0))] ^ T[1 * 256 + toIndex(y14 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y11 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y13 >> (8 * 5))] ^ T[6 * 256 + toIndex(y15 >> (8 * 6))] ^ T[7 * 256 + toIndex(y1 >> (8 * 7))]
        s10 = T[0 * 256 + toIndex(y11 >> (8 * 0))] ^ T[1 * 256 + toIndex(y13 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y15 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y10 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y12 >> (8 * 5))] ^ T[6 * 256 + toIndex(y14 >> (8 * 6))] ^ T[7 * 256 + toIndex(y0 >> (8 * 7))]
        s9 = T[0 * 256 + toIndex(y10 >> (8 * 0))] ^ T[1 * 256 + toIndex(y12 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y14 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y9 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y11 >> (8 * 5))] ^ T[6 * 256 + toIndex(y13 >> (8 * 6))] ^ T[7 * 256 + toIndex(y15 >> (8 * 7))]
        s8 = T[0 * 256 + toIndex(y9 >> (8 * 0))] ^ T[1 * 256 + toIndex(y11 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y13 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y8 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y10 >> (8 * 5))] ^ T[6 * 256 + toIndex(y12 >> (8 * 6))] ^ T[7 * 256 + toIndex(y14 >> (8 * 7))]
        s7 = T[0 * 256 + toIndex(y8 >> (8 * 0))] ^ T[1 * 256 + toIndex(y10 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y12 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y9 >> (8 * 5))] ^ T[6 * 256 + toIndex(y11 >> (8 * 6))] ^ T[7 * 256 + toIndex(y13 >> (8 * 7))]
        s6 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y9 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y11 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y8 >> (8 * 5))] ^ T[6 * 256 + toIndex(y10 >> (8 * 6))] ^ T[7 * 256 + toIndex(y12 >> (8 * 7))]
        s5 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y8 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y10 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y9 >> (8 * 6))] ^ T[7 * 256 + toIndex(y11 >> (8 * 7))]
        s4 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y9 >> (8 * 2))] ^ T[3 * 256 + toIndex(y15 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y8 >> (8 * 6))] ^ T[7 * 256 + toIndex(y10 >> (8 * 7))]
        s3 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y8 >> (8 * 2))] ^ T[3 * 256 + toIndex(y14 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(y9 >> (8 * 7))]
        s2 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y13 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(y8 >> (8 * 7))]
        s1 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y12 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(y7 >> (8 * 7))]
        s0 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y11 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(y6 >> (8 * 7))]

        w0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0

        w1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w8 ^= ((((0x8000000000000000u64 << 8) | (0x8000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x8000000000000000u64 <<
            24) | (0x8000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x8000000000000000u64 << 40) | (0x8000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x8000000000000000u64 << 56) | (0x8000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w9 ^= ((((0x9000000000000000u64 << 8) | (0x9000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x9000000000000000u64 <<
            24) | (0x9000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x9000000000000000u64 << 40) | (0x9000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x9000000000000000u64 << 56) | (0x9000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w10 ^= ((((0xa000000000000000u64 << 8) | (0xa000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xa000000000000000u64 <<
            24) | (0xa000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xa000000000000000u64 << 40) | (0xa000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xa000000000000000u64 << 56) | (0xa000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w11 ^= ((((0xb000000000000000u64 << 8) | (0xb000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xb000000000000000u64 <<
            24) | (0xb000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xb000000000000000u64 << 40) | (0xb000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xb000000000000000u64 << 56) | (0xb000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w12 ^= ((((0xc000000000000000u64 << 8) | (0xc000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xc000000000000000u64 <<
            24) | (0xc000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xc000000000000000u64 << 40) | (0xc000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xc000000000000000u64 << 56) | (0xc000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w13 ^= ((((0xd000000000000000u64 << 8) | (0xd000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xd000000000000000u64 <<
            24) | (0xd000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xd000000000000000u64 << 40) | (0xd000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xd000000000000000u64 << 56) | (0xd000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w14 ^= ((((0xe000000000000000u64 << 8) | (0xe000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xe000000000000000u64 <<
            24) | (0xe000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xe000000000000000u64 << 40) | (0xe000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xe000000000000000u64 << 56) | (0xe000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w15 ^= ((((0xf000000000000000u64 << 8) | (0xf000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xf000000000000000u64 <<
            24) | (0xf000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xf000000000000000u64 << 40) | (0xf000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xf000000000000000u64 << 56) | (0xf000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0

        z15 = T[0 * 256 + toIndex(w15 >> (8 * 0))] ^ T[1 * 256 + toIndex(w0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w1 >> (8 * 2))] ^ T[3 * 256 + toIndex(w2 >> (8 * 3))] ^ T[4 * 256 + toIndex(w3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w4 >> (8 * 5))] ^ T[6 * 256 + toIndex(w5 >> (8 * 6))] ^ T[7 * 256 + toIndex(w10 >> (8 * 7))]
        z14 = T[0 * 256 + toIndex(w14 >> (8 * 0))] ^ T[1 * 256 + toIndex(w15 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w0 >> (8 * 2))] ^ T[3 * 256 + toIndex(w1 >> (8 * 3))] ^ T[4 * 256 + toIndex(w2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w3 >> (8 * 5))] ^ T[6 * 256 + toIndex(w4 >> (8 * 6))] ^ T[7 * 256 + toIndex(w9 >> (8 * 7))]
        z13 = T[0 * 256 + toIndex(w13 >> (8 * 0))] ^ T[1 * 256 + toIndex(w14 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w15 >> (8 * 2))] ^ T[3 * 256 + toIndex(w0 >> (8 * 3))] ^ T[4 * 256 + toIndex(w1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w2 >> (8 * 5))] ^ T[6 * 256 + toIndex(w3 >> (8 * 6))] ^ T[7 * 256 + toIndex(w8 >> (8 * 7))]
        z12 = T[0 * 256 + toIndex(w12 >> (8 * 0))] ^ T[1 * 256 + toIndex(w13 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w14 >> (8 * 2))] ^ T[3 * 256 + toIndex(w15 >> (8 * 3))] ^ T[4 * 256 + toIndex(w0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w1 >> (8 * 5))] ^ T[6 * 256 + toIndex(w2 >> (8 * 6))] ^ T[7 * 256 + toIndex(w7 >> (8 * 7))]
        z11 = T[0 * 256 + toIndex(w11 >> (8 * 0))] ^ T[1 * 256 + toIndex(w12 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w13 >> (8 * 2))] ^ T[3 * 256 + toIndex(w14 >> (8 * 3))] ^ T[4 * 256 + toIndex(w15 >> (8 * 4))] ^ T[5 *
                256 + toIndex(w0 >> (8 * 5))] ^ T[6 * 256 + toIndex(w1 >> (8 * 6))] ^ T[7 * 256 + toIndex(w6 >> (8 * 7))]
        z10 = T[0 * 256 + toIndex(w10 >> (8 * 0))] ^ T[1 * 256 + toIndex(w11 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w12 >> (8 * 2))] ^ T[3 * 256 + toIndex(w13 >> (8 * 3))] ^ T[4 * 256 + toIndex(w14 >> (8 * 4))] ^ T[5 *
                256 + toIndex(w15 >> (8 * 5))] ^ T[6 * 256 + toIndex(w0 >> (8 * 6))] ^ T[7 * 256 + toIndex(w5 >> (8 * 7)
            )]
        z9 = T[0 * 256 + toIndex(w9 >> (8 * 0))] ^ T[1 * 256 + toIndex(w10 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w11 >> (8 * 2))] ^ T[3 * 256 + toIndex(w12 >> (8 * 3))] ^ T[4 * 256 + toIndex(w13 >> (8 * 4))] ^ T[5 *
                256 + toIndex(w14 >> (8 * 5))] ^ T[6 * 256 + toIndex(w15 >> (8 * 6))] ^ T[7 * 256 + toIndex(w4 >> (8 * 7)
            )]
        z8 = T[0 * 256 + toIndex(w8 >> (8 * 0))] ^ T[1 * 256 + toIndex(w9 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w10 >> (8 * 2))] ^ T[3 * 256 + toIndex(w11 >> (8 * 3))] ^ T[4 * 256 + toIndex(w12 >> (8 * 4))] ^ T[5 *
                256 + toIndex(w13 >> (8 * 5))] ^ T[6 * 256 + toIndex(w14 >> (8 * 6))] ^ T[7 * 256 + toIndex(w3 >> (8 * 7)
            )]
        z7 = T[0 * 256 + toIndex(w7 >> (8 * 0))] ^ T[1 * 256 + toIndex(w8 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w9 >> (8 * 2))] ^ T[3 * 256 + toIndex(w10 >> (8 * 3))] ^ T[4 * 256 + toIndex(w11 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w12 >> (8 * 5))] ^ T[6 * 256 + toIndex(w13 >> (8 * 6))] ^ T[7 * 256 + toIndex(w2 >> (8 * 7))]
        z6 = T[0 * 256 + toIndex(w6 >> (8 * 0))] ^ T[1 * 256 + toIndex(w7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w8 >> (8 * 2))] ^ T[3 * 256 + toIndex(w9 >> (8 * 3))] ^ T[4 * 256 + toIndex(w10 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w11 >> (8 * 5))] ^ T[6 * 256 + toIndex(w12 >> (8 * 6))] ^ T[7 * 256 + toIndex(w1 >> (8 * 7))]
        z5 = T[0 * 256 + toIndex(w5 >> (8 * 0))] ^ T[1 * 256 + toIndex(w6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w7 >> (8 * 2))] ^ T[3 * 256 + toIndex(w8 >> (8 * 3))] ^ T[4 * 256 + toIndex(w9 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w10 >> (8 * 5))] ^ T[6 * 256 + toIndex(w11 >> (8 * 6))] ^ T[7 * 256 + toIndex(w0 >> (8 * 7))]
        z4 = T[0 * 256 + toIndex(w4 >> (8 * 0))] ^ T[1 * 256 + toIndex(w5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w6 >> (8 * 2))] ^ T[3 * 256 + toIndex(w7 >> (8 * 3))] ^ T[4 * 256 + toIndex(w8 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w9 >> (8 * 5))] ^ T[6 * 256 + toIndex(w10 >> (8 * 6))] ^ T[7 * 256 + toIndex(w15 >> (8 * 7))]
        z3 = T[0 * 256 + toIndex(w3 >> (8 * 0))] ^ T[1 * 256 + toIndex(w4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w5 >> (8 * 2))] ^ T[3 * 256 + toIndex(w6 >> (8 * 3))] ^ T[4 * 256 + toIndex(w7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w8 >> (8 * 5))] ^ T[6 * 256 + toIndex(w9 >> (8 * 6))] ^ T[7 * 256 + toIndex(w14 >> (8 * 7))]
        z2 = T[0 * 256 + toIndex(w2 >> (8 * 0))] ^ T[1 * 256 + toIndex(w3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w4 >> (8 * 2))] ^ T[3 * 256 + toIndex(w5 >> (8 * 3))] ^ T[4 * 256 + toIndex(w6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w7 >> (8 * 5))] ^ T[6 * 256 + toIndex(w8 >> (8 * 6))] ^ T[7 * 256 + toIndex(w13 >> (8 * 7))]
        z1 = T[0 * 256 + toIndex(w1 >> (8 * 0))] ^ T[1 * 256 + toIndex(w2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w3 >> (8 * 2))] ^ T[3 * 256 + toIndex(w4 >> (8 * 3))] ^ T[4 * 256 + toIndex(w5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w6 >> (8 * 5))] ^ T[6 * 256 + toIndex(w7 >> (8 * 6))] ^ T[7 * 256 + toIndex(w12 >> (8 * 7))]
        z0 = T[0 * 256 + toIndex(w0 >> (8 * 0))] ^ T[1 * 256 + toIndex(w1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w2 >> (8 * 2))] ^ T[3 * 256 + toIndex(w3 >> (8 * 3))] ^ T[4 * 256 + toIndex(w4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w5 >> (8 * 5))] ^ T[6 * 256 + toIndex(w6 >> (8 * 6))] ^ T[7 * 256 + toIndex(w11 >> (8 * 7))]

        for (i in 1..13 : 2) {
            z0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
                24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 56 << 8) | (UInt64(i) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 56 << 24) | (UInt64(i) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 56 <<
                40) | (UInt64(i) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56 << 56) | (UInt64(i) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))

            z1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
                24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 56 << 8) | (UInt64(i) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 56 << 24) | (UInt64(i) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 56 <<
                40) | (UInt64(i) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56 << 56) | (UInt64(i) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            z2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
                24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 56 << 8) | (UInt64(i) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 56 << 24) | (UInt64(i) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 56 <<
                40) | (UInt64(i) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56 << 56) | (UInt64(i) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            z3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
                24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 56 << 8) | (UInt64(i) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 56 << 24) | (UInt64(i) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 56 <<
                40) | (UInt64(i) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56 << 56) | (UInt64(i) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            z4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
                24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 56 << 8) | (UInt64(i) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 56 << 24) | (UInt64(i) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 56 <<
                40) | (UInt64(i) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56 << 56) | (UInt64(i) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            z5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
                24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 56 << 8) | (UInt64(i) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 56 << 24) | (UInt64(i) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 56 <<
                40) | (UInt64(i) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56 << 56) | (UInt64(i) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            z6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
                24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 56 << 8) | (UInt64(i) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 56 << 24) | (UInt64(i) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 56 <<
                40) | (UInt64(i) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56 << 56) | (UInt64(i) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            z7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
                24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 56 << 8) | (UInt64(i) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 56 << 24) | (UInt64(i) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 56 <<
                40) | (UInt64(i) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56 << 56) | (UInt64(i) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            z8 ^= ((((0x8000000000000000u64 << 8) | (0x8000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x8000000000000000u64 <<
                24) | (0x8000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x8000000000000000u64 << 40) | (0x8000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x8000000000000000u64 << 56) | (0x8000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 56 << 8) | (UInt64(i) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 56 << 24) | (UInt64(i) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 56 <<
                40) | (UInt64(i) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56 << 56) | (UInt64(i) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            z9 ^= ((((0x9000000000000000u64 << 8) | (0x9000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x9000000000000000u64 <<
                24) | (0x9000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x9000000000000000u64 << 40) | (0x9000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x9000000000000000u64 << 56) | (0x9000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 56 << 8) | (UInt64(i) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 56 << 24) | (UInt64(i) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 56 <<
                40) | (UInt64(i) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56 << 56) | (UInt64(i) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            z10 ^= ((((0xa000000000000000u64 << 8) | (0xa000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xa000000000000000u64 <<
                24) | (0xa000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xa000000000000000u64 << 40) | (0xa000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xa000000000000000u64 << 56) | (0xa000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 56 << 8) | (UInt64(i) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 56 << 24) | (UInt64(i) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 56 <<
                40) | (UInt64(i) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56 << 56) | (UInt64(i) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            z11 ^= ((((0xb000000000000000u64 << 8) | (0xb000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xb000000000000000u64 <<
                24) | (0xb000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xb000000000000000u64 << 40) | (0xb000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xb000000000000000u64 << 56) | (0xb000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 56 << 8) | (UInt64(i) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 56 << 24) | (UInt64(i) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 56 <<
                40) | (UInt64(i) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56 << 56) | (UInt64(i) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            z12 ^= ((((0xc000000000000000u64 << 8) | (0xc000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xc000000000000000u64 <<
                24) | (0xc000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xc000000000000000u64 << 40) | (0xc000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xc000000000000000u64 << 56) | (0xc000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 56 << 8) | (UInt64(i) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 56 << 24) | (UInt64(i) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 56 <<
                40) | (UInt64(i) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56 << 56) | (UInt64(i) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            z13 ^= ((((0xd000000000000000u64 << 8) | (0xd000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xd000000000000000u64 <<
                24) | (0xd000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xd000000000000000u64 << 40) | (0xd000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xd000000000000000u64 << 56) | (0xd000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 56 << 8) | (UInt64(i) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 56 << 24) | (UInt64(i) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 56 <<
                40) | (UInt64(i) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56 << 56) | (UInt64(i) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            z14 ^= ((((0xe000000000000000u64 << 8) | (0xe000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xe000000000000000u64 <<
                24) | (0xe000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xe000000000000000u64 << 40) | (0xe000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xe000000000000000u64 << 56) | (0xe000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 56 << 8) | (UInt64(i) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 56 << 24) | (UInt64(i) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 56 <<
                40) | (UInt64(i) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56 << 56) | (UInt64(i) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            z15 ^= ((((0xf000000000000000u64 << 8) | (0xf000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xf000000000000000u64 <<
                24) | (0xf000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xf000000000000000u64 << 40) | (0xf000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xf000000000000000u64 << 56) | (0xf000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i) << 56 << 8) | (UInt64(i) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i) << 56 << 24) | (UInt64(i) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i) << 56 <<
                40) | (UInt64(i) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i) << 56 << 56) | (UInt64(i) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))

            y15 = T[0 * 256 + toIndex(z15 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z10 >> (8 * 7))]
            y14 = T[0 * 256 + toIndex(z14 >> (8 * 0))] ^ T[1 * 256 + toIndex(z15 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z9 >> (8 * 7))]
            y13 = T[0 * 256 + toIndex(z13 >> (8 * 0))] ^ T[1 * 256 + toIndex(z14 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z15 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z8 >> (8 * 7))]
            y12 = T[0 * 256 + toIndex(z12 >> (8 * 0))] ^ T[1 * 256 + toIndex(z13 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z14 >> (8 * 2))] ^ T[3 * 256 + toIndex(z15 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z7 >> (8 * 7))]
            y11 = T[0 * 256 + toIndex(z11 >> (8 * 0))] ^ T[1 * 256 + toIndex(z12 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z13 >> (8 * 2))] ^ T[3 * 256 + toIndex(z14 >> (8 * 3))] ^ T[4 * 256 + toIndex(z15 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z6 >> (8 * 7))]
            y10 = T[0 * 256 + toIndex(z10 >> (8 * 0))] ^ T[1 * 256 + toIndex(z11 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z12 >> (8 * 2))] ^ T[3 * 256 + toIndex(z13 >> (8 * 3))] ^ T[4 * 256 + toIndex(z14 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z15 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z5 >> (8 * 7))]
            y9 = T[0 * 256 + toIndex(z9 >> (8 * 0))] ^ T[1 * 256 + toIndex(z10 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z11 >> (8 * 2))] ^ T[3 * 256 + toIndex(z12 >> (8 * 3))] ^ T[4 * 256 + toIndex(z13 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z14 >> (8 * 5))] ^ T[6 * 256 + toIndex(z15 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z4 >> (8 * 7))]
            y8 = T[0 * 256 + toIndex(z8 >> (8 * 0))] ^ T[1 * 256 + toIndex(z9 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z10 >> (8 * 2))] ^ T[3 * 256 + toIndex(z11 >> (8 * 3))] ^ T[4 * 256 + toIndex(z12 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z13 >> (8 * 5))] ^ T[6 * 256 + toIndex(z14 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z3 >> (8 * 7))]
            y7 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z8 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z9 >> (8 * 2))] ^ T[3 * 256 + toIndex(z10 >> (8 * 3))] ^ T[4 * 256 + toIndex(z11 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z12 >> (8 * 5))] ^ T[6 * 256 + toIndex(z13 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z2 >> (8 * 7))]
            y6 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z8 >> (8 * 2))] ^ T[3 * 256 + toIndex(z9 >> (8 * 3))] ^ T[4 * 256 + toIndex(z10 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z11 >> (8 * 5))] ^ T[6 * 256 + toIndex(z12 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z1 >> (8 * 7))]
            y5 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z8 >> (8 * 3))] ^ T[4 * 256 + toIndex(z9 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z10 >> (8 * 5))] ^ T[6 * 256 + toIndex(z11 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z0 >> (8 * 7))]
            y4 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z8 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z9 >> (8 * 5))] ^ T[6 * 256 + toIndex(z10 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z15 >> (8 * 7))]
            y3 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z8 >> (8 * 5))] ^ T[6 * 256 + toIndex(z9 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z14 >> (8 * 7))]
            y2 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z8 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z13 >> (8 * 7))]
            y1 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z12 >> (8 * 7))]
            y0 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z11 >> (8 * 7))]

            y0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
                24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 56 << 8) | (UInt64(i + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 56 << 24) | (UInt64(i + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i +
                1) << 56 << 40) | (UInt64(i + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56 <<
                56) | (UInt64(i + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            y1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
                24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 56 << 8) | (UInt64(i + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 56 << 24) | (UInt64(i + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i +
                1) << 56 << 40) | (UInt64(i + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56 <<
                56) | (UInt64(i + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            y2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
                24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 56 << 8) | (UInt64(i + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 56 << 24) | (UInt64(i + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i +
                1) << 56 << 40) | (UInt64(i + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56 <<
                56) | (UInt64(i + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            y3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
                24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 56 << 8) | (UInt64(i + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 56 << 24) | (UInt64(i + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i +
                1) << 56 << 40) | (UInt64(i + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56 <<
                56) | (UInt64(i + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            y4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
                24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 56 << 8) | (UInt64(i + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 56 << 24) | (UInt64(i + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i +
                1) << 56 << 40) | (UInt64(i + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56 <<
                56) | (UInt64(i + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            y5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
                24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 56 << 8) | (UInt64(i + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 56 << 24) | (UInt64(i + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i +
                1) << 56 << 40) | (UInt64(i + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56 <<
                56) | (UInt64(i + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            y6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
                24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 56 << 8) | (UInt64(i + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 56 << 24) | (UInt64(i + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i +
                1) << 56 << 40) | (UInt64(i + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56 <<
                56) | (UInt64(i + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            y7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
                24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 56 << 8) | (UInt64(i + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 56 << 24) | (UInt64(i + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i +
                1) << 56 << 40) | (UInt64(i + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56 <<
                56) | (UInt64(i + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            y8 ^= ((((0x8000000000000000u64 << 8) | (0x8000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x8000000000000000u64 <<
                24) | (0x8000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x8000000000000000u64 << 40) | (0x8000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x8000000000000000u64 << 56) | (0x8000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 56 << 8) | (UInt64(i + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 56 << 24) | (UInt64(i + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i +
                1) << 56 << 40) | (UInt64(i + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56 <<
                56) | (UInt64(i + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            y9 ^= ((((0x9000000000000000u64 << 8) | (0x9000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x9000000000000000u64 <<
                24) | (0x9000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x9000000000000000u64 << 40) | (0x9000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x9000000000000000u64 << 56) | (0x9000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 56 << 8) | (UInt64(i + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 56 << 24) | (UInt64(i + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i +
                1) << 56 << 40) | (UInt64(i + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56 <<
                56) | (UInt64(i + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            y10 ^= ((((0xa000000000000000u64 << 8) | (0xa000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xa000000000000000u64 <<
                24) | (0xa000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xa000000000000000u64 << 40) | (0xa000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xa000000000000000u64 << 56) | (0xa000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 56 << 8) | (UInt64(i + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 56 << 24) | (UInt64(i + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i +
                1) << 56 << 40) | (UInt64(i + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56 <<
                56) | (UInt64(i + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            y11 ^= ((((0xb000000000000000u64 << 8) | (0xb000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xb000000000000000u64 <<
                24) | (0xb000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xb000000000000000u64 << 40) | (0xb000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xb000000000000000u64 << 56) | (0xb000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 56 << 8) | (UInt64(i + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 56 << 24) | (UInt64(i + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i +
                1) << 56 << 40) | (UInt64(i + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56 <<
                56) | (UInt64(i + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            y12 ^= ((((0xc000000000000000u64 << 8) | (0xc000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xc000000000000000u64 <<
                24) | (0xc000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xc000000000000000u64 << 40) | (0xc000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xc000000000000000u64 << 56) | (0xc000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 56 << 8) | (UInt64(i + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 56 << 24) | (UInt64(i + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i +
                1) << 56 << 40) | (UInt64(i + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56 <<
                56) | (UInt64(i + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            y13 ^= ((((0xd000000000000000u64 << 8) | (0xd000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xd000000000000000u64 <<
                24) | (0xd000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xd000000000000000u64 << 40) | (0xd000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xd000000000000000u64 << 56) | (0xd000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 56 << 8) | (UInt64(i + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 56 << 24) | (UInt64(i + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i +
                1) << 56 << 40) | (UInt64(i + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56 <<
                56) | (UInt64(i + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            y14 ^= ((((0xe000000000000000u64 << 8) | (0xe000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xe000000000000000u64 <<
                24) | (0xe000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xe000000000000000u64 << 40) | (0xe000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xe000000000000000u64 << 56) | (0xe000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 56 << 8) | (UInt64(i + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 56 << 24) | (UInt64(i + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i +
                1) << 56 << 40) | (UInt64(i + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56 <<
                56) | (UInt64(i + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            y15 ^= ((((0xf000000000000000u64 << 8) | (0xf000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xf000000000000000u64 <<
                24) | (0xf000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xf000000000000000u64 << 40) | (0xf000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xf000000000000000u64 << 56) | (0xf000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(i + 1) << 56 << 8) | (UInt64(i + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(i + 1) << 56 << 24) | (UInt64(i + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(i +
                1) << 56 << 40) | (UInt64(i + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(i + 1) << 56 <<
                56) | (UInt64(i + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))

            z15 = T[0 * 256 + toIndex(y15 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y10 >> (8 * 7))]
            z14 = T[0 * 256 + toIndex(y14 >> (8 * 0))] ^ T[1 * 256 + toIndex(y15 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y9 >> (8 * 7))]
            z13 = T[0 * 256 + toIndex(y13 >> (8 * 0))] ^ T[1 * 256 + toIndex(y14 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y15 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y8 >> (8 * 7))]
            z12 = T[0 * 256 + toIndex(y12 >> (8 * 0))] ^ T[1 * 256 + toIndex(y13 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y14 >> (8 * 2))] ^ T[3 * 256 + toIndex(y15 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y7 >> (8 * 7))]
            z11 = T[0 * 256 + toIndex(y11 >> (8 * 0))] ^ T[1 * 256 + toIndex(y12 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y13 >> (8 * 2))] ^ T[3 * 256 + toIndex(y14 >> (8 * 3))] ^ T[4 * 256 + toIndex(y15 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y6 >> (8 * 7))]
            z10 = T[0 * 256 + toIndex(y10 >> (8 * 0))] ^ T[1 * 256 + toIndex(y11 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y12 >> (8 * 2))] ^ T[3 * 256 + toIndex(y13 >> (8 * 3))] ^ T[4 * 256 + toIndex(y14 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y15 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y5 >> (8 * 7))]
            z9 = T[0 * 256 + toIndex(y9 >> (8 * 0))] ^ T[1 * 256 + toIndex(y10 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y11 >> (8 * 2))] ^ T[3 * 256 + toIndex(y12 >> (8 * 3))] ^ T[4 * 256 + toIndex(y13 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y14 >> (8 * 5))] ^ T[6 * 256 + toIndex(y15 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y4 >> (8 * 7))]
            z8 = T[0 * 256 + toIndex(y8 >> (8 * 0))] ^ T[1 * 256 + toIndex(y9 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y10 >> (8 * 2))] ^ T[3 * 256 + toIndex(y11 >> (8 * 3))] ^ T[4 * 256 + toIndex(y12 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y13 >> (8 * 5))] ^ T[6 * 256 + toIndex(y14 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y3 >> (8 * 7))]
            z7 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y8 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y9 >> (8 * 2))] ^ T[3 * 256 + toIndex(y10 >> (8 * 3))] ^ T[4 * 256 + toIndex(y11 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y12 >> (8 * 5))] ^ T[6 * 256 + toIndex(y13 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y2 >> (8 * 7))]
            z6 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y8 >> (8 * 2))] ^ T[3 * 256 + toIndex(y9 >> (8 * 3))] ^ T[4 * 256 + toIndex(y10 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y11 >> (8 * 5))] ^ T[6 * 256 + toIndex(y12 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y1 >> (8 * 7))]
            z5 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y8 >> (8 * 3))] ^ T[4 * 256 + toIndex(y9 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y10 >> (8 * 5))] ^ T[6 * 256 + toIndex(y11 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y0 >> (8 * 7))]
            z4 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y8 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y9 >> (8 * 5))] ^ T[6 * 256 + toIndex(y10 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y15 >> (8 * 7))]
            z3 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y8 >> (8 * 5))] ^ T[6 * 256 + toIndex(y9 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y14 >> (8 * 7))]
            z2 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y8 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y13 >> (8 * 7))]
            z1 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y12 >> (8 * 7))]
            z0 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y11 >> (8 * 7))]
        }

        z0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        z1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        z2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        z3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        z4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        z5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        z6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        z7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        z8 ^= ((((0x8000000000000000u64 << 8) | (0x8000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x8000000000000000u64 <<
            24) | (0x8000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x8000000000000000u64 << 40) | (0x8000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x8000000000000000u64 << 56) | (0x8000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        z9 ^= ((((0x9000000000000000u64 << 8) | (0x9000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x9000000000000000u64 <<
            24) | (0x9000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x9000000000000000u64 << 40) | (0x9000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x9000000000000000u64 << 56) | (0x9000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        z10 ^= ((((0xa000000000000000u64 << 8) | (0xa000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xa000000000000000u64 <<
            24) | (0xa000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xa000000000000000u64 << 40) | (0xa000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xa000000000000000u64 << 56) | (0xa000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        z11 ^= ((((0xb000000000000000u64 << 8) | (0xb000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xb000000000000000u64 <<
            24) | (0xb000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xb000000000000000u64 << 40) | (0xb000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xb000000000000000u64 << 56) | (0xb000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        z12 ^= ((((0xc000000000000000u64 << 8) | (0xc000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xc000000000000000u64 <<
            24) | (0xc000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xc000000000000000u64 << 40) | (0xc000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xc000000000000000u64 << 56) | (0xc000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        z13 ^= ((((0xd000000000000000u64 << 8) | (0xd000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xd000000000000000u64 <<
            24) | (0xd000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xd000000000000000u64 << 40) | (0xd000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xd000000000000000u64 << 56) | (0xd000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        z14 ^= ((((0xe000000000000000u64 << 8) | (0xe000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xe000000000000000u64 <<
            24) | (0xe000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xe000000000000000u64 << 40) | (0xe000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xe000000000000000u64 << 56) | (0xe000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        z15 ^= ((((0xf000000000000000u64 << 8) | (0xf000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xf000000000000000u64 <<
            24) | (0xf000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xf000000000000000u64 << 40) | (0xf000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xf000000000000000u64 << 56) | (0xf000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))

        y15 = T[0 * 256 + toIndex(z15 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(z10 >> (8 * 7))]
        y14 = T[0 * 256 + toIndex(z14 >> (8 * 0))] ^ T[1 * 256 + toIndex(z15 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(z9 >> (8 * 7))]
        y13 = T[0 * 256 + toIndex(z13 >> (8 * 0))] ^ T[1 * 256 + toIndex(z14 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z15 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(z8 >> (8 * 7))]
        y12 = T[0 * 256 + toIndex(z12 >> (8 * 0))] ^ T[1 * 256 + toIndex(z13 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z14 >> (8 * 2))] ^ T[3 * 256 + toIndex(z15 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(z7 >> (8 * 7))]
        y11 = T[0 * 256 + toIndex(z11 >> (8 * 0))] ^ T[1 * 256 + toIndex(z12 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z13 >> (8 * 2))] ^ T[3 * 256 + toIndex(z14 >> (8 * 3))] ^ T[4 * 256 + toIndex(z15 >> (8 * 4))] ^ T[5 *
                256 + toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(z6 >> (8 * 7))]
        y10 = T[0 * 256 + toIndex(z10 >> (8 * 0))] ^ T[1 * 256 + toIndex(z11 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z12 >> (8 * 2))] ^ T[3 * 256 + toIndex(z13 >> (8 * 3))] ^ T[4 * 256 + toIndex(z14 >> (8 * 4))] ^ T[5 *
                256 + toIndex(z15 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(z5 >> (8 * 7)
            )]
        y9 = T[0 * 256 + toIndex(z9 >> (8 * 0))] ^ T[1 * 256 + toIndex(z10 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z11 >> (8 * 2))] ^ T[3 * 256 + toIndex(z12 >> (8 * 3))] ^ T[4 * 256 + toIndex(z13 >> (8 * 4))] ^ T[5 *
                256 + toIndex(z14 >> (8 * 5))] ^ T[6 * 256 + toIndex(z15 >> (8 * 6))] ^ T[7 * 256 + toIndex(z4 >> (8 * 7)
            )]
        y8 = T[0 * 256 + toIndex(z8 >> (8 * 0))] ^ T[1 * 256 + toIndex(z9 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z10 >> (8 * 2))] ^ T[3 * 256 + toIndex(z11 >> (8 * 3))] ^ T[4 * 256 + toIndex(z12 >> (8 * 4))] ^ T[5 *
                256 + toIndex(z13 >> (8 * 5))] ^ T[6 * 256 + toIndex(z14 >> (8 * 6))] ^ T[7 * 256 + toIndex(z3 >> (8 * 7)
            )]
        y7 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z8 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z9 >> (8 * 2))] ^ T[3 * 256 + toIndex(z10 >> (8 * 3))] ^ T[4 * 256 + toIndex(z11 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z12 >> (8 * 5))] ^ T[6 * 256 + toIndex(z13 >> (8 * 6))] ^ T[7 * 256 + toIndex(z2 >> (8 * 7))]
        y6 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z8 >> (8 * 2))] ^ T[3 * 256 + toIndex(z9 >> (8 * 3))] ^ T[4 * 256 + toIndex(z10 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z11 >> (8 * 5))] ^ T[6 * 256 + toIndex(z12 >> (8 * 6))] ^ T[7 * 256 + toIndex(z1 >> (8 * 7))]
        y5 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z8 >> (8 * 3))] ^ T[4 * 256 + toIndex(z9 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z10 >> (8 * 5))] ^ T[6 * 256 + toIndex(z11 >> (8 * 6))] ^ T[7 * 256 + toIndex(z0 >> (8 * 7))]
        y4 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z8 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z9 >> (8 * 5))] ^ T[6 * 256 + toIndex(z10 >> (8 * 6))] ^ T[7 * 256 + toIndex(z15 >> (8 * 7))]
        y3 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z8 >> (8 * 5))] ^ T[6 * 256 + toIndex(z9 >> (8 * 6))] ^ T[7 * 256 + toIndex(z14 >> (8 * 7))]
        y2 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z8 >> (8 * 6))] ^ T[7 * 256 + toIndex(z13 >> (8 * 7))]
        y1 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(z12 >> (8 * 7))]
        y0 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(z11 >> (8 * 7))]

        state[0] ^= s0 ^ y0
        state[1] ^= s1 ^ y1
        state[2] ^= s2 ^ y2
        state[3] ^= s3 ^ y3
        state[4] ^= s4 ^ y4
        state[5] ^= s5 ^ y5
        state[6] ^= s6 ^ y6
        state[7] ^= s7 ^ y7
        state[8] ^= s8 ^ y8
        state[9] ^= s9 ^ y9
        state[10] ^= s10 ^ y10
        state[11] ^= s11 ^ y11
        state[12] ^= s12 ^ y12
        state[13] ^= s13 ^ y13
        state[14] ^= s14 ^ y14
        state[15] ^= s15 ^ y15
    }

    @OverflowWrapping
    protected override func outputTransformation(): Unit {
        var y0: UInt64 = 0
        var y1: UInt64 = 0
        var y2: UInt64 = 0
        var y3: UInt64 = 0
        var y4: UInt64 = 0
        var y5: UInt64 = 0
        var y6: UInt64 = 0
        var y7: UInt64 = 0
        var y8: UInt64 = 0
        var y9: UInt64 = 0
        var y10: UInt64 = 0
        var y11: UInt64 = 0
        var y12: UInt64 = 0
        var y13: UInt64 = 0
        var y14: UInt64 = 0
        var y15: UInt64 = 0

        var z0: UInt64 = 0
        var z1: UInt64 = 0
        var z2: UInt64 = 0
        var z3: UInt64 = 0
        var z4: UInt64 = 0
        var z5: UInt64 = 0
        var z6: UInt64 = 0
        var z7: UInt64 = 0
        var z8: UInt64 = 0
        var z9: UInt64 = 0
        var z10: UInt64 = 0
        var z11: UInt64 = 0
        var z12: UInt64 = 0
        var z13: UInt64 = 0
        var z14: UInt64 = 0
        var z15: UInt64 = 0

        var w1: UInt64 = 0
        var w2: UInt64 = 0
        var w3: UInt64 = 0
        var w4: UInt64 = 0
        var w5: UInt64 = 0
        var w6: UInt64 = 0
        var w7: UInt64 = 0
        var w8: UInt64 = 0
        var w9: UInt64 = 0
        var w10: UInt64 = 0
        var w11: UInt64 = 0
        var w12: UInt64 = 0
        var w13: UInt64 = 0
        var w14: UInt64 = 0
        var w15: UInt64 = 0

        var s0: UInt64 = 0
        var s1: UInt64 = 0
        var s2: UInt64 = 0
        var s3: UInt64 = 0
        var s4: UInt64 = 0
        var s5: UInt64 = 0
        var s6: UInt64 = 0
        var s7: UInt64 = 0
        var s8: UInt64 = 0
        var s9: UInt64 = 0
        var s10: UInt64 = 0
        var s11: UInt64 = 0
        var s12: UInt64 = 0
        var s13: UInt64 = 0
        var s14: UInt64 = 0
        var s15: UInt64 = 0

        var w0 = state[0]
        w1 = state[1]
        w2 = state[2]
        w3 = state[3]
        w4 = state[4]
        w5 = state[5]
        w6 = state[6]
        w7 = state[7]
        w8 = state[8]
        w9 = state[9]
        w10 = state[10]
        w11 = state[11]
        w12 = state[12]
        w13 = state[13]
        w14 = state[14]
        w15 = state[15]

        w0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0

        w1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w8 ^= ((((0x8000000000000000u64 << 8) | (0x8000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x8000000000000000u64 <<
            24) | (0x8000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x8000000000000000u64 << 40) | (0x8000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x8000000000000000u64 << 56) | (0x8000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w9 ^= ((((0x9000000000000000u64 << 8) | (0x9000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x9000000000000000u64 <<
            24) | (0x9000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x9000000000000000u64 << 40) | (0x9000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x9000000000000000u64 << 56) | (0x9000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w10 ^= ((((0xa000000000000000u64 << 8) | (0xa000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xa000000000000000u64 <<
            24) | (0xa000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xa000000000000000u64 << 40) | (0xa000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xa000000000000000u64 << 56) | (0xa000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w11 ^= ((((0xb000000000000000u64 << 8) | (0xb000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xb000000000000000u64 <<
            24) | (0xb000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xb000000000000000u64 << 40) | (0xb000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xb000000000000000u64 << 56) | (0xb000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w12 ^= ((((0xc000000000000000u64 << 8) | (0xc000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xc000000000000000u64 <<
            24) | (0xc000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xc000000000000000u64 << 40) | (0xc000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xc000000000000000u64 << 56) | (0xc000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w13 ^= ((((0xd000000000000000u64 << 8) | (0xd000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xd000000000000000u64 <<
            24) | (0xd000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xd000000000000000u64 << 40) | (0xd000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xd000000000000000u64 << 56) | (0xd000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w14 ^= ((((0xe000000000000000u64 << 8) | (0xe000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xe000000000000000u64 <<
            24) | (0xe000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xe000000000000000u64 << 40) | (0xe000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xe000000000000000u64 << 56) | (0xe000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0
        w15 ^= ((((0xf000000000000000u64 << 8) | (0xf000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xf000000000000000u64 <<
            24) | (0xf000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xf000000000000000u64 << 40) | (0xf000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xf000000000000000u64 << 56) | (0xf000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ 0

        y15 = T[0 * 256 + toIndex(w15 >> (8 * 0))] ^ T[1 * 256 + toIndex(w0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w1 >> (8 * 2))] ^ T[3 * 256 + toIndex(w2 >> (8 * 3))] ^ T[4 * 256 + toIndex(w3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w4 >> (8 * 5))] ^ T[6 * 256 + toIndex(w5 >> (8 * 6))] ^ T[7 * 256 + toIndex(w10 >> (8 * 7))]
        y14 = T[0 * 256 + toIndex(w14 >> (8 * 0))] ^ T[1 * 256 + toIndex(w15 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w0 >> (8 * 2))] ^ T[3 * 256 + toIndex(w1 >> (8 * 3))] ^ T[4 * 256 + toIndex(w2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w3 >> (8 * 5))] ^ T[6 * 256 + toIndex(w4 >> (8 * 6))] ^ T[7 * 256 + toIndex(w9 >> (8 * 7))]
        y13 = T[0 * 256 + toIndex(w13 >> (8 * 0))] ^ T[1 * 256 + toIndex(w14 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w15 >> (8 * 2))] ^ T[3 * 256 + toIndex(w0 >> (8 * 3))] ^ T[4 * 256 + toIndex(w1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w2 >> (8 * 5))] ^ T[6 * 256 + toIndex(w3 >> (8 * 6))] ^ T[7 * 256 + toIndex(w8 >> (8 * 7))]
        y12 = T[0 * 256 + toIndex(w12 >> (8 * 0))] ^ T[1 * 256 + toIndex(w13 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w14 >> (8 * 2))] ^ T[3 * 256 + toIndex(w15 >> (8 * 3))] ^ T[4 * 256 + toIndex(w0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w1 >> (8 * 5))] ^ T[6 * 256 + toIndex(w2 >> (8 * 6))] ^ T[7 * 256 + toIndex(w7 >> (8 * 7))]
        y11 = T[0 * 256 + toIndex(w11 >> (8 * 0))] ^ T[1 * 256 + toIndex(w12 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w13 >> (8 * 2))] ^ T[3 * 256 + toIndex(w14 >> (8 * 3))] ^ T[4 * 256 + toIndex(w15 >> (8 * 4))] ^ T[5 *
                256 + toIndex(w0 >> (8 * 5))] ^ T[6 * 256 + toIndex(w1 >> (8 * 6))] ^ T[7 * 256 + toIndex(w6 >> (8 * 7))]
        y10 = T[0 * 256 + toIndex(w10 >> (8 * 0))] ^ T[1 * 256 + toIndex(w11 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w12 >> (8 * 2))] ^ T[3 * 256 + toIndex(w13 >> (8 * 3))] ^ T[4 * 256 + toIndex(w14 >> (8 * 4))] ^ T[5 *
                256 + toIndex(w15 >> (8 * 5))] ^ T[6 * 256 + toIndex(w0 >> (8 * 6))] ^ T[7 * 256 + toIndex(w5 >> (8 * 7)
            )]
        y9 = T[0 * 256 + toIndex(w9 >> (8 * 0))] ^ T[1 * 256 + toIndex(w10 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w11 >> (8 * 2))] ^ T[3 * 256 + toIndex(w12 >> (8 * 3))] ^ T[4 * 256 + toIndex(w13 >> (8 * 4))] ^ T[5 *
                256 + toIndex(w14 >> (8 * 5))] ^ T[6 * 256 + toIndex(w15 >> (8 * 6))] ^ T[7 * 256 + toIndex(w4 >> (8 * 7)
            )]
        y8 = T[0 * 256 + toIndex(w8 >> (8 * 0))] ^ T[1 * 256 + toIndex(w9 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w10 >> (8 * 2))] ^ T[3 * 256 + toIndex(w11 >> (8 * 3))] ^ T[4 * 256 + toIndex(w12 >> (8 * 4))] ^ T[5 *
                256 + toIndex(w13 >> (8 * 5))] ^ T[6 * 256 + toIndex(w14 >> (8 * 6))] ^ T[7 * 256 + toIndex(w3 >> (8 * 7)
            )]
        y7 = T[0 * 256 + toIndex(w7 >> (8 * 0))] ^ T[1 * 256 + toIndex(w8 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w9 >> (8 * 2))] ^ T[3 * 256 + toIndex(w10 >> (8 * 3))] ^ T[4 * 256 + toIndex(w11 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w12 >> (8 * 5))] ^ T[6 * 256 + toIndex(w13 >> (8 * 6))] ^ T[7 * 256 + toIndex(w2 >> (8 * 7))]
        y6 = T[0 * 256 + toIndex(w6 >> (8 * 0))] ^ T[1 * 256 + toIndex(w7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w8 >> (8 * 2))] ^ T[3 * 256 + toIndex(w9 >> (8 * 3))] ^ T[4 * 256 + toIndex(w10 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w11 >> (8 * 5))] ^ T[6 * 256 + toIndex(w12 >> (8 * 6))] ^ T[7 * 256 + toIndex(w1 >> (8 * 7))]
        y5 = T[0 * 256 + toIndex(w5 >> (8 * 0))] ^ T[1 * 256 + toIndex(w6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w7 >> (8 * 2))] ^ T[3 * 256 + toIndex(w8 >> (8 * 3))] ^ T[4 * 256 + toIndex(w9 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w10 >> (8 * 5))] ^ T[6 * 256 + toIndex(w11 >> (8 * 6))] ^ T[7 * 256 + toIndex(w0 >> (8 * 7))]
        y4 = T[0 * 256 + toIndex(w4 >> (8 * 0))] ^ T[1 * 256 + toIndex(w5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w6 >> (8 * 2))] ^ T[3 * 256 + toIndex(w7 >> (8 * 3))] ^ T[4 * 256 + toIndex(w8 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w9 >> (8 * 5))] ^ T[6 * 256 + toIndex(w10 >> (8 * 6))] ^ T[7 * 256 + toIndex(w15 >> (8 * 7))]
        y3 = T[0 * 256 + toIndex(w3 >> (8 * 0))] ^ T[1 * 256 + toIndex(w4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w5 >> (8 * 2))] ^ T[3 * 256 + toIndex(w6 >> (8 * 3))] ^ T[4 * 256 + toIndex(w7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w8 >> (8 * 5))] ^ T[6 * 256 + toIndex(w9 >> (8 * 6))] ^ T[7 * 256 + toIndex(w14 >> (8 * 7))]
        y2 = T[0 * 256 + toIndex(w2 >> (8 * 0))] ^ T[1 * 256 + toIndex(w3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w4 >> (8 * 2))] ^ T[3 * 256 + toIndex(w5 >> (8 * 3))] ^ T[4 * 256 + toIndex(w6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w7 >> (8 * 5))] ^ T[6 * 256 + toIndex(w8 >> (8 * 6))] ^ T[7 * 256 + toIndex(w13 >> (8 * 7))]
        y1 = T[0 * 256 + toIndex(w1 >> (8 * 0))] ^ T[1 * 256 + toIndex(w2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w3 >> (8 * 2))] ^ T[3 * 256 + toIndex(w4 >> (8 * 3))] ^ T[4 * 256 + toIndex(w5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w6 >> (8 * 5))] ^ T[6 * 256 + toIndex(w7 >> (8 * 6))] ^ T[7 * 256 + toIndex(w12 >> (8 * 7))]
        y0 = T[0 * 256 + toIndex(w0 >> (8 * 0))] ^ T[1 * 256 + toIndex(w1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w2 >> (8 * 2))] ^ T[3 * 256 + toIndex(w3 >> (8 * 3))] ^ T[4 * 256 + toIndex(w4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w5 >> (8 * 5))] ^ T[6 * 256 + toIndex(w6 >> (8 * 6))] ^ T[7 * 256 + toIndex(w11 >> (8 * 7))]

        for (j in 1..13 : 2) {
            y0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
                24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j) << 56 << 8) | (UInt64(j) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j) << 56 << 24) | (UInt64(j) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j) << 56 <<
                40) | (UInt64(j) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j) << 56 << 56) | (UInt64(j) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            y1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
                24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j) << 56 << 8) | (UInt64(j) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j) << 56 << 24) | (UInt64(j) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j) << 56 <<
                40) | (UInt64(j) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j) << 56 << 56) | (UInt64(j) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            y2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
                24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j) << 56 << 8) | (UInt64(j) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j) << 56 << 24) | (UInt64(j) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j) << 56 <<
                40) | (UInt64(j) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j) << 56 << 56) | (UInt64(j) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            y3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
                24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j) << 56 << 8) | (UInt64(j) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j) << 56 << 24) | (UInt64(j) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j) << 56 <<
                40) | (UInt64(j) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j) << 56 << 56) | (UInt64(j) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            y4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
                24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j) << 56 << 8) | (UInt64(j) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j) << 56 << 24) | (UInt64(j) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j) << 56 <<
                40) | (UInt64(j) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j) << 56 << 56) | (UInt64(j) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            y5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
                24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j) << 56 << 8) | (UInt64(j) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j) << 56 << 24) | (UInt64(j) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j) << 56 <<
                40) | (UInt64(j) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j) << 56 << 56) | (UInt64(j) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            y6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
                24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j) << 56 << 8) | (UInt64(j) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j) << 56 << 24) | (UInt64(j) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j) << 56 <<
                40) | (UInt64(j) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j) << 56 << 56) | (UInt64(j) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            y7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
                24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j) << 56 << 8) | (UInt64(j) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j) << 56 << 24) | (UInt64(j) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j) << 56 <<
                40) | (UInt64(j) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j) << 56 << 56) | (UInt64(j) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            y8 ^= ((((0x8000000000000000u64 << 8) | (0x8000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x8000000000000000u64 <<
                24) | (0x8000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x8000000000000000u64 << 40) | (0x8000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x8000000000000000u64 << 56) | (0x8000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j) << 56 << 8) | (UInt64(j) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j) << 56 << 24) | (UInt64(j) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j) << 56 <<
                40) | (UInt64(j) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j) << 56 << 56) | (UInt64(j) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            y9 ^= ((((0x9000000000000000u64 << 8) | (0x9000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x9000000000000000u64 <<
                24) | (0x9000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x9000000000000000u64 << 40) | (0x9000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x9000000000000000u64 << 56) | (0x9000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j) << 56 << 8) | (UInt64(j) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j) << 56 << 24) | (UInt64(j) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j) << 56 <<
                40) | (UInt64(j) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j) << 56 << 56) | (UInt64(j) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            y10 ^= ((((0xa000000000000000u64 << 8) | (0xa000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xa000000000000000u64 <<
                24) | (0xa000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xa000000000000000u64 << 40) | (0xa000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xa000000000000000u64 << 56) | (0xa000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j) << 56 << 8) | (UInt64(j) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j) << 56 << 24) | (UInt64(j) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j) << 56 <<
                40) | (UInt64(j) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j) << 56 << 56) | (UInt64(j) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            y11 ^= ((((0xb000000000000000u64 << 8) | (0xb000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xb000000000000000u64 <<
                24) | (0xb000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xb000000000000000u64 << 40) | (0xb000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xb000000000000000u64 << 56) | (0xb000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j) << 56 << 8) | (UInt64(j) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j) << 56 << 24) | (UInt64(j) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j) << 56 <<
                40) | (UInt64(j) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j) << 56 << 56) | (UInt64(j) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            y12 ^= ((((0xc000000000000000u64 << 8) | (0xc000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xc000000000000000u64 <<
                24) | (0xc000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xc000000000000000u64 << 40) | (0xc000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xc000000000000000u64 << 56) | (0xc000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j) << 56 << 8) | (UInt64(j) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j) << 56 << 24) | (UInt64(j) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j) << 56 <<
                40) | (UInt64(j) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j) << 56 << 56) | (UInt64(j) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            y13 ^= ((((0xd000000000000000u64 << 8) | (0xd000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xd000000000000000u64 <<
                24) | (0xd000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xd000000000000000u64 << 40) | (0xd000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xd000000000000000u64 << 56) | (0xd000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j) << 56 << 8) | (UInt64(j) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j) << 56 << 24) | (UInt64(j) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j) << 56 <<
                40) | (UInt64(j) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j) << 56 << 56) | (UInt64(j) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            y14 ^= ((((0xe000000000000000u64 << 8) | (0xe000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xe000000000000000u64 <<
                24) | (0xe000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xe000000000000000u64 << 40) | (0xe000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xe000000000000000u64 << 56) | (0xe000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j) << 56 << 8) | (UInt64(j) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j) << 56 << 24) | (UInt64(j) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j) << 56 <<
                40) | (UInt64(j) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j) << 56 << 56) | (UInt64(j) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))
            y15 ^= ((((0xf000000000000000u64 << 8) | (0xf000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xf000000000000000u64 <<
                24) | (0xf000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xf000000000000000u64 << 40) | (0xf000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xf000000000000000u64 << 56) | (0xf000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j) << 56 << 8) | (UInt64(j) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j) << 56 << 24) | (UInt64(j) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j) << 56 <<
                40) | (UInt64(j) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j) << 56 << 56) | (UInt64(j) <<
                56 >> (64 - 56))) & (0xFF000000FF000000)))

            z15 = T[0 * 256 + toIndex(y15 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y10 >> (8 * 7))]
            z14 = T[0 * 256 + toIndex(y14 >> (8 * 0))] ^ T[1 * 256 + toIndex(y15 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y9 >> (8 * 7))]
            z13 = T[0 * 256 + toIndex(y13 >> (8 * 0))] ^ T[1 * 256 + toIndex(y14 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y15 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y8 >> (8 * 7))]
            z12 = T[0 * 256 + toIndex(y12 >> (8 * 0))] ^ T[1 * 256 + toIndex(y13 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y14 >> (8 * 2))] ^ T[3 * 256 + toIndex(y15 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y7 >> (8 * 7))]
            z11 = T[0 * 256 + toIndex(y11 >> (8 * 0))] ^ T[1 * 256 + toIndex(y12 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y13 >> (8 * 2))] ^ T[3 * 256 + toIndex(y14 >> (8 * 3))] ^ T[4 * 256 + toIndex(y15 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y6 >> (8 * 7))]
            z10 = T[0 * 256 + toIndex(y10 >> (8 * 0))] ^ T[1 * 256 + toIndex(y11 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y12 >> (8 * 2))] ^ T[3 * 256 + toIndex(y13 >> (8 * 3))] ^ T[4 * 256 + toIndex(y14 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y15 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y5 >> (8 * 7))]
            z9 = T[0 * 256 + toIndex(y9 >> (8 * 0))] ^ T[1 * 256 + toIndex(y10 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y11 >> (8 * 2))] ^ T[3 * 256 + toIndex(y12 >> (8 * 3))] ^ T[4 * 256 + toIndex(y13 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y14 >> (8 * 5))] ^ T[6 * 256 + toIndex(y15 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y4 >> (8 * 7))]
            z8 = T[0 * 256 + toIndex(y8 >> (8 * 0))] ^ T[1 * 256 + toIndex(y9 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y10 >> (8 * 2))] ^ T[3 * 256 + toIndex(y11 >> (8 * 3))] ^ T[4 * 256 + toIndex(y12 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y13 >> (8 * 5))] ^ T[6 * 256 + toIndex(y14 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y3 >> (8 * 7))]
            z7 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y8 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y9 >> (8 * 2))] ^ T[3 * 256 + toIndex(y10 >> (8 * 3))] ^ T[4 * 256 + toIndex(y11 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y12 >> (8 * 5))] ^ T[6 * 256 + toIndex(y13 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y2 >> (8 * 7))]
            z6 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y8 >> (8 * 2))] ^ T[3 * 256 + toIndex(y9 >> (8 * 3))] ^ T[4 * 256 + toIndex(y10 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y11 >> (8 * 5))] ^ T[6 * 256 + toIndex(y12 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y1 >> (8 * 7))]
            z5 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y8 >> (8 * 3))] ^ T[4 * 256 + toIndex(y9 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y10 >> (8 * 5))] ^ T[6 * 256 + toIndex(y11 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y0 >> (8 * 7))]
            z4 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y8 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y9 >> (8 * 5))] ^ T[6 * 256 + toIndex(y10 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y15 >> (8 * 7))]
            z3 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y8 >> (8 * 5))] ^ T[6 * 256 + toIndex(y9 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y14 >> (8 * 7))]
            z2 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y8 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y13 >> (8 * 7))]
            z1 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y12 >> (8 * 7))]
            z0 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    y11 >> (8 * 7))]

            z0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
                24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j + 1) << 56 << 8) | (UInt64(j + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j + 1) << 56 << 24) | (UInt64(j + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j +
                1) << 56 << 40) | (UInt64(j + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j + 1) << 56 <<
                56) | (UInt64(j + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            z1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
                24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j + 1) << 56 << 8) | (UInt64(j + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j + 1) << 56 << 24) | (UInt64(j + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j +
                1) << 56 << 40) | (UInt64(j + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j + 1) << 56 <<
                56) | (UInt64(j + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            z2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
                24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j + 1) << 56 << 8) | (UInt64(j + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j + 1) << 56 << 24) | (UInt64(j + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j +
                1) << 56 << 40) | (UInt64(j + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j + 1) << 56 <<
                56) | (UInt64(j + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            z3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
                24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j + 1) << 56 << 8) | (UInt64(j + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j + 1) << 56 << 24) | (UInt64(j + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j +
                1) << 56 << 40) | (UInt64(j + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j + 1) << 56 <<
                56) | (UInt64(j + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            z4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
                24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j + 1) << 56 << 8) | (UInt64(j + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j + 1) << 56 << 24) | (UInt64(j + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j +
                1) << 56 << 40) | (UInt64(j + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j + 1) << 56 <<
                56) | (UInt64(j + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            z5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
                24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j + 1) << 56 << 8) | (UInt64(j + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j + 1) << 56 << 24) | (UInt64(j + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j +
                1) << 56 << 40) | (UInt64(j + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j + 1) << 56 <<
                56) | (UInt64(j + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            z6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
                24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j + 1) << 56 << 8) | (UInt64(j + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j + 1) << 56 << 24) | (UInt64(j + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j +
                1) << 56 << 40) | (UInt64(j + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j + 1) << 56 <<
                56) | (UInt64(j + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            z7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
                24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j + 1) << 56 << 8) | (UInt64(j + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j + 1) << 56 << 24) | (UInt64(j + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j +
                1) << 56 << 40) | (UInt64(j + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j + 1) << 56 <<
                56) | (UInt64(j + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            z8 ^= ((((0x8000000000000000u64 << 8) | (0x8000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x8000000000000000u64 <<
                24) | (0x8000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x8000000000000000u64 << 40) | (0x8000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x8000000000000000u64 << 56) | (0x8000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j + 1) << 56 << 8) | (UInt64(j + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j + 1) << 56 << 24) | (UInt64(j + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j +
                1) << 56 << 40) | (UInt64(j + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j + 1) << 56 <<
                56) | (UInt64(j + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            z9 ^= ((((0x9000000000000000u64 << 8) | (0x9000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x9000000000000000u64 <<
                24) | (0x9000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x9000000000000000u64 << 40) | (0x9000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0x9000000000000000u64 << 56) | (0x9000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j + 1) << 56 << 8) | (UInt64(j + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j + 1) << 56 << 24) | (UInt64(j + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j +
                1) << 56 << 40) | (UInt64(j + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j + 1) << 56 <<
                56) | (UInt64(j + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            z10 ^= ((((0xa000000000000000u64 << 8) | (0xa000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xa000000000000000u64 <<
                24) | (0xa000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xa000000000000000u64 << 40) | (0xa000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xa000000000000000u64 << 56) | (0xa000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j + 1) << 56 << 8) | (UInt64(j + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j + 1) << 56 << 24) | (UInt64(j + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j +
                1) << 56 << 40) | (UInt64(j + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j + 1) << 56 <<
                56) | (UInt64(j + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            z11 ^= ((((0xb000000000000000u64 << 8) | (0xb000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xb000000000000000u64 <<
                24) | (0xb000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xb000000000000000u64 << 40) | (0xb000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xb000000000000000u64 << 56) | (0xb000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j + 1) << 56 << 8) | (UInt64(j + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j + 1) << 56 << 24) | (UInt64(j + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j +
                1) << 56 << 40) | (UInt64(j + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j + 1) << 56 <<
                56) | (UInt64(j + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            z12 ^= ((((0xc000000000000000u64 << 8) | (0xc000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xc000000000000000u64 <<
                24) | (0xc000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xc000000000000000u64 << 40) | (0xc000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xc000000000000000u64 << 56) | (0xc000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j + 1) << 56 << 8) | (UInt64(j + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j + 1) << 56 << 24) | (UInt64(j + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j +
                1) << 56 << 40) | (UInt64(j + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j + 1) << 56 <<
                56) | (UInt64(j + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            z13 ^= ((((0xd000000000000000u64 << 8) | (0xd000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xd000000000000000u64 <<
                24) | (0xd000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xd000000000000000u64 << 40) | (0xd000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xd000000000000000u64 << 56) | (0xd000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j + 1) << 56 << 8) | (UInt64(j + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j + 1) << 56 << 24) | (UInt64(j + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j +
                1) << 56 << 40) | (UInt64(j + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j + 1) << 56 <<
                56) | (UInt64(j + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            z14 ^= ((((0xe000000000000000u64 << 8) | (0xe000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xe000000000000000u64 <<
                24) | (0xe000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xe000000000000000u64 << 40) | (0xe000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xe000000000000000u64 << 56) | (0xe000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j + 1) << 56 << 8) | (UInt64(j + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j + 1) << 56 << 24) | (UInt64(j + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j +
                1) << 56 << 40) | (UInt64(j + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j + 1) << 56 <<
                56) | (UInt64(j + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))
            z15 ^= ((((0xf000000000000000u64 << 8) | (0xf000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xf000000000000000u64 <<
                24) | (0xf000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xf000000000000000u64 << 40) | (0xf000000000000000u64 >>
                (64 - 40))) & (0x00FF000000FF0000)) | (((0xf000000000000000u64 << 56) | (0xf000000000000000u64 >> (64 -
                56))) & (0xFF000000FF000000))) ^ ((((UInt64(j + 1) << 56 << 8) | (UInt64(j + 1) << 56 >> (64 - 8))) & (0x000000FF000000FF)) |
                (((UInt64(j + 1) << 56 << 24) | (UInt64(j + 1) << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((UInt64(j +
                1) << 56 << 40) | (UInt64(j + 1) << 56 >> (64 - 40))) & (0x00FF000000FF0000)) | (((UInt64(j + 1) << 56 <<
                56) | (UInt64(j + 1) << 56 >> (64 - 56))) & (0xFF000000FF000000)))

            y15 = T[0 * 256 + toIndex(z15 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z10 >> (8 * 7))]
            y14 = T[0 * 256 + toIndex(z14 >> (8 * 0))] ^ T[1 * 256 + toIndex(z15 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z9 >> (8 * 7))]
            y13 = T[0 * 256 + toIndex(z13 >> (8 * 0))] ^ T[1 * 256 + toIndex(z14 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z15 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z8 >> (8 * 7))]
            y12 = T[0 * 256 + toIndex(z12 >> (8 * 0))] ^ T[1 * 256 + toIndex(z13 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z14 >> (8 * 2))] ^ T[3 * 256 + toIndex(z15 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z7 >> (8 * 7))]
            y11 = T[0 * 256 + toIndex(z11 >> (8 * 0))] ^ T[1 * 256 + toIndex(z12 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z13 >> (8 * 2))] ^ T[3 * 256 + toIndex(z14 >> (8 * 3))] ^ T[4 * 256 + toIndex(z15 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z6 >> (8 * 7))]
            y10 = T[0 * 256 + toIndex(z10 >> (8 * 0))] ^ T[1 * 256 + toIndex(z11 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z12 >> (8 * 2))] ^ T[3 * 256 + toIndex(z13 >> (8 * 3))] ^ T[4 * 256 + toIndex(z14 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z15 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z5 >> (8 * 7))]
            y9 = T[0 * 256 + toIndex(z9 >> (8 * 0))] ^ T[1 * 256 + toIndex(z10 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z11 >> (8 * 2))] ^ T[3 * 256 + toIndex(z12 >> (8 * 3))] ^ T[4 * 256 + toIndex(z13 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z14 >> (8 * 5))] ^ T[6 * 256 + toIndex(z15 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z4 >> (8 * 7))]
            y8 = T[0 * 256 + toIndex(z8 >> (8 * 0))] ^ T[1 * 256 + toIndex(z9 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z10 >> (8 * 2))] ^ T[3 * 256 + toIndex(z11 >> (8 * 3))] ^ T[4 * 256 + toIndex(z12 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z13 >> (8 * 5))] ^ T[6 * 256 + toIndex(z14 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z3 >> (8 * 7))]
            y7 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z8 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z9 >> (8 * 2))] ^ T[3 * 256 + toIndex(z10 >> (8 * 3))] ^ T[4 * 256 + toIndex(z11 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z12 >> (8 * 5))] ^ T[6 * 256 + toIndex(z13 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z2 >> (8 * 7))]
            y6 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z8 >> (8 * 2))] ^ T[3 * 256 + toIndex(z9 >> (8 * 3))] ^ T[4 * 256 + toIndex(z10 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z11 >> (8 * 5))] ^ T[6 * 256 + toIndex(z12 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z1 >> (8 * 7))]
            y5 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z8 >> (8 * 3))] ^ T[4 * 256 + toIndex(z9 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z10 >> (8 * 5))] ^ T[6 * 256 + toIndex(z11 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z0 >> (8 * 7))]
            y4 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z8 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z9 >> (8 * 5))] ^ T[6 * 256 + toIndex(z10 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z15 >> (8 * 7))]
            y3 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z8 >> (8 * 5))] ^ T[6 * 256 + toIndex(z9 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z14 >> (8 * 7))]
            y2 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z8 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z13 >> (8 * 7))]
            y1 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z12 >> (8 * 7))]
            y0 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                    z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 *
                    256 + toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(
                    z11 >> (8 * 7))]
        }

        y0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        y1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        y2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        y3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        y4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        y5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        y6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        y7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        y8 ^= ((((0x8000000000000000u64 << 8) | (0x8000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x8000000000000000u64 <<
            24) | (0x8000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x8000000000000000u64 << 40) | (0x8000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x8000000000000000u64 << 56) | (0x8000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        y9 ^= ((((0x9000000000000000u64 << 8) | (0x9000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x9000000000000000u64 <<
            24) | (0x9000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x9000000000000000u64 << 40) | (0x9000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x9000000000000000u64 << 56) | (0x9000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        y10 ^= ((((0xa000000000000000u64 << 8) | (0xa000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xa000000000000000u64 <<
            24) | (0xa000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xa000000000000000u64 << 40) | (0xa000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xa000000000000000u64 << 56) | (0xa000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        y11 ^= ((((0xb000000000000000u64 << 8) | (0xb000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xb000000000000000u64 <<
            24) | (0xb000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xb000000000000000u64 << 40) | (0xb000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xb000000000000000u64 << 56) | (0xb000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        y12 ^= ((((0xc000000000000000u64 << 8) | (0xc000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xc000000000000000u64 <<
            24) | (0xc000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xc000000000000000u64 << 40) | (0xc000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xc000000000000000u64 << 56) | (0xc000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        y13 ^= ((((0xd000000000000000u64 << 8) | (0xd000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xd000000000000000u64 <<
            24) | (0xd000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xd000000000000000u64 << 40) | (0xd000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xd000000000000000u64 << 56) | (0xd000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        y14 ^= ((((0xe000000000000000u64 << 8) | (0xe000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xe000000000000000u64 <<
            24) | (0xe000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xe000000000000000u64 << 40) | (0xe000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xe000000000000000u64 << 56) | (0xe000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))
        y15 ^= ((((0xf000000000000000u64 << 8) | (0xf000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xf000000000000000u64 <<
            24) | (0xf000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xf000000000000000u64 << 40) | (0xf000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xf000000000000000u64 << 56) | (0xf000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((13u64 << 56 << 8) | (13u64 << 56 >> (64 - 8))) & (0x000000FF000000FF)) | (((13u64 <<
            56 << 24) | (13u64 << 56 >> (64 - 24))) & (0x0000FF000000FF00)) | (((13u64 << 56 << 40) | (13u64 << 56 >> (64 -
            40))) & (0x00FF000000FF0000)) | (((13u64 << 56 << 56) | (13u64 << 56 >> (64 - 56))) & (0xFF000000FF000000)))

        w15 = T[0 * 256 + toIndex(y15 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(y10 >> (8 * 7))]
        w14 = T[0 * 256 + toIndex(y14 >> (8 * 0))] ^ T[1 * 256 + toIndex(y15 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(y9 >> (8 * 7))]
        w13 = T[0 * 256 + toIndex(y13 >> (8 * 0))] ^ T[1 * 256 + toIndex(y14 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y15 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(y8 >> (8 * 7))]
        w12 = T[0 * 256 + toIndex(y12 >> (8 * 0))] ^ T[1 * 256 + toIndex(y13 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y14 >> (8 * 2))] ^ T[3 * 256 + toIndex(y15 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(y7 >> (8 * 7))]
        w11 = T[0 * 256 + toIndex(y11 >> (8 * 0))] ^ T[1 * 256 + toIndex(y12 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y13 >> (8 * 2))] ^ T[3 * 256 + toIndex(y14 >> (8 * 3))] ^ T[4 * 256 + toIndex(y15 >> (8 * 4))] ^ T[5 *
                256 + toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(y6 >> (8 * 7))]
        w10 = T[0 * 256 + toIndex(y10 >> (8 * 0))] ^ T[1 * 256 + toIndex(y11 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y12 >> (8 * 2))] ^ T[3 * 256 + toIndex(y13 >> (8 * 3))] ^ T[4 * 256 + toIndex(y14 >> (8 * 4))] ^ T[5 *
                256 + toIndex(y15 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(y5 >> (8 * 7)
            )]
        w9 = T[0 * 256 + toIndex(y9 >> (8 * 0))] ^ T[1 * 256 + toIndex(y10 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y11 >> (8 * 2))] ^ T[3 * 256 + toIndex(y12 >> (8 * 3))] ^ T[4 * 256 + toIndex(y13 >> (8 * 4))] ^ T[5 *
                256 + toIndex(y14 >> (8 * 5))] ^ T[6 * 256 + toIndex(y15 >> (8 * 6))] ^ T[7 * 256 + toIndex(y4 >> (8 * 7)
            )]
        w8 = T[0 * 256 + toIndex(y8 >> (8 * 0))] ^ T[1 * 256 + toIndex(y9 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y10 >> (8 * 2))] ^ T[3 * 256 + toIndex(y11 >> (8 * 3))] ^ T[4 * 256 + toIndex(y12 >> (8 * 4))] ^ T[5 *
                256 + toIndex(y13 >> (8 * 5))] ^ T[6 * 256 + toIndex(y14 >> (8 * 6))] ^ T[7 * 256 + toIndex(y3 >> (8 * 7)
            )]
        w7 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y8 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y9 >> (8 * 2))] ^ T[3 * 256 + toIndex(y10 >> (8 * 3))] ^ T[4 * 256 + toIndex(y11 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y12 >> (8 * 5))] ^ T[6 * 256 + toIndex(y13 >> (8 * 6))] ^ T[7 * 256 + toIndex(y2 >> (8 * 7))]
        w6 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y8 >> (8 * 2))] ^ T[3 * 256 + toIndex(y9 >> (8 * 3))] ^ T[4 * 256 + toIndex(y10 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y11 >> (8 * 5))] ^ T[6 * 256 + toIndex(y12 >> (8 * 6))] ^ T[7 * 256 + toIndex(y1 >> (8 * 7))]
        w5 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y8 >> (8 * 3))] ^ T[4 * 256 + toIndex(y9 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y10 >> (8 * 5))] ^ T[6 * 256 + toIndex(y11 >> (8 * 6))] ^ T[7 * 256 + toIndex(y0 >> (8 * 7))]
        w4 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y8 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y9 >> (8 * 5))] ^ T[6 * 256 + toIndex(y10 >> (8 * 6))] ^ T[7 * 256 + toIndex(y15 >> (8 * 7))]
        w3 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y8 >> (8 * 5))] ^ T[6 * 256 + toIndex(y9 >> (8 * 6))] ^ T[7 * 256 + toIndex(y14 >> (8 * 7))]
        w2 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y8 >> (8 * 6))] ^ T[7 * 256 + toIndex(y13 >> (8 * 7))]
        w1 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(y12 >> (8 * 7))]
        w0 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(y11 >> (8 * 7))]

        state[0] ^= w0
        state[1] ^= w1
        state[2] ^= w2
        state[3] ^= w3
        state[4] ^= w4
        state[5] ^= w5
        state[6] ^= w6
        state[7] ^= w7
        state[8] ^= w8
        state[9] ^= w9
        state[10] ^= w10
        state[11] ^= w11
        state[12] ^= w12
        state[13] ^= w13
        state[14] ^= w14
        state[15] ^= w15
    }
}

