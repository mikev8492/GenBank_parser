# Homework Activity: Parsing GenBank Data and Organizing FASTA Files Using Bash

### By: **Michael Villarreal** (mvillar6@charlotte.edu)

## Project Contents:
```
└── 📁genBank_parser
    └── 📁output
        ├── accessions.txt
        ├── locus_list.txt
    └── 📁scripts
        ├── process_fasta.sh
        ├── read_genbank.sh
    └── 📁sequences
        └── 📁Acanthobothrium_brevissime
            ├── Acanthobothrium_brevissime.fasta
        └── 📁 ...
            ├── ...
        ├── all_sequences.fasta
    ├── data.gb
    ├── homework.md
    └── README.md
```

## Description:
This project contains two Bash scripts: 

The first script converts a list of genes in a GenBank file to a text file containing LOCUS information and another text file of the accession numbers. The accession number list can then be uploaded to NCBI’s Batch Entrez to download the FASTA sequences.

The second script takes a FASTA file of the sequences and combines all FASTA entries for the same species into a single FASTA file. These files are then organized into directories named after the species.

## Instructions:
### 1. Parse the GenBank file to generate two files in the `output` folder:
- Extracted locus information: `locus_list.txt`
- List of accession numbers: `accessions.txt`:
```
./scripts/read_genbank.sh
```
### 2. Upload the output file `accessions.txt` to search [Batch Entrez](https://www.ncbi.nlm.nih.gov/sites/batchentrez)


### 3. Download FASTA sequences file results and place in `sequences` folder with the name `all_sequences.fasta`   *(file is already provided)*


### 4. Process the FASTA file:
```
./scripts/process_fasta.sh
```

## Script Details:
### `read_genbank.sh`:
Initialize filename variables.
```
file="data.gb"
list="output/locus_list.txt"
```
Count the number of entries in `data.gb` GenBank file based on "LOCUS" line using `grep -c` 
```
count=$(grep -c "LOCUS" ${file})
    echo "Number of entries in ${file} = ${count}"
```
Use `grep` again to output the "LOCUS" lines to a file: `locus_list.txt`.
```
grep "LOCUS" ${file} > ${list}
```
Parse the previous output file with `awk` and output the second column of each line, containing the accession number, to another file: `accessions.txt`
```
awk '{print$2}' ${list} > "output/accessions.txt" 
```
---

### `process_fasta.sh`:
Use `awk` to perform logic for each FASTA header line containing ">":
```
awk '/^>/ {
```
A conditional is used to create a variable to store the species name  
*(If the species is unnamed, it will contain "sp." followed by an identifier)*
```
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
```
The `system()` command is used to allow the host shell to make a directory (before the output is directed to it) 

```
system("mkdir -p \"" dir "\"")
```
To prevent duplicates on script rerun, a conditional is used to create an array to store the output (species filename) with a flag:

- If the output is not in the array the flag is initialized for that species (filename) and the remaining lines are appended until a new species is read.

```
if (!(output in initialized)) {
        print "" > output        
        initialized[output] = 1
    }

    print >> output
    next

    } {print >> output}' ${file}
```
The output files are stored in the `sequences` directory where a folder is created with the corresponding species name. 

```
└── 📁sequences
    └── 📁Acanthobothrium_brevissime
        ├── Acanthobothrium_brevissime.fasta
    └── 📁Acanthobothrium_hypermekkolpos
        ├── Acanthobothrium_hypermekkolpos.fasta
    └── 📁Acanthobothrium_jeanneae
        ├── Acanthobothrium_jeanneae.fasta
    └── 📁Acanthobothrium_margieae
        ├── Acanthobothrium_margieae.fasta
    └── 📁...
        ├── ...
```


