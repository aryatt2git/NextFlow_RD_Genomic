/*
 * Run fastq on the read fastq files
 */
process FALCO {

    label 'process_single'

    container 'staphb/falco:1.2.5'

    // Add a tag to identify the process
    tag "$sample_id"

    // Specify the output directory for the FASTQC results
    publishDir("$params.outdir/FALCO", mode: "copy")

    input:
    tuple val(sample_id), path(reads)

    output:
    path "falco_${sample_id}_logs/*"

    script:
    """
    echo "Running FALCO"
    mkdir -p falco_${sample_id}_logs
    falco ${reads[0]} ${reads[1]} -o falco_${sample_id}_logs
    echo "FALCO Complete"
    """
}
