FROM condaforge/miniforge3:latest

RUN conda install -y \
      -c conda-forge \
      -c bioconda \
      metaphlan=4.1.1 \
    && conda clean -afy

ENV MPA_DB_DIR=/db
WORKDIR /work

ENTRYPOINT ["metaphlan"]