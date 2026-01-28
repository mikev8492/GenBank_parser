# Homework Activity: Parsing GenBank Data and Organizing FASTA Files Using Bash

In this activity, students will practice **Bash scripting**, work with real GenBank data and FASTA sequences, and organize files systematically. You will be working with a GenBank file (data.gb) containing entries for the 28S gene of the parasite *Acanthobothroum*.

## Objectives

- Practice parsing GenBank files using **common Bash commands**.
- Work with NCBI’s Batch Entrez to download FASTA sequences.
- Organize FASTA files by species using Bash scripting.
- Produce a clear and reproducible project structure.

## Instructions

### Part 1: Parsing the GenBank file

1. Write a Bash script that counts the number of entries in data.gb.
2. Extract the **LOCUS information** from each entry and save it in a text file with **one line per entry**. For example:

```
LOCUS       AB123456     1234 bp    DNA
LOCUS       XY987654     1120 bp    DNA
```

Name this output file `locus_list.txt`.

### Part 2: Downloading FASTA sequences

1.	Using NCBI’s Batch Entrez (https://www.ncbi.nlm.nih.gov/sites/batchentrez), download the FASTA sequences corresponding to the entries in your GenBank file.
2.	Write a Bash script that processes the downloaded FASTA files:
	2.1. Combine all FASTA entries for the same species into a single FASTA file.
	2.2. Organize these FASTA files into directories named after the species. For example:

```
Acanthobothrium_brevissime/
    Acanthobothrium_brevissime_28S.fasta
Acanthobothrium_wedli/
    Acanthobothrium_wedli_28S.fasta
```

### Part 3: Deliverables

At the end of the activity, submit a single ZIP file containing:

- All directories with species-specific FASTA files.
- All Bash scripts you created.
- `locus_list.txt` containing the LOCUS information for each GenBank entry.
- A `README.md` file that:
	- Explains the contents of your project.
	- Describes how your scripts work and how they were used to produce the final files.

### Requirements and Notes

- Only common Bash commands (*e.g.*, `grep`, `awk`, `sed`, `cut`, `mkdir`, `mv`, `cat`) should be used (no specialized bioinformatics software is required).
- Ensure that all scripts are reproducible and can be run on a Unix-like system to produce the same results.
- The directory and file structure in your ZIP should reflect the species-specific organization described above.

This assignment will provide experience in text processing, file organization, and scripting reproducible workflows, all of which are essential skills in bioinformatics.