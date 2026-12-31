# Module 13. Forensics practical and the final case

Part of [Learn Linux with Rahim Ali](../README.md). Take the lessons in this order, then the [module quiz](quiz.md).

| Lesson | Topic | Tasks | Quiz questions |
|---|---|---|---|
| [13.1](13-01-imaging-a-disk-on-linux/) | Imaging a disk on Linux (`dd`, `dcfldd`, `ewfacquire`), the same steps as FTK Imager | 3 | 2 |
| [13.2](13-02-autopsy/) | Autopsy: a case, data sources, reviewing the results | 3 | 2 |
| [13.3](13-03-the-sleuth-kit-timeline/) | The Sleuth Kit timeline: `fls -r -m /`, `mactime` | 3 | 2 |
| [13.4](13-04-final-case-press01/) | Final case `press01`: a small server was broken into; find out how, with evidence we prepared ourselves | 3 | 2 |
| [13.5](13-05-the-assessment/) | The assessment, with answers explained | 0 | 14 |

## What you practise

**[13.1](13-01-imaging-a-disk-on-linux/) Imaging a disk on Linux (`dd`, `dcfldd`, `ewfacquire`), the same steps as FTK Imager**

1. Make a small practice disk and attach it read-only.
2. Image it with dcfldd and with ewfacquire, with your own case details.
3. Show with ewfinfo, ewfverify and sha256sum that all copies agree.

**[13.2](13-02-autopsy/) Autopsy: a case, data sources, reviewing the results**

1. Install Autopsy from the snap and create a case.
2. Add your image from lesson 13.1, with a few files you planted, and run the modules.
3. Find each planted file, tag it, and generate a report.

**[13.3](13-03-the-sleuth-kit-timeline/) The Sleuth Kit timeline: `fls -r -m /`, `mactime`**

1. Make an ext4 practice disk and put three files on it.
2. Backdate one with touch, and delete another.
3. Build the timeline with fls and mactime, and find both.

**[13.4](13-04-final-case-press01/) Final case `press01`: a small server was broken into; find out how, with evidence we prepared ourselves**

1. Stage this case yourself, with the script from the course notes.
2. Find every trace, and put them on a timeline in UTC.
3. Write the executive summary and the incident report, lesson 12.3.

Its files are in [13-04-final-case-press01/files](13-04-final-case-press01/files/).

**[13.5](13-05-the-assessment/) The assessment, with answers explained**

The assessment of the course. Its questions are in the quiz of this module.

## Quiz

Answer every question of [quiz.md](quiz.md) on paper first, without the notes, then check yourself with [answers.md](answers.md).
