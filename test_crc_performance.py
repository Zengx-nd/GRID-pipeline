import numpy as np
import time
import sys
import os

# 添加项目根目录到Python路径
sys.path.append(os.path.abspath('.'))

from src.detectors.parity_check import crc32_c_nd, crc16_xmodem_nd

# 测试Numba jit是否生效
def test_jit_effectiveness():
    # 生成测试数据
    data = np.random.randint(0, 256, size=(1000, 100), dtype=np.uint8)
    
    # 第一次运行，可能包含编译时间
    start_time = time.time()
    crc_result1 = crc32_c_nd(data)
    first_run_time = time.time() - start_time
    
    # 第二次运行，应该使用编译后的版本
    start_time = time.time()
    crc_result2 = crc32_c_nd(data)
    second_run_time = time.time() - start_time
    
    # 验证结果一致性
    assert np.array_equal(crc_result1, crc_result2), "Results are not consistent!"
    
    print(f"First run time: {first_run_time:.6f} seconds")
    print(f"Second run time: {second_run_time:.6f} seconds")
    
    # 如果第二次运行明显快于第一次，说明jit生效了
    if second_run_time < first_run_time * 0.5:
        print("✓ Numba JIT is working effectively!")
    else:
        print("✗ Numba JIT may not be working as expected.")
        print("  Possible reasons: Numba not installed, or nopython mode failed.")
    
    return first_run_time, second_run_time

# 测试不同数据规模下的性能
def test_performance_scaling():
    data_sizes = [(1000, 100), (10000, 100), (100000, 100)]
    
    for size in data_sizes:
        data = np.random.randint(0, 256, size=size, dtype=np.uint8)
        
        start_time = time.time()
        crc_result = crc32_c_nd(data)
        run_time = time.time() - start_time
        
        print(f"Data size: {size}, Time: {run_time:.6f} seconds, Throughput: {size[0]*size[1]/run_time/1e6:.2f} MB/s")

if __name__ == "__main__":
    print("Testing Numba JIT effectiveness...")
    test_jit_effectiveness()
    
    print("\nTesting performance scaling...")
    test_performance_scaling()