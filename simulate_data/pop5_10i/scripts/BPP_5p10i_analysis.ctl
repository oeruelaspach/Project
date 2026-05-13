seed = -1

seqfile = MySeq.txt
Imapfile = MyImap.txt
jobname = 5_10analysisBPP00


speciesdelimitation = 0

speciestree = 0

speciesmodelprior = 1


    species&tree = 5 A B C D E
                     10 10 10 10 10
                    ((A, B), ((C, D), E));


  usedata = 1
  nloci = 10

  cleandata = 0
  thetaprior = 3 0.002 e
  tauprior  = invgamma 3 0.003

  finetune = 1

  print = 1 1 1 1
  burnin = 30000
  sampfreq = 20
  nsample = 70000


