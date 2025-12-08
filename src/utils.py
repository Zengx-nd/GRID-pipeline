import glob
import numpy as np
import os

def find_unprocessed_files(path_pattern, processed_log):
    processed_files = []
    if os.path.exists(processed_log):
        with open(processed_log, 'r') as f:
            processed_files = f.readlines()
        processed_files = [f.strip() for f in processed_files]
    # print(processed_files)
    files = glob.glob(path_pattern)
    # print(files)
    unprocessed_files = np.sort([f for f in files if f not in processed_files])
    return unprocessed_files

def record_processed_file(file_path, processed_log):
    # 创建父目录（如果不存在）
    os.makedirs(os.path.dirname(processed_log), exist_ok=True)
    with open(processed_log, 'a') as f:
        f.write(file_path + '\n')