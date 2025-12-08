import sys
import os
import time
import numpy as np
from src.detectors.parity_check import (
    crc32_c_nd, 
    crc32_c_nd_parallel, 
    crc32_c_nd_crc32c,
    crc32_c_nd_crc32c_bytes
)

# Add the project root to the path
sys.path.append(os.path.abspath('.'))

def test_all_crc_implementations():
    """
    Test the performance of all CRC32-C implementations.
    """
    print("Testing performance of all CRC32-C implementations...")
    
    # Data sizes to test (rows, columns)
    data_sizes = [
        (1000, 100),
        (10000, 100),
        (100000, 100),
        (500000, 100)
    ]
    
    print("Data size (rows, cols) | Original (ms) | Parallel (ms) | crc32c lib (ms) | Speedup (Parallel) | Speedup (crc32c)")
    print("----------------------------------------------------------------------------------------------------------------")
    
    for size in data_sizes:
        # Generate random data
        data = np.random.randint(0, 256, size=size, dtype=np.uint8)
        
        # Warm up JIT compilation
        crc32_c_nd(data[:10])
        crc32_c_nd_parallel(data[:10])
        crc32_c_nd_crc32c(data[:10])
        
        # Test original implementation
        start = time.time()
        result_original = crc32_c_nd(data)
        time_original = (time.time() - start) * 1000  # Convert to milliseconds
        
        # Test parallel implementation
        start = time.time()
        result_parallel = crc32_c_nd_parallel(data)
        time_parallel = (time.time() - start) * 1000  # Convert to milliseconds
        
        # Test crc32c library implementation (row by row)
        start = time.time()
        result_crc32c = crc32_c_nd_crc32c(data)
        time_crc32c = (time.time() - start) * 1000  # Convert to milliseconds
        
        # Verify results are the same
        if not np.array_equal(result_original, result_parallel):
            print(f"ERROR: Results mismatch between original and parallel for size {size}!")
        if not np.array_equal(result_original, result_crc32c):
            print(f"ERROR: Results mismatch between original and crc32c lib for size {size}!")
        
        # Calculate speedups
        speedup_parallel = time_original / time_parallel if time_parallel > 0 else float('inf')
        speedup_crc32c = time_original / time_crc32c if time_crc32c > 0 else float('inf')
        
        # Print results
        print(f"({size[0]}, {size[1]})    |    {time_original:9.3f} |    {time_parallel:9.3f} |    {time_crc32c:9.3f} |   {speedup_parallel:6.2f}x |   {speedup_crc32c:6.2f}x")
    
    print("\n\nTesting byte-based CRC32-C implementation for single CRC calculation:")
    print("Data size (rows, cols) | CRC32-C (hex) | Time (ms)")
    print("-------------------------------------------------")
    
    for size in data_sizes:
        # Generate random data
        data = np.random.randint(0, 256, size=size, dtype=np.uint8)
        
        # Test byte-based implementation
        start = time.time()
        crc = crc32_c_nd_crc32c_bytes(data)
        duration = (time.time() - start) * 1000  # Convert to milliseconds
        
        print(f"({size[0]}, {size[1]})    |    {crc:08x} |    {duration:9.3f}")

if __name__ == "__main__":
    test_all_crc_implementations()
