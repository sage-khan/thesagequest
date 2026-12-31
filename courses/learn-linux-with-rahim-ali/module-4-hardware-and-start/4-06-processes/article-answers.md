# 4.6 Processes, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran these on an Ubuntu 24.04 laptop, `top` in its batch mode.

1. `echo $$` printed the number of the shell, ours 3784517. Each new terminal gets a new one.
2. `sleep 300 &` prints the job number and the PID. `pgrep -a sleep` lists it with its command line, `3784537 sleep 300`.
3. `kill 3784537`, with your own number, ends it with the signal TERM. The shell reports the job as Terminated at the next prompt.
4. The first line of `top` repeats `uptime`, ours ending in "load average: 1.47, 1.61, 1.70". q leaves.
5. With 16 from `nproc`, those loads mean the processors were mostly idle. A load near the number of cores is full use; well above it means processes are waiting.
6. In `free -h`, the column `available` in the line `Mem:` is the memory new programs can still get without swapping. Ours showed 1.5Gi free and 10Gi available, the difference being cache, which the kernel gives back when a program asks.
