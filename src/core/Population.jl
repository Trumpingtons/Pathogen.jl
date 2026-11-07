"""
    Population(risks, distances = nothing)

The individuals of a model. `risks` holds their risk factors, one row per individual, in any
Tables.jl table: a `DataFrame`, or a named tuple of vectors such as `(x = xs, y = ys)`. Risk
functions read a column as `pop.risks.x[i]`, which works for both. `distances`, when given, is
a matrix of the distances between individuals. The concrete types of both are kept, so that
Julia can specialize the risk calculations.
"""
struct Population{R, D <: Union{Nothing, AbstractArray}}
  risks::R
  distances::D
  function Population(risks::R, distances::D) where {R, D <: Union{Nothing, AbstractArray}}
    Tables.istable(risks) || throw(ArgumentError("risks must be a Tables.jl table, such as a DataFrame or a named tuple of vectors, not a $(typeof(risks))"))
    return new{R, D}(risks, distances)
  end
end

Population(risks) = Population(risks, nothing)

function individuals(x::Population)
  return Tables.rowcount(Tables.columns(x.risks))
end

"""The column `name` of the risk factors of `pop`, whatever kind of table holds them."""
function _risk_column(pop::Population, name::Symbol)
  return Tables.getcolumn(Tables.columns(pop.risks), name)
end

function Base.show(io::IO, x::Population)
  return print(io, "Population object (n=$(individuals(x)))")
end
