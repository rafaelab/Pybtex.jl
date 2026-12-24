# ----------------------------------------------------------------------------------------------- #
#
@doc """
	removeCurlyBracesLimiters(s::AbstractString) -> String

This function fixes the strings from the bibtex file.

Protective braces (as in `{GW150914}`) are removed. Brace groups that belong to a LaTeX command, such as the accent in `{\\'{\\i}}` or `\\'{e}`, are kept intact, so that the accented characters survive.
"""
function removeCurlyBracesLimiters(s::AbstractString)
	out = Char[]
	keep = Bool[]  # one entry per open brace: is it part of a LaTeX command?
	chars = collect(s)
	for (i, c) ∈ pairs(chars)
		if c == '{'
			startsCommand = i < length(chars) && chars[i + 1] == '\\'
			followsCommand = occursin(r"\\(?:[A-Za-z]+|[^A-Za-z])$", String(out))
			push!(keep, startsCommand || followsCommand)
			keep[end] && push!(out, c)
		elseif c == '}'
			isempty(keep) && continue  # unbalanced closing brace
			pop!(keep) && push!(out, c)
		else
			push!(out, c)
		end
	end

	return String(out)
end

# ----------------------------------------------------------------------------------------------- #
#
@doc """
	stringPy2Jl(s)

This unexported function converts a python string to a julia string.
"""
stringPy2Jl(s) = pyconvert(String, s)


# ----------------------------------------------------------------------------------------------- #
#

