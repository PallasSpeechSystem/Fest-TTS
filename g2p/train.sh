#!/bin/bash

#MIT License
#Copyright (c) 2026 PallasSpeechSystem
#Permission is hereby granted, free of charge, to any person obtaining a copy
#of this software and associated documentation files (the "Software"), to deal
#in the Software without restriction, including without limitation the rights
#to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
#copies of the Software, and to permit persons to whom the Software is
#furnished to do so, subject to the following conditions:

#The above copyright notice and this permission notice shall be included in all
#copies or substantial portions of the Software.

#THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
#IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
#FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
#AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
#LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
#OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
#SOFTWARE.

ORDER=$1

if [ -z "$ORDER" ]; then
	echo "N-gram order not set, set to 3"
	ORDER=3
else
	ORDER=$1
fi

for data in train; do

echo "Alinhamento de Diciónario (5min-10min):"
phonetisaurus-align --input=dic/$data.dic --ofile=dic/$data.corpus --seq1_del=false --seq2_del=false --nbest=4 

echo "Treinando modelo n-gram (5s-10s):" 
lmplz --discount_fallback --collapse_values -o $ORDER < dic/$data.corpus > dic/$data.o$ORDER.arpa

echo "Convertendo para formato OpenFst (10s-20s)":
phonetisaurus-arpa2wfst --lm=dic/$data.o$ORDER.arpa --ofile=models/$data.o$ORDER.fst

done
