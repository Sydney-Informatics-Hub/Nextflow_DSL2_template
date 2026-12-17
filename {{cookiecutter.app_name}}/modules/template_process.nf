// Enable typed syntax
// See: https://docs.seqera.io/nextflow/process-typed
nextflow.enable.types = true

// Define the process
process generate_report {
    // Define directives
    // See: https://docs.seqera.io/nextflow/process#processes
    tag "${meta.sample}"
    container ''
    label 'small_job'

    input:

    // Define input
    // See: https://docs.seqera.io/nextflow/process-typed#inputs
    tuple(meta: Record, infile: Path)

    stage:

    // Define staging directives
    // See: https://docs.seqera.io/nextflow/process-typed#stage-directives
    stageAs infile, 'stageDir/*'

    output:

    // Define output(s)
    // See: https://docs.seqera.io/nextflow/process-typed#outputs
    out: Tuple = tuple(meta, file("${meta.sample}.output"))

    script:

    // Define code to execute
    // See: https://docs.seqera.io/nextflow/process-typed#script
    """
    cp "${infile}" "${meta.sample}.output"
    """
}
