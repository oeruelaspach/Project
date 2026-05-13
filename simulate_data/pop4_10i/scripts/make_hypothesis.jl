#cd("/Users/oerp1/Downloads/software_phy/BPP/simulate_test/test3_toHPC")
odata = readlines("concatenatedfile.txt")

odata = odata[odata .!== ""]
odata[1] = odata[1] * "  "
for i in 2:length(odata)
    odata[i] = odata[i][1] * "-" * odata[i][3:end]
end

struct Hypothesis
    name::String
    lines::Vector{String} 
end

hypotheses = Hypothesis[]

## Hypothesis 1, just like BPP predefined the populations

hypothesis1 = Hypothesis("hypo_1", odata);
push!(hypotheses, hypothesis1);

## Hypothesis 2: 

data_hyp2 = Vector{String}(undef,length(odata));
for i in eachindex(odata)
    sline = odata[i][1:10]
    sline = replace(sline, "B" => "A")
    data_hyp2[i] = sline * odata[i][11:end]
end
hypothesis2 = Hypothesis("hypo_2", data_hyp2);
push!(hypotheses, hypothesis2);

# Hypothesis 3: Joined populations

data_hyp3 = Vector{String}(undef,length(odata));
for i in eachindex(odata)
    sline = odata[i][1:10]
    sline = replace(sline, "D" => "C")
    data_hyp3[i] = sline * odata[i][11:end]
end
hypothesis3 = Hypothesis("hypo_3", data_hyp3);
push!(hypotheses, hypothesis3);


## Writing the files for the hypothesis

for i in eachindex(hypotheses)
    try
        mkdir("hypothesis/$(hypotheses[i].name)")
    catch
        continue
    end
    open("hypothesis/$(hypotheses[i].name)/concatenated_v2.txt", "w") do io
        for line in hypotheses[i].lines
            write(io, line * "\n")
        end
    end
end