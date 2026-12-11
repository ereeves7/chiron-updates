#!/usr/bin/env cwl-runner
cwlVersion: v1.2
label: BioBakery HUMAnN3 script
class: CommandLineTool

requirements:
  - class: InlineJavascriptRequirement

hints:
  - class: DockerRequirement
    dockerImageId: chiron-humann3:latest

# cwltool --outdir /path/to/final_results workflow.cwl inputs.yaml

arguments:
  - valueFrom: |
    humann_config --update database_folders protein /db/humann/uniref && \
    humann_config --update database_folders nucleotide /db/humann/chocophlan && \
    humann_config --update database_folders utility_mapping /db/humann/utility_mapping && \
    humann --input $(inputs.input_file.path) --threads $(inputs.num_cores) --output . --metaphlan-options \
        "--bowtie2db /db/metaphlan/$(inputs.metaphlan_db_dirname) --index $(inputs.metaphlan_db_index)"

inputs:
  input_file:
    label: One FASTQ file representing the reads from a sample
    type: File
  metaphlan_db_dir:
    label: Local directory where the metaphlan database has been installed
    type: Directory
  metaphlan_db_index:
    label: Index/name of the metaphlan database to be used
    type: string
  num_cores:
    type: int
    default: 8

outputs:
  genefamilies:
    type: File
    outputBinding:
      glob: "*_genefamilies.tsv"
  pathabundance:
    type: File
    outputBinding:
      glob: "*_pathabundance.tsv"
  pathcoverage:
    type: File
    outputBinding:
      glob: "*_pathcoverage.tsv"
  metaphlan_profile:
    type: File?
    outputBinding:
      glob: "*_humann_temp/*_metaphlan_bugs_list.tsv"
  log_file:
    type: File?
    outputBinding:
      glob: "*_humann_temp/*.log"

baseCommand: [""]