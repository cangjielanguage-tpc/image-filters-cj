/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

import std.math.*

public func atan2(x : Float64, y : Float64): Float64 {
    if (y < 0.0 && x < 0.0) {
        atan(y/x) - Float64.PI
    } else if (y > 0.0 && x < 0.0) {
        atan(y/x) + Float64.PI
    } else {
        atan(y/x)
    }        
}