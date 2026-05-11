#!/bin/bash

if [ -f parse.hh ]; then
    mv parse.hh parse.h && sed -i.bak 's/parse.hh/parse.h/g' parse.cc && rm -f parse.cc.bak
elif [ -f parse.cc.h ]; then
    mv parse.cc.h parse.h && sed -i.bak 's/parse.cc.h/parse.h/g' parse.cc && rm -f parse.cc.bak
elif [ -f parse.h ]; then
    echo ''
else
    echo 'no header file found?'
fi
