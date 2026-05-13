    seed = -1
    seqfile = MySeq.txt  * comment out this line if you don't want seqs
    treefile = MyTree.tre  * comment out this line if you don't want trees
    Imapfile = MyImap.txt
    concatfile = concatenatedfile.txt  * concatenated alignment
    modelparafile = modelparas.txt   * comment out this line if you don't want seqs

    species&tree = 5  A  B  C  D  E
    10  10  10  10  10
     ((A #0.0008, B #0.0008) :0.0012 #0.001, ((C #0.0008, D #0.0008) :0.0011 #0.001, E #0.0008) :0.0015 #0.001) : 0.0020 #0.001;


    phase =    1  1  1  1  1   * 0: do not phase (fully phased seqs), 1: diploid unphased seqs

    loci&length = 10 500 * number of loci & number of sites at each locus
    *    locusrate = 0 (default: same rate for all loci)
    *    locusrate = mu_bar a_mui prior
    *    clock = 1 (default: strict clock)
    *    clock = 2 v_bar a_vi prior dist  (independent-rates)
    *    clock = 3 v_bar a_vi prior dist  (correlated-rates)

    model = 7       * model: 0:JC69, 7:REV (GTR)
    Qrates = 0  10 5 5 5 5 10     * 1: fixed; 0: dirichlet, for TC TA TG CA CG AG
    basefreqs = 0  10  10  10  10   * 0: random, Dirichlet(aT,aC,aA,aG), for base frequencies
    alpha_siterate = 0  100  20  5  * G(a, b) for alpha for sites & K for discrete gamma
