#!/bin/bash

cat input | sort | uniq -c | sed 's/^ *//' | sort -nr | head -n 3 | cut -d ' ' -f 2 | paste -sd '*' | bc
