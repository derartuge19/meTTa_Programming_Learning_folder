"""
Basic Hyperon Python API demo (Hyperon 0.2.10).

Run:
  python 06-advanced-concepts\\python-integration\\run_metta_from_python.py
"""

from hyperon import MeTTa


def main() -> None:
    metta = MeTTa()

    # 1) Evaluate a grounded arithmetic expression
    arith = metta.run("!(+ 5 3)")
    print("Arithmetic:", arith)
    # Expected: [[8]]

    # 2) Define a rule, then call it
    metta.run("(= (double $x) (* $x 2))")
    doubled = metta.run("!(double 6)")
    print("Double:", doubled)
    # Expected: [[12]]

    # 3) Store facts and query with match
    metta.run(
        """
        (Parent Tom Bob)
        (Parent Tom Liz)
        """
    )
    children = metta.run("!(match &self (Parent Tom $x) $x)")
    print("Children of Tom:", children)
    # Expected: something like [[Bob, Liz]] (order may vary)

    # 4) Parse and add an atom from Python
    atom = metta.parse_single("(Parent Pam Bob)")
    metta.space().add_atom(atom)
    parents = metta.run("!(match &self (Parent $p Bob) $p)")
    print("Parents of Bob:", parents)
    # Expected: includes Tom and Pam


if __name__ == "__main__":
    main()
