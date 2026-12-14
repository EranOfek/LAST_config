#!/bin/bash

for f in `ls obs.camera*.create.yml`; do
    echo $f
        cat $f | sed -e "s/Last time optics was cleaned, JD/\'Last time optics was cleaned, JD\'/"  >  tmp
    mv tmp $f
done

rm tmp
