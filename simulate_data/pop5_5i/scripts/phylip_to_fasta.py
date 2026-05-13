def phylip_to_fasta(phylip_file, fasta_file):
    sequences = {}

    with open(phylip_file, "r") as f:
        lines = [line.rstrip() for line in f if line.strip()]

    # Read header
    header = lines[0].split()
    if len(header) < 2:
        raise ValueError("Invalid PHYLIP header.")
    nseq = int(header[0])
    seqlen = int(header[1])

    idx = 1
    for _ in range(nseq):
        line = lines[idx]
        idx += 1

        # Name is first token, rest is sequence (may include spaces)
        parts = line.split()
        name = parts[0]
        seq = "".join(parts[1:])

        # Handle multi-line sequences
        while len(seq) < seqlen:
            seq += lines[idx].replace(" ", "")
            idx += 1

        sequences[name] = seq

    # Write FASTA
    with open(fasta_file, "w") as out:
        for name, seq in sequences.items():
            out.write(f">{name}\n")
            for i in range(0, len(seq), 60):
                out.write(seq[i : i + 60] + "\n")


if __name__ == "__main__":
    phylip_to_fasta("concatenated_v2.txt", "output.fasta")
