package hashlib4cj.hashfactory.crypto

import hashlib4cj.crypto.sha3.echo.*
import hashlib4cj.crypto.sha3.cube_hash.*
import hashlib4cj.Hash

public class SHA3 {
    public static func creatEcho256(): Hash {
        // let echo256 = Echo256()
        // echo256.initialize()
        // return echo256
        Echo256()
    }
    public static func creatCubeHash(): Hash {
        CubeHash256()
    }
}
