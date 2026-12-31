-- Insert 3 admin accounts (run on unihustleDB as user APP)
-- Passwords are PBKDF2 hashes compatible with PasswordUtil.java

INSERT INTO Admin (password, adminName, email) VALUES ('10000:43948952a3a38f3d8c374eb0d2bef569:b2c6da75aee391ff6bcf68bde8d926c56abeee3550f0fe0f6ef9ed5f3d12bd58', 'Ahmad Admin', 'admin1@unihustle.com');  -- password: admin123
INSERT INTO Admin (password, adminName, email) VALUES ('10000:29b7d498211c116a50ed3cff7729fa55:e92a712479c887ac9f0661e8c2a45be473db0c6b8bdfb96dad544f1a21d8a704', 'Siti Admin', 'admin2@unihustle.com');  -- password: admin456
INSERT INTO Admin (password, adminName, email) VALUES ('10000:97ca320e8233469eec2edb4d5e144035:73ffe315455fba6c23614ac59fac38a5aff07a46f795044f00181567b868cc4f', 'Daniel Admin', 'admin3@unihustle.com');  -- password: admin789
