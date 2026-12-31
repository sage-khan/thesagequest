# Escape, Colon, w, q

*An article to go with lesson 2.2 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

There is an old joke that the hardest thing in vi is getting out of it. Every new Linux user meets it within a week. Rahim's class met it too, and this lesson is his cure, delivered before the joke has a chance to become your story.

## Settings Live in Text

The reason to learn an editor this early is how Linux keeps its settings. Windows keeps most of them in the registry, which Microsoft's own support article defines, quoting the Microsoft Computer Dictionary, as "a central hierarchical database" used "to store information that is necessary to configure the system" (Microsoft, learn.microsoft.com, 2026) [1]. Linux works differently. Its settings live in plain text files, mostly under the `/etc` folder you met in lesson 1.5.

So when you change a setting on a Linux server, you are editing a file. Often there is no desktop, no mouse and no window, only a terminal. That is why the editor is one of the first tools to learn.

## Four Editors You Will Meet

| Editor | Where |
|---|---|
| nano | in the terminal, easy to start with |
| vi, or vim | in the terminal, the classic you find on almost any Unix-like system |
| Text Editor | the graphical editor of GNOME, the Ubuntu desktop |
| Kate | the graphical editor of KDE |

On the desktop, Ubuntu's release notes record the switch years ago. Since Ubuntu 22.10, "the default text editor app is now GNOME Text Editor", with the older gedit still available to install (Canonical, discourse.ubuntu.com, 2022) [2]. For servers, though, it is nano and vi.

## nano, the Friendly One

```
nano notes.txt
```

nano opens with a list of shortcuts along the bottom. The little roof in front of each, `^`, means the Ctrl key, so `^X` is Ctrl and X. Just start typing, and the letters go into the file.

Ctrl+O writes the file, and nano asks you to confirm the name with Enter. Ctrl+X leaves. Ctrl+G opens help. Then `cat notes.txt` shows that the line really is on the disk.

Rahim's class got stuck on one entry in that list, the letter M with a dash, as in `M-6`, and he was not sure himself whether it meant the Windows key. The nano manual settles it. Commands "are entered by using the Control (^) and the Alt or Meta (M-) keys" (nano project, nano(1)) [3]. M- is Alt.

## vi and Its Two Modes

Now open the same file in vi.

```
vi notes.txt
```

Beginners type a word here and watch strange things happen. Rahim's own notes concluded that vi opens a file read-only. It does not. vi starts in a mode where every key is a command, and the Vim manual names it precisely. "If you start the editor you are in this mode", Normal mode, which "is also known as command mode" (Moolenaar, Vim help, intro.txt) [4].

| Mode | What your keys do |
|---|---|
| Normal mode | every key is a command; vi starts here |
| Insert mode | every key is text; press i to enter it, Escape to leave it |

Press `i`, for insert, and your keys become text. Small `i` starts where the cursor is, capital `I` at the beginning of the line. When you are done, press Escape to return to Normal mode. Type a colon and the cursor jumps to the bottom line, waiting for a command. `wq` and Enter writes the file and quits, and `cat` shows both your changes.

## Getting Out Without Saving

What if you made a mess? Open the file, type some nonsense, press Escape.

`:q` on its own refuses. vi will not throw away your changes without being told. `:q!` is the explicit order, which the Vim help describes as "quit without writing, also when the current buffer has changes" (Moolenaar, Vim help, editing.txt) [5]. Run `cat` once more, and the file is exactly as it was.

| You type | In Normal mode it |
|---|---|
| `i` | starts typing at the cursor; `I` at the start of the line |
| `:w` | writes the file |
| `:wq` | writes and leaves |
| `:x` | like `:wq`, but writes only when something changed |
| `:q` | leaves, if nothing has changed |
| `:q!` | leaves and throws the changes away |

One warning from Rahim's notes. Write `wq`, never `qw`. The letters run in the order of the actions, write first and quit second, and once you have quit there is nothing left to save. `:x` is a close cousin, which the Vim help describes as "like ':wq', but write only when changes have been made" [5].

## What vi Leaves Behind

While you edit, Vim quietly keeps your changes in a second file so that a crash does not lose them. The Vim help says it "stores the things you changed in a swap file", and that on Unix "a '.' is prepended to swap file names in the same directory as the edited file" (Moolenaar, Vim help, recover.txt) [6]. Edit `notes.txt` and a hidden `.notes.txt.swp` sits beside it until you close vi properly.

For you, that file is a safety net. `vim -r notes.txt` recovers the work after a crash [6]. For an investigator, a leftover one tells a small story. Someone was editing that file when their session ended without a clean exit, perhaps a crash, perhaps a dropped connection, perhaps a hurried departure. `ls -a` in a folder of configuration files is a cheap early look.

## Exercises

Allow fifteen minutes.

1. Write two lines into a new file with nano and save it.
2. Open the same file with vi and add a word at the start of the first line, with capital `I`.
3. Leave vi without saving using `:q!`, and check with `cat` that nothing changed.
4. Do it again, and this time save with `:wq`.
5. Open the file in vi, and in a second terminal run `ls -a` in the same folder. Find the swap file, then close vi and look again.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. You open a file in vi, type a word, and strange things happen. Why?
   <details><summary>Answer</summary>vi starts in Normal mode, where keys are commands. Press i first, then your keys are text.</details>
2. Which command writes the file and leaves vi?
   <details><summary>Answer</summary>`:wq`, or `:x`. `:q!` leaves without saving, and Ctrl+X belongs to nano.</details>
3. In nano's list you see `M-6`. Which keys do you press?
   <details><summary>Answer</summary>Alt and 6. M- stands for the Alt or Meta key.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Escape, colon, w, q. Say it a few times and you will never be stuck in vi again. In the next lesson we copy, move and delete files.

## References

1. Microsoft, 12 February 2026, "Windows registry for advanced users," Microsoft Learn, https://learn.microsoft.com/en-us/troubleshoot/windows-server/performance/windows-registry-advanced-users. Accessed 28 December 2026.
2. Canonical, 2022, "Kinetic Kudu release notes," Ubuntu Discourse, https://discourse.ubuntu.com/t/kinetic-kudu-release-notes/27976. Accessed 22 December 2026.
3. nano project, "nano(1): Nano's ANOther editor," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
4. Moolenaar, B., "intro.txt," Vim reference manual, version 9.2, https://raw.githubusercontent.com/vim/vim/master/runtime/doc/intro.txt. Accessed 21 December 2026.
5. Moolenaar, B., "editing.txt," Vim reference manual, version 9.2, https://raw.githubusercontent.com/vim/vim/master/runtime/doc/editing.txt. Accessed 21 December 2026.
6. Moolenaar, B., "recover.txt," Vim reference manual, version 9.2, https://vimhelp.org/recover.txt.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
