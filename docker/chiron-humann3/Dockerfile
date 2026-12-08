FROM metaphlan4:latest

RUN conda install -y \
      -c conda-forge \
      -c bioconda \
      humann=3.9 \
    && conda clean -afy

ENV MPA_DB_DIR=/db
WORKDIR /work
