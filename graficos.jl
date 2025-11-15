using OpenSSL_jll
using Pkg
Pkg.add("Plots")
using Plots

Pkg.add("StatsPlots")
using StatsPlots

Pkg.add("Distributions")
using Distributions

Pkg.add("CSV")
using CSV

Pkg.add("DataFrames")
using DataFrames

df = CSV.read("dados.csv", DataFrame; delim=";")

for col in names(df) 
    df[!, col] = replace(df[!, col], "," => ".")
    try
        df[!, col] = parse.(Float64, df[!, col])
    catch
        # só deus sabe como ta a mente do palhaço essas horas, sem tratamento pros erros
    end
end 

df = df[:, ["DAP (cm)", "Altura (m)"]]

# show(df, allrows=true)

p = scatter(
    df[!, "DAP (cm)"],
    df[!, "Altura (m)"],
    xlabel = "DAP (cm)",
    ylabel = "Altura ()",
    title = "Relação entre DAP e Altura",
    legend = false,
    markersize = 5, 
)

savefig(p, "dispersao.png")