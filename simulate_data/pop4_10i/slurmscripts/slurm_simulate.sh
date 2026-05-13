#!/bin/bash
#SBATCH --output=sim_pop4_10i.out
#SBATCH --partition=medium
#SBATCH --ntasks=2
#SBATCH --cpus-per-task=2
#SBATCH --mem=4G
#SBATCH --job-name="simulate"
#SBATCH --mail-user=oerp1@st-andrews.ac.uk
#SBATCH --mail-type=END,FAIL
#SBATCH --error=sim_error4p10.log
#SBATCH --array=1-50

cd $HOME/simulations/pop4_10i
mkdir replicates
cd replicates

#BPP simulation
replicate_sim () {
  mkdir -p rep_$1
  cd rep_$1 &&
  $APPS/bpp --simulate ../../sim_4p10i.ctl
  cd ..

### Hypotheses generation
  cd rep_$1
  mkdir hypothesis
  julia ../../scripts/make_hypothesis.jl
  cd hypothesis
  for dir in hypo_*/; do
    {
      cd "$dir" || exit
      python ../../../../scripts/phylip_to_fasta.py
      FastaToCounts.py output.fasta countfile.txt -v
      Rscript ../../../../scripts/counts_to_pomo_states_converter.R
      cd ..
    }
  done
  cd ../..
}
replicaterun $SLURM_ARRAY_TASK_ID
