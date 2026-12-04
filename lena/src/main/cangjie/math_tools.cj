package lena

import std.math.*

public func atan2(x : Float64, y : Float64): Float64 {
    if (y < 0.0 && x < 0.0) {
        atan(y/x) - Float64.getPI()
    } else if (y > 0.0 && x < 0.0) {
        atan(y/x) + Float64.getPI()
    } else {
        atan(y/x)
    }        
}