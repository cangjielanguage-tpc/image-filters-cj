/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

func truncate(sum: Int64): Int64 {
    if (sum < 0) {
        return 0
    } else if (sum > 255) {
        return 255
    } else {
        return sum
    }
}

func truncate(sum: Float64): Int64 {
    if (sum < 0.0) {
        return 0
    } else if (sum > 255.0) {
        return 255
    } else {
        return Int64(sum)
    }
}