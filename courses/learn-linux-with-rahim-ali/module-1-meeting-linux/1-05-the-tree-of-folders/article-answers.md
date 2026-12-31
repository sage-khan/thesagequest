# 1.5 The tree of folders, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran these in a copy of the lesson's shop folder.

1. `cd` with nothing after it, or `cd ~`.
2. `cd shop/orders/2025`, a relative path from your home folder. From anywhere, `cd ~/shop/orders/2025` does the same.
3. `pwd` printed `/home/student/shop/orders/2025`, with your own user name instead of student.
4. `cd ../..` takes you to `shop`, and `ls -a` lists `.`, `..`, `orders`, `staff` and `stock`.
5. All three lines begin with `drwxrwxrwt`. The `t` in the last place is the sticky bit, which lets everyone write in the folder but lets each user delete only their own files. Lesson 2.10 explains it.
