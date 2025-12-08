import numpy as np
import time
import sys
import os

# 添加项目根目录到Python路径
sys.path.append(os.path.abspath('.'))

from src.detectors.parity_check import crc32_c_nd, crc32_c_nd_parallel

# 测试并行版本与原始版本的性能对比
def test_parallel_performance():
    # 生成不同规模的测试数据
    data_sizes = [(1000, 100), (10000, 100), (100000, 100), (500000, 100)]
    
    print("Testing performance of CRC32 implementations...")
    print("Data size (rows, cols) | Original (ms) | Parallel (ms) | Speedup")
    print("-" * 70)
    
    for size in data_sizes:
        data = np.random.randint(0, 256, size=size, dtype=np.uint8)
        
        # 测试原始版本
        start_time = time.time()
        result_original = crc32_c_nd(data)
        time_original = (time.time() - start_time) * 1000  # 转换为毫秒
        
        # 测试并行版本
        start_time = time.time()
        result_parallel = crc32_c_nd_parallel(data)
        time_parallel = (time.time() - start_time) * 1000  # 转换为毫秒
        
        # 验证结果一致性
        assert np.array_equal(result_original, result_parallel), "Results are not consistent!"
        
        # 计算加速比
        speedup = time_original / time_parallel
        
        print(f"({size[0]}, {size[1]})    | {time_original:11.3f} | {time_parallel:11.3f} | {speedup:6.2f}x")

if __name__ == "__main__":
    test_parallel_performance()