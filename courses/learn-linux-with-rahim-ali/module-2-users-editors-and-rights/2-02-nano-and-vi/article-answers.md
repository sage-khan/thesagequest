# 2.2 Text editors: nano and vi, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

1. `nano notes.txt`, type the two lines, Ctrl+O and Enter to save, Ctrl+X to leave. `cat notes.txt` shows them.
2. `vi notes.txt`, then capital `I` jumps to the start of the line and switches to insert mode. Type the word and a space, then Escape.
3. `:q!` leaves and throws the change away. `cat notes.txt` shows the two lines as nano wrote them.
4. The same edit, then `:wq` writes and quits. Now `cat` shows the new word.
5. While vi has the file open, `ls -a` shows `.notes.txt.swp`, with a dot in front so plain `ls` hides it. When vi closes normally, the swap file goes. If vi is killed, it stays, and the next `vi notes.txt` offers to recover from it.
