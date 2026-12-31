# 8.1 Containers and Kubernetes, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps run containers as root, so we did not run them on our laptop. They describe what the lesson's virtual machine showed.

1. `sudo apt install docker.io`, then `sudo docker run -d --name web -p 8080:80 nginx:alpine`. `curl -s http://localhost:8080 | head -4` shows the "Welcome to nginx!" page.
2. `sudo docker exec web ps -o pid,comm | head -3` shows nginx as PID 1 inside. `ps -eo pid,user,cmd | grep '[n]ginx: master'` shows the same process on the host with a large number, owned by root. `sudo docker run --rm --memory 64m alpine cat /sys/fs/cgroup/memory.max` printed 67108864, 64 MiB, the limit as the container sees it.
3. After a change such as `sudo docker exec web sh -c 'echo changed > /usr/share/nginx/html/index.html; touch /tmp/dropper'`, `sudo docker diff web` lists `C /usr/share/nginx/html/index.html` and `A /tmp/dropper`, C for changed and A for added. `sudo docker logs web` shows nginx's start and every request; `docker inspect` gives when the container was created and started and from which image.
4. ```
   sudo docker export web | gzip > ~/web-export.tar.gz
   sha256sum ~/web-export.tar.gz
   tar tzf ~/web-export.tar.gz | grep -E '^tmp/dropper|html/index.html$'
   ```

   The archive holds the whole file system of the container, your change included. Hash it before you open it, as with any copy of evidence. Export does not keep the memory or the processes.
