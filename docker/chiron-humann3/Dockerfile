FROM metaphlan4:latest

RUN python --version \
    && conda install -y \
      -c conda-forge \
      -c bioconda \
      python=3.12 \
      humann=3.9 \
    && command -v humann \
    && humann --version \
    && conda clean -afy

ENV MPA_DB_DIR=/db
WORKDIR /work
