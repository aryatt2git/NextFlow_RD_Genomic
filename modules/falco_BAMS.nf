/*
 * Run fastq on the read fastq files
 */
process FALCO_BAM {

    label 'process_single'

    container 'staphb/falco:1.2.5'

    // Add a tag to identify the process
    tag "$sample_id"

    // Specify the output directory for the FASTQC results
    publishDir("$params.outdir/MULTIQC/falco", mode: "copy")

    input:
    tuple val(sample_id), path(bamFile), path(bai)

    output:
    tuple val(sample_id), path("*.html"), emit: html
    tuple val(sample_id), path("*.txt"),  emit: txt

    script:
    """
    echo "Running FALCO"
    falco -t ${task.cpus} ${bamFile} -o .
    echo "FALCO Complete"
    """
}
