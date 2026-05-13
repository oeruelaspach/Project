
output_folder = "output/BF_pomos_pop"

# data <- readCharacterDataDelimited("data/chortippus_natural_numbers.txt", stateLabels=16, type="NaturalNumbers", delimiter=" ", header=FALSE)
data <- readCharacterDataDelimited("pop.txt", stateLabels=16, type="NaturalNumbers", delimiter=" ", header=FALSE)

taxa       <- data.taxa()

n_taxa     <- data.ntaxa()

n_branches <- 2 * n_taxa - 2

# set up moves and monitors

moves    = VectorMoves()

monitors = VectorMonitors()


# MODEL

# specify the PoMo model

# base frequencies

pi_prior <- [1,1,1,1]

pi ~ dnDirichlet(pi_prior)

moves.append( mvBetaSimplex( pi ) )

# exchangebilities

for (i in 1:6){
  rho[i] ~ dnExponential(10.0)
  moves.append(mvScale( rho[i] ))
}


# GC selection

gamma ~ dnExponential(1.0)
moves.append(mvScale( gamma, weight=2 ))
phi := [1.0,1.0+gamma,1.0+gamma,1.0]


# rate matrix

Q := fnReversiblePoMo4N(3,pi,rho,phi)


# MOLECULAR CLOCK

#Strict clock, drawn from an exponential prior

branch_rates ~ dnExponential(10.0)

moves.append( mvScale(branch_rates,lambda=0.5,tune=true,weight=2.0) )


# TIME TREE

# Define prior on the age of the root

root_age <- 1.0

timetree ~ dnUniformTimeTree(rootAge=root_age, taxa=taxa)
#
# # Specify moves on the tree and node times 

moves.append( mvNarrow(timetree, weight=n_taxa) )

moves.append( mvFNPR(timetree, weight=n_taxa) )

moves.append( mvSubtreeScale(timetree, weight=n_taxa) )

moves.append( mvNodeTimeSlideUniform(timetree, weight=n_taxa) )
moves.append( mvNNI(timetree, weight=n_taxa) )


sequences ~ dnPhyloCTMC(tree=timetree, Q=Q, branchRates=branch_rates, type="NaturalNumbers")

sequences.clamp(data)


# MCMC 

# initialize the model object 

mymodel = model(Q)	
print("finished building model")

monitors.append( mnModel(filename="output/MCMCinference/logs/pop.log",printgen=10, separator = TAB) )
monitors.append( mnFile(filename="output/MCMCinference/trees/horned.trees",printgen=10, separator = TAB, timetree) )
monitors.append( mnScreen(printgen = 100))

# MCMCModel paramaters
n_burnin = 10000
n_main = 50000
n_chains = 2
mcmc_handler = mcmc(mymodel, monitors, moves, nruns = n_chains, combine = "mixed")
mcmc_handler.burnin(generations = n_burnin, tuningInterval = 50)
mcmc_handler.run(generations = n_main)
# Read the trace file
trace = readTreeTrace("output/MCMCinference/trees/horned.trees", burnin = n_burnin)

trace.summarize()

# Maximum clade credibility tree
mccTree(trace, file = "output/MCMCinference/trees/MCC_trees/horned_MCC.tree",
               positiveBranchLengths = TRUE )
mapTree(trace, file = "output/MCMCinference/trees/MAP_trees/horned_MAP.tree",
               positiveBranchLengths = TRUE )
print("\nFinished MCMC\n")
#Aqui termina lo comentado del MCMC

## Compute power posterior distributions
print("\nPowerPosterior calculation")
pow_p = powerPosterior(mymodel, moves, monitors, output_folder + "/outs/pow_p.out", cats=25, sampleFreq=10)
pow_p.burnin(generations=10000,tuningInterval=25)
pow_p.run(generations=50000)

### Use stepping-stone sampling to calculate marginal likelihoods
ss = steppingStoneSampler(file= output_folder + "/outs/pow_p.out", powerColumnName="power", likelihoodColumnName="likelihood")
print( "marginal L stepping-stone = ", ss.marginal())

write(ss.marginal(), filename = output_folder + "/powerpost/pow_p_ss_marginal.out")

# ### Use path-sampling to calculate marginal likelihoods
# ps = pathSampler(file=output_folder + "/powerpost/pow_p.out", powerColumnName="power", likelihoodColumnName="likelihood")
# print( "marginal l path-sampler = ", ps.marginal()
#
#
# write(ps.marginal(), filename = output_folder + "/powerpost/pathsampling/pow_p_ps_marginal.out",)
# #
q()
