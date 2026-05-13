#!/bin/bash
#SBATCH --output=pop4_10i.out
#SBATCH --partition=medium
#SBATCH --ntasks=2
#SBATCH --cpus-per-task=2
#SBATCH --mem=4G
#SBATCH --job-name="compile"
#SBATCH --mail-user=oerp1@st-andrews.ac.uk
#SBATCH --mail-type=END,FAIL
#SBATCH --error=error4p10.log
#SBATCH --array=1-50

#POMO inference
cd $HOME/simulations/pop4_10i/replicates

replicaterun () {
  cd rep_$1
  cd hypothesis
  for dir in hypo_*/; do
	{
		cd "$dir"
		$APPS/rb $HOME/simulations/pop4_10i/scripts/BF_pomo.Rb
		cd ..
		echo "finished $dir of replicate $1"
	}
  done
  cd ..
#BPP11 inference
  $APPS/bpp --cfile $HOME/simulations/pop4_10i/scripts/BPP_4p10i_analysis.ctl
  echo "finished BPP11 for $1 replicate"
}

replicaterun $SLURM_ARRAY_TASK_ID
