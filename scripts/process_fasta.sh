#!/bin/bash

process_fasta() {

    file="sequences/all_sequences.fasta"
    
    # For header lines, parse out species name and append content to the output variable
    # Conditional for different species name formats
    # checks for initialized file before appending, to prevent duplication

    awk '/^>/ {
    if ($3 == "sp.") {
        species = $2 "_" $3 "_" $4
        dir = "sequences/" species
        output = dir "/" species ".fasta"
        }
    else {
        species = $2 "_" $3
        dir = "sequences/" species
        output = dir "/" species ".fasta"
        }
    

    system("mkdir -p \"" dir "\"")

    if (!(output in initialized)) {
        print "" > output        
        initialized[output] = 1
    }

    print >> output
    next

    } {print >> output}' ${file}

    echo "Finished! Sequences are parsed and sorted into "sequences" folder."
}

process_fasta