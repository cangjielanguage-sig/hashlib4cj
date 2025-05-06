package hashlib4cj.crypto.sha3.groestl

import hashlib4cj.*
import hashlib4cj.toolkit.*



internal abstract class Groestl256Base <: GroestlBase {
    public init(hashSize: HashSize) {
        super(hashSize, 64)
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

        var z0: UInt64 = 0
        var z1: UInt64 = 0
        var z2: UInt64 = 0
        var z3: UInt64 = 0
        var z4: UInt64 = 0
        var z5: UInt64 = 0
        var z6: UInt64 = 0
        var z7: UInt64 = 0

        var s0: UInt64 = 0
        var s1: UInt64 = 0
        var s2: UInt64 = 0
        var s3: UInt64 = 0
        var s4: UInt64 = 0
        var s5: UInt64 = 0
        var s6: UInt64 = 0
        var s7: UInt64 = 0

        var w0 = state[0] ^ m[0]
        var w1 = state[1] ^ m[1]
        var w2 = state[2] ^ m[2]
        var w3 = state[3] ^ m[3]
        var w4 = state[4] ^ m[4]
        var w5 = state[5] ^ m[5]
        var w6 = state[6] ^ m[6]
        var w7 = state[7] ^ m[7]

        let mask1: UInt64 = 0xffffffffffffffff
        let mask2: UInt64 = 0xffffffffffffffef
        let mask3: UInt64 = 0xffffffffffffffdf
        let mask4: UInt64 = 0xffffffffffffffcf
        let mask5: UInt64 = 0xffffffffffffffbf
        let mask6: UInt64 = 0xffffffffffffffaf
        let mask7: UInt64 = 0xffffffffffffff9f
        let mask8: UInt64 = 0xffffffffffffff8f

        z0 = ((((0xffffffffffffffffu64 << 8) | (0xffffffffffffffffu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffffu64 <<
            24) | (0xffffffffffffffffu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffffu64 << 40) | (0xffffffffffffffffu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffffu64 << 56) | (0xffffffffffffffffu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000))) ^ m[0]

        z1 = ((((0xffffffffffffffefu64 << 8) | (0xffffffffffffffefu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffefu64 <<
            24) | (0xffffffffffffffefu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffefu64 << 40) | (0xffffffffffffffefu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffefu64 << 56) | (0xffffffffffffffefu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000))) ^ m[1]
        z2 = ((((0xffffffffffffffdfu64 << 8) | (0xffffffffffffffdfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffdfu64 <<
            24) | (0xffffffffffffffdfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffdfu64 << 40) | (0xffffffffffffffdfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffdfu64 << 56) | (0xffffffffffffffdfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000))) ^ m[2]
        z3 = ((((0xffffffffffffffcfu64 << 8) | (0xffffffffffffffcfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffcfu64 <<
            24) | (0xffffffffffffffcfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffcfu64 << 40) | (0xffffffffffffffcfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffcfu64 << 56) | (0xffffffffffffffcfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000))) ^ m[3]
        z4 = ((((0xffffffffffffffbfu64 << 8) | (0xffffffffffffffbfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffbfu64 <<
            24) | (0xffffffffffffffbfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffbfu64 << 40) | (0xffffffffffffffbfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffbfu64 << 56) | (0xffffffffffffffbfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000))) ^ m[4]
        z5 = ((((0xffffffffffffffafu64 << 8) | (0xffffffffffffffafu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffafu64 <<
            24) | (0xffffffffffffffafu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffafu64 << 40) | (0xffffffffffffffafu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffafu64 << 56) | (0xffffffffffffffafu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000))) ^ m[5]
        z6 = ((((0xffffffffffffff9fu64 << 8) | (0xffffffffffffff9fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff9fu64 <<
            24) | (0xffffffffffffff9fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff9fu64 << 40) | (0xffffffffffffff9fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff9fu64 << 56) | (0xffffffffffffff9fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000))) ^ m[6]
        z7 = ((((0xffffffffffffff8fu64 << 8) | (0xffffffffffffff8fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff8fu64 <<
            24) | (0xffffffffffffff8fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff8fu64 << 40) | (0xffffffffffffff8fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff8fu64 << 56) | (0xffffffffffffff8fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000))) ^ m[7]

        y0 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(z6 >> (8 * 7))]
        y1 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(z7 >> (8 * 7))]
        y2 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(z0 >> (8 * 7))]
        y3 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(z1 >> (8 * 7))]
        y4 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(z2 >> (8 * 7))]
        y5 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(z3 >> (8 * 7))]
        y6 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(z4 >> (8 * 7))]
        y7 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(z5 >> (8 * 7))]

        y0 ^= ((((0xffffffffffffffffu64 << 8) | (0xffffffffffffffffu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffffu64 <<
            24) | (0xffffffffffffffffu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffffu64 << 40) | (0xffffffffffffffffu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffffu64 << 56) | (0xffffffffffffffffu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000001u64 << 8) | (0x0000000000000001u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000001u64 << 24) | (0x0000000000000001u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000001u64 <<
            40) | (0x0000000000000001u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000001u64 << 56) | (0x0000000000000001u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y1 ^= ((((0xffffffffffffffefu64 << 8) | (0xffffffffffffffefu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffefu64 <<
            24) | (0xffffffffffffffefu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffefu64 << 40) | (0xffffffffffffffefu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffefu64 << 56) | (0xffffffffffffffefu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000001u64 << 8) | (0x0000000000000001u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000001u64 << 24) | (0x0000000000000001u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000001u64 <<
            40) | (0x0000000000000001u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000001u64 << 56) | (0x0000000000000001u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y2 ^= ((((0xffffffffffffffdfu64 << 8) | (0xffffffffffffffdfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffdfu64 <<
            24) | (0xffffffffffffffdfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffdfu64 << 40) | (0xffffffffffffffdfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffdfu64 << 56) | (0xffffffffffffffdfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000001u64 << 8) | (0x0000000000000001u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000001u64 << 24) | (0x0000000000000001u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000001u64 <<
            40) | (0x0000000000000001u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000001u64 << 56) | (0x0000000000000001u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y3 ^= ((((0xffffffffffffffcfu64 << 8) | (0xffffffffffffffcfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffcfu64 <<
            24) | (0xffffffffffffffcfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffcfu64 << 40) | (0xffffffffffffffcfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffcfu64 << 56) | (0xffffffffffffffcfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000001u64 << 8) | (0x0000000000000001u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000001u64 << 24) | (0x0000000000000001u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000001u64 <<
            40) | (0x0000000000000001u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000001u64 << 56) | (0x0000000000000001u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y4 ^= ((((0xffffffffffffffbfu64 << 8) | (0xffffffffffffffbfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffbfu64 <<
            24) | (0xffffffffffffffbfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffbfu64 << 40) | (0xffffffffffffffbfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffbfu64 << 56) | (0xffffffffffffffbfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000001u64 << 8) | (0x0000000000000001u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000001u64 << 24) | (0x0000000000000001u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000001u64 <<
            40) | (0x0000000000000001u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000001u64 << 56) | (0x0000000000000001u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y5 ^= ((((0xffffffffffffffafu64 << 8) | (0xffffffffffffffafu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffafu64 <<
            24) | (0xffffffffffffffafu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffafu64 << 40) | (0xffffffffffffffafu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffafu64 << 56) | (0xffffffffffffffafu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000001u64 << 8) | (0x0000000000000001u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000001u64 << 24) | (0x0000000000000001u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000001u64 <<
            40) | (0x0000000000000001u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000001u64 << 56) | (0x0000000000000001u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y6 ^= ((((0xffffffffffffff9fu64 << 8) | (0xffffffffffffff9fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff9fu64 <<
            24) | (0xffffffffffffff9fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff9fu64 << 40) | (0xffffffffffffff9fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff9fu64 << 56) | (0xffffffffffffff9fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000001u64 << 8) | (0x0000000000000001u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000001u64 << 24) | (0x0000000000000001u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000001u64 <<
            40) | (0x0000000000000001u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000001u64 << 56) | (0x0000000000000001u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y7 ^= ((((0xffffffffffffff8fu64 << 8) | (0xffffffffffffff8fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff8fu64 <<
            24) | (0xffffffffffffff8fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff8fu64 << 40) | (0xffffffffffffff8fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff8fu64 << 56) | (0xffffffffffffff8fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000001u64 << 8) | (0x0000000000000001u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000001u64 << 24) | (0x0000000000000001u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000001u64 <<
            40) | (0x0000000000000001u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000001u64 << 56) | (0x0000000000000001u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        z0 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(y6 >> (8 * 7))]
        z1 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(y7 >> (8 * 7))]
        z2 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(y0 >> (8 * 7))]
        z3 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(y1 >> (8 * 7))]
        z4 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(y2 >> (8 * 7))]
        z5 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(y3 >> (8 * 7))]
        z6 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(y4 >> (8 * 7))]
        z7 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(y5 >> (8 * 7))]

        z0 ^= ((((0xffffffffffffffffu64 << 8) | (0xffffffffffffffffu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffffu64 <<
            24) | (0xffffffffffffffffu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffffu64 << 40) | (0xffffffffffffffffu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffffu64 << 56) | (0xffffffffffffffffu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000002u64 << 8) | (0x0000000000000002u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000002u64 << 24) | (0x0000000000000002u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000002u64 <<
            40) | (0x0000000000000002u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000002u64 << 56) | (0x0000000000000002u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z1 ^= ((((0xffffffffffffffefu64 << 8) | (0xffffffffffffffefu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffefu64 <<
            24) | (0xffffffffffffffefu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffefu64 << 40) | (0xffffffffffffffefu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffefu64 << 56) | (0xffffffffffffffefu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000002u64 << 8) | (0x0000000000000002u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000002u64 << 24) | (0x0000000000000002u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000002u64 <<
            40) | (0x0000000000000002u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000002u64 << 56) | (0x0000000000000002u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z2 ^= ((((0xffffffffffffffdfu64 << 8) | (0xffffffffffffffdfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffdfu64 <<
            24) | (0xffffffffffffffdfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffdfu64 << 40) | (0xffffffffffffffdfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffdfu64 << 56) | (0xffffffffffffffdfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000002u64 << 8) | (0x0000000000000002u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000002u64 << 24) | (0x0000000000000002u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000002u64 <<
            40) | (0x0000000000000002u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000002u64 << 56) | (0x0000000000000002u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z3 ^= ((((0xffffffffffffffcfu64 << 8) | (0xffffffffffffffcfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffcfu64 <<
            24) | (0xffffffffffffffcfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffcfu64 << 40) | (0xffffffffffffffcfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffcfu64 << 56) | (0xffffffffffffffcfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000002u64 << 8) | (0x0000000000000002u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000002u64 << 24) | (0x0000000000000002u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000002u64 <<
            40) | (0x0000000000000002u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000002u64 << 56) | (0x0000000000000002u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z4 ^= ((((0xffffffffffffffbfu64 << 8) | (0xffffffffffffffbfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffbfu64 <<
            24) | (0xffffffffffffffbfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffbfu64 << 40) | (0xffffffffffffffbfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffbfu64 << 56) | (0xffffffffffffffbfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000002u64 << 8) | (0x0000000000000002u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000002u64 << 24) | (0x0000000000000002u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000002u64 <<
            40) | (0x0000000000000002u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000002u64 << 56) | (0x0000000000000002u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z5 ^= ((((0xffffffffffffffafu64 << 8) | (0xffffffffffffffafu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffafu64 <<
            24) | (0xffffffffffffffafu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffafu64 << 40) | (0xffffffffffffffafu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffafu64 << 56) | (0xffffffffffffffafu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000002u64 << 8) | (0x0000000000000002u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000002u64 << 24) | (0x0000000000000002u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000002u64 <<
            40) | (0x0000000000000002u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000002u64 << 56) | (0x0000000000000002u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z6 ^= ((((0xffffffffffffff9fu64 << 8) | (0xffffffffffffff9fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff9fu64 <<
            24) | (0xffffffffffffff9fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff9fu64 << 40) | (0xffffffffffffff9fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff9fu64 << 56) | (0xffffffffffffff9fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000002u64 << 8) | (0x0000000000000002u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000002u64 << 24) | (0x0000000000000002u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000002u64 <<
            40) | (0x0000000000000002u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000002u64 << 56) | (0x0000000000000002u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z7 ^= ((((0xffffffffffffff8fu64 << 8) | (0xffffffffffffff8fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff8fu64 <<
            24) | (0xffffffffffffff8fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff8fu64 << 40) | (0xffffffffffffff8fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff8fu64 << 56) | (0xffffffffffffff8fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000002u64 << 8) | (0x0000000000000002u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000002u64 << 24) | (0x0000000000000002u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000002u64 <<
            40) | (0x0000000000000002u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000002u64 << 56) | (0x0000000000000002u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        y0 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(z6 >> (8 * 7))]
        y1 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(z7 >> (8 * 7))]
        y2 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(z0 >> (8 * 7))]
        y3 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(z1 >> (8 * 7))]
        y4 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(z2 >> (8 * 7))]
        y5 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(z3 >> (8 * 7))]
        y6 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(z4 >> (8 * 7))]
        y7 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(z5 >> (8 * 7))]

        y0 ^= ((((0xffffffffffffffffu64 << 8) | (0xffffffffffffffffu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffffu64 <<
            24) | (0xffffffffffffffffu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffffu64 << 40) | (0xffffffffffffffffu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffffu64 << 56) | (0xffffffffffffffffu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000003u64 << 8) | (0x0000000000000003u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000003u64 << 24) | (0x0000000000000003u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000003u64 <<
            40) | (0x0000000000000003u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000003u64 << 56) | (0x0000000000000003u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y1 ^= ((((0xffffffffffffffefu64 << 8) | (0xffffffffffffffefu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffefu64 <<
            24) | (0xffffffffffffffefu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffefu64 << 40) | (0xffffffffffffffefu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffefu64 << 56) | (0xffffffffffffffefu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000003u64 << 8) | (0x0000000000000003u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000003u64 << 24) | (0x0000000000000003u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000003u64 <<
            40) | (0x0000000000000003u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000003u64 << 56) | (0x0000000000000003u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y2 ^= ((((0xffffffffffffffdfu64 << 8) | (0xffffffffffffffdfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffdfu64 <<
            24) | (0xffffffffffffffdfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffdfu64 << 40) | (0xffffffffffffffdfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffdfu64 << 56) | (0xffffffffffffffdfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000003u64 << 8) | (0x0000000000000003u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000003u64 << 24) | (0x0000000000000003u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000003u64 <<
            40) | (0x0000000000000003u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000003u64 << 56) | (0x0000000000000003u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y3 ^= ((((0xffffffffffffffcfu64 << 8) | (0xffffffffffffffcfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffcfu64 <<
            24) | (0xffffffffffffffcfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffcfu64 << 40) | (0xffffffffffffffcfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffcfu64 << 56) | (0xffffffffffffffcfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000003u64 << 8) | (0x0000000000000003u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000003u64 << 24) | (0x0000000000000003u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000003u64 <<
            40) | (0x0000000000000003u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000003u64 << 56) | (0x0000000000000003u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y4 ^= ((((0xffffffffffffffbfu64 << 8) | (0xffffffffffffffbfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffbfu64 <<
            24) | (0xffffffffffffffbfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffbfu64 << 40) | (0xffffffffffffffbfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffbfu64 << 56) | (0xffffffffffffffbfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000003u64 << 8) | (0x0000000000000003u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000003u64 << 24) | (0x0000000000000003u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000003u64 <<
            40) | (0x0000000000000003u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000003u64 << 56) | (0x0000000000000003u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y5 ^= ((((0xffffffffffffffafu64 << 8) | (0xffffffffffffffafu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffafu64 <<
            24) | (0xffffffffffffffafu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffafu64 << 40) | (0xffffffffffffffafu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffafu64 << 56) | (0xffffffffffffffafu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000003u64 << 8) | (0x0000000000000003u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000003u64 << 24) | (0x0000000000000003u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000003u64 <<
            40) | (0x0000000000000003u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000003u64 << 56) | (0x0000000000000003u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y6 ^= ((((0xffffffffffffff9fu64 << 8) | (0xffffffffffffff9fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff9fu64 <<
            24) | (0xffffffffffffff9fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff9fu64 << 40) | (0xffffffffffffff9fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff9fu64 << 56) | (0xffffffffffffff9fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000003u64 << 8) | (0x0000000000000003u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000003u64 << 24) | (0x0000000000000003u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000003u64 <<
            40) | (0x0000000000000003u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000003u64 << 56) | (0x0000000000000003u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y7 ^= ((((0xffffffffffffff8fu64 << 8) | (0xffffffffffffff8fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff8fu64 <<
            24) | (0xffffffffffffff8fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff8fu64 << 40) | (0xffffffffffffff8fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff8fu64 << 56) | (0xffffffffffffff8fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000003u64 << 8) | (0x0000000000000003u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000003u64 << 24) | (0x0000000000000003u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000003u64 <<
            40) | (0x0000000000000003u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000003u64 << 56) | (0x0000000000000003u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        z0 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(y6 >> (8 * 7))]
        z1 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(y7 >> (8 * 7))]
        z2 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(y0 >> (8 * 7))]
        z3 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(y1 >> (8 * 7))]
        z4 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(y2 >> (8 * 7))]
        z5 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(y3 >> (8 * 7))]
        z6 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(y4 >> (8 * 7))]
        z7 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(y5 >> (8 * 7))]

        z0 ^= ((((0xffffffffffffffffu64 << 8) | (0xffffffffffffffffu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffffu64 <<
            24) | (0xffffffffffffffffu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffffu64 << 40) | (0xffffffffffffffffu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffffu64 << 56) | (0xffffffffffffffffu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000004u64 << 8) | (0x0000000000000004u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000004u64 << 24) | (0x0000000000000004u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000004u64 <<
            40) | (0x0000000000000004u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000004u64 << 56) | (0x0000000000000004u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z1 ^= ((((0xffffffffffffffefu64 << 8) | (0xffffffffffffffefu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffefu64 <<
            24) | (0xffffffffffffffefu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffefu64 << 40) | (0xffffffffffffffefu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffefu64 << 56) | (0xffffffffffffffefu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000004u64 << 8) | (0x0000000000000004u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000004u64 << 24) | (0x0000000000000004u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000004u64 <<
            40) | (0x0000000000000004u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000004u64 << 56) | (0x0000000000000004u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z2 ^= ((((0xffffffffffffffdfu64 << 8) | (0xffffffffffffffdfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffdfu64 <<
            24) | (0xffffffffffffffdfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffdfu64 << 40) | (0xffffffffffffffdfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffdfu64 << 56) | (0xffffffffffffffdfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000004u64 << 8) | (0x0000000000000004u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000004u64 << 24) | (0x0000000000000004u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000004u64 <<
            40) | (0x0000000000000004u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000004u64 << 56) | (0x0000000000000004u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z3 ^= ((((0xffffffffffffffcfu64 << 8) | (0xffffffffffffffcfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffcfu64 <<
            24) | (0xffffffffffffffcfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffcfu64 << 40) | (0xffffffffffffffcfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffcfu64 << 56) | (0xffffffffffffffcfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000004u64 << 8) | (0x0000000000000004u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000004u64 << 24) | (0x0000000000000004u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000004u64 <<
            40) | (0x0000000000000004u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000004u64 << 56) | (0x0000000000000004u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z4 ^= ((((0xffffffffffffffbfu64 << 8) | (0xffffffffffffffbfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffbfu64 <<
            24) | (0xffffffffffffffbfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffbfu64 << 40) | (0xffffffffffffffbfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffbfu64 << 56) | (0xffffffffffffffbfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000004u64 << 8) | (0x0000000000000004u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000004u64 << 24) | (0x0000000000000004u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000004u64 <<
            40) | (0x0000000000000004u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000004u64 << 56) | (0x0000000000000004u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z5 ^= ((((0xffffffffffffffafu64 << 8) | (0xffffffffffffffafu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffafu64 <<
            24) | (0xffffffffffffffafu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffafu64 << 40) | (0xffffffffffffffafu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffafu64 << 56) | (0xffffffffffffffafu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000004u64 << 8) | (0x0000000000000004u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000004u64 << 24) | (0x0000000000000004u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000004u64 <<
            40) | (0x0000000000000004u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000004u64 << 56) | (0x0000000000000004u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z6 ^= ((((0xffffffffffffff9fu64 << 8) | (0xffffffffffffff9fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff9fu64 <<
            24) | (0xffffffffffffff9fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff9fu64 << 40) | (0xffffffffffffff9fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff9fu64 << 56) | (0xffffffffffffff9fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000004u64 << 8) | (0x0000000000000004u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000004u64 << 24) | (0x0000000000000004u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000004u64 <<
            40) | (0x0000000000000004u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000004u64 << 56) | (0x0000000000000004u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z7 ^= ((((0xffffffffffffff8fu64 << 8) | (0xffffffffffffff8fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff8fu64 <<
            24) | (0xffffffffffffff8fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff8fu64 << 40) | (0xffffffffffffff8fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff8fu64 << 56) | (0xffffffffffffff8fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000004u64 << 8) | (0x0000000000000004u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000004u64 << 24) | (0x0000000000000004u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000004u64 <<
            40) | (0x0000000000000004u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000004u64 << 56) | (0x0000000000000004u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        y0 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(z6 >> (8 * 7))]
        y1 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(z7 >> (8 * 7))]
        y2 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(z0 >> (8 * 7))]
        y3 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(z1 >> (8 * 7))]
        y4 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(z2 >> (8 * 7))]
        y5 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(z3 >> (8 * 7))]
        y6 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(z4 >> (8 * 7))]
        y7 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(z5 >> (8 * 7))]

        y0 ^= ((((0xffffffffffffffffu64 << 8) | (0xffffffffffffffffu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffffu64 <<
            24) | (0xffffffffffffffffu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffffu64 << 40) | (0xffffffffffffffffu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffffu64 << 56) | (0xffffffffffffffffu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000005u64 << 8) | (0x0000000000000005u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000005u64 << 24) | (0x0000000000000005u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000005u64 <<
            40) | (0x0000000000000005u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000005u64 << 56) | (0x0000000000000005u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y1 ^= ((((0xffffffffffffffefu64 << 8) | (0xffffffffffffffefu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffefu64 <<
            24) | (0xffffffffffffffefu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffefu64 << 40) | (0xffffffffffffffefu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffefu64 << 56) | (0xffffffffffffffefu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000005u64 << 8) | (0x0000000000000005u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000005u64 << 24) | (0x0000000000000005u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000005u64 <<
            40) | (0x0000000000000005u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000005u64 << 56) | (0x0000000000000005u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y2 ^= ((((0xffffffffffffffdfu64 << 8) | (0xffffffffffffffdfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffdfu64 <<
            24) | (0xffffffffffffffdfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffdfu64 << 40) | (0xffffffffffffffdfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffdfu64 << 56) | (0xffffffffffffffdfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000005u64 << 8) | (0x0000000000000005u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000005u64 << 24) | (0x0000000000000005u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000005u64 <<
            40) | (0x0000000000000005u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000005u64 << 56) | (0x0000000000000005u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y3 ^= ((((0xffffffffffffffcfu64 << 8) | (0xffffffffffffffcfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffcfu64 <<
            24) | (0xffffffffffffffcfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffcfu64 << 40) | (0xffffffffffffffcfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffcfu64 << 56) | (0xffffffffffffffcfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000005u64 << 8) | (0x0000000000000005u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000005u64 << 24) | (0x0000000000000005u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000005u64 <<
            40) | (0x0000000000000005u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000005u64 << 56) | (0x0000000000000005u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y4 ^= ((((0xffffffffffffffbfu64 << 8) | (0xffffffffffffffbfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffbfu64 <<
            24) | (0xffffffffffffffbfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffbfu64 << 40) | (0xffffffffffffffbfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffbfu64 << 56) | (0xffffffffffffffbfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000005u64 << 8) | (0x0000000000000005u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000005u64 << 24) | (0x0000000000000005u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000005u64 <<
            40) | (0x0000000000000005u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000005u64 << 56) | (0x0000000000000005u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y5 ^= ((((0xffffffffffffffafu64 << 8) | (0xffffffffffffffafu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffafu64 <<
            24) | (0xffffffffffffffafu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffafu64 << 40) | (0xffffffffffffffafu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffafu64 << 56) | (0xffffffffffffffafu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000005u64 << 8) | (0x0000000000000005u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000005u64 << 24) | (0x0000000000000005u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000005u64 <<
            40) | (0x0000000000000005u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000005u64 << 56) | (0x0000000000000005u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y6 ^= ((((0xffffffffffffff9fu64 << 8) | (0xffffffffffffff9fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff9fu64 <<
            24) | (0xffffffffffffff9fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff9fu64 << 40) | (0xffffffffffffff9fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff9fu64 << 56) | (0xffffffffffffff9fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000005u64 << 8) | (0x0000000000000005u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000005u64 << 24) | (0x0000000000000005u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000005u64 <<
            40) | (0x0000000000000005u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000005u64 << 56) | (0x0000000000000005u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y7 ^= ((((0xffffffffffffff8fu64 << 8) | (0xffffffffffffff8fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff8fu64 <<
            24) | (0xffffffffffffff8fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff8fu64 << 40) | (0xffffffffffffff8fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff8fu64 << 56) | (0xffffffffffffff8fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000005u64 << 8) | (0x0000000000000005u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000005u64 << 24) | (0x0000000000000005u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000005u64 <<
            40) | (0x0000000000000005u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000005u64 << 56) | (0x0000000000000005u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        z0 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(y6 >> (8 * 7))]
        z1 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(y7 >> (8 * 7))]
        z2 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(y0 >> (8 * 7))]
        z3 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(y1 >> (8 * 7))]
        z4 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(y2 >> (8 * 7))]
        z5 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(y3 >> (8 * 7))]
        z6 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(y4 >> (8 * 7))]
        z7 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(y5 >> (8 * 7))]

        z0 ^= ((((0xffffffffffffffffu64 << 8) | (0xffffffffffffffffu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffffu64 <<
            24) | (0xffffffffffffffffu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffffu64 << 40) | (0xffffffffffffffffu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffffu64 << 56) | (0xffffffffffffffffu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000006u64 << 8) | (0x0000000000000006u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000006u64 << 24) | (0x0000000000000006u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000006u64 <<
            40) | (0x0000000000000006u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000006u64 << 56) | (0x0000000000000006u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z1 ^= ((((0xffffffffffffffefu64 << 8) | (0xffffffffffffffefu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffefu64 <<
            24) | (0xffffffffffffffefu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffefu64 << 40) | (0xffffffffffffffefu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffefu64 << 56) | (0xffffffffffffffefu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000006u64 << 8) | (0x0000000000000006u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000006u64 << 24) | (0x0000000000000006u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000006u64 <<
            40) | (0x0000000000000006u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000006u64 << 56) | (0x0000000000000006u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z2 ^= ((((0xffffffffffffffdfu64 << 8) | (0xffffffffffffffdfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffdfu64 <<
            24) | (0xffffffffffffffdfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffdfu64 << 40) | (0xffffffffffffffdfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffdfu64 << 56) | (0xffffffffffffffdfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000006u64 << 8) | (0x0000000000000006u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000006u64 << 24) | (0x0000000000000006u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000006u64 <<
            40) | (0x0000000000000006u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000006u64 << 56) | (0x0000000000000006u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z3 ^= ((((0xffffffffffffffcfu64 << 8) | (0xffffffffffffffcfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffcfu64 <<
            24) | (0xffffffffffffffcfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffcfu64 << 40) | (0xffffffffffffffcfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffcfu64 << 56) | (0xffffffffffffffcfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000006u64 << 8) | (0x0000000000000006u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000006u64 << 24) | (0x0000000000000006u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000006u64 <<
            40) | (0x0000000000000006u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000006u64 << 56) | (0x0000000000000006u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z4 ^= ((((0xffffffffffffffbfu64 << 8) | (0xffffffffffffffbfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffbfu64 <<
            24) | (0xffffffffffffffbfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffbfu64 << 40) | (0xffffffffffffffbfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffbfu64 << 56) | (0xffffffffffffffbfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000006u64 << 8) | (0x0000000000000006u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000006u64 << 24) | (0x0000000000000006u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000006u64 <<
            40) | (0x0000000000000006u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000006u64 << 56) | (0x0000000000000006u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z5 ^= ((((0xffffffffffffffafu64 << 8) | (0xffffffffffffffafu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffafu64 <<
            24) | (0xffffffffffffffafu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffafu64 << 40) | (0xffffffffffffffafu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffafu64 << 56) | (0xffffffffffffffafu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000006u64 << 8) | (0x0000000000000006u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000006u64 << 24) | (0x0000000000000006u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000006u64 <<
            40) | (0x0000000000000006u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000006u64 << 56) | (0x0000000000000006u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z6 ^= ((((0xffffffffffffff9fu64 << 8) | (0xffffffffffffff9fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff9fu64 <<
            24) | (0xffffffffffffff9fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff9fu64 << 40) | (0xffffffffffffff9fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff9fu64 << 56) | (0xffffffffffffff9fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000006u64 << 8) | (0x0000000000000006u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000006u64 << 24) | (0x0000000000000006u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000006u64 <<
            40) | (0x0000000000000006u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000006u64 << 56) | (0x0000000000000006u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z7 ^= ((((0xffffffffffffff8fu64 << 8) | (0xffffffffffffff8fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff8fu64 <<
            24) | (0xffffffffffffff8fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff8fu64 << 40) | (0xffffffffffffff8fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff8fu64 << 56) | (0xffffffffffffff8fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000006u64 << 8) | (0x0000000000000006u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000006u64 << 24) | (0x0000000000000006u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000006u64 <<
            40) | (0x0000000000000006u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000006u64 << 56) | (0x0000000000000006u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        y0 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(z6 >> (8 * 7))]
        y1 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(z7 >> (8 * 7))]
        y2 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(z0 >> (8 * 7))]
        y3 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(z1 >> (8 * 7))]
        y4 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(z2 >> (8 * 7))]
        y5 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(z3 >> (8 * 7))]
        y6 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(z4 >> (8 * 7))]
        y7 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(z5 >> (8 * 7))]

        y0 ^= ((((0xffffffffffffffffu64 << 8) | (0xffffffffffffffffu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffffu64 <<
            24) | (0xffffffffffffffffu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffffu64 << 40) | (0xffffffffffffffffu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffffu64 << 56) | (0xffffffffffffffffu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000007u64 << 8) | (0x0000000000000007u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000007u64 << 24) | (0x0000000000000007u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000007u64 <<
            40) | (0x0000000000000007u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000007u64 << 56) | (0x0000000000000007u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y1 ^= ((((0xffffffffffffffefu64 << 8) | (0xffffffffffffffefu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffefu64 <<
            24) | (0xffffffffffffffefu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffefu64 << 40) | (0xffffffffffffffefu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffefu64 << 56) | (0xffffffffffffffefu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000007u64 << 8) | (0x0000000000000007u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000007u64 << 24) | (0x0000000000000007u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000007u64 <<
            40) | (0x0000000000000007u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000007u64 << 56) | (0x0000000000000007u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y2 ^= ((((0xffffffffffffffdfu64 << 8) | (0xffffffffffffffdfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffdfu64 <<
            24) | (0xffffffffffffffdfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffdfu64 << 40) | (0xffffffffffffffdfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffdfu64 << 56) | (0xffffffffffffffdfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000007u64 << 8) | (0x0000000000000007u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000007u64 << 24) | (0x0000000000000007u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000007u64 <<
            40) | (0x0000000000000007u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000007u64 << 56) | (0x0000000000000007u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y3 ^= ((((0xffffffffffffffcfu64 << 8) | (0xffffffffffffffcfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffcfu64 <<
            24) | (0xffffffffffffffcfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffcfu64 << 40) | (0xffffffffffffffcfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffcfu64 << 56) | (0xffffffffffffffcfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000007u64 << 8) | (0x0000000000000007u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000007u64 << 24) | (0x0000000000000007u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000007u64 <<
            40) | (0x0000000000000007u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000007u64 << 56) | (0x0000000000000007u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y4 ^= ((((0xffffffffffffffbfu64 << 8) | (0xffffffffffffffbfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffbfu64 <<
            24) | (0xffffffffffffffbfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffbfu64 << 40) | (0xffffffffffffffbfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffbfu64 << 56) | (0xffffffffffffffbfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000007u64 << 8) | (0x0000000000000007u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000007u64 << 24) | (0x0000000000000007u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000007u64 <<
            40) | (0x0000000000000007u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000007u64 << 56) | (0x0000000000000007u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y5 ^= ((((0xffffffffffffffafu64 << 8) | (0xffffffffffffffafu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffafu64 <<
            24) | (0xffffffffffffffafu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffafu64 << 40) | (0xffffffffffffffafu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffafu64 << 56) | (0xffffffffffffffafu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000007u64 << 8) | (0x0000000000000007u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000007u64 << 24) | (0x0000000000000007u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000007u64 <<
            40) | (0x0000000000000007u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000007u64 << 56) | (0x0000000000000007u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y6 ^= ((((0xffffffffffffff9fu64 << 8) | (0xffffffffffffff9fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff9fu64 <<
            24) | (0xffffffffffffff9fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff9fu64 << 40) | (0xffffffffffffff9fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff9fu64 << 56) | (0xffffffffffffff9fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000007u64 << 8) | (0x0000000000000007u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000007u64 << 24) | (0x0000000000000007u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000007u64 <<
            40) | (0x0000000000000007u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000007u64 << 56) | (0x0000000000000007u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y7 ^= ((((0xffffffffffffff8fu64 << 8) | (0xffffffffffffff8fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff8fu64 <<
            24) | (0xffffffffffffff8fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff8fu64 << 40) | (0xffffffffffffff8fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff8fu64 << 56) | (0xffffffffffffff8fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000007u64 << 8) | (0x0000000000000007u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000007u64 << 24) | (0x0000000000000007u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000007u64 <<
            40) | (0x0000000000000007u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000007u64 << 56) | (0x0000000000000007u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        z0 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(y6 >> (8 * 7))]
        z1 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(y7 >> (8 * 7))]
        z2 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(y0 >> (8 * 7))]
        z3 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(y1 >> (8 * 7))]
        z4 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(y2 >> (8 * 7))]
        z5 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(y3 >> (8 * 7))]
        z6 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(y4 >> (8 * 7))]
        z7 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(y5 >> (8 * 7))]

        z0 ^= ((((0xffffffffffffffffu64 << 8) | (0xffffffffffffffffu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffffu64 <<
            24) | (0xffffffffffffffffu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffffu64 << 40) | (0xffffffffffffffffu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffffu64 << 56) | (0xffffffffffffffffu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000008u64 << 8) | (0x0000000000000008u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000008u64 << 24) | (0x0000000000000008u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000008u64 <<
            40) | (0x0000000000000008u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000008u64 << 56) | (0x0000000000000008u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z1 ^= ((((0xffffffffffffffefu64 << 8) | (0xffffffffffffffefu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffefu64 <<
            24) | (0xffffffffffffffefu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffefu64 << 40) | (0xffffffffffffffefu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffefu64 << 56) | (0xffffffffffffffefu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000008u64 << 8) | (0x0000000000000008u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000008u64 << 24) | (0x0000000000000008u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000008u64 <<
            40) | (0x0000000000000008u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000008u64 << 56) | (0x0000000000000008u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z2 ^= ((((0xffffffffffffffdfu64 << 8) | (0xffffffffffffffdfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffdfu64 <<
            24) | (0xffffffffffffffdfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffdfu64 << 40) | (0xffffffffffffffdfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffdfu64 << 56) | (0xffffffffffffffdfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000008u64 << 8) | (0x0000000000000008u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000008u64 << 24) | (0x0000000000000008u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000008u64 <<
            40) | (0x0000000000000008u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000008u64 << 56) | (0x0000000000000008u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z3 ^= ((((0xffffffffffffffcfu64 << 8) | (0xffffffffffffffcfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffcfu64 <<
            24) | (0xffffffffffffffcfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffcfu64 << 40) | (0xffffffffffffffcfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffcfu64 << 56) | (0xffffffffffffffcfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000008u64 << 8) | (0x0000000000000008u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000008u64 << 24) | (0x0000000000000008u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000008u64 <<
            40) | (0x0000000000000008u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000008u64 << 56) | (0x0000000000000008u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z4 ^= ((((0xffffffffffffffbfu64 << 8) | (0xffffffffffffffbfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffbfu64 <<
            24) | (0xffffffffffffffbfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffbfu64 << 40) | (0xffffffffffffffbfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffbfu64 << 56) | (0xffffffffffffffbfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000008u64 << 8) | (0x0000000000000008u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000008u64 << 24) | (0x0000000000000008u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000008u64 <<
            40) | (0x0000000000000008u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000008u64 << 56) | (0x0000000000000008u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z5 ^= ((((0xffffffffffffffafu64 << 8) | (0xffffffffffffffafu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffafu64 <<
            24) | (0xffffffffffffffafu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffafu64 << 40) | (0xffffffffffffffafu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffafu64 << 56) | (0xffffffffffffffafu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000008u64 << 8) | (0x0000000000000008u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000008u64 << 24) | (0x0000000000000008u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000008u64 <<
            40) | (0x0000000000000008u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000008u64 << 56) | (0x0000000000000008u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z6 ^= ((((0xffffffffffffff9fu64 << 8) | (0xffffffffffffff9fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff9fu64 <<
            24) | (0xffffffffffffff9fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff9fu64 << 40) | (0xffffffffffffff9fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff9fu64 << 56) | (0xffffffffffffff9fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000008u64 << 8) | (0x0000000000000008u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000008u64 << 24) | (0x0000000000000008u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000008u64 <<
            40) | (0x0000000000000008u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000008u64 << 56) | (0x0000000000000008u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z7 ^= ((((0xffffffffffffff8fu64 << 8) | (0xffffffffffffff8fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff8fu64 <<
            24) | (0xffffffffffffff8fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff8fu64 << 40) | (0xffffffffffffff8fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff8fu64 << 56) | (0xffffffffffffff8fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000008u64 << 8) | (0x0000000000000008u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000008u64 << 24) | (0x0000000000000008u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000008u64 <<
            40) | (0x0000000000000008u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000008u64 << 56) | (0x0000000000000008u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        y0 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(z6 >> (8 * 7))]
        y1 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(z7 >> (8 * 7))]
        y2 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(z0 >> (8 * 7))]
        y3 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(z1 >> (8 * 7))]
        y4 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(z2 >> (8 * 7))]
        y5 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(z3 >> (8 * 7))]
        y6 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(z4 >> (8 * 7))]
        y7 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(z5 >> (8 * 7))]

        y0 ^= ((((0xffffffffffffffffu64 << 8) | (0xffffffffffffffffu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffffu64 <<
            24) | (0xffffffffffffffffu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffffu64 << 40) | (0xffffffffffffffffu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffffu64 << 56) | (0xffffffffffffffffu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000009u64 << 8) | (0x0000000000000009u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000009u64 << 24) | (0x0000000000000009u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000009u64 <<
            40) | (0x0000000000000009u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000009u64 << 56) | (0x0000000000000009u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y1 ^= ((((0xffffffffffffffefu64 << 8) | (0xffffffffffffffefu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffefu64 <<
            24) | (0xffffffffffffffefu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffefu64 << 40) | (0xffffffffffffffefu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffefu64 << 56) | (0xffffffffffffffefu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000009u64 << 8) | (0x0000000000000009u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000009u64 << 24) | (0x0000000000000009u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000009u64 <<
            40) | (0x0000000000000009u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000009u64 << 56) | (0x0000000000000009u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y2 ^= ((((0xffffffffffffffdfu64 << 8) | (0xffffffffffffffdfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffdfu64 <<
            24) | (0xffffffffffffffdfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffdfu64 << 40) | (0xffffffffffffffdfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffdfu64 << 56) | (0xffffffffffffffdfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000009u64 << 8) | (0x0000000000000009u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000009u64 << 24) | (0x0000000000000009u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000009u64 <<
            40) | (0x0000000000000009u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000009u64 << 56) | (0x0000000000000009u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y3 ^= ((((0xffffffffffffffcfu64 << 8) | (0xffffffffffffffcfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffcfu64 <<
            24) | (0xffffffffffffffcfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffcfu64 << 40) | (0xffffffffffffffcfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffcfu64 << 56) | (0xffffffffffffffcfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000009u64 << 8) | (0x0000000000000009u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000009u64 << 24) | (0x0000000000000009u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000009u64 <<
            40) | (0x0000000000000009u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000009u64 << 56) | (0x0000000000000009u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y4 ^= ((((0xffffffffffffffbfu64 << 8) | (0xffffffffffffffbfu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffbfu64 <<
            24) | (0xffffffffffffffbfu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffbfu64 << 40) | (0xffffffffffffffbfu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffbfu64 << 56) | (0xffffffffffffffbfu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000009u64 << 8) | (0x0000000000000009u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000009u64 << 24) | (0x0000000000000009u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000009u64 <<
            40) | (0x0000000000000009u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000009u64 << 56) | (0x0000000000000009u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y5 ^= ((((0xffffffffffffffafu64 << 8) | (0xffffffffffffffafu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffffafu64 <<
            24) | (0xffffffffffffffafu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffffafu64 << 40) | (0xffffffffffffffafu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffffafu64 << 56) | (0xffffffffffffffafu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000009u64 << 8) | (0x0000000000000009u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000009u64 << 24) | (0x0000000000000009u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000009u64 <<
            40) | (0x0000000000000009u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000009u64 << 56) | (0x0000000000000009u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y6 ^= ((((0xffffffffffffff9fu64 << 8) | (0xffffffffffffff9fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff9fu64 <<
            24) | (0xffffffffffffff9fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff9fu64 << 40) | (0xffffffffffffff9fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff9fu64 << 56) | (0xffffffffffffff9fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000009u64 << 8) | (0x0000000000000009u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000009u64 << 24) | (0x0000000000000009u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000009u64 <<
            40) | (0x0000000000000009u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000009u64 << 56) | (0x0000000000000009u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y7 ^= ((((0xffffffffffffff8fu64 << 8) | (0xffffffffffffff8fu64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0xffffffffffffff8fu64 <<
            24) | (0xffffffffffffff8fu64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0xffffffffffffff8fu64 << 40) | (0xffffffffffffff8fu64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0xffffffffffffff8fu64 << 56) | (0xffffffffffffff8fu64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000009u64 << 8) | (0x0000000000000009u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000009u64 << 24) | (0x0000000000000009u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000009u64 <<
            40) | (0x0000000000000009u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000009u64 << 56) | (0x0000000000000009u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        s0 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(y6 >> (8 * 7))]
        s1 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(y7 >> (8 * 7))]
        s2 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(y0 >> (8 * 7))]
        s3 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(y1 >> (8 * 7))]
        s4 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(y2 >> (8 * 7))]
        s5 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(y3 >> (8 * 7))]
        s6 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(y4 >> (8 * 7))]
        s7 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(y5 >> (8 * 7))]

        w0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        w1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        w2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        w3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        w4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        w5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        w6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        w7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        z0 = T[0 * 256 + toIndex(w0 >> (8 * 0))] ^ T[1 * 256 + toIndex(w1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w2 >> (8 * 2))] ^ T[3 * 256 + toIndex(w3 >> (8 * 3))] ^ T[4 * 256 + toIndex(w4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w5 >> (8 * 5))] ^ T[6 * 256 + toIndex(w6 >> (8 * 6))] ^ T[7 * 256 + toIndex(w7 >> (8 * 7))]
        z1 = T[0 * 256 + toIndex(w1 >> (8 * 0))] ^ T[1 * 256 + toIndex(w2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w3 >> (8 * 2))] ^ T[3 * 256 + toIndex(w4 >> (8 * 3))] ^ T[4 * 256 + toIndex(w5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w6 >> (8 * 5))] ^ T[6 * 256 + toIndex(w7 >> (8 * 6))] ^ T[7 * 256 + toIndex(w0 >> (8 * 7))]
        z2 = T[0 * 256 + toIndex(w2 >> (8 * 0))] ^ T[1 * 256 + toIndex(w3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w4 >> (8 * 2))] ^ T[3 * 256 + toIndex(w5 >> (8 * 3))] ^ T[4 * 256 + toIndex(w6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w7 >> (8 * 5))] ^ T[6 * 256 + toIndex(w0 >> (8 * 6))] ^ T[7 * 256 + toIndex(w1 >> (8 * 7))]
        z3 = T[0 * 256 + toIndex(w3 >> (8 * 0))] ^ T[1 * 256 + toIndex(w4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w5 >> (8 * 2))] ^ T[3 * 256 + toIndex(w6 >> (8 * 3))] ^ T[4 * 256 + toIndex(w7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w0 >> (8 * 5))] ^ T[6 * 256 + toIndex(w1 >> (8 * 6))] ^ T[7 * 256 + toIndex(w2 >> (8 * 7))]
        z4 = T[0 * 256 + toIndex(w4 >> (8 * 0))] ^ T[1 * 256 + toIndex(w5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w6 >> (8 * 2))] ^ T[3 * 256 + toIndex(w7 >> (8 * 3))] ^ T[4 * 256 + toIndex(w0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w1 >> (8 * 5))] ^ T[6 * 256 + toIndex(w2 >> (8 * 6))] ^ T[7 * 256 + toIndex(w3 >> (8 * 7))]
        z5 = T[0 * 256 + toIndex(w5 >> (8 * 0))] ^ T[1 * 256 + toIndex(w6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w7 >> (8 * 2))] ^ T[3 * 256 + toIndex(w0 >> (8 * 3))] ^ T[4 * 256 + toIndex(w1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w2 >> (8 * 5))] ^ T[6 * 256 + toIndex(w3 >> (8 * 6))] ^ T[7 * 256 + toIndex(w4 >> (8 * 7))]
        z6 = T[0 * 256 + toIndex(w6 >> (8 * 0))] ^ T[1 * 256 + toIndex(w7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w0 >> (8 * 2))] ^ T[3 * 256 + toIndex(w1 >> (8 * 3))] ^ T[4 * 256 + toIndex(w2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w3 >> (8 * 5))] ^ T[6 * 256 + toIndex(w4 >> (8 * 6))] ^ T[7 * 256 + toIndex(w5 >> (8 * 7))]
        z7 = T[0 * 256 + toIndex(w7 >> (8 * 0))] ^ T[1 * 256 + toIndex(w0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w1 >> (8 * 2))] ^ T[3 * 256 + toIndex(w2 >> (8 * 3))] ^ T[4 * 256 + toIndex(w3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w4 >> (8 * 5))] ^ T[6 * 256 + toIndex(w5 >> (8 * 6))] ^ T[7 * 256 + toIndex(w6 >> (8 * 7))]

        z0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0100000000000000u64 << 8) | (0x0100000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0100000000000000u64 << 24) | (0x0100000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0100000000000000u64 <<
            40) | (0x0100000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0100000000000000u64 << 56) | (0x0100000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0100000000000000u64 << 8) | (0x0100000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0100000000000000u64 << 24) | (0x0100000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0100000000000000u64 <<
            40) | (0x0100000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0100000000000000u64 << 56) | (0x0100000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0100000000000000u64 << 8) | (0x0100000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0100000000000000u64 << 24) | (0x0100000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0100000000000000u64 <<
            40) | (0x0100000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0100000000000000u64 << 56) | (0x0100000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0100000000000000u64 << 8) | (0x0100000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0100000000000000u64 << 24) | (0x0100000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0100000000000000u64 <<
            40) | (0x0100000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0100000000000000u64 << 56) | (0x0100000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0100000000000000u64 << 8) | (0x0100000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0100000000000000u64 << 24) | (0x0100000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0100000000000000u64 <<
            40) | (0x0100000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0100000000000000u64 << 56) | (0x0100000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0100000000000000u64 << 8) | (0x0100000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0100000000000000u64 << 24) | (0x0100000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0100000000000000u64 <<
            40) | (0x0100000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0100000000000000u64 << 56) | (0x0100000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0100000000000000u64 << 8) | (0x0100000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0100000000000000u64 << 24) | (0x0100000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0100000000000000u64 <<
            40) | (0x0100000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0100000000000000u64 << 56) | (0x0100000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0100000000000000u64 << 8) | (0x0100000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0100000000000000u64 << 24) | (0x0100000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0100000000000000u64 <<
            40) | (0x0100000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0100000000000000u64 << 56) | (0x0100000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        y0 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(z7 >> (8 * 7))]
        y1 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(z0 >> (8 * 7))]
        y2 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(z1 >> (8 * 7))]
        y3 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(z2 >> (8 * 7))]
        y4 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(z3 >> (8 * 7))]
        y5 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(z4 >> (8 * 7))]
        y6 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(z5 >> (8 * 7))]
        y7 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(z6 >> (8 * 7))]

        y0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0200000000000000u64 << 8) | (0x0200000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0200000000000000u64 << 24) | (0x0200000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0200000000000000u64 <<
            40) | (0x0200000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0200000000000000u64 << 56) | (0x0200000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0200000000000000u64 << 8) | (0x0200000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0200000000000000u64 << 24) | (0x0200000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0200000000000000u64 <<
            40) | (0x0200000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0200000000000000u64 << 56) | (0x0200000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0200000000000000u64 << 8) | (0x0200000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0200000000000000u64 << 24) | (0x0200000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0200000000000000u64 <<
            40) | (0x0200000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0200000000000000u64 << 56) | (0x0200000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0200000000000000u64 << 8) | (0x0200000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0200000000000000u64 << 24) | (0x0200000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0200000000000000u64 <<
            40) | (0x0200000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0200000000000000u64 << 56) | (0x0200000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0200000000000000u64 << 8) | (0x0200000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0200000000000000u64 << 24) | (0x0200000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0200000000000000u64 <<
            40) | (0x0200000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0200000000000000u64 << 56) | (0x0200000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0200000000000000u64 << 8) | (0x0200000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0200000000000000u64 << 24) | (0x0200000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0200000000000000u64 <<
            40) | (0x0200000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0200000000000000u64 << 56) | (0x0200000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0200000000000000u64 << 8) | (0x0200000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0200000000000000u64 << 24) | (0x0200000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0200000000000000u64 <<
            40) | (0x0200000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0200000000000000u64 << 56) | (0x0200000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0200000000000000u64 << 8) | (0x0200000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0200000000000000u64 << 24) | (0x0200000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0200000000000000u64 <<
            40) | (0x0200000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0200000000000000u64 << 56) | (0x0200000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        z0 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(y7 >> (8 * 7))]
        z1 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(y0 >> (8 * 7))]
        z2 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(y1 >> (8 * 7))]
        z3 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(y2 >> (8 * 7))]
        z4 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(y3 >> (8 * 7))]
        z5 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(y4 >> (8 * 7))]
        z6 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(y5 >> (8 * 7))]
        z7 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(y6 >> (8 * 7))]

        z0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0300000000000000u64 << 8) | (0x0300000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0300000000000000u64 << 24) | (0x0300000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0300000000000000u64 <<
            40) | (0x0300000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0300000000000000u64 << 56) | (0x0300000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0300000000000000u64 << 8) | (0x0300000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0300000000000000u64 << 24) | (0x0300000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0300000000000000u64 <<
            40) | (0x0300000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0300000000000000u64 << 56) | (0x0300000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0300000000000000u64 << 8) | (0x0300000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0300000000000000u64 << 24) | (0x0300000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0300000000000000u64 <<
            40) | (0x0300000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0300000000000000u64 << 56) | (0x0300000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0300000000000000u64 << 8) | (0x0300000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0300000000000000u64 << 24) | (0x0300000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0300000000000000u64 <<
            40) | (0x0300000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0300000000000000u64 << 56) | (0x0300000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0300000000000000u64 << 8) | (0x0300000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0300000000000000u64 << 24) | (0x0300000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0300000000000000u64 <<
            40) | (0x0300000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0300000000000000u64 << 56) | (0x0300000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0300000000000000u64 << 8) | (0x0300000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0300000000000000u64 << 24) | (0x0300000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0300000000000000u64 <<
            40) | (0x0300000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0300000000000000u64 << 56) | (0x0300000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0300000000000000u64 << 8) | (0x0300000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0300000000000000u64 << 24) | (0x0300000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0300000000000000u64 <<
            40) | (0x0300000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0300000000000000u64 << 56) | (0x0300000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0300000000000000u64 << 8) | (0x0300000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0300000000000000u64 << 24) | (0x0300000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0300000000000000u64 <<
            40) | (0x0300000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0300000000000000u64 << 56) | (0x0300000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        y0 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(z7 >> (8 * 7))]
        y1 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(z0 >> (8 * 7))]
        y2 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(z1 >> (8 * 7))]
        y3 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(z2 >> (8 * 7))]
        y4 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(z3 >> (8 * 7))]
        y5 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(z4 >> (8 * 7))]
        y6 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(z5 >> (8 * 7))]
        y7 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(z6 >> (8 * 7))]

        y0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0400000000000000u64 << 8) | (0x0400000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0400000000000000u64 << 24) | (0x0400000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0400000000000000u64 <<
            40) | (0x0400000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0400000000000000u64 << 56) | (0x0400000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0400000000000000u64 << 8) | (0x0400000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0400000000000000u64 << 24) | (0x0400000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0400000000000000u64 <<
            40) | (0x0400000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0400000000000000u64 << 56) | (0x0400000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0400000000000000u64 << 8) | (0x0400000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0400000000000000u64 << 24) | (0x0400000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0400000000000000u64 <<
            40) | (0x0400000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0400000000000000u64 << 56) | (0x0400000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0400000000000000u64 << 8) | (0x0400000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0400000000000000u64 << 24) | (0x0400000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0400000000000000u64 <<
            40) | (0x0400000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0400000000000000u64 << 56) | (0x0400000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0400000000000000u64 << 8) | (0x0400000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0400000000000000u64 << 24) | (0x0400000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0400000000000000u64 <<
            40) | (0x0400000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0400000000000000u64 << 56) | (0x0400000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0400000000000000u64 << 8) | (0x0400000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0400000000000000u64 << 24) | (0x0400000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0400000000000000u64 <<
            40) | (0x0400000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0400000000000000u64 << 56) | (0x0400000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0400000000000000u64 << 8) | (0x0400000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0400000000000000u64 << 24) | (0x0400000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0400000000000000u64 <<
            40) | (0x0400000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0400000000000000u64 << 56) | (0x0400000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0400000000000000u64 << 8) | (0x0400000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0400000000000000u64 << 24) | (0x0400000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0400000000000000u64 <<
            40) | (0x0400000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0400000000000000u64 << 56) | (0x0400000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        z0 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(y7 >> (8 * 7))]
        z1 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(y0 >> (8 * 7))]
        z2 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(y1 >> (8 * 7))]
        z3 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(y2 >> (8 * 7))]
        z4 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(y3 >> (8 * 7))]
        z5 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(y4 >> (8 * 7))]
        z6 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(y5 >> (8 * 7))]
        z7 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(y6 >> (8 * 7))]

        z0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0500000000000000u64 << 8) | (0x0500000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0500000000000000u64 << 24) | (0x0500000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0500000000000000u64 <<
            40) | (0x0500000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0500000000000000u64 << 56) | (0x0500000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0500000000000000u64 << 8) | (0x0500000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0500000000000000u64 << 24) | (0x0500000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0500000000000000u64 <<
            40) | (0x0500000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0500000000000000u64 << 56) | (0x0500000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0500000000000000u64 << 8) | (0x0500000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0500000000000000u64 << 24) | (0x0500000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0500000000000000u64 <<
            40) | (0x0500000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0500000000000000u64 << 56) | (0x0500000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0500000000000000u64 << 8) | (0x0500000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0500000000000000u64 << 24) | (0x0500000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0500000000000000u64 <<
            40) | (0x0500000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0500000000000000u64 << 56) | (0x0500000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0500000000000000u64 << 8) | (0x0500000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0500000000000000u64 << 24) | (0x0500000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0500000000000000u64 <<
            40) | (0x0500000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0500000000000000u64 << 56) | (0x0500000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0500000000000000u64 << 8) | (0x0500000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0500000000000000u64 << 24) | (0x0500000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0500000000000000u64 <<
            40) | (0x0500000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0500000000000000u64 << 56) | (0x0500000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0500000000000000u64 << 8) | (0x0500000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0500000000000000u64 << 24) | (0x0500000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0500000000000000u64 <<
            40) | (0x0500000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0500000000000000u64 << 56) | (0x0500000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0500000000000000u64 << 8) | (0x0500000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0500000000000000u64 << 24) | (0x0500000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0500000000000000u64 <<
            40) | (0x0500000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0500000000000000u64 << 56) | (0x0500000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        y0 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(z7 >> (8 * 7))]
        y1 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(z0 >> (8 * 7))]
        y2 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(z1 >> (8 * 7))]
        y3 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(z2 >> (8 * 7))]
        y4 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(z3 >> (8 * 7))]
        y5 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(z4 >> (8 * 7))]
        y6 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(z5 >> (8 * 7))]
        y7 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(z6 >> (8 * 7))]

        y0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0600000000000000u64 << 8) | (0x0600000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0600000000000000u64 << 24) | (0x0600000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0600000000000000u64 <<
            40) | (0x0600000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0600000000000000u64 << 56) | (0x0600000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0600000000000000u64 << 8) | (0x0600000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0600000000000000u64 << 24) | (0x0600000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0600000000000000u64 <<
            40) | (0x0600000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0600000000000000u64 << 56) | (0x0600000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0600000000000000u64 << 8) | (0x0600000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0600000000000000u64 << 24) | (0x0600000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0600000000000000u64 <<
            40) | (0x0600000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0600000000000000u64 << 56) | (0x0600000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0600000000000000u64 << 8) | (0x0600000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0600000000000000u64 << 24) | (0x0600000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0600000000000000u64 <<
            40) | (0x0600000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0600000000000000u64 << 56) | (0x0600000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0600000000000000u64 << 8) | (0x0600000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0600000000000000u64 << 24) | (0x0600000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0600000000000000u64 <<
            40) | (0x0600000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0600000000000000u64 << 56) | (0x0600000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0600000000000000u64 << 8) | (0x0600000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0600000000000000u64 << 24) | (0x0600000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0600000000000000u64 <<
            40) | (0x0600000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0600000000000000u64 << 56) | (0x0600000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0600000000000000u64 << 8) | (0x0600000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0600000000000000u64 << 24) | (0x0600000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0600000000000000u64 <<
            40) | (0x0600000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0600000000000000u64 << 56) | (0x0600000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0600000000000000u64 << 8) | (0x0600000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0600000000000000u64 << 24) | (0x0600000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0600000000000000u64 <<
            40) | (0x0600000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0600000000000000u64 << 56) | (0x0600000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        z0 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(y7 >> (8 * 7))]
        z1 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(y0 >> (8 * 7))]
        z2 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(y1 >> (8 * 7))]
        z3 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(y2 >> (8 * 7))]
        z4 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(y3 >> (8 * 7))]
        z5 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(y4 >> (8 * 7))]
        z6 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(y5 >> (8 * 7))]
        z7 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(y6 >> (8 * 7))]

        z0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0700000000000000u64 << 8) | (0x0700000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0700000000000000u64 << 24) | (0x0700000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0700000000000000u64 <<
            40) | (0x0700000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0700000000000000u64 << 56) | (0x0700000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0700000000000000u64 << 8) | (0x0700000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0700000000000000u64 << 24) | (0x0700000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0700000000000000u64 <<
            40) | (0x0700000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0700000000000000u64 << 56) | (0x0700000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0700000000000000u64 << 8) | (0x0700000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0700000000000000u64 << 24) | (0x0700000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0700000000000000u64 <<
            40) | (0x0700000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0700000000000000u64 << 56) | (0x0700000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0700000000000000u64 << 8) | (0x0700000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0700000000000000u64 << 24) | (0x0700000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0700000000000000u64 <<
            40) | (0x0700000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0700000000000000u64 << 56) | (0x0700000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0700000000000000u64 << 8) | (0x0700000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0700000000000000u64 << 24) | (0x0700000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0700000000000000u64 <<
            40) | (0x0700000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0700000000000000u64 << 56) | (0x0700000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0700000000000000u64 << 8) | (0x0700000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0700000000000000u64 << 24) | (0x0700000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0700000000000000u64 <<
            40) | (0x0700000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0700000000000000u64 << 56) | (0x0700000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0700000000000000u64 << 8) | (0x0700000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0700000000000000u64 << 24) | (0x0700000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0700000000000000u64 <<
            40) | (0x0700000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0700000000000000u64 << 56) | (0x0700000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0700000000000000u64 << 8) | (0x0700000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0700000000000000u64 << 24) | (0x0700000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0700000000000000u64 <<
            40) | (0x0700000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0700000000000000u64 << 56) | (0x0700000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        y0 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(z7 >> (8 * 7))]
        y1 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(z0 >> (8 * 7))]
        y2 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(z1 >> (8 * 7))]
        y3 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(z2 >> (8 * 7))]
        y4 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(z3 >> (8 * 7))]
        y5 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(z4 >> (8 * 7))]
        y6 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(z5 >> (8 * 7))]
        y7 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(z6 >> (8 * 7))]

        y0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0800000000000000u64 << 8) | (0x0800000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0800000000000000u64 << 24) | (0x0800000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0800000000000000u64 <<
            40) | (0x0800000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0800000000000000u64 << 56) | (0x0800000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0800000000000000u64 << 8) | (0x0800000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0800000000000000u64 << 24) | (0x0800000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0800000000000000u64 <<
            40) | (0x0800000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0800000000000000u64 << 56) | (0x0800000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0800000000000000u64 << 8) | (0x0800000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0800000000000000u64 << 24) | (0x0800000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0800000000000000u64 <<
            40) | (0x0800000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0800000000000000u64 << 56) | (0x0800000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0800000000000000u64 << 8) | (0x0800000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0800000000000000u64 << 24) | (0x0800000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0800000000000000u64 <<
            40) | (0x0800000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0800000000000000u64 << 56) | (0x0800000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0800000000000000u64 << 8) | (0x0800000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0800000000000000u64 << 24) | (0x0800000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0800000000000000u64 <<
            40) | (0x0800000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0800000000000000u64 << 56) | (0x0800000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0800000000000000u64 << 8) | (0x0800000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0800000000000000u64 << 24) | (0x0800000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0800000000000000u64 <<
            40) | (0x0800000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0800000000000000u64 << 56) | (0x0800000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0800000000000000u64 << 8) | (0x0800000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0800000000000000u64 << 24) | (0x0800000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0800000000000000u64 <<
            40) | (0x0800000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0800000000000000u64 << 56) | (0x0800000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0800000000000000u64 << 8) | (0x0800000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0800000000000000u64 << 24) | (0x0800000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0800000000000000u64 <<
            40) | (0x0800000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0800000000000000u64 << 56) | (0x0800000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        z0 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(y7 >> (8 * 7))]
        z1 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(y0 >> (8 * 7))]
        z2 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(y1 >> (8 * 7))]
        z3 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(y2 >> (8 * 7))]
        z4 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(y3 >> (8 * 7))]
        z5 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(y4 >> (8 * 7))]
        z6 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(y5 >> (8 * 7))]
        z7 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(y6 >> (8 * 7))]

        z0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0900000000000000u64 << 8) | (0x0900000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0900000000000000u64 << 24) | (0x0900000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0900000000000000u64 <<
            40) | (0x0900000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0900000000000000u64 << 56) | (0x0900000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0900000000000000u64 << 8) | (0x0900000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0900000000000000u64 << 24) | (0x0900000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0900000000000000u64 <<
            40) | (0x0900000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0900000000000000u64 << 56) | (0x0900000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0900000000000000u64 << 8) | (0x0900000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0900000000000000u64 << 24) | (0x0900000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0900000000000000u64 <<
            40) | (0x0900000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0900000000000000u64 << 56) | (0x0900000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0900000000000000u64 << 8) | (0x0900000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0900000000000000u64 << 24) | (0x0900000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0900000000000000u64 <<
            40) | (0x0900000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0900000000000000u64 << 56) | (0x0900000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0900000000000000u64 << 8) | (0x0900000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0900000000000000u64 << 24) | (0x0900000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0900000000000000u64 <<
            40) | (0x0900000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0900000000000000u64 << 56) | (0x0900000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0900000000000000u64 << 8) | (0x0900000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0900000000000000u64 << 24) | (0x0900000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0900000000000000u64 <<
            40) | (0x0900000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0900000000000000u64 << 56) | (0x0900000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0900000000000000u64 << 8) | (0x0900000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0900000000000000u64 << 24) | (0x0900000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0900000000000000u64 <<
            40) | (0x0900000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0900000000000000u64 << 56) | (0x0900000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0900000000000000u64 << 8) | (0x0900000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0900000000000000u64 << 24) | (0x0900000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0900000000000000u64 <<
            40) | (0x0900000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0900000000000000u64 << 56) | (0x0900000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        y0 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(z7 >> (8 * 7))]
        y1 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(z0 >> (8 * 7))]
        y2 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(z1 >> (8 * 7))]
        y3 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(z2 >> (8 * 7))]
        y4 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(z3 >> (8 * 7))]
        y5 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(z4 >> (8 * 7))]
        y6 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(z5 >> (8 * 7))]
        y7 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(z6 >> (8 * 7))]
        state[0] ^= s0 ^ y0
        state[1] ^= s1 ^ y1
        state[2] ^= s2 ^ y2
        state[3] ^= s3 ^ y3
        state[4] ^= s4 ^ y4
        state[5] ^= s5 ^ y5
        state[6] ^= s6 ^ y6
        state[7] ^= s7 ^ y7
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

        var z0: UInt64 = 0
        var z1: UInt64 = 0
        var z2: UInt64 = 0
        var z3: UInt64 = 0
        var z4: UInt64 = 0
        var z5: UInt64 = 0
        var z6: UInt64 = 0
        var z7: UInt64 = 0

        var s0: UInt64 = 0
        var s1: UInt64 = 0
        var s2: UInt64 = 0
        var s3: UInt64 = 0
        var s4: UInt64 = 0
        var s5: UInt64 = 0
        var s6: UInt64 = 0
        var s7: UInt64 = 0

        var w0 = state[0]
        var w1 = state[1]
        var w2 = state[2]
        var w3 = state[3]
        var w4 = state[4]
        var w5 = state[5]
        var w6 = state[6]
        var w7 = state[7]

        w0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        w1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        w2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        w3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        w4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        w5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        w6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        w7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0000000000000000u64 << 24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 <<
            40) | (0x0000000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        z0 = T[0 * 256 + toIndex(w0 >> (8 * 0))] ^ T[1 * 256 + toIndex(w1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w2 >> (8 * 2))] ^ T[3 * 256 + toIndex(w3 >> (8 * 3))] ^ T[4 * 256 + toIndex(w4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w5 >> (8 * 5))] ^ T[6 * 256 + toIndex(w6 >> (8 * 6))] ^ T[7 * 256 + toIndex(w7 >> (8 * 7))]
        z1 = T[0 * 256 + toIndex(w1 >> (8 * 0))] ^ T[1 * 256 + toIndex(w2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w3 >> (8 * 2))] ^ T[3 * 256 + toIndex(w4 >> (8 * 3))] ^ T[4 * 256 + toIndex(w5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w6 >> (8 * 5))] ^ T[6 * 256 + toIndex(w7 >> (8 * 6))] ^ T[7 * 256 + toIndex(w0 >> (8 * 7))]
        z2 = T[0 * 256 + toIndex(w2 >> (8 * 0))] ^ T[1 * 256 + toIndex(w3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w4 >> (8 * 2))] ^ T[3 * 256 + toIndex(w5 >> (8 * 3))] ^ T[4 * 256 + toIndex(w6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w7 >> (8 * 5))] ^ T[6 * 256 + toIndex(w0 >> (8 * 6))] ^ T[7 * 256 + toIndex(w1 >> (8 * 7))]
        z3 = T[0 * 256 + toIndex(w3 >> (8 * 0))] ^ T[1 * 256 + toIndex(w4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w5 >> (8 * 2))] ^ T[3 * 256 + toIndex(w6 >> (8 * 3))] ^ T[4 * 256 + toIndex(w7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w0 >> (8 * 5))] ^ T[6 * 256 + toIndex(w1 >> (8 * 6))] ^ T[7 * 256 + toIndex(w2 >> (8 * 7))]
        z4 = T[0 * 256 + toIndex(w4 >> (8 * 0))] ^ T[1 * 256 + toIndex(w5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w6 >> (8 * 2))] ^ T[3 * 256 + toIndex(w7 >> (8 * 3))] ^ T[4 * 256 + toIndex(w0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w1 >> (8 * 5))] ^ T[6 * 256 + toIndex(w2 >> (8 * 6))] ^ T[7 * 256 + toIndex(w3 >> (8 * 7))]
        z5 = T[0 * 256 + toIndex(w5 >> (8 * 0))] ^ T[1 * 256 + toIndex(w6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w7 >> (8 * 2))] ^ T[3 * 256 + toIndex(w0 >> (8 * 3))] ^ T[4 * 256 + toIndex(w1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w2 >> (8 * 5))] ^ T[6 * 256 + toIndex(w3 >> (8 * 6))] ^ T[7 * 256 + toIndex(w4 >> (8 * 7))]
        z6 = T[0 * 256 + toIndex(w6 >> (8 * 0))] ^ T[1 * 256 + toIndex(w7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w0 >> (8 * 2))] ^ T[3 * 256 + toIndex(w1 >> (8 * 3))] ^ T[4 * 256 + toIndex(w2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w3 >> (8 * 5))] ^ T[6 * 256 + toIndex(w4 >> (8 * 6))] ^ T[7 * 256 + toIndex(w5 >> (8 * 7))]
        z7 = T[0 * 256 + toIndex(w7 >> (8 * 0))] ^ T[1 * 256 + toIndex(w0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                w1 >> (8 * 2))] ^ T[3 * 256 + toIndex(w2 >> (8 * 3))] ^ T[4 * 256 + toIndex(w3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(w4 >> (8 * 5))] ^ T[6 * 256 + toIndex(w5 >> (8 * 6))] ^ T[7 * 256 + toIndex(w6 >> (8 * 7))]

        z0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0100000000000000u64 << 8) | (0x0100000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0100000000000000u64 << 24) | (0x0100000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0100000000000000u64 <<
            40) | (0x0100000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0100000000000000u64 << 56) | (0x0100000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0100000000000000u64 << 8) | (0x0100000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0100000000000000u64 << 24) | (0x0100000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0100000000000000u64 <<
            40) | (0x0100000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0100000000000000u64 << 56) | (0x0100000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0100000000000000u64 << 8) | (0x0100000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0100000000000000u64 << 24) | (0x0100000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0100000000000000u64 <<
            40) | (0x0100000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0100000000000000u64 << 56) | (0x0100000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0100000000000000u64 << 8) | (0x0100000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0100000000000000u64 << 24) | (0x0100000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0100000000000000u64 <<
            40) | (0x0100000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0100000000000000u64 << 56) | (0x0100000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0100000000000000u64 << 8) | (0x0100000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0100000000000000u64 << 24) | (0x0100000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0100000000000000u64 <<
            40) | (0x0100000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0100000000000000u64 << 56) | (0x0100000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0100000000000000u64 << 8) | (0x0100000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0100000000000000u64 << 24) | (0x0100000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0100000000000000u64 <<
            40) | (0x0100000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0100000000000000u64 << 56) | (0x0100000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0100000000000000u64 << 8) | (0x0100000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0100000000000000u64 << 24) | (0x0100000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0100000000000000u64 <<
            40) | (0x0100000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0100000000000000u64 << 56) | (0x0100000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0100000000000000u64 << 8) | (0x0100000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0100000000000000u64 << 24) | (0x0100000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0100000000000000u64 <<
            40) | (0x0100000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0100000000000000u64 << 56) | (0x0100000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        y0 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(z7 >> (8 * 7))]
        y1 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(z0 >> (8 * 7))]
        y2 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(z1 >> (8 * 7))]
        y3 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(z2 >> (8 * 7))]
        y4 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(z3 >> (8 * 7))]
        y5 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(z4 >> (8 * 7))]
        y6 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(z5 >> (8 * 7))]
        y7 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(z6 >> (8 * 7))]

        y0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0200000000000000u64 << 8) | (0x0200000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0200000000000000u64 << 24) | (0x0200000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0200000000000000u64 <<
            40) | (0x0200000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0200000000000000u64 << 56) | (0x0200000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0200000000000000u64 << 8) | (0x0200000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0200000000000000u64 << 24) | (0x0200000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0200000000000000u64 <<
            40) | (0x0200000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0200000000000000u64 << 56) | (0x0200000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0200000000000000u64 << 8) | (0x0200000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0200000000000000u64 << 24) | (0x0200000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0200000000000000u64 <<
            40) | (0x0200000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0200000000000000u64 << 56) | (0x0200000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0200000000000000u64 << 8) | (0x0200000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0200000000000000u64 << 24) | (0x0200000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0200000000000000u64 <<
            40) | (0x0200000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0200000000000000u64 << 56) | (0x0200000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0200000000000000u64 << 8) | (0x0200000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0200000000000000u64 << 24) | (0x0200000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0200000000000000u64 <<
            40) | (0x0200000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0200000000000000u64 << 56) | (0x0200000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0200000000000000u64 << 8) | (0x0200000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0200000000000000u64 << 24) | (0x0200000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0200000000000000u64 <<
            40) | (0x0200000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0200000000000000u64 << 56) | (0x0200000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0200000000000000u64 << 8) | (0x0200000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0200000000000000u64 << 24) | (0x0200000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0200000000000000u64 <<
            40) | (0x0200000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0200000000000000u64 << 56) | (0x0200000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0200000000000000u64 << 8) | (0x0200000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0200000000000000u64 << 24) | (0x0200000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0200000000000000u64 <<
            40) | (0x0200000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0200000000000000u64 << 56) | (0x0200000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        z0 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(y7 >> (8 * 7))]
        z1 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(y0 >> (8 * 7))]
        z2 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(y1 >> (8 * 7))]
        z3 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(y2 >> (8 * 7))]
        z4 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(y3 >> (8 * 7))]
        z5 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(y4 >> (8 * 7))]
        z6 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(y5 >> (8 * 7))]
        z7 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(y6 >> (8 * 7))]

        z0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0300000000000000u64 << 8) | (0x0300000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0300000000000000u64 << 24) | (0x0300000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0300000000000000u64 <<
            40) | (0x0300000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0300000000000000u64 << 56) | (0x0300000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0300000000000000u64 << 8) | (0x0300000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0300000000000000u64 << 24) | (0x0300000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0300000000000000u64 <<
            40) | (0x0300000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0300000000000000u64 << 56) | (0x0300000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0300000000000000u64 << 8) | (0x0300000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0300000000000000u64 << 24) | (0x0300000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0300000000000000u64 <<
            40) | (0x0300000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0300000000000000u64 << 56) | (0x0300000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0300000000000000u64 << 8) | (0x0300000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0300000000000000u64 << 24) | (0x0300000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0300000000000000u64 <<
            40) | (0x0300000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0300000000000000u64 << 56) | (0x0300000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0300000000000000u64 << 8) | (0x0300000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0300000000000000u64 << 24) | (0x0300000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0300000000000000u64 <<
            40) | (0x0300000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0300000000000000u64 << 56) | (0x0300000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0300000000000000u64 << 8) | (0x0300000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0300000000000000u64 << 24) | (0x0300000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0300000000000000u64 <<
            40) | (0x0300000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0300000000000000u64 << 56) | (0x0300000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0300000000000000u64 << 8) | (0x0300000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0300000000000000u64 << 24) | (0x0300000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0300000000000000u64 <<
            40) | (0x0300000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0300000000000000u64 << 56) | (0x0300000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0300000000000000u64 << 8) | (0x0300000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0300000000000000u64 << 24) | (0x0300000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0300000000000000u64 <<
            40) | (0x0300000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0300000000000000u64 << 56) | (0x0300000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        y0 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(z7 >> (8 * 7))]
        y1 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(z0 >> (8 * 7))]
        y2 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(z1 >> (8 * 7))]
        y3 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(z2 >> (8 * 7))]
        y4 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(z3 >> (8 * 7))]
        y5 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(z4 >> (8 * 7))]
        y6 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(z5 >> (8 * 7))]
        y7 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(z6 >> (8 * 7))]

        y0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0400000000000000u64 << 8) | (0x0400000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0400000000000000u64 << 24) | (0x0400000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0400000000000000u64 <<
            40) | (0x0400000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0400000000000000u64 << 56) | (0x0400000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0400000000000000u64 << 8) | (0x0400000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0400000000000000u64 << 24) | (0x0400000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0400000000000000u64 <<
            40) | (0x0400000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0400000000000000u64 << 56) | (0x0400000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0400000000000000u64 << 8) | (0x0400000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0400000000000000u64 << 24) | (0x0400000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0400000000000000u64 <<
            40) | (0x0400000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0400000000000000u64 << 56) | (0x0400000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0400000000000000u64 << 8) | (0x0400000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0400000000000000u64 << 24) | (0x0400000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0400000000000000u64 <<
            40) | (0x0400000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0400000000000000u64 << 56) | (0x0400000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0400000000000000u64 << 8) | (0x0400000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0400000000000000u64 << 24) | (0x0400000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0400000000000000u64 <<
            40) | (0x0400000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0400000000000000u64 << 56) | (0x0400000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0400000000000000u64 << 8) | (0x0400000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0400000000000000u64 << 24) | (0x0400000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0400000000000000u64 <<
            40) | (0x0400000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0400000000000000u64 << 56) | (0x0400000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0400000000000000u64 << 8) | (0x0400000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0400000000000000u64 << 24) | (0x0400000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0400000000000000u64 <<
            40) | (0x0400000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0400000000000000u64 << 56) | (0x0400000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0400000000000000u64 << 8) | (0x0400000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0400000000000000u64 << 24) | (0x0400000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0400000000000000u64 <<
            40) | (0x0400000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0400000000000000u64 << 56) | (0x0400000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        z0 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(y7 >> (8 * 7))]
        z1 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(y0 >> (8 * 7))]
        z2 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(y1 >> (8 * 7))]
        z3 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(y2 >> (8 * 7))]
        z4 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(y3 >> (8 * 7))]
        z5 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(y4 >> (8 * 7))]
        z6 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(y5 >> (8 * 7))]
        z7 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(y6 >> (8 * 7))]

        z0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0500000000000000u64 << 8) | (0x0500000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0500000000000000u64 << 24) | (0x0500000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0500000000000000u64 <<
            40) | (0x0500000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0500000000000000u64 << 56) | (0x0500000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0500000000000000u64 << 8) | (0x0500000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0500000000000000u64 << 24) | (0x0500000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0500000000000000u64 <<
            40) | (0x0500000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0500000000000000u64 << 56) | (0x0500000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0500000000000000u64 << 8) | (0x0500000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0500000000000000u64 << 24) | (0x0500000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0500000000000000u64 <<
            40) | (0x0500000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0500000000000000u64 << 56) | (0x0500000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0500000000000000u64 << 8) | (0x0500000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0500000000000000u64 << 24) | (0x0500000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0500000000000000u64 <<
            40) | (0x0500000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0500000000000000u64 << 56) | (0x0500000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0500000000000000u64 << 8) | (0x0500000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0500000000000000u64 << 24) | (0x0500000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0500000000000000u64 <<
            40) | (0x0500000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0500000000000000u64 << 56) | (0x0500000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0500000000000000u64 << 8) | (0x0500000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0500000000000000u64 << 24) | (0x0500000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0500000000000000u64 <<
            40) | (0x0500000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0500000000000000u64 << 56) | (0x0500000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0500000000000000u64 << 8) | (0x0500000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0500000000000000u64 << 24) | (0x0500000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0500000000000000u64 <<
            40) | (0x0500000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0500000000000000u64 << 56) | (0x0500000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0500000000000000u64 << 8) | (0x0500000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0500000000000000u64 << 24) | (0x0500000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0500000000000000u64 <<
            40) | (0x0500000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0500000000000000u64 << 56) | (0x0500000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        y0 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(z7 >> (8 * 7))]
        y1 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(z0 >> (8 * 7))]
        y2 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(z1 >> (8 * 7))]
        y3 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(z2 >> (8 * 7))]
        y4 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(z3 >> (8 * 7))]
        y5 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(z4 >> (8 * 7))]
        y6 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(z5 >> (8 * 7))]
        y7 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(z6 >> (8 * 7))]

        y0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0600000000000000u64 << 8) | (0x0600000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0600000000000000u64 << 24) | (0x0600000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0600000000000000u64 <<
            40) | (0x0600000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0600000000000000u64 << 56) | (0x0600000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0600000000000000u64 << 8) | (0x0600000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0600000000000000u64 << 24) | (0x0600000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0600000000000000u64 <<
            40) | (0x0600000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0600000000000000u64 << 56) | (0x0600000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0600000000000000u64 << 8) | (0x0600000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0600000000000000u64 << 24) | (0x0600000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0600000000000000u64 <<
            40) | (0x0600000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0600000000000000u64 << 56) | (0x0600000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0600000000000000u64 << 8) | (0x0600000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0600000000000000u64 << 24) | (0x0600000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0600000000000000u64 <<
            40) | (0x0600000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0600000000000000u64 << 56) | (0x0600000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0600000000000000u64 << 8) | (0x0600000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0600000000000000u64 << 24) | (0x0600000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0600000000000000u64 <<
            40) | (0x0600000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0600000000000000u64 << 56) | (0x0600000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0600000000000000u64 << 8) | (0x0600000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0600000000000000u64 << 24) | (0x0600000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0600000000000000u64 <<
            40) | (0x0600000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0600000000000000u64 << 56) | (0x0600000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0600000000000000u64 << 8) | (0x0600000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0600000000000000u64 << 24) | (0x0600000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0600000000000000u64 <<
            40) | (0x0600000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0600000000000000u64 << 56) | (0x0600000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0600000000000000u64 << 8) | (0x0600000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0600000000000000u64 << 24) | (0x0600000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0600000000000000u64 <<
            40) | (0x0600000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0600000000000000u64 << 56) | (0x0600000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        z0 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(y7 >> (8 * 7))]
        z1 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(y0 >> (8 * 7))]
        z2 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(y1 >> (8 * 7))]
        z3 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(y2 >> (8 * 7))]
        z4 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(y3 >> (8 * 7))]
        z5 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(y4 >> (8 * 7))]
        z6 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(y5 >> (8 * 7))]
        z7 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(y6 >> (8 * 7))]

        z0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0700000000000000u64 << 8) | (0x0700000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0700000000000000u64 << 24) | (0x0700000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0700000000000000u64 <<
            40) | (0x0700000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0700000000000000u64 << 56) | (0x0700000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0700000000000000u64 << 8) | (0x0700000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0700000000000000u64 << 24) | (0x0700000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0700000000000000u64 <<
            40) | (0x0700000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0700000000000000u64 << 56) | (0x0700000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0700000000000000u64 << 8) | (0x0700000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0700000000000000u64 << 24) | (0x0700000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0700000000000000u64 <<
            40) | (0x0700000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0700000000000000u64 << 56) | (0x0700000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0700000000000000u64 << 8) | (0x0700000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0700000000000000u64 << 24) | (0x0700000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0700000000000000u64 <<
            40) | (0x0700000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0700000000000000u64 << 56) | (0x0700000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0700000000000000u64 << 8) | (0x0700000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0700000000000000u64 << 24) | (0x0700000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0700000000000000u64 <<
            40) | (0x0700000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0700000000000000u64 << 56) | (0x0700000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0700000000000000u64 << 8) | (0x0700000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0700000000000000u64 << 24) | (0x0700000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0700000000000000u64 <<
            40) | (0x0700000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0700000000000000u64 << 56) | (0x0700000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0700000000000000u64 << 8) | (0x0700000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0700000000000000u64 << 24) | (0x0700000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0700000000000000u64 <<
            40) | (0x0700000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0700000000000000u64 << 56) | (0x0700000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0700000000000000u64 << 8) | (0x0700000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0700000000000000u64 << 24) | (0x0700000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0700000000000000u64 <<
            40) | (0x0700000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0700000000000000u64 << 56) | (0x0700000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        y0 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(z7 >> (8 * 7))]
        y1 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(z0 >> (8 * 7))]
        y2 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(z1 >> (8 * 7))]
        y3 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(z2 >> (8 * 7))]
        y4 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(z3 >> (8 * 7))]
        y5 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(z4 >> (8 * 7))]
        y6 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(z5 >> (8 * 7))]
        y7 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(z6 >> (8 * 7))]

        y0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0800000000000000u64 << 8) | (0x0800000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0800000000000000u64 << 24) | (0x0800000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0800000000000000u64 <<
            40) | (0x0800000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0800000000000000u64 << 56) | (0x0800000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0800000000000000u64 << 8) | (0x0800000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0800000000000000u64 << 24) | (0x0800000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0800000000000000u64 <<
            40) | (0x0800000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0800000000000000u64 << 56) | (0x0800000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0800000000000000u64 << 8) | (0x0800000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0800000000000000u64 << 24) | (0x0800000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0800000000000000u64 <<
            40) | (0x0800000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0800000000000000u64 << 56) | (0x0800000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0800000000000000u64 << 8) | (0x0800000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0800000000000000u64 << 24) | (0x0800000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0800000000000000u64 <<
            40) | (0x0800000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0800000000000000u64 << 56) | (0x0800000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0800000000000000u64 << 8) | (0x0800000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0800000000000000u64 << 24) | (0x0800000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0800000000000000u64 <<
            40) | (0x0800000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0800000000000000u64 << 56) | (0x0800000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0800000000000000u64 << 8) | (0x0800000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0800000000000000u64 << 24) | (0x0800000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0800000000000000u64 <<
            40) | (0x0800000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0800000000000000u64 << 56) | (0x0800000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0800000000000000u64 << 8) | (0x0800000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0800000000000000u64 << 24) | (0x0800000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0800000000000000u64 <<
            40) | (0x0800000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0800000000000000u64 << 56) | (0x0800000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        y7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0800000000000000u64 << 8) | (0x0800000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0800000000000000u64 << 24) | (0x0800000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0800000000000000u64 <<
            40) | (0x0800000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0800000000000000u64 << 56) | (0x0800000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        z0 = T[0 * 256 + toIndex(y0 >> (8 * 0))] ^ T[1 * 256 + toIndex(y1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y2 >> (8 * 2))] ^ T[3 * 256 + toIndex(y3 >> (8 * 3))] ^ T[4 * 256 + toIndex(y4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y5 >> (8 * 5))] ^ T[6 * 256 + toIndex(y6 >> (8 * 6))] ^ T[7 * 256 + toIndex(y7 >> (8 * 7))]
        z1 = T[0 * 256 + toIndex(y1 >> (8 * 0))] ^ T[1 * 256 + toIndex(y2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y3 >> (8 * 2))] ^ T[3 * 256 + toIndex(y4 >> (8 * 3))] ^ T[4 * 256 + toIndex(y5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y6 >> (8 * 5))] ^ T[6 * 256 + toIndex(y7 >> (8 * 6))] ^ T[7 * 256 + toIndex(y0 >> (8 * 7))]
        z2 = T[0 * 256 + toIndex(y2 >> (8 * 0))] ^ T[1 * 256 + toIndex(y3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y4 >> (8 * 2))] ^ T[3 * 256 + toIndex(y5 >> (8 * 3))] ^ T[4 * 256 + toIndex(y6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y7 >> (8 * 5))] ^ T[6 * 256 + toIndex(y0 >> (8 * 6))] ^ T[7 * 256 + toIndex(y1 >> (8 * 7))]
        z3 = T[0 * 256 + toIndex(y3 >> (8 * 0))] ^ T[1 * 256 + toIndex(y4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y5 >> (8 * 2))] ^ T[3 * 256 + toIndex(y6 >> (8 * 3))] ^ T[4 * 256 + toIndex(y7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y0 >> (8 * 5))] ^ T[6 * 256 + toIndex(y1 >> (8 * 6))] ^ T[7 * 256 + toIndex(y2 >> (8 * 7))]
        z4 = T[0 * 256 + toIndex(y4 >> (8 * 0))] ^ T[1 * 256 + toIndex(y5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y6 >> (8 * 2))] ^ T[3 * 256 + toIndex(y7 >> (8 * 3))] ^ T[4 * 256 + toIndex(y0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y1 >> (8 * 5))] ^ T[6 * 256 + toIndex(y2 >> (8 * 6))] ^ T[7 * 256 + toIndex(y3 >> (8 * 7))]
        z5 = T[0 * 256 + toIndex(y5 >> (8 * 0))] ^ T[1 * 256 + toIndex(y6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y7 >> (8 * 2))] ^ T[3 * 256 + toIndex(y0 >> (8 * 3))] ^ T[4 * 256 + toIndex(y1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y2 >> (8 * 5))] ^ T[6 * 256 + toIndex(y3 >> (8 * 6))] ^ T[7 * 256 + toIndex(y4 >> (8 * 7))]
        z6 = T[0 * 256 + toIndex(y6 >> (8 * 0))] ^ T[1 * 256 + toIndex(y7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y0 >> (8 * 2))] ^ T[3 * 256 + toIndex(y1 >> (8 * 3))] ^ T[4 * 256 + toIndex(y2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y3 >> (8 * 5))] ^ T[6 * 256 + toIndex(y4 >> (8 * 6))] ^ T[7 * 256 + toIndex(y5 >> (8 * 7))]
        z7 = T[0 * 256 + toIndex(y7 >> (8 * 0))] ^ T[1 * 256 + toIndex(y0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                y1 >> (8 * 2))] ^ T[3 * 256 + toIndex(y2 >> (8 * 3))] ^ T[4 * 256 + toIndex(y3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(y4 >> (8 * 5))] ^ T[6 * 256 + toIndex(y5 >> (8 * 6))] ^ T[7 * 256 + toIndex(y6 >> (8 * 7))]

        z0 ^= ((((0x0000000000000000u64 << 8) | (0x0000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x0000000000000000u64 <<
            24) | (0x0000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0000000000000000u64 << 40) | (0x0000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x0000000000000000u64 << 56) | (0x0000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0900000000000000u64 << 8) | (0x0900000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0900000000000000u64 << 24) | (0x0900000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0900000000000000u64 <<
            40) | (0x0900000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0900000000000000u64 << 56) | (0x0900000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z1 ^= ((((0x1000000000000000u64 << 8) | (0x1000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x1000000000000000u64 <<
            24) | (0x1000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x1000000000000000u64 << 40) | (0x1000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x1000000000000000u64 << 56) | (0x1000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0900000000000000u64 << 8) | (0x0900000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0900000000000000u64 << 24) | (0x0900000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0900000000000000u64 <<
            40) | (0x0900000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0900000000000000u64 << 56) | (0x0900000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z2 ^= ((((0x2000000000000000u64 << 8) | (0x2000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x2000000000000000u64 <<
            24) | (0x2000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x2000000000000000u64 << 40) | (0x2000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x2000000000000000u64 << 56) | (0x2000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0900000000000000u64 << 8) | (0x0900000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0900000000000000u64 << 24) | (0x0900000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0900000000000000u64 <<
            40) | (0x0900000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0900000000000000u64 << 56) | (0x0900000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z3 ^= ((((0x3000000000000000u64 << 8) | (0x3000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x3000000000000000u64 <<
            24) | (0x3000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x3000000000000000u64 << 40) | (0x3000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x3000000000000000u64 << 56) | (0x3000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0900000000000000u64 << 8) | (0x0900000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0900000000000000u64 << 24) | (0x0900000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0900000000000000u64 <<
            40) | (0x0900000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0900000000000000u64 << 56) | (0x0900000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z4 ^= ((((0x4000000000000000u64 << 8) | (0x4000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x4000000000000000u64 <<
            24) | (0x4000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x4000000000000000u64 << 40) | (0x4000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x4000000000000000u64 << 56) | (0x4000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0900000000000000u64 << 8) | (0x0900000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0900000000000000u64 << 24) | (0x0900000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0900000000000000u64 <<
            40) | (0x0900000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0900000000000000u64 << 56) | (0x0900000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z5 ^= ((((0x5000000000000000u64 << 8) | (0x5000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x5000000000000000u64 <<
            24) | (0x5000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x5000000000000000u64 << 40) | (0x5000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x5000000000000000u64 << 56) | (0x5000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0900000000000000u64 << 8) | (0x0900000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0900000000000000u64 << 24) | (0x0900000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0900000000000000u64 <<
            40) | (0x0900000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0900000000000000u64 << 56) | (0x0900000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z6 ^= ((((0x6000000000000000u64 << 8) | (0x6000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x6000000000000000u64 <<
            24) | (0x6000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x6000000000000000u64 << 40) | (0x6000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x6000000000000000u64 << 56) | (0x6000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0900000000000000u64 << 8) | (0x0900000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0900000000000000u64 << 24) | (0x0900000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0900000000000000u64 <<
            40) | (0x0900000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0900000000000000u64 << 56) | (0x0900000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))
        z7 ^= ((((0x7000000000000000u64 << 8) | (0x7000000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) | (((0x7000000000000000u64 <<
            24) | (0x7000000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x7000000000000000u64 << 40) | (0x7000000000000000u64 >>
            (64 - 40))) & (0x00FF000000FF0000)) | (((0x7000000000000000u64 << 56) | (0x7000000000000000u64 >> (64 - 56))) &
            (0xFF000000FF000000))) ^ ((((0x0900000000000000u64 << 8) | (0x0900000000000000u64 >> (64 - 8))) & (0x000000FF000000FF)) |
            (((0x0900000000000000u64 << 24) | (0x0900000000000000u64 >> (64 - 24))) & (0x0000FF000000FF00)) | (((0x0900000000000000u64 <<
            40) | (0x0900000000000000u64 >> (64 - 40))) & (0x00FF000000FF0000)) | (((0x0900000000000000u64 << 56) | (0x0900000000000000u64 >>
            (64 - 56))) & (0xFF000000FF000000)))

        w0 = T[0 * 256 + toIndex(z0 >> (8 * 0))] ^ T[1 * 256 + toIndex(z1 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z2 >> (8 * 2))] ^ T[3 * 256 + toIndex(z3 >> (8 * 3))] ^ T[4 * 256 + toIndex(z4 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z5 >> (8 * 5))] ^ T[6 * 256 + toIndex(z6 >> (8 * 6))] ^ T[7 * 256 + toIndex(z7 >> (8 * 7))]
        w1 = T[0 * 256 + toIndex(z1 >> (8 * 0))] ^ T[1 * 256 + toIndex(z2 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z3 >> (8 * 2))] ^ T[3 * 256 + toIndex(z4 >> (8 * 3))] ^ T[4 * 256 + toIndex(z5 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z6 >> (8 * 5))] ^ T[6 * 256 + toIndex(z7 >> (8 * 6))] ^ T[7 * 256 + toIndex(z0 >> (8 * 7))]
        w2 = T[0 * 256 + toIndex(z2 >> (8 * 0))] ^ T[1 * 256 + toIndex(z3 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z4 >> (8 * 2))] ^ T[3 * 256 + toIndex(z5 >> (8 * 3))] ^ T[4 * 256 + toIndex(z6 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z7 >> (8 * 5))] ^ T[6 * 256 + toIndex(z0 >> (8 * 6))] ^ T[7 * 256 + toIndex(z1 >> (8 * 7))]
        w3 = T[0 * 256 + toIndex(z3 >> (8 * 0))] ^ T[1 * 256 + toIndex(z4 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z5 >> (8 * 2))] ^ T[3 * 256 + toIndex(z6 >> (8 * 3))] ^ T[4 * 256 + toIndex(z7 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z0 >> (8 * 5))] ^ T[6 * 256 + toIndex(z1 >> (8 * 6))] ^ T[7 * 256 + toIndex(z2 >> (8 * 7))]
        w4 = T[0 * 256 + toIndex(z4 >> (8 * 0))] ^ T[1 * 256 + toIndex(z5 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z6 >> (8 * 2))] ^ T[3 * 256 + toIndex(z7 >> (8 * 3))] ^ T[4 * 256 + toIndex(z0 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z1 >> (8 * 5))] ^ T[6 * 256 + toIndex(z2 >> (8 * 6))] ^ T[7 * 256 + toIndex(z3 >> (8 * 7))]
        w5 = T[0 * 256 + toIndex(z5 >> (8 * 0))] ^ T[1 * 256 + toIndex(z6 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z7 >> (8 * 2))] ^ T[3 * 256 + toIndex(z0 >> (8 * 3))] ^ T[4 * 256 + toIndex(z1 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z2 >> (8 * 5))] ^ T[6 * 256 + toIndex(z3 >> (8 * 6))] ^ T[7 * 256 + toIndex(z4 >> (8 * 7))]
        w6 = T[0 * 256 + toIndex(z6 >> (8 * 0))] ^ T[1 * 256 + toIndex(z7 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z0 >> (8 * 2))] ^ T[3 * 256 + toIndex(z1 >> (8 * 3))] ^ T[4 * 256 + toIndex(z2 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z3 >> (8 * 5))] ^ T[6 * 256 + toIndex(z4 >> (8 * 6))] ^ T[7 * 256 + toIndex(z5 >> (8 * 7))]
        w7 = T[0 * 256 + toIndex(z7 >> (8 * 0))] ^ T[1 * 256 + toIndex(z0 >> (8 * 1))] ^ T[2 * 256 + toIndex(
                z1 >> (8 * 2))] ^ T[3 * 256 + toIndex(z2 >> (8 * 3))] ^ T[4 * 256 + toIndex(z3 >> (8 * 4))] ^ T[5 * 256 +
                toIndex(z4 >> (8 * 5))] ^ T[6 * 256 + toIndex(z5 >> (8 * 6))] ^ T[7 * 256 + toIndex(z6 >> (8 * 7))]

        state[0] ^= w0
        state[1] ^= w1
        state[2] ^= w2
        state[3] ^= w3
        state[4] ^= w4
        state[5] ^= w5
        state[6] ^= w6
        state[7] ^= w7
    }
}

