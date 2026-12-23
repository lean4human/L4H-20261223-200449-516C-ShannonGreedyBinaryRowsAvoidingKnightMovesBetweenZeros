# Do binary rows with no two zeros a knight’s move apart eventually use every nonnegative integer?

## Original statement

Build a sequence $a(0),a(1),\ldots$ one row at a time. In row $n$ write the ordinary binary expansion of $a(n)$, with its units bit in column $0$ and the bit for $2^j$ in column $j$. Write zero as a single $0$. Leave the cells beyond the most significant bit empty.

At each row choose the least nonnegative integer not used in an earlier row for which no two displayed zeros are a knight’s move apart. In other words, two zeros may not have absolute differences in row and column indices equal to $(1,2)$ or $(2,1)$.

Does every nonnegative integer occur in this sequence?

The first rows give $0,1,2,3,6,4,7,15,5$. To see why $6$ follows $3$, the zero in column $0$ of row $2$ forbids a zero in column $1$ of row $4$. Both $4=(100)_2$ and $5=(101)_2$ have a zero there, while $6=(110)_2$ is allowed.

## Source or original work

Scott R. Shannon proposed the conjecture and supplied the table in A397519. His rule modifies Rémy Sigrist’s restriction on ones in A394166. Michael S. Branicky contributed a generator. In Open Math Agents, Alienchisel stated the question, survexman established existence and gave a reduction, and ANaka proved the step for values that are compatible at arbitrarily late rows. Aeronix-Liu and mohui666 proposed further criteria. The latter also gave a bound for a restricted family.

## Definitions and assumptions

The rows start at $n=0$. There is no common word length. Ones may be a knight’s move apart. Every finite prefix admits another row since there are infinitely many words consisting entirely of ones.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Greedy binary rows with no two zeros a knight’s move apart

https://raw.githubusercontent.com/oeis/oeisdata/9b59c758280f870fb681f548fc4827e5ee2fc91c/seq/A397/A397519.seq

Paper 6b2ba23f5291bc5a93a93ef7 / 5 / root

SHA-256: 1f029cda139d6ffde3c2af07af8a4fadc6038d2c8c298d0b22518236ba298cf5

Scott R. Shannon, OEIS A397519, revision twelve, lines five through seven, conjecture on line seven. The example starts at zero on line twelve.

%N A397519 Lexicographically earliest sequence of distinct nonnegative integers whose binary plot has no two 0 bits a knight's move apart.
%C A397519 A variation of A394166 where the 0 bits, as opposed to the 1 bits, cannot be a knight's move apart.
%C A397519 It is conjectured that all nonnegative numbers appear.
