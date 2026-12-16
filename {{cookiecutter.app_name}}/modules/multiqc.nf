process MULTIQC {
    container 'quay.io/biocontainers/multiqc:1.19--pyhdfd78af_0'
    label 'small_job'
    publishDir "${params.outdir}/multiqc", mode: "${params.publish_mode}"

    input:
    path "*"

    output:
    path "multiqc_report.html", emit: report
    path "multiqc_data", emit: data

    script:
    """
    multiqc .
    """
}