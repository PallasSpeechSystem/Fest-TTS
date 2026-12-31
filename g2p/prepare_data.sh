#!/bin/bash

source ../.festts-venv/bin/activate

mkdir dic/
mkdir models/

cat wikipron/data/scrape/tsv/por_latn_bz_broad_filtered.tsv | gawk '{print tolower($0)}' > dic/full.dic


python3 prepare_data.py

