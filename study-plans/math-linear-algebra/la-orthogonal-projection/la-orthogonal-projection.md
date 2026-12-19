# Orthogonal Projection Matrix

An orthogonal projection takes a vector to the closest point in a chosen subspace. A projection matrix represents this operation for every possible input, so the same matrix can be used for many vectors.

## What makes a point closest

Let the columns of $A$ span the subspace. A candidate point $p$ in it has the form $Ac$ for some coefficient vector $c$. If the residual $b-p$ still has a component along the subspace, moving in that direction can bring $p$ closer to $b$.

At the closest point the residual is perpendicular to every column.

$$
A^{\mathsf T}(b-p)=0
$$

This gives a system for the coefficients involving $A^{\mathsf T}A$, the matrix of pairwise column dot products. Independent columns make that system invertible. Solving for the required coefficients avoids constructing the entire inverse.

## When columns nearly coincide

Two independent columns can point in almost the same direction. Their dot products can round to the same number, making the Gram matrix look singular even though the original columns still span a plane.

An orthonormal basis for the same plane gives a more stable description. Its directions have unit length and zero overlap, so their Gram matrix is the identity. The closest point depends only on the plane, whichever basis describes it.

## A projection onto a line

The line spanned by $(1,1)$ contains vectors with equal coordinates. For an input $(6,2)$, the closest such vector is $(4,4)$. The residual $(2,-2)$ is perpendicular to the line. The matrix that does this averaging for any input is

$$
P=\frac{1}{2}\begin{pmatrix}1&1\\1&1\end{pmatrix}.
$$

Applying it to $(4,4)$ leaves that vector unchanged. Applying it to $(2,-2)$ gives zero.

## Two properties worth checking

Every projected point already lies in the subspace. Projecting twice therefore gives the same result as projecting once, a property called **idempotence**. An orthogonal projector is also symmetric.

$$
P^2=P,\qquad P^{\mathsf T}=P
$$

Idempotence alone allows projection along a slanted direction. Symmetry distinguishes the perpendicular case.

## Common mistakes to avoid

- **Confusing coefficients with points.** With $m$ rows and $n$ columns in $A$, the coefficients have length $n$ while the projected points have length $m$.
- **Assuming unit columns are enough.** The shortcut $AA^{\mathsf T}$ requires orthonormal columns here.