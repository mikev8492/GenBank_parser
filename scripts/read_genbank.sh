#!/bin/bash

read_file() {

    file="data.gb"
    list="output/locus_list.txt"

    # Count number of entries in data.gb based on "LOCUS" line:
    count=$(grep -c "LOCUS" ${file})
    echo "Number of entries in ${file} = ${count}"

    # Output the LOCUS lines to a file:
    grep "LOCUS" ${file} > ${list}

    # Create list of loci to search Batch Entrez:
    # (Grabs the second column in the file and outputs to another file)
    awk '{print$2}' ${list} > "output/accessions.txt" 

}

read_file
