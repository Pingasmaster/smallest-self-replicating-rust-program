# Rust
rustc --edition=2024 quine.rs && ./quine > output
diff quine.rs output
rm quine output
# amd64 Assembly
nasm -felf64 q.asm -o q.o
ld q.o -o q
./q > dump || true
objcopy --only-section=.text -O binary q q.text
cmp q.text dump
rm q.o q q.text dump
