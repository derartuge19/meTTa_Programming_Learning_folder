"""
Practical hybrid example:
Python prepares user input; MeTTa stores preferences and recommends a topic.

Run:
  python 06-advanced-concepts\\python-integration\\practical_integration.py
"""

from hyperon import MeTTa


def build_reasoner() -> MeTTa:
    metta = MeTTa()
    metta.run(
        """
        (Interest alice logic)
        (Interest alice programming)
        (Interest bob music)
        (Interest bob art)

        (Topic LogicBasics logic)
        (Topic MeTTaIntro programming)
        (Topic Guitar101 music)
        (Topic Drawing art)

        (= (recommend $user $topic)
           (match &self (Interest $user $tag)
                  (match &self (Topic $topic $tag)
                         $topic)))
        """
    )
    return metta


def recommend_for(metta: MeTTa, user: str) -> list[str]:
    raw = metta.run(f"!(recommend {user} $topic)")
    # raw looks like [[LogicBasics, MeTTaIntro]]
    if not raw:
        return []
    return [str(item) for item in raw[0]]


def main() -> None:
    metta = build_reasoner()

    for user in ("alice", "bob", "cara"):
        topics = recommend_for(metta, user)
        if topics:
            print(f"{user} -> {', '.join(topics)}")
        else:
            print(f"{user} -> no recommendations yet")

    # Expected:
    # alice -> LogicBasics, MeTTaIntro  (order may vary)
    # bob   -> Guitar101, Drawing       (order may vary)
    # cara  -> no recommendations yet


if __name__ == "__main__":
    main()
