# Generate lookup tables for printf problem
# For each ASCII value 0-255, pre-compute hundreds, tens, ones

print("# Hundreds digit lookup (stored at mem[256+V])")
for v in range(256):
    h = v // 100
    print(f"[{256+v}]<{h}")

print("\n# Tens digit lookup (memory too small!)")
# Can't do this - memory is only 512 bytes!

# Alternative: Store digits at specific locations and use clever indexing
# Or: Use the iterative subtraction approach properly
