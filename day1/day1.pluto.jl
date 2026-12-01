### A Pluto.jl notebook ###
# v0.20.0

using Markdown
using InteractiveUtils

# ╔═╡ 1a2b3c4d-0001-4000-8000-000000000001
md"""
# Advent of Code 2026 - Day 1: Dusty Shed
"""

# ╔═╡ 1a2b3c4d-0001-4000-8000-000000000002
begin
	import Pkg
	Pkg.activate(dirname(@__DIR__))
	using CSV, DataFrames, Gadfly, Statistics
end

# ╔═╡ 1a2b3c4d-0001-4000-8000-000000000004
md"""
## Part 1: Loading the Data
"""

# ╔═╡ 1a2b3c4d-0001-4000-8000-000000000005
idlist = CSV.read(joinpath(@__DIR__, "input.txt"), DataFrame; header=[:id])

# ╔═╡ 1a2b3c4d-0001-4000-8000-000000000006
md"""
## Part 2
"""

# ╔═╡ 1a2b3c4d-0001-4000-8000-000000000007
id_counts = sort(combine(groupby(idlist, :id), nrow => :count), :count, rev=true)

# ╔═╡ 1a2b3c4d-0001-4000-8000-000000000008
first(id_counts, 10)

# ╔═╡ 1a2b3c4d-0001-4000-8000-000000000009
md"""
## Part 3
"""

# ╔═╡ 1a2b3c4d-0001-4000-8000-000000000010
top3_product = prod(first(id_counts, 3).id)

# ╔═╡ b5e95703-04c8-4498-9ef1-1c6efc575bb3
last(id_counts, 10)

# ╔═╡ b531994c-8aee-42c5-9bb2-32fa7b537049
last3_product = prod(last(id_counts, 3).id)

# ╔═╡ Cell order:
# ╟─1a2b3c4d-0001-4000-8000-000000000001
# ╠═1a2b3c4d-0001-4000-8000-000000000002
# ╟─1a2b3c4d-0001-4000-8000-000000000004
# ╠═1a2b3c4d-0001-4000-8000-000000000005
# ╟─1a2b3c4d-0001-4000-8000-000000000006
# ╠═1a2b3c4d-0001-4000-8000-000000000007
# ╠═1a2b3c4d-0001-4000-8000-000000000008
# ╟─1a2b3c4d-0001-4000-8000-000000000009
# ╠═1a2b3c4d-0001-4000-8000-000000000010
# ╠═b5e95703-04c8-4498-9ef1-1c6efc575bb3
# ╠═b531994c-8aee-42c5-9bb2-32fa7b537049
