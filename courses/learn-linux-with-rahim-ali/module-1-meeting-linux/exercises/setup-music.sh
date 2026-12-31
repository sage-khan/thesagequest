#!/bin/bash
# Builds ~/music, a small tree of musical instruments, for the exercises of lessons 1.5 and 2.3.
cd ~ || exit 1
mkdir -p music/strings/bowed/{violin,viola,cello,double-bass} music/strings/plucked/{guitar,harp,sitar,rubab} \
         music/winds/woodwind/{flute,clarinet,oboe,bansuri} music/winds/brass/{trumpet,trombone,horn,tuba} \
         music/percussion/drums/{tabla,dhol,snare} music/percussion/tuned/{xylophone,marimba} \
         music/keyboards/{piano,harmonium,organ}
for dir in music/*/*/* music/keyboards/*; do
    [[ -d $dir ]] || continue
    name=${dir##*/}
    family=$(cut -d/ -f2 <<< "$dir")
    printf 'Instrument: %s\nFamily: %s\nFolder: %s\n' "$name" "$family" "$dir" > "$dir/notes.txt"
done
echo "Made $(find music -name notes.txt | wc -l) instruments in ~/music"
